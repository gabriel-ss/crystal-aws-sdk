require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SageMakerRuntimeHTTP2
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("runtime.sagemaker", config, signing_name: "sagemaker", sdk_id: "SageMaker Runtime HTTP2")
    end

    OPERATIONS = [] of ::NamedTuple(name: ::Symbol, input: ::Nil.class, output: ::Nil.class, kind: ::Symbol)
  end
end
