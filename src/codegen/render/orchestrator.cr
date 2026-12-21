# Top-level rendering for one service: writes the client, endpoint resolver,
# shapes and specs for the `Renderer`'s service.
module AWS::Codegen::Render
  # Names the codegen declares inside every service module. A modeled shape
  # with one of these names would reopen the generated type (a `Client`
  # structure would merge into the real client class).
  RESERVED_CODEGEN_NAMES = {"Client", "Paginators", "EndpointParams", "ServiceError"}

  class Renderer
    def render
      Dir.mkdir CODEGEN_OUTPUT_PATH/module_file

      # Collision guards over the generated shapes: a reserved codegen name,
      # or two shape IDs mapping to the same Crystal name / file name, which
      # would otherwise surface as a compile error not naming the Smithy shapes.
      filename_owners = {} of String => String
      collision_shape_kinds = {ServiceAPI::Shape::Structure, ServiceAPI::Shape::Enum, ServiceAPI::Shape::ShapeUnion}
      @shapes.each do |shape_key, shape|
        next unless collision_shape_kinds.any? { |k| shape.class <= k }
        next unless generates?(shape_key)
        canonical = canonicalize_name(shape_key)
        RESERVED_CODEGEN_NAMES.each do |reserved|
          if canonical == reserved
            AWS::Codegen.warn "shape #{shape_key} canonicalizes to #{canonical.inspect}, which is a codegen-owned name inside AWS::#{module_name}. Rename the shape in the Smithy spec (or add a service-level `rename` mapping) — reopening this module would silently corrupt the generated client surface."
          end
        end
        filename = canonical.underscore
        if (other_id = filename_owners[filename]?) && other_id != shape_key
          AWS::Codegen.warn "file-name collision: '#{filename}.cr' would be emitted for both #{other_id} and #{shape_key} — second overwrites the first"
        else
          filename_owners[filename] = shape_key
        end
      end

      # All shapes go into one `<Service>/shapes.cr`, in shape-ID order so the
      # output does not depend on hash or model ordering.
      shape_fragments = [] of String
      @shapes.to_a.sort_by!(&.first).each do |shape_key, shape|
        case shape
        when ServiceAPI::Shape::Service
          # Protocol-test bundles carry extra example services; only the
          # selected one gets service files. Their shapes are still emitted.
          next unless shape_key == @selected_service_id
          emit_service_files
        when ServiceAPI::Shape::Structure
          next unless generates?(shape_key)
          io = ::IO::Memory.new
          Structure.new(self, shape_key).to_s(io)
          shape_fragments << io.to_s
        when ServiceAPI::Shape::Enum
          next unless generates?(shape_key)
          io = ::IO::Memory.new
          Enum.new(self, shape_key).to_s(io)
          shape_fragments << io.to_s
        when ServiceAPI::Shape::ShapeUnion
          next unless generates?(shape_key)
          io = ::IO::Memory.new
          ShapeUnion.new(self, shape_key).to_s(io)
          shape_fragments << io.to_s
        else
        end
      end

      write_bundled_shapes(shape_fragments) unless shape_fragments.empty?
    end

    # Writes the shape fragments into `<Service>/shapes.cr`: `require` lines
    # are deduplicated into a header, each fragment's
    # `module AWS::<Service>` wrapper is dropped in favor of one file-level
    # block, and union reopens `module AWS::<Service>::<Union>` become
    # `module <Union>`.
    private def write_bundled_shapes(fragments : Array(String)) : Nil
      require_re = /^require\s+".+"$/
      service_module_open = "module AWS::#{module_name}"
      nested_module_open_re = /^module AWS::#{Regex.escape(module_name)}::(\w+)$/
      requires = Set(String).new

      cleaned_fragments = fragments.map do |fragment|
        lines = [] of String
        fragment.each_line(chomp: true) do |line|
          if line.matches?(require_re)
            requires << line
          else
            lines << line
          end
        end
        while (first = lines.first?) && first.blank?
          lines.shift
        end
        while (last = lines.last?) && last.blank?
          lines.pop
        end

        # The `module` line may follow the shape's doc comments.
        module_line_idx = lines.index(&.starts_with?("module "))
        if module_line_idx
          module_line = lines[module_line_idx]
          if module_line == service_module_open && lines.last? == "end"
            lines.delete_at(module_line_idx)
            lines.pop
          elsif m = module_line.match(nested_module_open_re)
            lines[module_line_idx] = "module #{m[1]}"
          end
        end
        lines.join('\n').strip
      end.reject(&.empty?)

      shape_file = Path[CODEGEN_OUTPUT_PATH, module_file, "shapes.cr"]
      File.open(shape_file, "w") do |file|
        requires.to_a.sort.each { |line| file.puts line }
        file.puts unless requires.empty?
        file.puts "module AWS::#{module_name}"
        cleaned_fragments.each do |body|
          file.puts body
          file.puts
        end
        file.puts "end"
      end
    end

    # Marks clients of services whose model offers SigV4a
    # (`aws.auth#sigv4a`), so `auth_scheme_preference` can select it.
    private def sigv4a_declaration : String
      return "" unless @service.traits.json_unmapped.has_key?("aws.auth#sigv4a")
      <<-CR

        class AWS::#{module_name}::Client
          # The model offers SigV4a: `auth_scheme_preference` can select it.
          SIGV4A_DECLARED = true
        end

        CR
    end

    private def module_file : String
      Naming.service_file_name(module_name)
    end

    private def emit_service_files
      # The module aggregator is `<module_file>.cr` next to, not inside, the
      # service directory, so users `require "aws-sdk/s3"`.
      File.open(Path[CODEGEN_OUTPUT_PATH, "#{module_file}.cr"], "w") { |file| Module.new(@service).to_s file }
      File.open(Path[CODEGEN_OUTPUT_PATH, module_file, "paginators.cr"], "w") { |file| Paginators.new(module_name, operations).to_s file }
      File.open(Path[CODEGEN_OUTPUT_PATH, module_file, "service_error.cr"], "w") { |file| ServiceErrorWriter.new(module_name, @protocol).to_s file }
      rule_set_json = @service.traits.endpoint_rule_set.try(&.to_json)
      # sdkId determines the `AWS_ENDPOINT_URL_<SERVICE>` env var name.
      sdk_id_for_env = @service.traits.service.sdk_id || module_name
      # The endpoint-tests writer also needs the rule set's parameter declarations.
      parsed_rule_set = rule_set_json ? ::AWS::Endpoints::RuleSet.from_trait(rule_set_json) : nil
      if parsed_rule_set
        # Buffered, so a failure mid-emit leaves no partial file.
        # `copy_with` is needed only when an operation binds
        # `operationContextParams` (DynamoDB).
        emits_copy_with = operations.any? { |_, op| !op.operation_context_params.empty? }
        buffer = String.build { |io| EndpointResolverWriter.new(module_name, parsed_rule_set, sdk_id_for_env, emits_copy_with).to_s io }
        File.write(Path[CODEGEN_OUTPUT_PATH, module_file, "endpoint_resolver.cr"], buffer + sigv4a_declaration)
      else
        # Stub for protocol-test services without `@endpointRuleSet`: the
        # client references `EndpointParams` everywhere, and `resolve_endpoint`
        # falls back to the endpoint-prefix host.
        endpoint_prefix = @service.traits.service.endpoint_prefix || module_name.downcase
        buffer = String.build do |io|
          io << <<-CR
            require "../core/endpoints/rule_set"
            require "../core/endpoint_resolver"

            class AWS::#{module_name}::Client
              struct EndpointParams
                def initialize
                end
              end

              def self.resolve_endpoint(config : ::AWS::Config, endpoint_params : EndpointParams = EndpointParams.new, static_endpoint_params : EndpointParams = EndpointParams.new, *, unsigned : Bool = false) : ::AWS::Endpoints::ResolvedEndpoint
                __override_url = ::AWS::EndpointResolver.resolve_endpoint_override(config, #{sdk_id_for_env.inspect})
                url = if __override_url
                        ::URI.parse(__override_url)
                      else
                        ::AWS::EndpointResolver.new(#{endpoint_prefix.inspect}, sdk_id: #{sdk_id_for_env.inspect}).resolve_base(config)
                      end
                ::AWS::Endpoints::ResolvedEndpoint.new(url: url)
              end
            end

            CR
        end
        File.write(Path[CODEGEN_OUTPUT_PATH, module_file, "endpoint_resolver.cr"], buffer + sigv4a_declaration)
      end

      # `@endpointTests` fixtures become spec/endpoint_tests/<service>_spec.cr.
      if (tests_trait = @service.traits.endpoint_tests) && (test_cases = tests_trait["testCases"]?.try(&.as_a))
        # Test vectors always come with a rule set; the fallback is defensive.
        parameters = parsed_rule_set.try(&.parameters) || {} of String => ::AWS::Endpoints::Parameter
        Dir.mkdir_p Path["spec", "endpoint_tests"]
        File.open(Path["spec", "endpoint_tests", "#{module_file}_spec.cr"], "w") { |file| EndpointTestsWriter.new(module_name, test_cases, parameters).to_s file }
      end
      File.open(Path[CODEGEN_OUTPUT_PATH, module_file, "client.cr"], "w") do |file|
        case @protocol
        when .aws_query?                  then QueryClient.new(self).to_s file
        when .ec2_query?                  then QueryClient.new(self, ec2_query: true).to_s file
        when .aws_json1_0?, .aws_json1_1? then JSONClient.new(self).to_s file
        when .rpc_v2_cbor?                then JSONClient.new(self).to_s file
        when .rest_json1?                 then RestJSONClient.new(self).to_s file
        when .rest_xml?                   then RestXMLClient.new(self).to_s file
        else                                   raise "Unsupported Protocol"
        end
      end
      # Written outside the service directory so the service's `require "./*"`
      # doesn't pick it up; compile checks build these files explicitly.
      Dir.mkdir_p Path[CODEGEN_OUTPUT_PATH, "compile_check"]
      File.open(Path[CODEGEN_OUTPUT_PATH, "compile_check", "#{module_file}.cr"], "w") { |file| CompileCheck.new(module_name, module_file, operations, @protocol).to_s file }
      # Response and request protocol-test specs, for protocol-test services only.
      if protocol_test_service?
        Dir.mkdir_p Path["spec", "protocol_tests"]
        spec_path = Path["spec", "protocol_tests", "#{module_file}_response_tests_spec.cr"]
        File.open(spec_path, "w") { |file| ResponseTests.new(self, @selected_service_id.split('#').first).to_s file }
        request_path = Path["spec", "protocol_tests", "#{module_file}_request_tests_spec.cr"]
        File.open(request_path, "w") { |file| RequestTests.new(self, @selected_service_id.split('#').first).to_s file }
      end
    end
  end
end
