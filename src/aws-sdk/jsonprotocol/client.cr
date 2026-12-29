require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::JsonProtocol
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("JsonProtocol", "jsonprotocol", "1.1", config, sdk_id: "Json Protocol")
    end

    # The example tests how servers must support requests containing a
    # `Content-Type` header with parameters.
    json_operation content_type_parameters, "ContentTypeParameters", ::AWS::JsonProtocol::ContentTypeParametersRequest, ::AWS::JsonProtocol::ContentTypeParametersResponse

    json_operation datetime_offsets, "DatetimeOffsets", nil, ::AWS::JsonProtocol::DatetimeOffsetsResponse

    json_operation empty_operation, "EmptyOperation", nil, nil, return_type: Nil

    json_operation endpoint_operation, "EndpointOperation", nil, nil, return_type: Nil,
      host_prefix: "foo."

    json_operation endpoint_with_host_label_operation, "EndpointWithHostLabelOperation", ::AWS::JsonProtocol::HostLabelRequest, nil, return_type: Nil,
      host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "HostLabelInput", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join("")

    json_operation fractional_seconds, "FractionalSeconds", nil, ::AWS::JsonProtocol::FractionalSecondsResponse

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A ComplexError error.
    #
    # Implementations must be able to successfully take a response and
    # properly deserialize successful and error responses.
    json_operation greeting_with_errors, "GreetingWithErrors", nil, ::AWS::JsonProtocol::GreetingWithErrorsResponse,
      errors: [ComplexError, FooError, InvalidGreeting]

    json_operation host_with_path_operation, "HostWithPathOperation", nil, nil, return_type: Nil

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    json_operation json_enums, "JsonEnums", ::AWS::JsonProtocol::JsonEnumsInputOutput, ::AWS::JsonProtocol::JsonEnumsInputOutput

    # This example serializes intEnums as top level properties, in lists,
    # sets, and maps.
    json_operation json_int_enums, "JsonIntEnums", ::AWS::JsonProtocol::JsonIntEnumsInputOutput, ::AWS::JsonProtocol::JsonIntEnumsInputOutput

    # This operation uses unions for inputs and outputs.
    json_operation json_unions, "JsonUnions", ::AWS::JsonProtocol::UnionInputOutput, ::AWS::JsonProtocol::UnionInputOutput

    json_operation kitchen_sink_operation, "KitchenSinkOperation", ::AWS::JsonProtocol::KitchenSink, ::AWS::JsonProtocol::KitchenSink,
      errors: [ErrorWithMembers, ErrorWithoutMembers]

    json_operation null_operation, "NullOperation", ::AWS::JsonProtocol::NullOperationInputOutput, ::AWS::JsonProtocol::NullOperationInputOutput

    json_operation operation_with_optional_input_output, "OperationWithOptionalInputOutput", ::AWS::JsonProtocol::OperationWithOptionalInputOutputRequest, ::AWS::JsonProtocol::OperationWithOptionalInputOutputResponse

    # This example serializes an inline document as part of the payload.
    json_operation put_and_get_inline_documents, "PutAndGetInlineDocuments", ::AWS::JsonProtocol::PutAndGetInlineDocumentsInputOutput, ::AWS::JsonProtocol::PutAndGetInlineDocumentsInputOutput

    json_operation put_with_content_encoding, "PutWithContentEncoding", ::AWS::JsonProtocol::PutWithContentEncodingRequest, nil, return_type: Nil,
      traits: {compress: true}

    json_operation simple_scalar_properties, "SimpleScalarProperties", ::AWS::JsonProtocol::SimpleScalarPropertiesInputOutput, ::AWS::JsonProtocol::SimpleScalarPropertiesInputOutput

    json_operation sparse_nulls_operation, "SparseNullsOperation", ::AWS::JsonProtocol::SparseNullsOperationInputOutput, ::AWS::JsonProtocol::SparseNullsOperationInputOutput

    OPERATIONS = {
      {name: :content_type_parameters, input: ContentTypeParametersRequest, output: ContentTypeParametersResponse, kind: :request},
      {name: :datetime_offsets, input: ::Nil, output: DatetimeOffsetsResponse, kind: :unit_input},
      {name: :empty_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_operation, input: HostLabelRequest, output: Nil, kind: :request},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :host_with_path_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :json_enums, input: JsonEnumsInputOutput, output: JsonEnumsInputOutput, kind: :request},
      {name: :json_int_enums, input: JsonIntEnumsInputOutput, output: JsonIntEnumsInputOutput, kind: :request},
      {name: :json_unions, input: UnionInputOutput, output: UnionInputOutput, kind: :request},
      {name: :kitchen_sink_operation, input: KitchenSink, output: KitchenSink, kind: :request},
      {name: :null_operation, input: NullOperationInputOutput, output: NullOperationInputOutput, kind: :request},
      {name: :operation_with_optional_input_output, input: OperationWithOptionalInputOutputRequest, output: OperationWithOptionalInputOutputResponse, kind: :request},
      {name: :put_and_get_inline_documents, input: PutAndGetInlineDocumentsInputOutput, output: PutAndGetInlineDocumentsInputOutput, kind: :request},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :simple_scalar_properties, input: SimpleScalarPropertiesInputOutput, output: SimpleScalarPropertiesInputOutput, kind: :request},
      {name: :sparse_nulls_operation, input: SparseNullsOperationInputOutput, output: SparseNullsOperationInputOutput, kind: :request},
    }
  end
end
