require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::RpcV2Protocol
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("RpcV2Protocol", "rpcv2-protocol", config, signing_name: "rpcv2protocol", sdk_id: "RpcV2 Protocol")
    end

    cbor_operation empty_input_output, "EmptyInputOutput", ::AWS::RpcV2Protocol::EmptyStructure, ::AWS::RpcV2Protocol::EmptyStructure

    cbor_operation float16, "Float16", nil, ::AWS::RpcV2Protocol::Float16Response

    cbor_operation fractional_seconds, "FractionalSeconds", nil, ::AWS::RpcV2Protocol::FractionalSecondsResponse

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A ComplexError error.
    #
    # Implementations must be able to successfully take a response and
    # properly deserialize successful and error responses.
    cbor_operation greeting_with_errors, "GreetingWithErrors", nil, ::AWS::RpcV2Protocol::GreetingWithErrorsResponse,
      errors: [ComplexError, InvalidGreeting]

    cbor_operation no_input_output, "NoInputOutput", nil, nil, return_type: Nil

    cbor_operation operation_with_defaults, "OperationWithDefaults", ::AWS::RpcV2Protocol::OperationWithDefaultsRequest, ::AWS::RpcV2Protocol::OperationWithDefaultsResponse,
      errors: [ValidationException]

    cbor_operation optional_input_output, "OptionalInputOutput", ::AWS::RpcV2Protocol::SimpleStructure, ::AWS::RpcV2Protocol::SimpleStructure

    cbor_operation recursive_shapes, "RecursiveShapes", ::AWS::RpcV2Protocol::RecursiveShapesInputOutput, ::AWS::RpcV2Protocol::RecursiveShapesInputOutput

    # The example tests basic map serialization.
    cbor_operation rpc_v2_cbor_dense_maps, "RpcV2CborDenseMaps", ::AWS::RpcV2Protocol::RpcV2CborDenseMapsInputOutput, ::AWS::RpcV2Protocol::RpcV2CborDenseMapsInputOutput,
      errors: [ValidationException]

    # This test case serializes JSON lists for the following cases for both
    # input and output:
    #
    # 1. Normal lists. 2. Normal sets. 3. Lists of lists. 4. Lists of
    # structures.
    cbor_operation rpc_v2_cbor_lists, "RpcV2CborLists", ::AWS::RpcV2Protocol::RpcV2CborListInputOutput, ::AWS::RpcV2Protocol::RpcV2CborListInputOutput,
      errors: [ValidationException]

    cbor_operation rpc_v2_cbor_sparse_maps, "RpcV2CborSparseMaps", ::AWS::RpcV2Protocol::RpcV2CborSparseMapsInputOutput, ::AWS::RpcV2Protocol::RpcV2CborSparseMapsInputOutput,
      errors: [ValidationException]

    cbor_operation simple_scalar_properties, "SimpleScalarProperties", ::AWS::RpcV2Protocol::SimpleScalarStructure, ::AWS::RpcV2Protocol::SimpleScalarStructure

    cbor_operation sparse_nulls_operation, "SparseNullsOperation", ::AWS::RpcV2Protocol::SparseNullsOperationInputOutput, ::AWS::RpcV2Protocol::SparseNullsOperationInputOutput

    OPERATIONS = {
      {name: :empty_input_output, input: EmptyStructure, output: EmptyStructure, kind: :request},
      {name: :float16, input: ::Nil, output: Float16Response, kind: :unit_input},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :no_input_output, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :operation_with_defaults, input: OperationWithDefaultsRequest, output: OperationWithDefaultsResponse, kind: :request},
      {name: :optional_input_output, input: SimpleStructure, output: SimpleStructure, kind: :request},
      {name: :recursive_shapes, input: RecursiveShapesInputOutput, output: RecursiveShapesInputOutput, kind: :request},
      {name: :rpc_v2_cbor_dense_maps, input: RpcV2CborDenseMapsInputOutput, output: RpcV2CborDenseMapsInputOutput, kind: :request},
      {name: :rpc_v2_cbor_lists, input: RpcV2CborListInputOutput, output: RpcV2CborListInputOutput, kind: :request},
      {name: :rpc_v2_cbor_sparse_maps, input: RpcV2CborSparseMapsInputOutput, output: RpcV2CborSparseMapsInputOutput, kind: :request},
      {name: :simple_scalar_properties, input: SimpleScalarStructure, output: SimpleScalarStructure, kind: :request},
      {name: :sparse_nulls_operation, input: SparseNullsOperationInputOutput, output: SparseNullsOperationInputOutput, kind: :request},
    }
  end
end
