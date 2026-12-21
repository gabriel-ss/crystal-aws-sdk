module AWS::Codegen::Render
  # The service-level values shared by all protocol writers.
  abstract class ClientWriter
    getter renderer : Renderer
    getter module_name : String
    getter endpoint_prefix : String?
    getter signing_name : String
    getter bearer_auth_env_key : String?
    getter? bearer_only : Bool
    getter sdk_id : String
    getter operations : Hash(String, Operation)

    def initialize(@renderer : Renderer)
      service = @renderer.service
      metadata = service.traits.service
      @module_name = @renderer.module_name
      @sdk_id = metadata.sdk_id
      @endpoint_prefix = metadata.endpoint_prefix
      # Some protocol fixtures omit endpointPrefix. Only the XML REST and
      # JSON/CBOR clients derive one in that case.
      case @renderer.protocol
      when .rest_xml?, .aws_json1_0?, .aws_json1_1?, .rpc_v2_cbor?
        @endpoint_prefix ||= metadata.arn_namespace || @sdk_id.downcase.gsub(' ', '-')
      end
      @signing_name = Render.signing_name_for(service.traits.sigv4.try(&.name), @endpoint_prefix.to_s)
      @bearer_auth_env_key, @bearer_only = Render.bearer_flags_for(service, @signing_name)
      @operations = @renderer.operations
    end

    private def signing_kwarg : String
      signing_name == endpoint_prefix ? "" : ", signing_name: #{signing_name.inspect}"
    end

    private def sdk_kwargs : String
      args = ", sdk_id: #{@sdk_id.inspect}"
      args += ", bearer_auth_env_key: #{bearer_auth_env_key.inspect}" if bearer_auth_env_key
      args += ", bearer_only: true" if bearer_only?
      args
    end
  end

  class QueryClient < ClientWriter
    getter service_version : String?
    getter? ec2_query : Bool

    def initialize(renderer : Renderer, *, @ec2_query : Bool = false)
      super(renderer)
      @service_version = renderer.service.version
    end
  end

  abstract class RestClient < ClientWriter
  end

  class RestJSONClient < RestClient
  end

  class RestXMLClient < RestClient
  end

  class JSONClient < ClientWriter
    getter json_version : String
    getter target_prefix : String
    getter? aws_query_compatible : Bool
    getter? cbor : Bool
    getter endpoint_discovery_op : String?

    def initialize(renderer : Renderer)
      super(renderer)
      traits = renderer.service.traits
      @json_version = renderer.protocol.aws_json1_0? ? "1.0" : "1.1"
      @target_prefix = renderer.selected_service_id.split('#').last
      @aws_query_compatible = traits.aws_query_compatible?
      @cbor = renderer.protocol.rpc_v2_cbor?
      @endpoint_discovery_op = traits.client_endpoint_discovery.try(&.operation.split('#').last)
    end

    def endpoint_discovery? : Bool
      !@endpoint_discovery_op.nil?
    end
  end
end
