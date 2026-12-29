require "json"
require "./warnings.cr"
require "./models/shape.cr"
require "./models/service.cr"
require "./models/*"
require "./render.cr"
require "./render/doc.cr"
require "./writers.cr"
require "file_utils"

module AWS::Codegen
  extend self
  # AWS's Smithy 2.0 models (https://github.com/aws/api-models-aws), laid out
  # as `models/<service>/service/<version>/<service>-<version>.json`.
  SPECS_PATH = Path["api-models-aws", "models"]

  # Generated code goes under `src/aws-sdk/` so consumers can
  # `require "aws-sdk/<service>"`.
  CODEGEN_OUTPUT_PATH = Path["src", "aws-sdk"]
  # Entries under `src/aws-sdk/` that `clean` spares: the hand-written trees,
  # `models_version.cr` (`write_models_version` rewrites it), and
  # `compile_check`, which `clean` handles separately.
  CORE_FILES                        = %w[core compile_check customizations testing.cr presigner.cr models_version.cr]
  PROTOCOL_TESTS_COMPILE_AGGREGATOR = "protocol_tests_compile_check.cr"

  # Vendored Smithy JSON-AST of the `smithy-aws-protocol-tests` services, built
  # by `vendor/protocol-tests/build.sh`. Generated like the AWS models
  # (`AWS::QueryProtocol`, `AWS::JsonProtocol`, ...).
  PROTOCOL_TESTS_PATH = Path["vendor", "protocol-tests"]

  # `AWS_CODEGEN_SELECT=iam,rds,sns` restricts codegen to the named services:
  # api-models-aws directory names, or protocol-test file names without
  # `.json`. Unset: every service.
  private def selected_keys : Set(String)?
    raw = ENV["AWS_CODEGEN_SELECT"]?
    return if raw.nil? || raw.empty?
    raw.split(',', remove_empty: true).map(&.strip.rchop(".json")).to_set
  end

  # Yields `{selection_key, spec_path}` for every model: api-models-aws
  # services (keyed by directory) and vendored protocol-test files (keyed by
  # file name).
  private def each_spec_path(& : {String, Path} ->) : Nil
    if Dir.exists?(SPECS_PATH)
      Dir.new(SPECS_PATH).each_child do |svc_dir|
        svc_path = SPECS_PATH/svc_dir
        next unless Dir.exists?(svc_path)
        # Several versions: take the lexicographically last, i.e. the newest.
        version_root = svc_path/"service"
        next unless Dir.exists?(version_root)
        version = Dir.new(version_root).entries.reject(&.starts_with?(".")).sort!.last?
        next if version.nil?
        spec_file = version_root/version/"#{svc_dir}-#{version}.json"
        next unless File.exists?(spec_file)
        yield({svc_dir.to_s, spec_file})
      end
    end

    if Dir.exists?(PROTOCOL_TESTS_PATH)
      Dir.new(PROTOCOL_TESTS_PATH).each_child do |file|
        next unless file.to_s.ends_with?(".json")
        yield({file.to_s.rchop(".json"), PROTOCOL_TESTS_PATH/file})
      end
    end
  end

  # Why the AWS models can't be read, or nil when they can or the selection
  # is only protocol-test bundles. Without them (an uninitialized
  # api-models-aws submodule) `clean` would delete every generated service.
  def missing_models : String?
    if selection = selected_keys
      return if selection.all? { |key| File.exists?(PROTOCOL_TESTS_PATH / "#{key}.json") }
    end
    return "#{SPECS_PATH} doesn't exist" unless Dir.exists?(SPECS_PATH)
    "#{SPECS_PATH} is empty" if Dir.children(SPECS_PATH).empty?
  end

  def parse_specs
    specs = [] of Hash(String, ServiceAPI::Shape)
    selection = selected_keys

    each_spec_path do |selection_key, spec_path|
      next if selection && !selection.includes?(selection_key)

      spec = File.open(spec_path) do |content|
        parser = JSON::PullParser.new(content)
        parser.on_key("shapes") { Hash(String, ServiceAPI::Shape).new(parser) }
      end
      abort "No shapes found in #{spec_path}." if spec.nil?

      # Protocol-test bundles also carry example services; pick the one under
      # test.
      service_entry = Render.pick_primary_service(spec)
      next if service_entry.nil?

      # A service whose wire protocol the `Protocol` enum doesn't cover is
      # skipped with a warning.
      traits = service_entry.last.as(ServiceAPI::Shape::Service).traits
      begin
        traits.protocol
      rescue ex : Enumerable::NotFoundError
        AWS::Codegen.warn "skipping #{spec_path}: no supported wire protocol on service (#{ex.message})"
        next
      end

      normalize_legacy_enums(spec)
      specs << spec
    end

    specs
  end

  # Rewrites string shapes with the legacy Smithy 1.0 `@enum` trait into
  # equivalent 2.0 `enum` shapes, so rendering only handles `Shape::Enum`.
  # Entries without a `name` get one derived from `value`.
  private def normalize_legacy_enums(spec : Hash(String, ServiceAPI::Shape)) : Nil
    legacy_ids = [] of String
    spec.each do |shape_id, shape|
      next unless shape.is_a?(ServiceAPI::Shape::StringLike)
      next unless shape.traits.try(&.legacy_enum?)
      legacy_ids << shape_id
    end

    legacy_ids.each do |shape_id|
      old = spec[shape_id].as(ServiceAPI::Shape::StringLike)
      old_traits = old.traits.not_nil!
      legacy_entries = old_traits.json_unmapped["smithy.api#enum"].as_a

      members = {} of String => ::JSON::Any
      legacy_entries.each do |entry|
        h = entry.as_h
        value = h["value"].as_s
        name = h["name"]?.try(&.as_s?) || derive_enum_member_name(value)
        member_traits = {"smithy.api#enumValue" => ::JSON::Any.new(value)} of String => ::JSON::Any
        if entry_doc = h["documentation"]?.try(&.as_s?)
          member_traits["smithy.api#documentation"] = ::JSON::Any.new(entry_doc)
        end
        members[name] = ::JSON::Any.new({
          "target" => ::JSON::Any.new("smithy.api#Unit"),
          "traits" => ::JSON::Any.new(member_traits),
        } of String => ::JSON::Any)
      end

      synthesized = {
        "type"    => ::JSON::Any.new("enum"),
        "members" => ::JSON::Any.new(members),
      } of String => ::JSON::Any
      # Keep every trait except `@enum` itself (`@sensitive` included).
      preserved_traits = old_traits.json_unmapped.reject { |k, _| k == "smithy.api#enum" }
      if doc = old_traits.documentation
        preserved_traits["smithy.api#documentation"] = ::JSON::Any.new(doc)
      end
      unless preserved_traits.empty?
        synthesized["traits"] = ::JSON::Any.new(preserved_traits)
      end

      spec[shape_id] = ServiceAPI::Shape.from_json(::JSON::Any.new(synthesized).to_json)
    end
  end

  # Member name for a legacy `@enum` entry without `name`: `value` uppercased,
  # non-alphanumeric runs replaced by `_`, trimmed of `_`, and prefixed with
  # `_` if it starts with a digit.
  private def derive_enum_member_name(value : String) : String
    sanitized = value.upcase.gsub(/[^A-Z0-9]+/, "_").strip('_')
    sanitized = "_#{sanitized}" if sanitized.empty? || sanitized[0].ascii_number?
    sanitized
  end

  # `--clean` deletes the generated code (honoring `AWS_CODEGEN_SELECT`) and
  # exits. Otherwise regenerates; any warning fails the run unless
  # `--allow-warnings` (or `AWS_CODEGEN_ALLOW_WARNINGS=1`) is given.
  def main
    if ARGV.includes?("--clean")
      if selected_keys.nil?
        clean(nil)
      else
        clean(scoped_service_file_names(parse_specs))
      end
      return
    end
    allow_warnings = ARGV.includes?("--allow-warnings") || ENV["AWS_CODEGEN_ALLOW_WARNINGS"]? == "1"

    if missing = missing_models
      STDERR.puts "[codegen] #{missing}: no AWS service models to generate from. Run `git submodule update --init api-models-aws`; nothing was changed."
      exit 1
    end

    Dir.mkdir_p CODEGEN_OUTPUT_PATH
    specs = parse_specs

    service_file_names = scoped_service_file_names(specs)
    generated_files = service_file_names + [PROTOCOL_TESTS_COMPILE_AGGREGATOR]

    # A scoped regen cleans only the selected services.
    clean(selected_keys.nil? ? nil : service_file_names)
    write_endpoint_tests_env_scrub_helper
    write_models_version
    specs.each { |shapes| Render::Renderer.new(shapes).render }
    # The aggregator covers all protocol-test services, so only an unscoped
    # run rewrites it.
    write_protocol_tests_compile_check_aggregator(specs) if selected_keys.nil?
    generated_files -= [PROTOCOL_TESTS_COMPILE_AGGREGATOR] unless selected_keys.nil?
    format_generated_output(generated_files)

    if Warnings.any? # ameba:disable Performance/AnyInsteadOfPresent
      STDERR.puts ""
      STDERR.puts "[codegen] #{Warnings.count} warning(s) emitted during this run."
      unless allow_warnings
        STDERR.puts "[codegen] strict mode: aborting. Re-run with --allow-warnings (or AWS_CODEGEN_ALLOW_WARNINGS=1) to bypass."
        exit 1
      end
    end
  end

  # Primary-service file names of `specs`, as `render` names them.
  private def scoped_service_file_names(specs)
    specs.map do |shapes|
      entry = Render.pick_primary_service(shapes).not_nil!
      service_file_name(entry.last.as(ServiceAPI::Shape::Service))
    end
  end

  # The on-disk name `Renderer` writes a service under. Must use the
  # same derivation, or cleanup and formatting silently match nothing.
  private def service_file_name(service : ServiceAPI::Shape::Service) : String
    Render::Naming.service_file_name(Render::Naming.service_module_name(service.traits.service.sdk_id))
  end

  # Deletes generated output under `src/aws-sdk/` (everything not in
  # `CORE_FILES`) and the generated specs, limited to `scope` when given.
  # This also removes services that left the model catalog. Compile checks
  # live only in `compile_check/`; a fleet-wide `compile_check.cr` or a
  # `<service>/compile_check.cr` (which the service's `require "./*"` would
  # pick up) is deleted.
  private def clean(scope : Array(String)?) : Nil
    return unless Dir.exists?(CODEGEN_OUTPUT_PATH)
    scoped = scope.try &.to_set
    Dir.children(CODEGEN_OUTPUT_PATH)
      .reject { |name| CORE_FILES.includes?(name) }
      .reject { |name| scoped.try { |s| !s.includes?(name.rchop(".cr")) } || false }
      .each { |name| FileUtils.rm_rf(CODEGEN_OUTPUT_PATH/name) }
    # A scoped clean deletes only the selected compile-check files.
    File.delete?(CODEGEN_OUTPUT_PATH/"compile_check.cr")
    if scoped.nil?
      FileUtils.rm_rf(CODEGEN_OUTPUT_PATH/"compile_check")
    else
      scoped.each do |name|
        File.delete?(CODEGEN_OUTPUT_PATH / "compile_check" / (name + ".cr"))
      end
    end
    Dir.glob(CODEGEN_OUTPUT_PATH/"*/compile_check.cr").each { |path| File.delete(path) }
    # Generated specs of services no longer in the models would fail to
    # load. `spec/endpoint_tests/` is all generated; `spec/protocol_tests/`
    # also holds the hand-written runner, so only `*_{request,response}_tests_spec.cr`
    # files are deleted.
    if scoped.nil?
      FileUtils.rm_rf(Path["spec", "endpoint_tests"])
    else
      scoped.each do |name|
        File.delete?(Path["spec", "endpoint_tests", "#{name}_spec.cr"])
      end
    end
    Dir.glob(Path["spec", "protocol_tests", "*_{request,response}_tests_spec.cr"].to_s) do |path|
      next if scoped && !scoped.includes?(File.basename(path).sub(/_(request|response)_tests_spec\.cr$/, ""))
      File.delete(path)
    end
  end

  # Records the api-models-aws commit the SDK is generated from, as
  # `AWS::MODELS_COMMIT` and `AWS::MODELS_DATE`. Leaves the file alone when
  # the models aren't a git checkout.
  private def write_models_version : Nil
    models = SPECS_PATH.parent.to_s
    output = IO::Memory.new
    status = Process.run("git", ["-C", models, "log", "-1", "--format=%H %cs"], output: output, error: Process::Redirect::Close)
    fields = output.to_s.split
    return unless status.success? && fields.size == 2
    commit, date = fields
    File.write(CODEGEN_OUTPUT_PATH / "models_version.cr", <<-CR + "\n")
      # DO NOT edit — regenerated by `crystal run src/codegen/generate.cr`.
      module AWS
        # The aws/api-models-aws commit the service code was generated
        # from, and that commit's date.
        MODELS_COMMIT = #{commit.inspect}
        MODELS_DATE   = #{date.inspect}
      end
      CR

  rescue File::NotFoundError | IO::Error
  end

  # Writes `spec/endpoint_tests/env_scrub_helper.cr`, required by every
  # generated endpoint spec: it unsets `AWS_ENDPOINT_URL*` /
  # `AWS_IGNORE_CONFIGURED_ENDPOINT_URLS` so a developer's overrides don't
  # change the resolved URLs. Written after `clean` wipes that directory.
  private def write_endpoint_tests_env_scrub_helper : Nil
    Dir.mkdir_p Path["spec", "endpoint_tests"]
    # The heredoc drops its final newline; the formatter wants one.
    File.write(Path["spec", "endpoint_tests", "env_scrub_helper.cr"], <<-CR + "\n"
      # DO NOT edit — regenerated by `crystal run src/codegen/generate.cr`.
      # Unsets `AWS_ENDPOINT_URL*` / `AWS_IGNORE_CONFIGURED_ENDPOINT_URLS` at
      # load so endpoint fixtures ignore a developer's overrides. Specs that
      # need `AWS_ENDPOINT_URL` (`spec/integration/`) must run separately.
      {
        "AWS_ENDPOINT_URL",
        "AWS_IGNORE_CONFIGURED_ENDPOINT_URLS",
      }.each { |key| ENV.delete(key) }

      # Per-service `AWS_ENDPOINT_URL_<SERVICE>` overrides.
      ENV.keys.each do |key|
        ENV.delete(key) if key.starts_with?("AWS_ENDPOINT_URL_")
      end
      CR
    )
  end

  # Requires the compile checks of the protocol-test services only, so
  # `crystal build --no-codegen` on it type-checks them without compiling
  # every service.
  private def write_protocol_tests_compile_check_aggregator(specs)
    proto_modules = specs.compact_map do |shapes|
      service_entry = Render.pick_primary_service(shapes)
      next if service_entry.nil?
      service = service_entry.last.as(ServiceAPI::Shape::Service)
      next unless Render.protocol_test_service?(service, shapes)
      service_file_name(service)
    end
    File.open(CODEGEN_OUTPUT_PATH/PROTOCOL_TESTS_COMPILE_AGGREGATOR, "w") do |file|
      proto_modules.sort.each do |name|
        file << "require \"./compile_check/#{name}\"\n"
      end
    end
  end

  # Runs `crystal tool format` over the generated files (service directory,
  # module file, endpoint spec, compile check), so writers need not mind
  # indentation. A formatter failure is a warning, so it fails strict runs.
  private def format_generated_output(generated_files : Array(String))
    targets = [] of String
    generated_files.each do |name|
      dir = CODEGEN_OUTPUT_PATH/name
      targets << dir.to_s if File.directory?(dir)
      entry_file = CODEGEN_OUTPUT_PATH/"#{name}.cr"
      targets << entry_file.to_s if File.file?(entry_file)
      endpoint_tests_file = Path["spec", "endpoint_tests", "#{name}_spec.cr"]
      targets << endpoint_tests_file.to_s if File.file?(endpoint_tests_file)
      compile_check_file = Path["src", "aws-sdk", "compile_check", "#{name}.cr"]
      targets << compile_check_file.to_s if File.file?(compile_check_file)
    end
    return if targets.empty?
    status = Process.run("crystal", ["tool", "format", *targets], output: STDOUT, error: STDERR)
    unless status.success?
      AWS::Codegen.warn "crystal tool format exited #{status.exit_code} — one or more generated files rejected by the formatter"
    end
  end
end

AWS::Codegen.main
