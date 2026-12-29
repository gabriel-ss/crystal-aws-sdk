require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::QueryCompatibleRpcV2Protocol
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("QueryCompatibleRpcV2Protocol", "query-compatible-rpcv2-protocol", config, signing_name: "querycompatiblerpcv2protocol", query_compatible: true, sdk_id: "Query Compatible RpcV2 Protocol")
    end

    cbor_operation query_compatible_operation, "QueryCompatibleOperation", nil, nil, return_type: Nil,
      errors: [{CustomCodeError, "Customized", "CustomCodeError"}, NoCustomCodeError]

    OPERATIONS = {
      {name: :query_compatible_operation, input: ::Nil, output: Nil, kind: :unit_input},
    }
  end
end
