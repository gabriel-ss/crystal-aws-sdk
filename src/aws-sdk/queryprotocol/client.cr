require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::QueryProtocol
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("", "2020-01-08", config, signing_name: "awsquery", sdk_id: "Query Protocol")
    end

    query_operation datetime_offsets, "DatetimeOffsets", nil, ::AWS::QueryProtocol::DatetimeOffsetsResponse

    # The example tests how requests and responses are serialized when
    # there's no request or response members.
    #
    # While this should be rare, code generators must support this.
    query_operation empty_input_and_empty_output, "EmptyInputAndEmptyOutput", ::AWS::QueryProtocol::EmptyInputAndEmptyOutputRequest, ::AWS::QueryProtocol::EmptyInputAndEmptyOutputResponse

    query_operation endpoint_operation, "EndpointOperation", nil, nil, return_type: Nil,
      host_prefix: "foo."

    query_operation endpoint_with_host_label_operation, "EndpointWithHostLabelOperation", ::AWS::QueryProtocol::HostLabelRequest, nil, return_type: Nil,
      host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "HostLabelInput", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join("")

    # Flattened maps
    query_operation flattened_xml_map, "FlattenedXmlMap", nil, ::AWS::QueryProtocol::FlattenedXmlMapResponse

    # Flattened maps with @xmlName
    query_operation flattened_xml_map_with_xml_name, "FlattenedXmlMapWithXmlName", nil, ::AWS::QueryProtocol::FlattenedXmlMapWithXmlNameResponse

    # Flattened maps with @xmlNamespace and @xmlName
    query_operation flattened_xml_map_with_xml_namespace, "FlattenedXmlMapWithXmlNamespace", nil, ::AWS::QueryProtocol::FlattenedXmlMapWithXmlNamespaceResponse

    query_operation fractional_seconds, "FractionalSeconds", nil, ::AWS::QueryProtocol::FractionalSecondsResponse

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A BadRequest error.
    query_operation greeting_with_errors, "GreetingWithErrors", nil, ::AWS::QueryProtocol::GreetingWithErrorsResponse,
      errors: [ComplexError, {CustomCodeError, "Customized", "CustomCodeError"}, InvalidGreeting]

    query_operation host_with_path_operation, "HostWithPathOperation", nil, nil, return_type: Nil

    # The xmlName trait on the output structure is ignored in AWS Query.
    #
    # The wrapping element is always operation name + "Response", and inside
    # of that wrapper is another wrapper named operation name + "Result".
    query_operation ignores_wrapping_xml_name, "IgnoresWrappingXmlName", nil, ::AWS::QueryProtocol::IgnoresWrappingXmlNameResponse

    # This test serializes nested and recursive structure members.
    query_operation nested_structures, "NestedStructures", ::AWS::QueryProtocol::NestedStructuresRequest, nil, return_type: Nil

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input or output.
    #
    # While this should be rare, code generators must support this.
    query_operation no_input_and_no_output, "NoInputAndNoOutput", nil, nil, return_type: Nil

    # The example tests how requests and responses are serialized when
    # there's no request payload or response members.
    #
    # While this should be rare, code generators must support this.
    query_operation no_input_and_output, "NoInputAndOutput", ::AWS::QueryProtocol::NoInputAndOutputRequest, ::AWS::QueryProtocol::NoInputAndOutputResponse

    query_operation put_with_content_encoding, "PutWithContentEncoding", ::AWS::QueryProtocol::PutWithContentEncodingRequest, nil, return_type: Nil,
      traits: {compress: true}

    # Automatically adds idempotency tokens.
    query_operation query_idempotency_token_auto_fill, "QueryIdempotencyTokenAutoFill", ::AWS::QueryProtocol::QueryIdempotencyTokenAutoFillRequest, nil, return_type: Nil,
      idempotency_token: true

    # This test serializes simple and complex lists.
    query_operation query_lists, "QueryLists", ::AWS::QueryProtocol::QueryListsRequest, nil, return_type: Nil

    # This test serializes simple and complex maps.
    query_operation query_maps, "QueryMaps", ::AWS::QueryProtocol::QueryMapsRequest, nil, return_type: Nil

    # This test serializes timestamps.
    #
    # 1. Timestamps are serialized as RFC 3339 date-time values by default.
    # 2. A timestampFormat trait on a member changes the format. 3. A
    # timestampFormat trait on the shape targeted by the member changes the
    # format.
    query_operation query_timestamps, "QueryTimestamps", ::AWS::QueryProtocol::QueryTimestampsRequest, nil, return_type: Nil

    # Recursive shapes
    query_operation recursive_xml_shapes, "RecursiveXmlShapes", nil, ::AWS::QueryProtocol::RecursiveXmlShapesResponse

    # This test serializes strings, numbers, and boolean values.
    query_operation simple_input_params, "SimpleInputParams", ::AWS::QueryProtocol::SimpleInputParamsRequest, nil, return_type: Nil

    query_operation simple_scalar_xml_properties, "SimpleScalarXmlProperties", nil, ::AWS::QueryProtocol::SimpleScalarXmlPropertiesResponse

    # Blobs are base64 encoded
    query_operation xml_blobs, "XmlBlobs", nil, ::AWS::QueryProtocol::XmlBlobsResponse

    query_operation xml_empty_blobs, "XmlEmptyBlobs", nil, ::AWS::QueryProtocol::XmlBlobsResponse

    query_operation xml_empty_lists, "XmlEmptyLists", nil, ::AWS::QueryProtocol::XmlListsResponse

    query_operation xml_empty_maps, "XmlEmptyMaps", nil, ::AWS::QueryProtocol::XmlMapsResponse

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    query_operation xml_enums, "XmlEnums", nil, ::AWS::QueryProtocol::XmlEnumsResponse

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    query_operation xml_int_enums, "XmlIntEnums", nil, ::AWS::QueryProtocol::XmlIntEnumsResponse

    # This test case serializes XML lists for the following cases for both
    # input and output:
    #
    # 1. Normal XML lists. 2. Normal XML sets. 3. XML lists of lists. 4. XML
    # lists with @xmlName on its members 5. Flattened XML lists. 6.
    # Flattened XML lists with @xmlName. 7. Lists of structures.
    query_operation xml_lists, "XmlLists", nil, ::AWS::QueryProtocol::XmlListsResponse

    # The example tests basic map serialization.
    query_operation xml_maps, "XmlMaps", nil, ::AWS::QueryProtocol::XmlMapsResponse

    query_operation xml_maps_xml_name, "XmlMapsXmlName", nil, ::AWS::QueryProtocol::XmlMapsXmlNameResponse

    query_operation xml_namespaces, "XmlNamespaces", nil, ::AWS::QueryProtocol::XmlNamespacesResponse

    # This tests how timestamps are serialized, including using the default
    # format of date-time and various @timestampFormat trait values.
    query_operation xml_timestamps, "XmlTimestamps", nil, ::AWS::QueryProtocol::XmlTimestampsResponse

    OPERATIONS = {
      {name: :datetime_offsets, input: ::Nil, output: DatetimeOffsetsResponse, kind: :unit_input},
      {name: :empty_input_and_empty_output, input: EmptyInputAndEmptyOutputRequest, output: EmptyInputAndEmptyOutputResponse, kind: :request},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_operation, input: HostLabelRequest, output: Nil, kind: :request},
      {name: :flattened_xml_map, input: ::Nil, output: FlattenedXmlMapResponse, kind: :unit_input},
      {name: :flattened_xml_map_with_xml_name, input: ::Nil, output: FlattenedXmlMapWithXmlNameResponse, kind: :unit_input},
      {name: :flattened_xml_map_with_xml_namespace, input: ::Nil, output: FlattenedXmlMapWithXmlNamespaceResponse, kind: :unit_input},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :host_with_path_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :ignores_wrapping_xml_name, input: ::Nil, output: IgnoresWrappingXmlNameResponse, kind: :unit_input},
      {name: :nested_structures, input: NestedStructuresRequest, output: Nil, kind: :request},
      {name: :no_input_and_no_output, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :no_input_and_output, input: NoInputAndOutputRequest, output: NoInputAndOutputResponse, kind: :request},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :query_idempotency_token_auto_fill, input: QueryIdempotencyTokenAutoFillRequest, output: Nil, kind: :request},
      {name: :query_lists, input: QueryListsRequest, output: Nil, kind: :request},
      {name: :query_maps, input: QueryMapsRequest, output: Nil, kind: :request},
      {name: :query_timestamps, input: QueryTimestampsRequest, output: Nil, kind: :request},
      {name: :recursive_xml_shapes, input: ::Nil, output: RecursiveXmlShapesResponse, kind: :unit_input},
      {name: :simple_input_params, input: SimpleInputParamsRequest, output: Nil, kind: :request},
      {name: :simple_scalar_xml_properties, input: ::Nil, output: SimpleScalarXmlPropertiesResponse, kind: :unit_input},
      {name: :xml_blobs, input: ::Nil, output: XmlBlobsResponse, kind: :unit_input},
      {name: :xml_empty_blobs, input: ::Nil, output: XmlBlobsResponse, kind: :unit_input},
      {name: :xml_empty_lists, input: ::Nil, output: XmlListsResponse, kind: :unit_input},
      {name: :xml_empty_maps, input: ::Nil, output: XmlMapsResponse, kind: :unit_input},
      {name: :xml_enums, input: ::Nil, output: XmlEnumsResponse, kind: :unit_input},
      {name: :xml_int_enums, input: ::Nil, output: XmlIntEnumsResponse, kind: :unit_input},
      {name: :xml_lists, input: ::Nil, output: XmlListsResponse, kind: :unit_input},
      {name: :xml_maps, input: ::Nil, output: XmlMapsResponse, kind: :unit_input},
      {name: :xml_maps_xml_name, input: ::Nil, output: XmlMapsXmlNameResponse, kind: :unit_input},
      {name: :xml_namespaces, input: ::Nil, output: XmlNamespacesResponse, kind: :unit_input},
      {name: :xml_timestamps, input: ::Nil, output: XmlTimestampsResponse, kind: :unit_input},
    }
  end
end
