require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::RestJsonProtocol
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "restjson", sdk_id: "Rest Json Protocol")
    end

    # This example uses all query string types.
    rest_operation all_query_string_types, "AllQueryStringTypes", ::AWS::RestJsonProtocol::AllQueryStringTypesRequest, nil, "GET", "/AllQueryStringTypesInput", return_type: Nil

    # This example uses fixed query string params and variable query string
    # params. The fixed query string parameters and variable parameters must
    # both be serialized (implementations may need to merge them together).
    rest_operation constant_and_variable_query_string, "ConstantAndVariableQueryString", ::AWS::RestJsonProtocol::ConstantAndVariableQueryStringRequest, nil, "GET", "/ConstantAndVariableQueryString?foo=bar", return_type: Nil

    # This example uses a constant query string parameters and a label. This
    # simply tests that labels and query string parameters are compatible.
    # The fixed query string parameter named "hello" should in no way
    # conflict with the label, `{hello}`.
    rest_operation constant_query_string, "ConstantQueryString", ::AWS::RestJsonProtocol::ConstantQueryStringRequest, nil, "GET", "/ConstantQueryString/{hello}?foo=bar&hello", return_type: Nil, path_shape: "ConstantQueryStringInput"

    # The example tests how servers must support requests containing a
    # `Content-Type` header with parameters.
    rest_operation content_type_parameters, "ContentTypeParameters", ::AWS::RestJsonProtocol::ContentTypeParametersRequest, ::AWS::RestJsonProtocol::ContentTypeParametersResponse, "POST", "/ContentTypeParameters",
      body: input.to_json, content_type: "application/json"

    rest_operation datetime_offsets, "DatetimeOffsets", nil, ::AWS::RestJsonProtocol::DatetimeOffsetsResponse, "POST", "/DatetimeOffsets"

    # This example serializes a document as part of the payload.
    rest_operation document_type, "DocumentType", ::AWS::RestJsonProtocol::DocumentTypeInputOutput, ::AWS::RestJsonProtocol::DocumentTypeInputOutput, "PUT", "/DocumentType",
      body: input.to_json, content_type: "application/json"

    # This example serializes documents as the value of maps.
    rest_operation document_type_as_map_value, "DocumentTypeAsMapValue", ::AWS::RestJsonProtocol::DocumentTypeAsMapValueInputOutput, ::AWS::RestJsonProtocol::DocumentTypeAsMapValueInputOutput, "PUT", "/DocumentTypeAsMapValue",
      body: input.to_json, content_type: "application/json"

    # This example serializes a document as the entire HTTP payload.
    rest_operation document_type_as_payload, "DocumentTypeAsPayload", ::AWS::RestJsonProtocol::DocumentTypeAsPayloadInputOutput, ::AWS::RestJsonProtocol::DocumentTypeAsPayloadInputOutput, "PUT", "/DocumentTypeAsPayload", decode: :response,
      body: (input.document_value.try(&.to_json) || "{}"), content_type: "application/json"

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has an
    # empty input and empty output structure that reuses the same shape.
    # While this should be rare, code generators must support this.
    rest_operation empty_input_and_empty_output, "EmptyInputAndEmptyOutput", ::AWS::RestJsonProtocol::EmptyInputAndEmptyOutputRequest, ::AWS::RestJsonProtocol::EmptyInputAndEmptyOutputResponse, "POST", "/EmptyInputAndEmptyOutput"

    rest_operation endpoint_operation, "EndpointOperation", nil, nil, "POST", "/EndpointOperation", return_type: Nil,
      host_prefix: "foo."

    rest_operation endpoint_with_host_label_operation, "EndpointWithHostLabelOperation", ::AWS::RestJsonProtocol::HostLabelRequest, nil, "POST", "/EndpointWithHostLabelOperation", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "HostLabelInput", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join("")

    rest_operation fractional_seconds, "FractionalSeconds", nil, ::AWS::RestJsonProtocol::FractionalSecondsResponse, "POST", "/FractionalSeconds"

    # This operation has four possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A BadRequest error. 4. A FooError.
    #
    # Implementations must be able to successfully take a response and
    # properly (de)serialize successful and error responses based on the the
    # presence of the
    rest_operation greeting_with_errors, "GreetingWithErrors", nil, ::AWS::RestJsonProtocol::GreetingWithErrorsResponse, "PUT", "/GreetingWithErrors", decode: :response,
      errors: [ComplexError, FooError, InvalidGreeting]

    rest_operation host_with_path_operation, "HostWithPathOperation", nil, nil, "GET", "/HostWithPathOperation", return_type: Nil

    # This example tests httpChecksumRequired trait
    rest_operation http_checksum_required, "HttpChecksumRequired", ::AWS::RestJsonProtocol::HttpChecksumRequiredInputOutput, ::AWS::RestJsonProtocol::HttpChecksumRequiredInputOutput, "POST", "/HttpChecksumRequired",
      body: input.to_json, content_type: "application/json",
      traits: {compute_content_md5: true}

    # Clients that perform this test extract all headers from the response.
    rest_operation http_empty_prefix_headers, "HttpEmptyPrefixHeaders", ::AWS::RestJsonProtocol::HttpEmptyPrefixHeadersRequest, ::AWS::RestJsonProtocol::HttpEmptyPrefixHeadersResponse, "GET", "/HttpEmptyPrefixHeaders", decode: :response

    rest_operation http_enum_payload, "HttpEnumPayload", ::AWS::RestJsonProtocol::EnumPayloadInput, ::AWS::RestJsonProtocol::EnumPayloadInput, "POST", "/EnumPayload", decode: :response,
      body: input.payload.try(&.to_s), content_type: "text/plain"

    # This example serializes a blob shape in the payload.
    #
    # In this example, no JSON document is synthesized because the payload
    # is not a structure or a union type.
    rest_operation http_payload_traits, "HttpPayloadTraits", ::AWS::RestJsonProtocol::HttpPayloadTraitsInputOutput, ::AWS::RestJsonProtocol::HttpPayloadTraitsInputOutput, "POST", "/HttpPayloadTraits", decode: :response,
      body: input.blob, content_type: "application/octet-stream"

    # This example uses a `@mediaType` trait on the payload to force a
    # custom content-type to be serialized.
    rest_operation http_payload_traits_with_media_type, "HttpPayloadTraitsWithMediaType", ::AWS::RestJsonProtocol::HttpPayloadTraitsWithMediaTypeInputOutput, ::AWS::RestJsonProtocol::HttpPayloadTraitsWithMediaTypeInputOutput, "POST", "/HttpPayloadTraitsWithMediaType", decode: :response,
      body: input.blob, content_type: "text/plain"

    # This example serializes a structure in the payload.
    #
    # Note that serializing a structure changes the wrapper element name to
    # match the targeted structure.
    rest_operation http_payload_with_structure, "HttpPayloadWithStructure", ::AWS::RestJsonProtocol::HttpPayloadWithStructureInputOutput, ::AWS::RestJsonProtocol::HttpPayloadWithStructureInputOutput, "PUT", "/HttpPayloadWithStructure", decode: :response,
      body: (input.nested.try(&.to_json) || "{}"), content_type: "application/json"

    # This example serializes a union in the payload.
    rest_operation http_payload_with_union, "HttpPayloadWithUnion", ::AWS::RestJsonProtocol::HttpPayloadWithUnionInputOutput, ::AWS::RestJsonProtocol::HttpPayloadWithUnionInputOutput, "PUT", "/HttpPayloadWithUnion", decode: :response,
      body: input.nested.try { |__u| UnionPayload.to_json(__u) }, content_type: "application/json"

    # This examples adds headers to the input of a request and response by
    # prefix.
    rest_operation http_prefix_headers, "HttpPrefixHeaders", ::AWS::RestJsonProtocol::HttpPrefixHeadersRequest, ::AWS::RestJsonProtocol::HttpPrefixHeadersResponse, "GET", "/HttpPrefixHeaders", decode: :response

    # Clients that perform this test extract all headers from the response.
    rest_operation http_prefix_headers_in_response, "HttpPrefixHeadersInResponse", ::AWS::RestJsonProtocol::HttpPrefixHeadersInResponseRequest, ::AWS::RestJsonProtocol::HttpPrefixHeadersInResponseResponse, "GET", "/HttpPrefixHeadersResponse", decode: :response

    # This example tests httpQueryParams when no other query parameters
    # exist.
    rest_operation http_query_params_only_operation, "HttpQueryParamsOnlyOperation", ::AWS::RestJsonProtocol::HttpQueryParamsOnlyRequest, nil, "GET", "/http-query-params-only", return_type: Nil

    rest_operation http_request_with_float_labels, "HttpRequestWithFloatLabels", ::AWS::RestJsonProtocol::HttpRequestWithFloatLabelsRequest, nil, "GET", "/FloatHttpLabels/{float}/{double}", return_type: Nil, path_shape: "HttpRequestWithFloatLabelsInput"

    rest_operation http_request_with_greedy_label_in_path, "HttpRequestWithGreedyLabelInPath", ::AWS::RestJsonProtocol::HttpRequestWithGreedyLabelInPathRequest, nil, "GET", "/HttpRequestWithGreedyLabelInPath/foo/{foo}/baz/{baz+}", return_type: Nil, path_shape: "HttpRequestWithGreedyLabelInPathInput"

    # The example tests how requests are serialized when there's no input
    # payload but there are HTTP labels.
    rest_operation http_request_with_labels, "HttpRequestWithLabels", ::AWS::RestJsonProtocol::HttpRequestWithLabelsRequest, nil, "GET", "/HttpRequestWithLabels/{string}/{short}/{integer}/{long}/{float}/{double}/{boolean}/{timestamp}", return_type: Nil, path_shape: "HttpRequestWithLabelsInput"

    # The example tests how requests serialize different timestamp formats
    # in the URI path.
    rest_operation http_request_with_labels_and_timestamp_format, "HttpRequestWithLabelsAndTimestampFormat", ::AWS::RestJsonProtocol::HttpRequestWithLabelsAndTimestampFormatRequest, nil, "GET", "/HttpRequestWithLabelsAndTimestampFormat/{memberEpochSeconds}/{memberHttpDate}/{memberDateTime}/{defaultFormat}/{targetEpochSeconds}/{targetHttpDate}/{targetDateTime}", return_type: Nil, path_shape: "HttpRequestWithLabelsAndTimestampFormatInput"

    rest_operation http_request_with_regex_literal, "HttpRequestWithRegexLiteral", ::AWS::RestJsonProtocol::HttpRequestWithRegexLiteralRequest, nil, "GET", "/ReDosLiteral/{str}/(a+)+", return_type: Nil, path_shape: "HttpRequestWithRegexLiteralInput"

    rest_operation http_response_code, "HttpResponseCode", nil, ::AWS::RestJsonProtocol::HttpResponseCodeResponse, "PUT", "/HttpResponseCode", decode: :response

    rest_operation http_string_payload, "HttpStringPayload", ::AWS::RestJsonProtocol::StringPayloadInput, ::AWS::RestJsonProtocol::StringPayloadInput, "POST", "/StringPayload", decode: :response,
      body: input.payload, content_type: "text/plain"

    # This example ensures that query string bound request parameters are
    # serialized in the body of responses if the structure is used in both
    # the request and response.
    rest_operation ignore_query_params_in_response, "IgnoreQueryParamsInResponse", nil, ::AWS::RestJsonProtocol::IgnoreQueryParamsInResponseResponse, "GET", "/IgnoreQueryParamsInResponse"

    # The example tests how requests and responses are serialized when there
    # is no input or output payload but there are HTTP header bindings.
    rest_operation input_and_output_with_headers, "InputAndOutputWithHeaders", ::AWS::RestJsonProtocol::InputAndOutputWithHeadersIO, ::AWS::RestJsonProtocol::InputAndOutputWithHeadersIO, "POST", "/InputAndOutputWithHeaders", decode: :response

    # Blobs are base64 encoded
    rest_operation json_blobs, "JsonBlobs", ::AWS::RestJsonProtocol::JsonBlobsInputOutput, ::AWS::RestJsonProtocol::JsonBlobsInputOutput, "POST", "/JsonBlobs",
      body: input.to_json, content_type: "application/json"

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    rest_operation json_enums, "JsonEnums", ::AWS::RestJsonProtocol::JsonEnumsInputOutput, ::AWS::RestJsonProtocol::JsonEnumsInputOutput, "PUT", "/JsonEnums",
      body: input.to_json, content_type: "application/json"

    # This example serializes intEnums as top level properties, in lists,
    # sets, and maps.
    rest_operation json_int_enums, "JsonIntEnums", ::AWS::RestJsonProtocol::JsonIntEnumsInputOutput, ::AWS::RestJsonProtocol::JsonIntEnumsInputOutput, "PUT", "/JsonIntEnums",
      body: input.to_json, content_type: "application/json"

    # This test case serializes JSON lists for the following cases for both
    # input and output:
    #
    # 1. Normal JSON lists. 2. Normal JSON sets. 3. JSON lists of lists. 4.
    # Lists of structures.
    rest_operation json_lists, "JsonLists", ::AWS::RestJsonProtocol::JsonListsInputOutput, ::AWS::RestJsonProtocol::JsonListsInputOutput, "PUT", "/JsonLists",
      body: input.to_json, content_type: "application/json"

    # The example tests basic map serialization.
    rest_operation json_maps, "JsonMaps", ::AWS::RestJsonProtocol::JsonMapsInputOutput, ::AWS::RestJsonProtocol::JsonMapsInputOutput, "POST", "/JsonMaps",
      body: input.to_json, content_type: "application/json"

    # This tests how timestamps are serialized, including using the default
    # format of date-time and various @timestampFormat trait values.
    rest_operation json_timestamps, "JsonTimestamps", ::AWS::RestJsonProtocol::JsonTimestampsInputOutput, ::AWS::RestJsonProtocol::JsonTimestampsInputOutput, "POST", "/JsonTimestamps",
      body: input.to_json, content_type: "application/json"

    # This operation uses unions for inputs and outputs.
    rest_operation json_unions, "JsonUnions", ::AWS::RestJsonProtocol::UnionInputOutput, ::AWS::RestJsonProtocol::UnionInputOutput, "PUT", "/JsonUnions",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_accept_with_body, "MalformedAcceptWithBody", nil, ::AWS::RestJsonProtocol::GreetingStruct, "POST", "/MalformedAcceptWithBody"

    rest_operation malformed_accept_with_generic_string, "MalformedAcceptWithGenericString", nil, ::AWS::RestJsonProtocol::MalformedAcceptWithGenericStringResponse, "POST", "/MalformedAcceptWithGenericString", decode: :response

    rest_operation malformed_accept_with_payload, "MalformedAcceptWithPayload", nil, ::AWS::RestJsonProtocol::MalformedAcceptWithPayloadResponse, "POST", "/MalformedAcceptWithPayload", decode: :response

    rest_operation malformed_blob, "MalformedBlob", ::AWS::RestJsonProtocol::MalformedBlobRequest, nil, "POST", "/MalformedBlob", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_boolean, "MalformedBoolean", ::AWS::RestJsonProtocol::MalformedBooleanRequest, nil, "POST", "/MalformedBoolean/{booleanInPath}", return_type: Nil, path_shape: "MalformedBooleanInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_byte, "MalformedByte", ::AWS::RestJsonProtocol::MalformedByteRequest, nil, "POST", "/MalformedByte/{byteInPath}", return_type: Nil, path_shape: "MalformedByteInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_content_type_with_body, "MalformedContentTypeWithBody", ::AWS::RestJsonProtocol::GreetingStruct, nil, "POST", "/MalformedContentTypeWithBody", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_content_type_with_generic_string, "MalformedContentTypeWithGenericString", ::AWS::RestJsonProtocol::MalformedContentTypeWithGenericStringRequest, nil, "POST", "/MalformedContentTypeWithGenericString", return_type: Nil,
      body: input.payload, content_type: "text/plain"

    rest_operation malformed_content_type_without_body, "MalformedContentTypeWithoutBody", nil, nil, "POST", "/MalformedContentTypeWithoutBody", return_type: Nil

    rest_operation malformed_content_type_without_body_empty_input, "MalformedContentTypeWithoutBodyEmptyInput", ::AWS::RestJsonProtocol::MalformedContentTypeWithoutBodyEmptyInputRequest, nil, "POST", "/MalformedContentTypeWithoutBodyEmptyInput", return_type: Nil

    rest_operation malformed_content_type_with_payload, "MalformedContentTypeWithPayload", ::AWS::RestJsonProtocol::MalformedContentTypeWithPayloadRequest, nil, "POST", "/MalformedContentTypeWithPayload", return_type: Nil,
      body: input.payload, content_type: "image/jpeg"

    rest_operation malformed_double, "MalformedDouble", ::AWS::RestJsonProtocol::MalformedDoubleRequest, nil, "POST", "/MalformedDouble/{doubleInPath}", return_type: Nil, path_shape: "MalformedDoubleInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_float, "MalformedFloat", ::AWS::RestJsonProtocol::MalformedFloatRequest, nil, "POST", "/MalformedFloat/{floatInPath}", return_type: Nil, path_shape: "MalformedFloatInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_integer, "MalformedInteger", ::AWS::RestJsonProtocol::MalformedIntegerRequest, nil, "POST", "/MalformedInteger/{integerInPath}", return_type: Nil, path_shape: "MalformedIntegerInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_list, "MalformedList", ::AWS::RestJsonProtocol::MalformedListRequest, nil, "POST", "/MalformedList", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_long, "MalformedLong", ::AWS::RestJsonProtocol::MalformedLongRequest, nil, "POST", "/MalformedLong/{longInPath}", return_type: Nil, path_shape: "MalformedLongInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_map, "MalformedMap", ::AWS::RestJsonProtocol::MalformedMapRequest, nil, "POST", "/MalformedMap", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_request_body, "MalformedRequestBody", ::AWS::RestJsonProtocol::MalformedRequestBodyRequest, nil, "POST", "/MalformedRequestBody", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_short, "MalformedShort", ::AWS::RestJsonProtocol::MalformedShortRequest, nil, "POST", "/MalformedShort/{shortInPath}", return_type: Nil, path_shape: "MalformedShortInput",
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_string, "MalformedString", ::AWS::RestJsonProtocol::MalformedStringRequest, nil, "POST", "/MalformedString", return_type: Nil

    rest_operation malformed_timestamp_body_date_time, "MalformedTimestampBodyDateTime", ::AWS::RestJsonProtocol::MalformedTimestampBodyDateTimeRequest, nil, "POST", "/MalformedTimestampBodyDateTime", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_timestamp_body_default, "MalformedTimestampBodyDefault", ::AWS::RestJsonProtocol::MalformedTimestampBodyDefaultRequest, nil, "POST", "/MalformedTimestampBodyDefault", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_timestamp_body_http_date, "MalformedTimestampBodyHttpDate", ::AWS::RestJsonProtocol::MalformedTimestampBodyHttpDateRequest, nil, "POST", "/MalformedTimestampBodyHttpDate", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    rest_operation malformed_timestamp_header_date_time, "MalformedTimestampHeaderDateTime", ::AWS::RestJsonProtocol::MalformedTimestampHeaderDateTimeRequest, nil, "POST", "/MalformedTimestampHeaderDateTime", return_type: Nil

    rest_operation malformed_timestamp_header_default, "MalformedTimestampHeaderDefault", ::AWS::RestJsonProtocol::MalformedTimestampHeaderDefaultRequest, nil, "POST", "/MalformedTimestampHeaderDefault", return_type: Nil

    rest_operation malformed_timestamp_header_epoch, "MalformedTimestampHeaderEpoch", ::AWS::RestJsonProtocol::MalformedTimestampHeaderEpochRequest, nil, "POST", "/MalformedTimestampHeaderEpoch", return_type: Nil

    rest_operation malformed_timestamp_path_default, "MalformedTimestampPathDefault", ::AWS::RestJsonProtocol::MalformedTimestampPathDefaultRequest, nil, "POST", "/MalformedTimestampPathDefault/{timestamp}", return_type: Nil, path_shape: "MalformedTimestampPathDefaultInput"

    rest_operation malformed_timestamp_path_epoch, "MalformedTimestampPathEpoch", ::AWS::RestJsonProtocol::MalformedTimestampPathEpochRequest, nil, "POST", "/MalformedTimestampPathEpoch/{timestamp}", return_type: Nil, path_shape: "MalformedTimestampPathEpochInput"

    rest_operation malformed_timestamp_path_http_date, "MalformedTimestampPathHttpDate", ::AWS::RestJsonProtocol::MalformedTimestampPathHttpDateRequest, nil, "POST", "/MalformedTimestampPathHttpDate/{timestamp}", return_type: Nil, path_shape: "MalformedTimestampPathHttpDateInput"

    rest_operation malformed_timestamp_query_default, "MalformedTimestampQueryDefault", ::AWS::RestJsonProtocol::MalformedTimestampQueryDefaultRequest, nil, "POST", "/MalformedTimestampQueryDefault", return_type: Nil

    rest_operation malformed_timestamp_query_epoch, "MalformedTimestampQueryEpoch", ::AWS::RestJsonProtocol::MalformedTimestampQueryEpochRequest, nil, "POST", "/MalformedTimestampQueryEpoch", return_type: Nil

    rest_operation malformed_timestamp_query_http_date, "MalformedTimestampQueryHttpDate", ::AWS::RestJsonProtocol::MalformedTimestampQueryHttpDateRequest, nil, "POST", "/MalformedTimestampQueryHttpDate", return_type: Nil

    rest_operation malformed_union, "MalformedUnion", ::AWS::RestJsonProtocol::MalformedUnionRequest, nil, "POST", "/MalformedUnion", return_type: Nil,
      body: input.to_json, content_type: "application/json"

    # This example ensures that mediaType strings are base64 encoded in
    # headers.
    rest_operation media_type_header, "MediaTypeHeader", ::AWS::RestJsonProtocol::MediaTypeHeaderRequest, ::AWS::RestJsonProtocol::MediaTypeHeaderResponse, "GET", "/MediaTypeHeader", decode: :response

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input or output. While this should be rare, code generators must
    # support this.
    rest_operation no_input_and_no_output, "NoInputAndNoOutput", nil, nil, "POST", "/NoInputAndNoOutput", return_type: Nil

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input and the output is empty. While this should be rare, code
    # generators must support this.
    rest_operation no_input_and_output, "NoInputAndOutput", nil, ::AWS::RestJsonProtocol::NoInputAndOutputResponse, "POST", "/NoInputAndOutputOutput"

    # Null headers are not sent over the wire, empty headers are serialized
    # to ""
    rest_operation null_and_empty_headers_client, "NullAndEmptyHeadersClient", ::AWS::RestJsonProtocol::NullAndEmptyHeadersIO, ::AWS::RestJsonProtocol::NullAndEmptyHeadersIO, "GET", "/NullAndEmptyHeadersClient", decode: :response

    # Null headers are not sent over the wire, empty headers are serialized
    # to ""
    rest_operation null_and_empty_headers_server, "NullAndEmptyHeadersServer", ::AWS::RestJsonProtocol::NullAndEmptyHeadersIO, ::AWS::RestJsonProtocol::NullAndEmptyHeadersIO, "GET", "/NullAndEmptyHeadersServer", decode: :response

    # Omits null, but serializes empty string value.
    rest_operation omits_null_serializes_empty_string, "OmitsNullSerializesEmptyString", ::AWS::RestJsonProtocol::OmitsNullSerializesEmptyStringRequest, nil, "GET", "/OmitsNullSerializesEmptyString", return_type: Nil

    # Omits serializing empty lists. Because empty strings are serilized as
    # `Foo=`, empty lists cannot also be serialized as `Foo=` and instead
    # must be omitted.
    rest_operation omits_serializing_empty_lists, "OmitsSerializingEmptyLists", ::AWS::RestJsonProtocol::OmitsSerializingEmptyListsRequest, nil, "POST", "/OmitsSerializingEmptyLists", return_type: Nil

    rest_operation operation_with_defaults, "OperationWithDefaults", ::AWS::RestJsonProtocol::OperationWithDefaultsRequest, ::AWS::RestJsonProtocol::OperationWithDefaultsResponse, "POST", "/OperationWithDefaults",
      body: input.to_json, content_type: "application/json"

    rest_operation operation_with_nested_structure, "OperationWithNestedStructure", ::AWS::RestJsonProtocol::OperationWithNestedStructureRequest, ::AWS::RestJsonProtocol::OperationWithNestedStructureResponse, "POST", "/OperationWithNestedStructure",
      body: input.to_json, content_type: "application/json"

    # This operation defines a union with a Unit member.
    rest_operation post_player_action, "PostPlayerAction", ::AWS::RestJsonProtocol::PostPlayerActionRequest, ::AWS::RestJsonProtocol::PostPlayerActionResponse, "POST", "/PostPlayerAction",
      body: input.to_json, content_type: "application/json"

    # This operation defines a union that uses jsonName on some members.
    rest_operation post_union_with_json_name, "PostUnionWithJsonName", ::AWS::RestJsonProtocol::PostUnionWithJsonNameRequest, ::AWS::RestJsonProtocol::PostUnionWithJsonNameResponse, "POST", "/PostUnionWithJsonName",
      body: input.to_json, content_type: "application/json"

    rest_operation put_with_content_encoding, "PutWithContentEncoding", ::AWS::RestJsonProtocol::PutWithContentEncodingRequest, nil, "POST", "/requestcompression/putcontentwithencoding", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      traits: {compress: true}

    # Automatically adds idempotency tokens.
    rest_operation query_idempotency_token_auto_fill, "QueryIdempotencyTokenAutoFill", ::AWS::RestJsonProtocol::QueryIdempotencyTokenAutoFillRequest, nil, "POST", "/QueryIdempotencyTokenAutoFill", return_type: Nil,
      idempotency_token: true

    rest_operation query_params_as_string_list_map, "QueryParamsAsStringListMap", ::AWS::RestJsonProtocol::QueryParamsAsStringListMapRequest, nil, "POST", "/StringListMap", return_type: Nil

    rest_operation query_precedence, "QueryPrecedence", ::AWS::RestJsonProtocol::QueryPrecedenceRequest, nil, "POST", "/Precedence", return_type: Nil

    # Recursive shapes
    rest_operation recursive_shapes, "RecursiveShapes", ::AWS::RestJsonProtocol::RecursiveShapesInputOutput, ::AWS::RestJsonProtocol::RecursiveShapesInputOutput, "PUT", "/RecursiveShapes",
      body: input.to_json, content_type: "application/json"

    rest_operation response_code_http_fallback, "ResponseCodeHttpFallback", ::AWS::RestJsonProtocol::ResponseCodeHttpFallbackInputOutput, ::AWS::RestJsonProtocol::ResponseCodeHttpFallbackInputOutput, "GET", "/responseCodeHttpFallback"

    rest_operation response_code_required, "ResponseCodeRequired", nil, ::AWS::RestJsonProtocol::ResponseCodeRequiredResponse, "GET", "/responseCodeRequired", decode: :response

    rest_operation simple_scalar_properties, "SimpleScalarProperties", ::AWS::RestJsonProtocol::SimpleScalarPropertiesInputOutput, ::AWS::RestJsonProtocol::SimpleScalarPropertiesInputOutput, "PUT", "/SimpleScalarProperties", decode: :response,
      body: input.to_json, content_type: "application/json"

    rest_operation sparse_json_lists, "SparseJsonLists", ::AWS::RestJsonProtocol::SparseJsonListsInputOutput, ::AWS::RestJsonProtocol::SparseJsonListsInputOutput, "PUT", "/SparseJsonLists",
      body: input.to_json, content_type: "application/json"

    # This example tests sparse map serialization.
    rest_operation sparse_json_maps, "SparseJsonMaps", ::AWS::RestJsonProtocol::SparseJsonMapsInputOutput, ::AWS::RestJsonProtocol::SparseJsonMapsInputOutput, "POST", "/SparseJsonMaps",
      body: input.to_json, content_type: "application/json"

    # This examples serializes a streaming blob shape in the request body.
    #
    # In this example, no JSON document is synthesized because the payload
    # is not a structure or a union type.
    def streaming_traits(input : StreamingTraitsInputOutput, &__user_block : StreamingTraitsInputOutput ->) : Nil
      input.validate! if @config.validate_input?
      path = "/StreamingTraits"
      headers = input.make_headers
      body = input.blob
      stream_exec("POST", path, "StreamingTraits", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(request_streaming: true, response_streaming: true), endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(StreamingTraitsInputOutput.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          raise ServiceError.from_response(__response, __err_body)
        end
      end
    end

    define_kwargs_overload_with_block(:streaming_traits, ::AWS::RestJsonProtocol::StreamingTraitsInputOutput, ::AWS::RestJsonProtocol::StreamingTraitsInputOutput)

    def streaming_traits(input : StreamingTraitsInputOutput) : StreamingTraitsInputOutput
      input.validate! if @config.validate_input?
      path = "/StreamingTraits"
      headers = input.make_headers
      body = input.blob
      __captured : StreamingTraitsInputOutput? = nil
      stream_exec("POST", path, "StreamingTraits", headers, body, input.make_params, content_type: "application/octet-stream", traits: AWS::Middleware::OperationTraits.new(request_streaming: true, response_streaming: true), endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = StreamingTraitsInputOutput.from_streaming_response(__response)
          if __body = __resp.blob
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.blob = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          raise ServiceError.from_response(__response, __err_body)
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:streaming_traits, ::AWS::RestJsonProtocol::StreamingTraitsInputOutput, ::AWS::RestJsonProtocol::StreamingTraitsInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _streaming_traits_request_parts(input : StreamingTraitsInputOutput) : ::AWS::PreparedRequest(::AWS::RestJsonProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/StreamingTraits"
      ::AWS::PreparedRequest(::AWS::RestJsonProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "StreamingTraits",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new,
        body: input.blob,
        content_type: "application/octet-stream",
      )
    end

    # This examples serializes a streaming blob shape with a required
    # content length in the request body.
    #
    # In this example, no JSON document is synthesized because the payload
    # is not a structure or a union type.
    rest_operation streaming_traits_require_length, "StreamingTraitsRequireLength", ::AWS::RestJsonProtocol::StreamingTraitsRequireLengthRequest, nil, "POST", "/StreamingTraitsRequireLength", return_type: Nil,
      body: input.blob, content_type: "application/octet-stream",
      traits: {request_streaming: true, requires_length: true}

    # This examples serializes a streaming media-typed blob shape in the
    # request body.
    #
    # This examples uses a `@mediaType` trait on the payload to force a
    # custom content-type to be serialized.
    def streaming_traits_with_media_type(input : StreamingTraitsWithMediaTypeInputOutput, &__user_block : StreamingTraitsWithMediaTypeInputOutput ->) : Nil
      input.validate! if @config.validate_input?
      path = "/StreamingTraitsWithMediaType"
      headers = input.make_headers
      body = input.blob
      stream_exec("POST", path, "StreamingTraitsWithMediaType", headers, body, input.make_params, content_type: "text/plain", traits: AWS::Middleware::OperationTraits.new(request_streaming: true, response_streaming: true), endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(StreamingTraitsWithMediaTypeInputOutput.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          raise ServiceError.from_response(__response, __err_body)
        end
      end
    end

    define_kwargs_overload_with_block(:streaming_traits_with_media_type, ::AWS::RestJsonProtocol::StreamingTraitsWithMediaTypeInputOutput, ::AWS::RestJsonProtocol::StreamingTraitsWithMediaTypeInputOutput)

    def streaming_traits_with_media_type(input : StreamingTraitsWithMediaTypeInputOutput) : StreamingTraitsWithMediaTypeInputOutput
      input.validate! if @config.validate_input?
      path = "/StreamingTraitsWithMediaType"
      headers = input.make_headers
      body = input.blob
      __captured : StreamingTraitsWithMediaTypeInputOutput? = nil
      stream_exec("POST", path, "StreamingTraitsWithMediaType", headers, body, input.make_params, content_type: "text/plain", traits: AWS::Middleware::OperationTraits.new(request_streaming: true, response_streaming: true), endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = StreamingTraitsWithMediaTypeInputOutput.from_streaming_response(__response)
          if __body = __resp.blob
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.blob = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          raise ServiceError.from_response(__response, __err_body)
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:streaming_traits_with_media_type, ::AWS::RestJsonProtocol::StreamingTraitsWithMediaTypeInputOutput, ::AWS::RestJsonProtocol::StreamingTraitsWithMediaTypeInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _streaming_traits_with_media_type_request_parts(input : StreamingTraitsWithMediaTypeInputOutput) : ::AWS::PreparedRequest(::AWS::RestJsonProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/StreamingTraitsWithMediaType"
      ::AWS::PreparedRequest(::AWS::RestJsonProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "StreamingTraitsWithMediaType",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestJsonProtocol::Client::EndpointParams.new,
        body: input.blob,
        content_type: "text/plain",
      )
    end

    # This example operation serializes a structure in the HTTP body.
    #
    # It should ensure Content-Type: application/json is used in all
    # requests and that an "empty" body is an empty JSON document ({}).
    rest_operation test_body_structure, "TestBodyStructure", ::AWS::RestJsonProtocol::TestBodyStructureInputOutput, ::AWS::RestJsonProtocol::TestBodyStructureInputOutput, "POST", "/body", decode: :response,
      body: input.to_json, content_type: "application/json"

    # This example GET operation has no input and serializes a request
    # without a HTTP body.
    #
    # These tests are to ensure we do not attach a body or related headers
    # (Content-Length, Content-Type) to operations that semantically cannot
    # produce an HTTP body.
    rest_operation test_get_no_input_no_payload, "TestGetNoInputNoPayload", nil, ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, "GET", "/no_input_no_payload", decode: :response

    # This example GET operation serializes a request without a modeled HTTP
    # body.
    #
    # These tests are to ensure we do not attach a body or related headers
    # (Content-Length, Content-Type) to operations that semantically cannot
    # produce an HTTP body.
    rest_operation test_get_no_payload, "TestGetNoPayload", ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, "GET", "/no_payload", decode: :response

    # This example operation serializes a payload targeting a blob.
    #
    # The Blob shape is not structured content and we cannot make
    # assumptions about what data will be sent. This test ensures only a
    # generic "Content-Type: application/octet-stream" header is used, and
    # that we are not treating an empty body as an empty JSON document.
    rest_operation test_payload_blob, "TestPayloadBlob", ::AWS::RestJsonProtocol::TestPayloadBlobInputOutput, ::AWS::RestJsonProtocol::TestPayloadBlobInputOutput, "POST", "/blob_payload", decode: :response,
      body: input.data, content_type: "application/octet-stream"

    # This example operation serializes a payload targeting a structure.
    #
    # This enforces the same requirements as TestBodyStructure but with the
    # body specified by the @httpPayload trait.
    rest_operation test_payload_structure, "TestPayloadStructure", ::AWS::RestJsonProtocol::TestPayloadStructureInputOutput, ::AWS::RestJsonProtocol::TestPayloadStructureInputOutput, "POST", "/payload", decode: :response,
      body: (input.payload_config.try(&.to_json) || "{}"), content_type: "application/json"

    # This example POST operation has no input and serializes a request
    # without a HTTP body.
    #
    # These tests are to ensure we do not attach a body or related headers
    # (Content-Type) to a POST operation with no modeled input.
    rest_operation test_post_no_input_no_payload, "TestPostNoInputNoPayload", nil, ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, "POST", "/no_input_no_payload", decode: :response

    # This example POST operation serializes a request without a modeled
    # HTTP body.
    #
    # These tests are to ensure we do not attach a body or related headers
    # (Content-Type) to a POST operation with no modeled payload.
    rest_operation test_post_no_payload, "TestPostNoPayload", ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, ::AWS::RestJsonProtocol::TestNoPayloadInputOutput, "POST", "/no_payload", decode: :response

    # This example tests how timestamp request and response headers are
    # serialized.
    rest_operation timestamp_format_headers, "TimestampFormatHeaders", ::AWS::RestJsonProtocol::TimestampFormatHeadersIO, ::AWS::RestJsonProtocol::TimestampFormatHeadersIO, "POST", "/TimestampFormatHeaders", decode: :response

    # This test is similar to NoInputAndNoOutput, but uses explicit Unit
    # types.
    rest_operation unit_input_and_output, "UnitInputAndOutput", nil, nil, "POST", "/UnitInputAndOutput", return_type: Nil

    OPERATIONS = {
      {name: :all_query_string_types, input: AllQueryStringTypesRequest, output: Nil, kind: :request},
      {name: :constant_and_variable_query_string, input: ConstantAndVariableQueryStringRequest, output: Nil, kind: :request},
      {name: :constant_query_string, input: ConstantQueryStringRequest, output: Nil, kind: :request},
      {name: :content_type_parameters, input: ContentTypeParametersRequest, output: ContentTypeParametersResponse, kind: :request},
      {name: :datetime_offsets, input: ::Nil, output: DatetimeOffsetsResponse, kind: :unit_input},
      {name: :document_type, input: DocumentTypeInputOutput, output: DocumentTypeInputOutput, kind: :request},
      {name: :document_type_as_map_value, input: DocumentTypeAsMapValueInputOutput, output: DocumentTypeAsMapValueInputOutput, kind: :request},
      {name: :document_type_as_payload, input: DocumentTypeAsPayloadInputOutput, output: DocumentTypeAsPayloadInputOutput, kind: :request},
      {name: :empty_input_and_empty_output, input: EmptyInputAndEmptyOutputRequest, output: EmptyInputAndEmptyOutputResponse, kind: :request},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_operation, input: HostLabelRequest, output: Nil, kind: :request},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :host_with_path_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :http_checksum_required, input: HttpChecksumRequiredInputOutput, output: HttpChecksumRequiredInputOutput, kind: :request, presign_unsafe: true},
      {name: :http_empty_prefix_headers, input: HttpEmptyPrefixHeadersRequest, output: HttpEmptyPrefixHeadersResponse, kind: :request},
      {name: :http_enum_payload, input: EnumPayloadInput, output: EnumPayloadInput, kind: :request},
      {name: :http_payload_traits, input: HttpPayloadTraitsInputOutput, output: HttpPayloadTraitsInputOutput, kind: :request},
      {name: :http_payload_traits_with_media_type, input: HttpPayloadTraitsWithMediaTypeInputOutput, output: HttpPayloadTraitsWithMediaTypeInputOutput, kind: :request},
      {name: :http_payload_with_structure, input: HttpPayloadWithStructureInputOutput, output: HttpPayloadWithStructureInputOutput, kind: :request},
      {name: :http_payload_with_union, input: HttpPayloadWithUnionInputOutput, output: HttpPayloadWithUnionInputOutput, kind: :request},
      {name: :http_prefix_headers, input: HttpPrefixHeadersRequest, output: HttpPrefixHeadersResponse, kind: :request},
      {name: :http_prefix_headers_in_response, input: HttpPrefixHeadersInResponseRequest, output: HttpPrefixHeadersInResponseResponse, kind: :request},
      {name: :http_query_params_only_operation, input: HttpQueryParamsOnlyRequest, output: Nil, kind: :request},
      {name: :http_request_with_float_labels, input: HttpRequestWithFloatLabelsRequest, output: Nil, kind: :request},
      {name: :http_request_with_greedy_label_in_path, input: HttpRequestWithGreedyLabelInPathRequest, output: Nil, kind: :request},
      {name: :http_request_with_labels, input: HttpRequestWithLabelsRequest, output: Nil, kind: :request},
      {name: :http_request_with_labels_and_timestamp_format, input: HttpRequestWithLabelsAndTimestampFormatRequest, output: Nil, kind: :request},
      {name: :http_request_with_regex_literal, input: HttpRequestWithRegexLiteralRequest, output: Nil, kind: :request},
      {name: :http_response_code, input: ::Nil, output: HttpResponseCodeResponse, kind: :unit_input},
      {name: :http_string_payload, input: StringPayloadInput, output: StringPayloadInput, kind: :request},
      {name: :ignore_query_params_in_response, input: ::Nil, output: IgnoreQueryParamsInResponseResponse, kind: :unit_input},
      {name: :input_and_output_with_headers, input: InputAndOutputWithHeadersIO, output: InputAndOutputWithHeadersIO, kind: :request},
      {name: :json_blobs, input: JsonBlobsInputOutput, output: JsonBlobsInputOutput, kind: :request},
      {name: :json_enums, input: JsonEnumsInputOutput, output: JsonEnumsInputOutput, kind: :request},
      {name: :json_int_enums, input: JsonIntEnumsInputOutput, output: JsonIntEnumsInputOutput, kind: :request},
      {name: :json_lists, input: JsonListsInputOutput, output: JsonListsInputOutput, kind: :request},
      {name: :json_maps, input: JsonMapsInputOutput, output: JsonMapsInputOutput, kind: :request},
      {name: :json_timestamps, input: JsonTimestampsInputOutput, output: JsonTimestampsInputOutput, kind: :request},
      {name: :json_unions, input: UnionInputOutput, output: UnionInputOutput, kind: :request},
      {name: :malformed_accept_with_body, input: ::Nil, output: GreetingStruct, kind: :unit_input},
      {name: :malformed_accept_with_generic_string, input: ::Nil, output: MalformedAcceptWithGenericStringResponse, kind: :unit_input},
      {name: :malformed_accept_with_payload, input: ::Nil, output: MalformedAcceptWithPayloadResponse, kind: :unit_input},
      {name: :malformed_blob, input: MalformedBlobRequest, output: Nil, kind: :request},
      {name: :malformed_boolean, input: MalformedBooleanRequest, output: Nil, kind: :request},
      {name: :malformed_byte, input: MalformedByteRequest, output: Nil, kind: :request},
      {name: :malformed_content_type_with_body, input: GreetingStruct, output: Nil, kind: :request},
      {name: :malformed_content_type_with_generic_string, input: MalformedContentTypeWithGenericStringRequest, output: Nil, kind: :request},
      {name: :malformed_content_type_without_body, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :malformed_content_type_without_body_empty_input, input: MalformedContentTypeWithoutBodyEmptyInputRequest, output: Nil, kind: :request},
      {name: :malformed_content_type_with_payload, input: MalformedContentTypeWithPayloadRequest, output: Nil, kind: :request},
      {name: :malformed_double, input: MalformedDoubleRequest, output: Nil, kind: :request},
      {name: :malformed_float, input: MalformedFloatRequest, output: Nil, kind: :request},
      {name: :malformed_integer, input: MalformedIntegerRequest, output: Nil, kind: :request},
      {name: :malformed_list, input: MalformedListRequest, output: Nil, kind: :request},
      {name: :malformed_long, input: MalformedLongRequest, output: Nil, kind: :request},
      {name: :malformed_map, input: MalformedMapRequest, output: Nil, kind: :request},
      {name: :malformed_request_body, input: MalformedRequestBodyRequest, output: Nil, kind: :request},
      {name: :malformed_short, input: MalformedShortRequest, output: Nil, kind: :request},
      {name: :malformed_string, input: MalformedStringRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_body_date_time, input: MalformedTimestampBodyDateTimeRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_body_default, input: MalformedTimestampBodyDefaultRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_body_http_date, input: MalformedTimestampBodyHttpDateRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_header_date_time, input: MalformedTimestampHeaderDateTimeRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_header_default, input: MalformedTimestampHeaderDefaultRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_header_epoch, input: MalformedTimestampHeaderEpochRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_path_default, input: MalformedTimestampPathDefaultRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_path_epoch, input: MalformedTimestampPathEpochRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_path_http_date, input: MalformedTimestampPathHttpDateRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_query_default, input: MalformedTimestampQueryDefaultRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_query_epoch, input: MalformedTimestampQueryEpochRequest, output: Nil, kind: :request},
      {name: :malformed_timestamp_query_http_date, input: MalformedTimestampQueryHttpDateRequest, output: Nil, kind: :request},
      {name: :malformed_union, input: MalformedUnionRequest, output: Nil, kind: :request},
      {name: :media_type_header, input: MediaTypeHeaderRequest, output: MediaTypeHeaderResponse, kind: :request},
      {name: :no_input_and_no_output, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :no_input_and_output, input: ::Nil, output: NoInputAndOutputResponse, kind: :unit_input},
      {name: :null_and_empty_headers_client, input: NullAndEmptyHeadersIO, output: NullAndEmptyHeadersIO, kind: :request},
      {name: :null_and_empty_headers_server, input: NullAndEmptyHeadersIO, output: NullAndEmptyHeadersIO, kind: :request},
      {name: :omits_null_serializes_empty_string, input: OmitsNullSerializesEmptyStringRequest, output: Nil, kind: :request},
      {name: :omits_serializing_empty_lists, input: OmitsSerializingEmptyListsRequest, output: Nil, kind: :request},
      {name: :operation_with_defaults, input: OperationWithDefaultsRequest, output: OperationWithDefaultsResponse, kind: :request},
      {name: :operation_with_nested_structure, input: OperationWithNestedStructureRequest, output: OperationWithNestedStructureResponse, kind: :request},
      {name: :post_player_action, input: PostPlayerActionRequest, output: PostPlayerActionResponse, kind: :request},
      {name: :post_union_with_json_name, input: PostUnionWithJsonNameRequest, output: PostUnionWithJsonNameResponse, kind: :request},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :query_idempotency_token_auto_fill, input: QueryIdempotencyTokenAutoFillRequest, output: Nil, kind: :request},
      {name: :query_params_as_string_list_map, input: QueryParamsAsStringListMapRequest, output: Nil, kind: :request},
      {name: :query_precedence, input: QueryPrecedenceRequest, output: Nil, kind: :request},
      {name: :recursive_shapes, input: RecursiveShapesInputOutput, output: RecursiveShapesInputOutput, kind: :request},
      {name: :response_code_http_fallback, input: ResponseCodeHttpFallbackInputOutput, output: ResponseCodeHttpFallbackInputOutput, kind: :request},
      {name: :response_code_required, input: ::Nil, output: ResponseCodeRequiredResponse, kind: :unit_input},
      {name: :simple_scalar_properties, input: SimpleScalarPropertiesInputOutput, output: SimpleScalarPropertiesInputOutput, kind: :request},
      {name: :sparse_json_lists, input: SparseJsonListsInputOutput, output: SparseJsonListsInputOutput, kind: :request},
      {name: :sparse_json_maps, input: SparseJsonMapsInputOutput, output: SparseJsonMapsInputOutput, kind: :request},
      {name: :streaming_traits, input: StreamingTraitsInputOutput, output: StreamingTraitsInputOutput, kind: :streaming},
      {name: :streaming_traits_require_length, input: StreamingTraitsRequireLengthRequest, output: Nil, kind: :request},
      {name: :streaming_traits_with_media_type, input: StreamingTraitsWithMediaTypeInputOutput, output: StreamingTraitsWithMediaTypeInputOutput, kind: :streaming},
      {name: :test_body_structure, input: TestBodyStructureInputOutput, output: TestBodyStructureInputOutput, kind: :request},
      {name: :test_get_no_input_no_payload, input: ::Nil, output: TestNoPayloadInputOutput, kind: :unit_input},
      {name: :test_get_no_payload, input: TestNoPayloadInputOutput, output: TestNoPayloadInputOutput, kind: :request},
      {name: :test_payload_blob, input: TestPayloadBlobInputOutput, output: TestPayloadBlobInputOutput, kind: :request},
      {name: :test_payload_structure, input: TestPayloadStructureInputOutput, output: TestPayloadStructureInputOutput, kind: :request},
      {name: :test_post_no_input_no_payload, input: ::Nil, output: TestNoPayloadInputOutput, kind: :unit_input},
      {name: :test_post_no_payload, input: TestNoPayloadInputOutput, output: TestNoPayloadInputOutput, kind: :request},
      {name: :timestamp_format_headers, input: TimestampFormatHeadersIO, output: TimestampFormatHeadersIO, kind: :request},
      {name: :unit_input_and_output, input: ::Nil, output: Nil, kind: :unit_input},
    }
  end
end
