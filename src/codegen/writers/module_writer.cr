# Emits a service's entry-point file, `src/aws-sdk/<module_file>.cr`, which
# sits beside the service directory so users write `require "aws-sdk/s3"`.
# The output is run through `crystal tool format` afterwards.
class AWS::Codegen::Render::Module
  def to_s(io : IO) : Nil
    io << <<-CR
      require "./core/*"
      # `core/*` doesn't recurse; `mock_for` below needs this.
      require "./core/testing/mock"
      # Order matters: `client` pulls in the macros the shapes use;
      # `endpoint_resolver` reopens `Client`; paginators include
      # `Iterator(<Response>)`, so the shapes must already be defined.
      require "./#{@module_file}/service_error"
      require "./#{@module_file}/client"
      {% if file_exists?(__DIR__ + "/#{@module_file}/endpoint_resolver.cr") %}
        require "./#{@module_file}/endpoint_resolver"
      {% end %}
      require "./#{@module_file}/shapes"
      require "./#{@module_file}/paginators"

      module AWS::#{@module_name}
        Log = AWS::Log.for(self)

        VERSION = #{@module_version.to_s.inspect}
      end

      # A no-op unless `aws-sdk/testing` is required, which adds stubbing
      # to the client. Placed after the shapes so their types resolve.
      AWS::Core::Testing.mock_for ::AWS::#{@module_name}::Client

      # Hand-written customizations for this service, if any.
      {% if file_exists?(__DIR__ + "/customizations/#{@module_file}/#{@module_file}.cr") %}
        require "./customizations/#{@module_file}/#{@module_file}"
      {% end %}

      CR
  end
end
