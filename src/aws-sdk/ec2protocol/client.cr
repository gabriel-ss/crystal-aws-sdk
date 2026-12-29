require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::EC2Protocol
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("", "2020-01-08", config, signing_name: "ec2query", sdk_id: "EC2 Protocol")
    end

    query_operation datetime_offsets, "DatetimeOffsets", nil, ::AWS::EC2Protocol::DatetimeOffsetsResponse, ec2: true

    # The example tests how requests and responses are serialized when
    # there's no request or response members.
    #
    # While this should be rare, code generators must support this.
    query_operation empty_input_and_empty_output, "EmptyInputAndEmptyOutput", ::AWS::EC2Protocol::EmptyInputAndEmptyOutputRequest, ::AWS::EC2Protocol::EmptyInputAndEmptyOutputResponse, ec2: true

    query_operation endpoint_operation, "EndpointOperation", nil, nil, return_type: Nil, ec2: true,
      host_prefix: "foo."

    query_operation endpoint_with_host_label_operation, "EndpointWithHostLabelOperation", ::AWS::EC2Protocol::HostLabelRequest, nil, return_type: Nil, ec2: true,
      host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "HostLabelInput", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join("")

    query_operation fractional_seconds, "FractionalSeconds", nil, ::AWS::EC2Protocol::FractionalSecondsResponse, ec2: true

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A BadRequest error.
    query_operation greeting_with_errors, "GreetingWithErrors", nil, ::AWS::EC2Protocol::GreetingWithErrorsResponse, ec2: true,
      errors: [ComplexError, InvalidGreeting]

    query_operation host_with_path_operation, "HostWithPathOperation", nil, nil, return_type: Nil, ec2: true

    # The xmlName trait on the output structure is ignored in AWS Query.
    #
    # The wrapping element is always operation name + "Response".
    query_operation ignores_wrapping_xml_name, "IgnoresWrappingXmlName", nil, ::AWS::EC2Protocol::IgnoresWrappingXmlNameResponse, ec2: true

    # This test serializes nested and recursive structure members.
    query_operation nested_structures, "NestedStructures", ::AWS::EC2Protocol::NestedStructuresRequest, nil, return_type: Nil, ec2: true

    # The example tests how requests and responses are serialized when
    # there's no request payload or response members.
    #
    # While this should be rare, code generators must support this.
    query_operation no_input_and_output, "NoInputAndOutput", nil, ::AWS::EC2Protocol::NoInputAndOutputResponse, ec2: true

    query_operation put_with_content_encoding, "PutWithContentEncoding", ::AWS::EC2Protocol::PutWithContentEncodingRequest, nil, return_type: Nil, ec2: true,
      traits: {compress: true}

    # Automatically adds idempotency tokens.
    query_operation query_idempotency_token_auto_fill, "QueryIdempotencyTokenAutoFill", ::AWS::EC2Protocol::QueryIdempotencyTokenAutoFillRequest, nil, return_type: Nil, ec2: true,
      idempotency_token: true

    # This test serializes simple and complex lists.
    query_operation query_lists, "QueryLists", ::AWS::EC2Protocol::QueryListsRequest, nil, return_type: Nil, ec2: true

    # This test serializes timestamps.
    #
    # 1. Timestamps are serialized as RFC 3339 date-time values by default.
    # 2. A timestampFormat trait on a member changes the format. 3. A
    # timestampFormat trait on the shape targeted by the member changes the
    # format.
    query_operation query_timestamps, "QueryTimestamps", ::AWS::EC2Protocol::QueryTimestampsRequest, nil, return_type: Nil, ec2: true

    # Recursive shapes
    query_operation recursive_xml_shapes, "RecursiveXmlShapes", nil, ::AWS::EC2Protocol::RecursiveXmlShapesResponse, ec2: true

    # This test serializes strings, numbers, and boolean values.
    query_operation simple_input_params, "SimpleInputParams", ::AWS::EC2Protocol::SimpleInputParamsRequest, nil, return_type: Nil, ec2: true

    query_operation simple_scalar_xml_properties, "SimpleScalarXmlProperties", nil, ::AWS::EC2Protocol::SimpleScalarXmlPropertiesResponse, ec2: true

    # Blobs are base64 encoded
    query_operation xml_blobs, "XmlBlobs", nil, ::AWS::EC2Protocol::XmlBlobsResponse, ec2: true

    query_operation xml_empty_blobs, "XmlEmptyBlobs", nil, ::AWS::EC2Protocol::XmlBlobsResponse, ec2: true

    query_operation xml_empty_lists, "XmlEmptyLists", nil, ::AWS::EC2Protocol::XmlListsResponse, ec2: true

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    query_operation xml_enums, "XmlEnums", nil, ::AWS::EC2Protocol::XmlEnumsResponse, ec2: true

    # This example serializes intEnums as top level properties, in lists,
    # sets, and maps.
    query_operation xml_int_enums, "XmlIntEnums", nil, ::AWS::EC2Protocol::XmlIntEnumsResponse, ec2: true

    # This test case serializes XML lists for the following cases for both
    # input and output:
    #
    # 1. Normal XML lists. 2. Normal XML sets. 3. XML lists of lists. 4. XML
    # lists with @xmlName on its members 5. Flattened XML lists. 6.
    # Flattened XML lists with @xmlName. 7. Flattened XML lists with
    # @xmlNamespace. 8. Lists of structures.
    query_operation xml_lists, "XmlLists", nil, ::AWS::EC2Protocol::XmlListsResponse, ec2: true

    query_operation xml_namespaces, "XmlNamespaces", nil, ::AWS::EC2Protocol::XmlNamespacesResponse, ec2: true

    # This tests how timestamps are serialized, including using the default
    # format of date-time and various @timestampFormat trait values.
    query_operation xml_timestamps, "XmlTimestamps", nil, ::AWS::EC2Protocol::XmlTimestampsResponse, ec2: true

    OPERATIONS = {
      {name: :datetime_offsets, input: ::Nil, output: DatetimeOffsetsResponse, kind: :unit_input},
      {name: :empty_input_and_empty_output, input: EmptyInputAndEmptyOutputRequest, output: EmptyInputAndEmptyOutputResponse, kind: :request},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_operation, input: HostLabelRequest, output: Nil, kind: :request},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :host_with_path_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :ignores_wrapping_xml_name, input: ::Nil, output: IgnoresWrappingXmlNameResponse, kind: :unit_input},
      {name: :nested_structures, input: NestedStructuresRequest, output: Nil, kind: :request},
      {name: :no_input_and_output, input: ::Nil, output: NoInputAndOutputResponse, kind: :unit_input},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :query_idempotency_token_auto_fill, input: QueryIdempotencyTokenAutoFillRequest, output: Nil, kind: :request},
      {name: :query_lists, input: QueryListsRequest, output: Nil, kind: :request},
      {name: :query_timestamps, input: QueryTimestampsRequest, output: Nil, kind: :request},
      {name: :recursive_xml_shapes, input: ::Nil, output: RecursiveXmlShapesResponse, kind: :unit_input},
      {name: :simple_input_params, input: SimpleInputParamsRequest, output: Nil, kind: :request},
      {name: :simple_scalar_xml_properties, input: ::Nil, output: SimpleScalarXmlPropertiesResponse, kind: :unit_input},
      {name: :xml_blobs, input: ::Nil, output: XmlBlobsResponse, kind: :unit_input},
      {name: :xml_empty_blobs, input: ::Nil, output: XmlBlobsResponse, kind: :unit_input},
      {name: :xml_empty_lists, input: ::Nil, output: XmlListsResponse, kind: :unit_input},
      {name: :xml_enums, input: ::Nil, output: XmlEnumsResponse, kind: :unit_input},
      {name: :xml_int_enums, input: ::Nil, output: XmlIntEnumsResponse, kind: :unit_input},
      {name: :xml_lists, input: ::Nil, output: XmlListsResponse, kind: :unit_input},
      {name: :xml_namespaces, input: ::Nil, output: XmlNamespacesResponse, kind: :unit_input},
      {name: :xml_timestamps, input: ::Nil, output: XmlTimestampsResponse, kind: :unit_input},
    }
  end
end
