require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::JSONRPC10
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("JsonRpc10", "json-rpc-10", "1.0", config, signing_name: "jsonrpc10", sdk_id: "JSON RPC 10")
    end

    # The example tests how servers must support requests containing a
    # `Content-Type` header with parameters.
    json_operation content_type_parameters, "ContentTypeParameters", ::AWS::JSONRPC10::ContentTypeParametersRequest, ::AWS::JSONRPC10::ContentTypeParametersResponse

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has an
    # empty input and empty output structure that reuses the same shape.
    # While this should be rare, code generators must support this.
    json_operation empty_input_and_empty_output, "EmptyInputAndEmptyOutput", ::AWS::JSONRPC10::EmptyInputAndEmptyOutputRequest, ::AWS::JSONRPC10::EmptyInputAndEmptyOutputResponse

    json_operation endpoint_operation, "EndpointOperation", nil, nil, return_type: Nil,
      host_prefix: "foo."

    json_operation endpoint_with_host_label_operation, "EndpointWithHostLabelOperation", ::AWS::JSONRPC10::EndpointWithHostLabelOperationRequest, nil, return_type: Nil,
      host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "EndpointWithHostLabelOperationInput", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join("")

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A ComplexError error.
    #
    # Implementations must be able to successfully take a response and
    # properly deserialize successful and error responses.
    json_operation greeting_with_errors, "GreetingWithErrors", ::AWS::JSONRPC10::GreetingWithErrorsRequest, ::AWS::JSONRPC10::GreetingWithErrorsResponse,
      errors: [ComplexError, FooError, InvalidGreeting]

    json_operation host_with_path_operation, "HostWithPathOperation", nil, nil, return_type: Nil

    # This operation uses unions for inputs and outputs.
    json_operation json_unions, "JsonUnions", ::AWS::JSONRPC10::JsonUnionsRequest, ::AWS::JSONRPC10::JsonUnionsResponse

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input or output. While this should be rare, code generators must
    # support this.
    json_operation no_input_and_no_output, "NoInputAndNoOutput", nil, nil, return_type: Nil

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input and the output is empty. While this should be rare, code
    # generators must support this.
    json_operation no_input_and_output, "NoInputAndOutput", nil, ::AWS::JSONRPC10::NoInputAndOutputResponse

    json_operation operation_with_defaults, "OperationWithDefaults", ::AWS::JSONRPC10::OperationWithDefaultsRequest, ::AWS::JSONRPC10::OperationWithDefaultsResponse

    json_operation operation_with_nested_structure, "OperationWithNestedStructure", ::AWS::JSONRPC10::OperationWithNestedStructureRequest, ::AWS::JSONRPC10::OperationWithNestedStructureResponse

    json_operation operation_with_required_members, "OperationWithRequiredMembers", nil, ::AWS::JSONRPC10::OperationWithRequiredMembersResponse

    json_operation operation_with_required_members_with_defaults, "OperationWithRequiredMembersWithDefaults", nil, ::AWS::JSONRPC10::OperationWithRequiredMembersWithDefaultsResponse

    json_operation put_with_content_encoding, "PutWithContentEncoding", ::AWS::JSONRPC10::PutWithContentEncodingRequest, nil, return_type: Nil,
      traits: {compress: true}

    json_operation query_incompatible_operation, "QueryIncompatibleOperation", nil, nil, return_type: Nil

    json_operation simple_scalar_properties, "SimpleScalarProperties", ::AWS::JSONRPC10::SimpleScalarPropertiesRequest, ::AWS::JSONRPC10::SimpleScalarPropertiesResponse

    OPERATIONS = {
      {name: :content_type_parameters, input: ContentTypeParametersRequest, output: ContentTypeParametersResponse, kind: :request},
      {name: :empty_input_and_empty_output, input: EmptyInputAndEmptyOutputRequest, output: EmptyInputAndEmptyOutputResponse, kind: :request},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_operation, input: EndpointWithHostLabelOperationRequest, output: Nil, kind: :request},
      {name: :greeting_with_errors, input: GreetingWithErrorsRequest, output: GreetingWithErrorsResponse, kind: :request},
      {name: :host_with_path_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :json_unions, input: JsonUnionsRequest, output: JsonUnionsResponse, kind: :request},
      {name: :no_input_and_no_output, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :no_input_and_output, input: ::Nil, output: NoInputAndOutputResponse, kind: :unit_input},
      {name: :operation_with_defaults, input: OperationWithDefaultsRequest, output: OperationWithDefaultsResponse, kind: :request},
      {name: :operation_with_nested_structure, input: OperationWithNestedStructureRequest, output: OperationWithNestedStructureResponse, kind: :request},
      {name: :operation_with_required_members, input: ::Nil, output: OperationWithRequiredMembersResponse, kind: :unit_input},
      {name: :operation_with_required_members_with_defaults, input: ::Nil, output: OperationWithRequiredMembersWithDefaultsResponse, kind: :unit_input},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :query_incompatible_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :simple_scalar_properties, input: SimpleScalarPropertiesRequest, output: SimpleScalarPropertiesResponse, kind: :request},
    }
  end
end
