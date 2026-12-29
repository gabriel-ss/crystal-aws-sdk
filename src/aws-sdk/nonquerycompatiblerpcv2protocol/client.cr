require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::NonQueryCompatibleRpcV2Protocol
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("NonQueryCompatibleRpcV2Protocol", "non-query-compatible-rpcv2-protocol", config, signing_name: "nonquerycompatiblerpcv2protocol", sdk_id: "Non Query Compatible RpcV2 Protocol")
    end

    cbor_operation non_query_compatible_operation, "NonQueryCompatibleOperation", nil, nil, return_type: Nil

    OPERATIONS = {
      {name: :non_query_compatible_operation, input: ::Nil, output: Nil, kind: :unit_input},
    }
  end
end
