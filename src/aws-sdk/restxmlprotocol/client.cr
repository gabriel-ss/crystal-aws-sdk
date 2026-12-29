require "../core/clients/rest_xml"
require "../core/codecs/http_field"
require "../core/codecs/restxml_error_dispatch"
require "../core/codecs/xml_writer"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::RestXmlProtocol
  class Client
    include RestXMLClient

    def initialize(config = Config.default)
      super("rest-xml-protocol", config, signing_name: "restxml", sdk_id: "Rest Xml Protocol")
    end

    # This example uses all query string types.
    def all_query_string_types(input : AllQueryStringTypesRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/AllQueryStringTypesInput"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "AllQueryStringTypes", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:all_query_string_types, ::AWS::RestXmlProtocol::AllQueryStringTypesRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _all_query_string_types_request_parts(input : AllQueryStringTypesRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/AllQueryStringTypesInput"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "AllQueryStringTypes",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # The following example serializes a body that uses an XML name,
    # changing the wrapper name.
    def body_with_xml_name(input : BodyWithXmlNameInputOutput) : BodyWithXmlNameInputOutput
      input.validate! if @config.validate_input?
      path = "/BodyWithXmlName"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "BodyWithXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return BodyWithXmlNameInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:body_with_xml_name, ::AWS::RestXmlProtocol::BodyWithXmlNameInputOutput, ::AWS::RestXmlProtocol::BodyWithXmlNameInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _body_with_xml_name_request_parts(input : BodyWithXmlNameInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/BodyWithXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "BodyWithXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This example uses fixed query string params and variable query string
    # params. The fixed query string parameters and variable parameters must
    # both be serialized (implementations may need to merge them together).
    def constant_and_variable_query_string(input : ConstantAndVariableQueryStringRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/ConstantAndVariableQueryString?foo=bar"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ConstantAndVariableQueryString", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:constant_and_variable_query_string, ::AWS::RestXmlProtocol::ConstantAndVariableQueryStringRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _constant_and_variable_query_string_request_parts(input : ConstantAndVariableQueryStringRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/ConstantAndVariableQueryString?foo=bar"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ConstantAndVariableQueryString",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # This example uses a constant query string parameters and a label. This
    # simply tests that labels and query string parameters are compatible.
    # The fixed query string parameter named "hello" should in no way
    # conflict with the label, `{hello}`.
    def constant_query_string(input : ConstantQueryStringRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/ConstantQueryString/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hello, "ConstantQueryStringInput", "hello"))), "?foo=bar&hello"}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "ConstantQueryString", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:constant_query_string, ::AWS::RestXmlProtocol::ConstantQueryStringRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _constant_query_string_request_parts(input : ConstantQueryStringRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/ConstantQueryString/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.hello, "ConstantQueryStringInput", "hello"))), "?foo=bar&hello"}.join("")
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "ConstantQueryString",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # The example tests how servers must support requests containing a
    # `Content-Type` header with parameters.
    def content_type_parameters(input : ContentTypeParametersRequest) : ContentTypeParametersResponse
      input.validate! if @config.validate_input?
      path = "/ContentTypeParameters"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "ContentTypeParameters", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return ContentTypeParametersResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:content_type_parameters, ::AWS::RestXmlProtocol::ContentTypeParametersRequest, ::AWS::RestXmlProtocol::ContentTypeParametersResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _content_type_parameters_request_parts(input : ContentTypeParametersRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/ContentTypeParameters"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "ContentTypeParameters",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def datetime_offsets : DatetimeOffsetsResponse
      path = "/DatetimeOffsets"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "DatetimeOffsets", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return DatetimeOffsetsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _datetime_offsets_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/DatetimeOffsets"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "DatetimeOffsets",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has an
    # empty input and empty output structure that reuses the same shape.
    # While this should be rare, code generators must support this.
    def empty_input_and_empty_output(input : EmptyInputAndEmptyOutputRequest) : EmptyInputAndEmptyOutputResponse
      input.validate! if @config.validate_input?
      path = "/EmptyInputAndEmptyOutput"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "EmptyInputAndEmptyOutput", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return EmptyInputAndEmptyOutputResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:empty_input_and_empty_output, ::AWS::RestXmlProtocol::EmptyInputAndEmptyOutputRequest, ::AWS::RestXmlProtocol::EmptyInputAndEmptyOutputResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _empty_input_and_empty_output_request_parts(input : EmptyInputAndEmptyOutputRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/EmptyInputAndEmptyOutput"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "EmptyInputAndEmptyOutput",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def endpoint_operation : Nil
      path = "/EndpointOperation"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "EndpointOperation", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, host_prefix: "foo.")
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _endpoint_operation_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/EndpointOperation"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "EndpointOperation",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        host_prefix: "foo.",
      )
    end

    def endpoint_with_host_label_header_operation(input : HostLabelHeaderRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/EndpointWithHostLabelHeaderOperation"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "EndpointWithHostLabelHeaderOperation", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.account_id, "HostLabelHeaderInput", "account_id")), "EndpointWithHostLabelHeaderOperation", "account_id"), "."}.join(""))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:endpoint_with_host_label_header_operation, ::AWS::RestXmlProtocol::HostLabelHeaderRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _endpoint_with_host_label_header_operation_request_parts(input : HostLabelHeaderRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/EndpointWithHostLabelHeaderOperation"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "EndpointWithHostLabelHeaderOperation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        host_prefix: {"", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.account_id, "HostLabelHeaderInput", "account_id")), "EndpointWithHostLabelHeaderOperation", "account_id"), "."}.join(""),
        body: nil,
      )
    end

    def endpoint_with_host_label_operation(input : EndpointWithHostLabelOperationRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/EndpointWithHostLabelOperation"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "EndpointWithHostLabelOperation", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "EndpointWithHostLabelOperationRequest", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join(""))
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:endpoint_with_host_label_operation, ::AWS::RestXmlProtocol::EndpointWithHostLabelOperationRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _endpoint_with_host_label_operation_request_parts(input : EndpointWithHostLabelOperationRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/EndpointWithHostLabelOperation"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "EndpointWithHostLabelOperation",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        host_prefix: {"foo.", AWS::Core::HttpField.validate_host_label!(AWS::Core::HttpField.to_label(::AWS.required_non_blank_field!(input.label, "EndpointWithHostLabelOperationRequest", "label")), "EndpointWithHostLabelOperation", "label"), "."}.join(""),
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Flattened maps
    def flattened_xml_map(input : FlattenedXmlMapRequest) : FlattenedXmlMapResponse
      input.validate! if @config.validate_input?
      path = "/FlattenedXmlMap"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "FlattenedXmlMap", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return FlattenedXmlMapResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:flattened_xml_map, ::AWS::RestXmlProtocol::FlattenedXmlMapRequest, ::AWS::RestXmlProtocol::FlattenedXmlMapResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _flattened_xml_map_request_parts(input : FlattenedXmlMapRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/FlattenedXmlMap"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "FlattenedXmlMap",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Flattened maps with @xmlName
    def flattened_xml_map_with_xml_name(input : FlattenedXmlMapWithXmlNameRequest) : FlattenedXmlMapWithXmlNameResponse
      input.validate! if @config.validate_input?
      path = "/FlattenedXmlMapWithXmlName"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "FlattenedXmlMapWithXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return FlattenedXmlMapWithXmlNameResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:flattened_xml_map_with_xml_name, ::AWS::RestXmlProtocol::FlattenedXmlMapWithXmlNameRequest, ::AWS::RestXmlProtocol::FlattenedXmlMapWithXmlNameResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _flattened_xml_map_with_xml_name_request_parts(input : FlattenedXmlMapWithXmlNameRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/FlattenedXmlMapWithXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "FlattenedXmlMapWithXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Flattened maps with @xmlNamespace and @xmlName
    def flattened_xml_map_with_xml_namespace : FlattenedXmlMapWithXmlNamespaceResponse
      path = "/FlattenedXmlMapWithXmlNamespace"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "FlattenedXmlMapWithXmlNamespace", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return FlattenedXmlMapWithXmlNamespaceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _flattened_xml_map_with_xml_namespace_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/FlattenedXmlMapWithXmlNamespace"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "FlattenedXmlMapWithXmlNamespace",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    def fractional_seconds : FractionalSecondsResponse
      path = "/FractionalSeconds"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "FractionalSeconds", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return FractionalSecondsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _fractional_seconds_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/FractionalSeconds"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "FractionalSeconds",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # This operation has three possible return values:
    #
    # 1. A successful response in the form of GreetingWithErrorsOutput 2. An
    # InvalidGreeting error. 3. A BadRequest error.
    #
    # Implementations must be able to successfully take a response and
    # properly (de)serialize successful and error responses based on the the
    # presence of the
    def greeting_with_errors : GreetingWithErrorsResponse
      path = "/GreetingWithErrors"
      headers = HTTP::Headers.new
      body = nil
      response = exec("PUT", path, "GreetingWithErrors", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return GreetingWithErrorsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      case AWS::Core::RestXmlErrorDispatch.code_from(body)
      when "ComplexError"    then raise ComplexError.from_response(response, body)
      when "InvalidGreeting" then raise InvalidGreeting.from_response(response, body)
      else                        raise ServiceError.from_response(response, body)
      end
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _greeting_with_errors_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/GreetingWithErrors"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "GreetingWithErrors",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # Clients that perform this test extract all headers from the response.
    def http_empty_prefix_headers(input : HttpEmptyPrefixHeadersRequest) : HttpEmptyPrefixHeadersResponse
      input.validate! if @config.validate_input?
      path = "/HttpEmptyPrefixHeaders"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpEmptyPrefixHeaders", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpEmptyPrefixHeadersResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_empty_prefix_headers, ::AWS::RestXmlProtocol::HttpEmptyPrefixHeadersRequest, ::AWS::RestXmlProtocol::HttpEmptyPrefixHeadersResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_empty_prefix_headers_request_parts(input : HttpEmptyPrefixHeadersRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpEmptyPrefixHeaders"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpEmptyPrefixHeaders",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def http_enum_payload(input : EnumPayloadInput) : EnumPayloadInput
      input.validate! if @config.validate_input?
      path = "/EnumPayload"
      headers = input.make_headers
      body = input.payload.try(&.to_s)
      response = exec("POST", path, "HttpEnumPayload", headers, body, input.make_params, content_type: "text/plain", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return EnumPayloadInput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_enum_payload, ::AWS::RestXmlProtocol::EnumPayloadInput, ::AWS::RestXmlProtocol::EnumPayloadInput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_enum_payload_request_parts(input : EnumPayloadInput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/EnumPayload"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "HttpEnumPayload",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.payload.try(&.to_s),
        content_type: "text/plain",
      )
    end

    # This example serializes a blob shape in the payload.
    #
    # In this example, no XML document is synthesized because the payload is
    # not a structure or a union type.
    def http_payload_traits(input : HttpPayloadTraitsInputOutput) : HttpPayloadTraitsInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadTraits"
      headers = input.make_headers
      body = input.blob
      response = exec("POST", path, "HttpPayloadTraits", headers, body, input.make_params, content_type: "application/octet-stream", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadTraitsInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_traits, ::AWS::RestXmlProtocol::HttpPayloadTraitsInputOutput, ::AWS::RestXmlProtocol::HttpPayloadTraitsInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_traits_request_parts(input : HttpPayloadTraitsInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadTraits"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "HttpPayloadTraits",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.blob,
        content_type: "application/octet-stream",
      )
    end

    # This example uses a `@mediaType` trait on the payload to force a
    # custom content-type to be serialized.
    def http_payload_traits_with_media_type(input : HttpPayloadTraitsWithMediaTypeInputOutput) : HttpPayloadTraitsWithMediaTypeInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadTraitsWithMediaType"
      headers = input.make_headers
      body = input.blob
      response = exec("POST", path, "HttpPayloadTraitsWithMediaType", headers, body, input.make_params, content_type: "text/plain", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadTraitsWithMediaTypeInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_traits_with_media_type, ::AWS::RestXmlProtocol::HttpPayloadTraitsWithMediaTypeInputOutput, ::AWS::RestXmlProtocol::HttpPayloadTraitsWithMediaTypeInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_traits_with_media_type_request_parts(input : HttpPayloadTraitsWithMediaTypeInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadTraitsWithMediaType"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "HttpPayloadTraitsWithMediaType",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.blob,
        content_type: "text/plain",
      )
    end

    # The following example serializes a payload that uses an XML name on
    # the member, changing the wrapper name.
    def http_payload_with_member_xml_name(input : HttpPayloadWithMemberXmlNameInputOutput) : HttpPayloadWithMemberXmlNameInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithMemberXmlName"
      headers = input.make_headers
      body = input.nested.try(&.make_xml_body("Hola")) || ""
      response = exec("PUT", path, "HttpPayloadWithMemberXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithMemberXmlNameInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_member_xml_name, ::AWS::RestXmlProtocol::HttpPayloadWithMemberXmlNameInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithMemberXmlNameInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_member_xml_name_request_parts(input : HttpPayloadWithMemberXmlNameInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithMemberXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithMemberXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try(&.make_xml_body("Hola")) || "",
        content_type: "application/xml",
      )
    end

    # This example serializes a structure in the payload.
    #
    # Note that serializing a structure changes the wrapper element name to
    # match the targeted structure.
    def http_payload_with_structure(input : HttpPayloadWithStructureInputOutput) : HttpPayloadWithStructureInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithStructure"
      headers = input.make_headers
      body = input.nested.try(&.make_xml_body) || ""
      response = exec("PUT", path, "HttpPayloadWithStructure", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithStructureInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_structure, ::AWS::RestXmlProtocol::HttpPayloadWithStructureInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithStructureInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_structure_request_parts(input : HttpPayloadWithStructureInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithStructure"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithStructure",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # This example serializes a union in the payload.
    def http_payload_with_union(input : HttpPayloadWithUnionInputOutput) : HttpPayloadWithUnionInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithUnion"
      headers = input.make_headers
      body = input.nested.try { |__u| ::String.build { |__io| __b = ::XML::Builder.new(__io); __b.start_document("1.0", "UTF-8"); UnionPayload.to_xml(__u, __b, "UnionPayload", nil); __b.end_document } } || ""
      response = exec("PUT", path, "HttpPayloadWithUnion", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithUnionInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_union, ::AWS::RestXmlProtocol::HttpPayloadWithUnionInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithUnionInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_union_request_parts(input : HttpPayloadWithUnionInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithUnion"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithUnion",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try { |__u| ::String.build { |__io| __b = ::XML::Builder.new(__io); __b.start_document("1.0", "UTF-8"); UnionPayload.to_xml(__u, __b, "UnionPayload", nil); __b.end_document } } || "",
        content_type: "application/xml",
      )
    end

    # The following example serializes a payload that uses an XML name,
    # changing the wrapper name.
    def http_payload_with_xml_name(input : HttpPayloadWithXmlNameInputOutput) : HttpPayloadWithXmlNameInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlName"
      headers = input.make_headers
      body = input.nested.try(&.make_xml_body) || ""
      response = exec("PUT", path, "HttpPayloadWithXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithXmlNameInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_xml_name, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNameInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNameInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_xml_name_request_parts(input : HttpPayloadWithXmlNameInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # The following example serializes a payload that uses an XML namespace.
    def http_payload_with_xml_namespace(input : HttpPayloadWithXmlNamespaceInputOutput) : HttpPayloadWithXmlNamespaceInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlNamespace"
      headers = input.make_headers
      body = input.nested.try(&.make_xml_body) || ""
      response = exec("PUT", path, "HttpPayloadWithXmlNamespace", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithXmlNamespaceInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_xml_namespace, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNamespaceInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNamespaceInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_xml_namespace_request_parts(input : HttpPayloadWithXmlNamespaceInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlNamespace"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithXmlNamespace",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # The following example serializes a payload that uses an XML namespace.
    def http_payload_with_xml_namespace_and_prefix(input : HttpPayloadWithXmlNamespaceAndPrefixInputOutput) : HttpPayloadWithXmlNamespaceAndPrefixInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlNamespaceAndPrefix"
      headers = input.make_headers
      body = input.nested.try(&.make_xml_body) || ""
      response = exec("PUT", path, "HttpPayloadWithXmlNamespaceAndPrefix", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPayloadWithXmlNamespaceAndPrefixInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_payload_with_xml_namespace_and_prefix, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNamespaceAndPrefixInputOutput, ::AWS::RestXmlProtocol::HttpPayloadWithXmlNamespaceAndPrefixInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_payload_with_xml_namespace_and_prefix_request_parts(input : HttpPayloadWithXmlNamespaceAndPrefixInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPayloadWithXmlNamespaceAndPrefix"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpPayloadWithXmlNamespaceAndPrefix",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.nested.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # This examples adds headers to the input of a request and response by
    # prefix.
    def http_prefix_headers(input : HttpPrefixHeadersInputOutput) : HttpPrefixHeadersInputOutput
      input.validate! if @config.validate_input?
      path = "/HttpPrefixHeaders"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpPrefixHeaders", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpPrefixHeadersInputOutput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_prefix_headers, ::AWS::RestXmlProtocol::HttpPrefixHeadersInputOutput, ::AWS::RestXmlProtocol::HttpPrefixHeadersInputOutput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_prefix_headers_request_parts(input : HttpPrefixHeadersInputOutput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/HttpPrefixHeaders"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpPrefixHeaders",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def http_request_with_float_labels(input : HttpRequestWithFloatLabelsRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/FloatHttpLabels/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.float, "HttpRequestWithFloatLabelsInput", "float"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.double, "HttpRequestWithFloatLabelsInput", "double")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpRequestWithFloatLabels", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_request_with_float_labels, ::AWS::RestXmlProtocol::HttpRequestWithFloatLabelsRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_request_with_float_labels_request_parts(input : HttpRequestWithFloatLabelsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/FloatHttpLabels/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.float, "HttpRequestWithFloatLabelsInput", "float"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.double, "HttpRequestWithFloatLabelsInput", "double")))}.join("")
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpRequestWithFloatLabels",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def http_request_with_greedy_label_in_path(input : HttpRequestWithGreedyLabelInPathRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithGreedyLabelInPath/foo/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.foo, "HttpRequestWithGreedyLabelInPathInput", "foo"))), "/baz/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.baz, "HttpRequestWithGreedyLabelInPathInput", "baz")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpRequestWithGreedyLabelInPath", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_request_with_greedy_label_in_path, ::AWS::RestXmlProtocol::HttpRequestWithGreedyLabelInPathRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_request_with_greedy_label_in_path_request_parts(input : HttpRequestWithGreedyLabelInPathRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithGreedyLabelInPath/foo/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.foo, "HttpRequestWithGreedyLabelInPathInput", "foo"))), "/baz/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.baz, "HttpRequestWithGreedyLabelInPathInput", "baz")))}.join("")
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpRequestWithGreedyLabelInPath",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # The example tests how requests are serialized when there's no input
    # payload but there are HTTP labels.
    def http_request_with_labels(input : HttpRequestWithLabelsRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithLabels/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.string, "HttpRequestWithLabelsInput", "string"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.short, "HttpRequestWithLabelsInput", "short"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.integer, "HttpRequestWithLabelsInput", "integer"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.long, "HttpRequestWithLabelsInput", "long"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.float, "HttpRequestWithLabelsInput", "float"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.double, "HttpRequestWithLabelsInput", "double"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.boolean, "HttpRequestWithLabelsInput", "boolean"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.timestamp, "HttpRequestWithLabelsInput", "timestamp")))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpRequestWithLabels", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_request_with_labels, ::AWS::RestXmlProtocol::HttpRequestWithLabelsRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_request_with_labels_request_parts(input : HttpRequestWithLabelsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithLabels/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.string, "HttpRequestWithLabelsInput", "string"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.short, "HttpRequestWithLabelsInput", "short"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.integer, "HttpRequestWithLabelsInput", "integer"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.long, "HttpRequestWithLabelsInput", "long"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.float, "HttpRequestWithLabelsInput", "float"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.double, "HttpRequestWithLabelsInput", "double"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.boolean, "HttpRequestWithLabelsInput", "boolean"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.timestamp, "HttpRequestWithLabelsInput", "timestamp")))}.join("")
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpRequestWithLabels",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # The example tests how requests serialize different timestamp formats
    # in the URI path.
    def http_request_with_labels_and_timestamp_format(input : HttpRequestWithLabelsAndTimestampFormatRequest) : Nil
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithLabelsAndTimestampFormat/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_epoch_seconds, "HttpRequestWithLabelsAndTimestampFormatInput", "member_epoch_seconds"), format: "epoch-seconds")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_http_date, "HttpRequestWithLabelsAndTimestampFormatInput", "member_http_date"), format: "http-date")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_date_time, "HttpRequestWithLabelsAndTimestampFormatInput", "member_date_time"), format: "date-time")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.default_format, "HttpRequestWithLabelsAndTimestampFormatInput", "default_format"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_epoch_seconds, "HttpRequestWithLabelsAndTimestampFormatInput", "target_epoch_seconds"), format: "epoch-seconds")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_http_date, "HttpRequestWithLabelsAndTimestampFormatInput", "target_http_date"), format: "http-date")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_date_time, "HttpRequestWithLabelsAndTimestampFormatInput", "target_date_time"), format: "date-time"))}.join("")
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "HttpRequestWithLabelsAndTimestampFormat", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_request_with_labels_and_timestamp_format, ::AWS::RestXmlProtocol::HttpRequestWithLabelsAndTimestampFormatRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_request_with_labels_and_timestamp_format_request_parts(input : HttpRequestWithLabelsAndTimestampFormatRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/HttpRequestWithLabelsAndTimestampFormat/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_epoch_seconds, "HttpRequestWithLabelsAndTimestampFormatInput", "member_epoch_seconds"), format: "epoch-seconds")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_http_date, "HttpRequestWithLabelsAndTimestampFormatInput", "member_http_date"), format: "http-date")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.member_date_time, "HttpRequestWithLabelsAndTimestampFormatInput", "member_date_time"), format: "date-time")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.default_format, "HttpRequestWithLabelsAndTimestampFormatInput", "default_format"))), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_epoch_seconds, "HttpRequestWithLabelsAndTimestampFormatInput", "target_epoch_seconds"), format: "epoch-seconds")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_http_date, "HttpRequestWithLabelsAndTimestampFormatInput", "target_http_date"), format: "http-date")), "/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.target_date_time, "HttpRequestWithLabelsAndTimestampFormatInput", "target_date_time"), format: "date-time"))}.join("")
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "HttpRequestWithLabelsAndTimestampFormat",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def http_response_code : HttpResponseCodeResponse
      path = "/HttpResponseCode"
      headers = HTTP::Headers.new
      body = nil
      response = exec("PUT", path, "HttpResponseCode", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return HttpResponseCodeResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_response_code_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/HttpResponseCode"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "HttpResponseCode",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    def http_string_payload(input : StringPayloadInput) : StringPayloadInput
      input.validate! if @config.validate_input?
      path = "/StringPayload"
      headers = input.make_headers
      body = input.payload
      response = exec("POST", path, "HttpStringPayload", headers, body, input.make_params, content_type: "text/plain", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return StringPayloadInput.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:http_string_payload, ::AWS::RestXmlProtocol::StringPayloadInput, ::AWS::RestXmlProtocol::StringPayloadInput)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _http_string_payload_request_parts(input : StringPayloadInput) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/StringPayload"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "HttpStringPayload",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.payload,
        content_type: "text/plain",
      )
    end

    # This example ensures that query string bound request parameters are
    # serialized in the body of responses if the structure is used in both
    # the request and response.
    def ignore_query_params_in_response : IgnoreQueryParamsInResponseResponse
      path = "/IgnoreQueryParamsInResponse"
      headers = HTTP::Headers.new
      body = nil
      response = exec("GET", path, "IgnoreQueryParamsInResponse", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return IgnoreQueryParamsInResponseResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _ignore_query_params_in_response_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/IgnoreQueryParamsInResponse"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "IgnoreQueryParamsInResponse",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # The example tests how requests and responses are serialized when there
    # is no input or output payload but there are HTTP header bindings.
    def input_and_output_with_headers(input : InputAndOutputWithHeadersIO) : InputAndOutputWithHeadersIO
      input.validate! if @config.validate_input?
      path = "/InputAndOutputWithHeaders"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "InputAndOutputWithHeaders", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return InputAndOutputWithHeadersIO.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:input_and_output_with_headers, ::AWS::RestXmlProtocol::InputAndOutputWithHeadersIO, ::AWS::RestXmlProtocol::InputAndOutputWithHeadersIO)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _input_and_output_with_headers_request_parts(input : InputAndOutputWithHeadersIO) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/InputAndOutputWithHeaders"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "InputAndOutputWithHeaders",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def nested_xml_maps(input : NestedXmlMapsRequest) : NestedXmlMapsResponse
      input.validate! if @config.validate_input?
      path = "/NestedXmlMaps"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "NestedXmlMaps", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return NestedXmlMapsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:nested_xml_maps, ::AWS::RestXmlProtocol::NestedXmlMapsRequest, ::AWS::RestXmlProtocol::NestedXmlMapsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _nested_xml_maps_request_parts(input : NestedXmlMapsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/NestedXmlMaps"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "NestedXmlMaps",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Nested Xml Maps with key/values with @xmlName
    def nested_xml_map_with_xml_name(input : NestedXmlMapWithXmlNameRequest) : NestedXmlMapWithXmlNameResponse
      input.validate! if @config.validate_input?
      path = "/NestedXmlMapWithXmlName"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "NestedXmlMapWithXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return NestedXmlMapWithXmlNameResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:nested_xml_map_with_xml_name, ::AWS::RestXmlProtocol::NestedXmlMapWithXmlNameRequest, ::AWS::RestXmlProtocol::NestedXmlMapWithXmlNameResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _nested_xml_map_with_xml_name_request_parts(input : NestedXmlMapWithXmlNameRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/NestedXmlMapWithXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "NestedXmlMapWithXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input or output. While this should be rare, code generators must
    # support this.
    def no_input_and_no_output : Nil
      path = "/NoInputAndNoOutput"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "NoInputAndNoOutput", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _no_input_and_no_output_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/NoInputAndNoOutput"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "NoInputAndNoOutput",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # The example tests how requests and responses are serialized when
    # there's no request or response payload because the operation has no
    # input and the output is empty. While this should be rare, code
    # generators must support this.
    def no_input_and_output : NoInputAndOutputResponse
      path = "/NoInputAndOutputOutput"
      headers = HTTP::Headers.new
      body = nil
      response = exec("POST", path, "NoInputAndOutput", headers, body, URI::Params.new, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return NoInputAndOutputResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _no_input_and_output_request_parts : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      path = "/NoInputAndOutputOutput"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "NoInputAndOutput",
        path: path,
        headers: ::HTTP::Headers.new,
        params: ::URI::Params.new,
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
      )
    end

    # Null headers are not sent over the wire, empty headers are serialized
    # to ""
    def null_and_empty_headers_client(input : NullAndEmptyHeadersIO) : NullAndEmptyHeadersIO
      input.validate! if @config.validate_input?
      path = "/NullAndEmptyHeadersClient"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "NullAndEmptyHeadersClient", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return NullAndEmptyHeadersIO.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:null_and_empty_headers_client, ::AWS::RestXmlProtocol::NullAndEmptyHeadersIO, ::AWS::RestXmlProtocol::NullAndEmptyHeadersIO)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _null_and_empty_headers_client_request_parts(input : NullAndEmptyHeadersIO) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/NullAndEmptyHeadersClient"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "NullAndEmptyHeadersClient",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Null headers are not sent over the wire, empty headers are serialized
    # to ""
    def null_and_empty_headers_server(input : NullAndEmptyHeadersIO) : NullAndEmptyHeadersIO
      input.validate! if @config.validate_input?
      path = "/NullAndEmptyHeadersServer"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "NullAndEmptyHeadersServer", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return NullAndEmptyHeadersIO.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:null_and_empty_headers_server, ::AWS::RestXmlProtocol::NullAndEmptyHeadersIO, ::AWS::RestXmlProtocol::NullAndEmptyHeadersIO)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _null_and_empty_headers_server_request_parts(input : NullAndEmptyHeadersIO) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/NullAndEmptyHeadersServer"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "NullAndEmptyHeadersServer",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Omits null, but serializes empty string value.
    def omits_null_serializes_empty_string(input : OmitsNullSerializesEmptyStringRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/OmitsNullSerializesEmptyString"
      headers = input.make_headers
      body = nil
      response = exec("GET", path, "OmitsNullSerializesEmptyString", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:omits_null_serializes_empty_string, ::AWS::RestXmlProtocol::OmitsNullSerializesEmptyStringRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _omits_null_serializes_empty_string_request_parts(input : OmitsNullSerializesEmptyStringRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/OmitsNullSerializesEmptyString"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "OmitsNullSerializesEmptyString",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def put_with_content_encoding(input : PutWithContentEncodingRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/requestcompression/putcontentwithencoding"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "PutWithContentEncoding", headers, body, input.make_params, content_type: "application/xml", traits: AWS::Middleware::OperationTraits.new(compress: true), endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:put_with_content_encoding, ::AWS::RestXmlProtocol::PutWithContentEncodingRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _put_with_content_encoding_request_parts(input : PutWithContentEncodingRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/requestcompression/putcontentwithencoding"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "PutWithContentEncoding",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Automatically adds idempotency tokens.
    def query_idempotency_token_auto_fill(input : QueryIdempotencyTokenAutoFillRequest) : Nil
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/QueryIdempotencyTokenAutoFill"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "QueryIdempotencyTokenAutoFill", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:query_idempotency_token_auto_fill, ::AWS::RestXmlProtocol::QueryIdempotencyTokenAutoFillRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _query_idempotency_token_auto_fill_request_parts(input : QueryIdempotencyTokenAutoFillRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.refresh_idempotency_tokens!
      input.validate! if @config.validate_input?
      path = "/QueryIdempotencyTokenAutoFill"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "QueryIdempotencyTokenAutoFill",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def query_params_as_string_list_map(input : QueryParamsAsStringListMapRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/StringListMap"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "QueryParamsAsStringListMap", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:query_params_as_string_list_map, ::AWS::RestXmlProtocol::QueryParamsAsStringListMapRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _query_params_as_string_list_map_request_parts(input : QueryParamsAsStringListMapRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/StringListMap"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "QueryParamsAsStringListMap",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    def query_precedence(input : QueryPrecedenceRequest) : Nil
      input.validate! if @config.validate_input?
      path = "/Precedence"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "QueryPrecedence", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:query_precedence, ::AWS::RestXmlProtocol::QueryPrecedenceRequest, ::Nil)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _query_precedence_request_parts(input : QueryPrecedenceRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/Precedence"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "QueryPrecedence",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Recursive shapes
    def recursive_shapes(input : RecursiveShapesRequest) : RecursiveShapesResponse
      input.validate! if @config.validate_input?
      path = "/RecursiveShapes"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "RecursiveShapes", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return RecursiveShapesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:recursive_shapes, ::AWS::RestXmlProtocol::RecursiveShapesRequest, ::AWS::RestXmlProtocol::RecursiveShapesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _recursive_shapes_request_parts(input : RecursiveShapesRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/RecursiveShapes"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "RecursiveShapes",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def simple_scalar_properties(input : SimpleScalarPropertiesRequest) : SimpleScalarPropertiesResponse
      input.validate! if @config.validate_input?
      path = "/SimpleScalarProperties"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "SimpleScalarProperties", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return SimpleScalarPropertiesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:simple_scalar_properties, ::AWS::RestXmlProtocol::SimpleScalarPropertiesRequest, ::AWS::RestXmlProtocol::SimpleScalarPropertiesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _simple_scalar_properties_request_parts(input : SimpleScalarPropertiesRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/SimpleScalarProperties"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "SimpleScalarProperties",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # The example tests how timestamp request and response headers are
    # serialized.
    def timestamp_format_headers(input : TimestampFormatHeadersIO) : TimestampFormatHeadersIO
      input.validate! if @config.validate_input?
      path = "/TimestampFormatHeaders"
      headers = input.make_headers
      body = nil
      response = exec("POST", path, "TimestampFormatHeaders", headers, body, input.make_params, content_type: nil, endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return TimestampFormatHeadersIO.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:timestamp_format_headers, ::AWS::RestXmlProtocol::TimestampFormatHeadersIO, ::AWS::RestXmlProtocol::TimestampFormatHeadersIO)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _timestamp_format_headers_request_parts(input : TimestampFormatHeadersIO) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/TimestampFormatHeaders"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "TimestampFormatHeaders",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: nil,
      )
    end

    # This example serializes an XML attributes on synthesized document.
    def xml_attributes(input : XmlAttributesRequest) : XmlAttributesResponse
      input.validate! if @config.validate_input?
      path = "/XmlAttributes"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlAttributes", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlAttributesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_attributes, ::AWS::RestXmlProtocol::XmlAttributesRequest, ::AWS::RestXmlProtocol::XmlAttributesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_attributes_request_parts(input : XmlAttributesRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlAttributes"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlAttributes",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This example serializes an XML attribute on a payload when it's
    # defined in the middle of the member list. This tests that
    # implementations correctly write attributes immediately after the
    # element start tag, which is critical for languages like C# where
    # attribute writing must happen before child elements.
    def xml_attributes_in_middle(input : XmlAttributesInMiddleRequest) : XmlAttributesInMiddleResponse
      input.validate! if @config.validate_input?
      path = "/XmlAttributesInMiddle"
      headers = input.make_headers
      body = input.payload.try(&.make_xml_body) || ""
      response = exec("PUT", path, "XmlAttributesInMiddle", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlAttributesInMiddleResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_attributes_in_middle, ::AWS::RestXmlProtocol::XmlAttributesInMiddleRequest, ::AWS::RestXmlProtocol::XmlAttributesInMiddleResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_attributes_in_middle_request_parts(input : XmlAttributesInMiddleRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlAttributesInMiddle"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlAttributesInMiddle",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.payload.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # This example serializes an XML attributes on a document targeted by
    # httpPayload.
    def xml_attributes_on_payload(input : XmlAttributesOnPayloadRequest) : XmlAttributesOnPayloadResponse
      input.validate! if @config.validate_input?
      path = "/XmlAttributesOnPayload"
      headers = input.make_headers
      body = input.payload.try(&.make_xml_body) || ""
      response = exec("PUT", path, "XmlAttributesOnPayload", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlAttributesOnPayloadResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_attributes_on_payload, ::AWS::RestXmlProtocol::XmlAttributesOnPayloadRequest, ::AWS::RestXmlProtocol::XmlAttributesOnPayloadResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_attributes_on_payload_request_parts(input : XmlAttributesOnPayloadRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlAttributesOnPayload"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlAttributesOnPayload",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.payload.try(&.make_xml_body) || "",
        content_type: "application/xml",
      )
    end

    # Blobs are base64 encoded
    def xml_blobs(input : XmlBlobsRequest) : XmlBlobsResponse
      input.validate! if @config.validate_input?
      path = "/XmlBlobs"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlBlobs", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlBlobsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_blobs, ::AWS::RestXmlProtocol::XmlBlobsRequest, ::AWS::RestXmlProtocol::XmlBlobsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_blobs_request_parts(input : XmlBlobsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlBlobs"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlBlobs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Blobs are base64 encoded
    def xml_empty_blobs(input : XmlEmptyBlobsRequest) : XmlEmptyBlobsResponse
      input.validate! if @config.validate_input?
      path = "/XmlEmptyBlobs"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlEmptyBlobs", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlEmptyBlobsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_empty_blobs, ::AWS::RestXmlProtocol::XmlEmptyBlobsRequest, ::AWS::RestXmlProtocol::XmlEmptyBlobsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_empty_blobs_request_parts(input : XmlEmptyBlobsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlEmptyBlobs"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlEmptyBlobs",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_empty_lists(input : XmlEmptyListsRequest) : XmlEmptyListsResponse
      input.validate! if @config.validate_input?
      path = "/XmlEmptyLists"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlEmptyLists", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlEmptyListsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_empty_lists, ::AWS::RestXmlProtocol::XmlEmptyListsRequest, ::AWS::RestXmlProtocol::XmlEmptyListsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_empty_lists_request_parts(input : XmlEmptyListsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlEmptyLists"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlEmptyLists",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_empty_maps(input : XmlEmptyMapsRequest) : XmlEmptyMapsResponse
      input.validate! if @config.validate_input?
      path = "/XmlEmptyMaps"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlEmptyMaps", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlEmptyMapsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_empty_maps, ::AWS::RestXmlProtocol::XmlEmptyMapsRequest, ::AWS::RestXmlProtocol::XmlEmptyMapsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_empty_maps_request_parts(input : XmlEmptyMapsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlEmptyMaps"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlEmptyMaps",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_empty_strings(input : XmlEmptyStringsRequest) : XmlEmptyStringsResponse
      input.validate! if @config.validate_input?
      path = "/XmlEmptyStrings"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlEmptyStrings", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlEmptyStringsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_empty_strings, ::AWS::RestXmlProtocol::XmlEmptyStringsRequest, ::AWS::RestXmlProtocol::XmlEmptyStringsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_empty_strings_request_parts(input : XmlEmptyStringsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlEmptyStrings"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlEmptyStrings",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    def xml_enums(input : XmlEnumsRequest) : XmlEnumsResponse
      input.validate! if @config.validate_input?
      path = "/XmlEnums"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlEnums", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlEnumsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_enums, ::AWS::RestXmlProtocol::XmlEnumsRequest, ::AWS::RestXmlProtocol::XmlEnumsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_enums_request_parts(input : XmlEnumsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlEnums"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlEnums",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This example serializes enums as top level properties, in lists, sets,
    # and maps.
    def xml_int_enums(input : XmlIntEnumsRequest) : XmlIntEnumsResponse
      input.validate! if @config.validate_input?
      path = "/XmlIntEnums"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlIntEnums", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlIntEnumsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_int_enums, ::AWS::RestXmlProtocol::XmlIntEnumsRequest, ::AWS::RestXmlProtocol::XmlIntEnumsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_int_enums_request_parts(input : XmlIntEnumsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlIntEnums"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlIntEnums",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This test case serializes XML lists for the following cases for both
    # input and output:
    #
    # 1. Normal XML lists. 2. Normal XML sets. 3. XML lists of lists. 4. XML
    # lists with @xmlName on its members 5. Flattened XML lists. 6.
    # Flattened XML lists with @xmlName. 7. Flattened XML lists with
    # @xmlNamespace. 8. Lists of structures. 9. Flattened XML list of
    # structures
    def xml_lists(input : XmlListsRequest) : XmlListsResponse
      input.validate! if @config.validate_input?
      path = "/XmlLists"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlLists", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlListsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_lists, ::AWS::RestXmlProtocol::XmlListsRequest, ::AWS::RestXmlProtocol::XmlListsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_lists_request_parts(input : XmlListsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlLists"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlLists",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # The example tests basic map serialization.
    def xml_maps(input : XmlMapsRequest) : XmlMapsResponse
      input.validate! if @config.validate_input?
      path = "/XmlMaps"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlMaps", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlMapsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_maps, ::AWS::RestXmlProtocol::XmlMapsRequest, ::AWS::RestXmlProtocol::XmlMapsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_maps_request_parts(input : XmlMapsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlMaps"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlMaps",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_maps_xml_name(input : XmlMapsXmlNameRequest) : XmlMapsXmlNameResponse
      input.validate! if @config.validate_input?
      path = "/XmlMapsXmlName"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlMapsXmlName", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlMapsXmlNameResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_maps_xml_name, ::AWS::RestXmlProtocol::XmlMapsXmlNameRequest, ::AWS::RestXmlProtocol::XmlMapsXmlNameResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_maps_xml_name_request_parts(input : XmlMapsXmlNameRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlMapsXmlName"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlMapsXmlName",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # Maps with @xmlNamespace and @xmlName
    def xml_map_with_xml_namespace(input : XmlMapWithXmlNamespaceRequest) : XmlMapWithXmlNamespaceResponse
      input.validate! if @config.validate_input?
      path = "/XmlMapWithXmlNamespace"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlMapWithXmlNamespace", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlMapWithXmlNamespaceResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_map_with_xml_namespace, ::AWS::RestXmlProtocol::XmlMapWithXmlNamespaceRequest, ::AWS::RestXmlProtocol::XmlMapWithXmlNamespaceResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_map_with_xml_namespace_request_parts(input : XmlMapWithXmlNamespaceRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlMapWithXmlNamespace"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlMapWithXmlNamespace",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_namespaces(input : XmlNamespacesRequest) : XmlNamespacesResponse
      input.validate! if @config.validate_input?
      path = "/XmlNamespaces"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlNamespaces", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlNamespacesResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_namespaces, ::AWS::RestXmlProtocol::XmlNamespacesRequest, ::AWS::RestXmlProtocol::XmlNamespacesResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_namespaces_request_parts(input : XmlNamespacesRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlNamespaces"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlNamespaces",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    # This tests how timestamps are serialized, including using the default
    # format of date-time and various @timestampFormat trait values.
    def xml_timestamps(input : XmlTimestampsRequest) : XmlTimestampsResponse
      input.validate! if @config.validate_input?
      path = "/XmlTimestamps"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("POST", path, "XmlTimestamps", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlTimestampsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_timestamps, ::AWS::RestXmlProtocol::XmlTimestampsRequest, ::AWS::RestXmlProtocol::XmlTimestampsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_timestamps_request_parts(input : XmlTimestampsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlTimestamps"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "POST",
        operation_name: "XmlTimestamps",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    def xml_unions(input : XmlUnionsRequest) : XmlUnionsResponse
      input.validate! if @config.validate_input?
      path = "/XmlUnions"
      headers = input.make_headers
      body = input.make_xml_body
      response = exec("PUT", path, "XmlUnions", headers, body, input.make_params, content_type: "application/xml", endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new, static_endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new)
      body = response.body
      return XmlUnionsResponse.from_response(response).tap(&.correct_required_defaults!) if response.success?
      raise ServiceError.from_response(response, body)
    end

    define_kwargs_overload(:xml_unions, ::AWS::RestXmlProtocol::XmlUnionsRequest, ::AWS::RestXmlProtocol::XmlUnionsResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _xml_unions_request_parts(input : XmlUnionsRequest) : ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = "/XmlUnions"
      ::AWS::PreparedRequest(::AWS::RestXmlProtocol::Client::EndpointParams).new(
        http_method: "PUT",
        operation_name: "XmlUnions",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::RestXmlProtocol::Client::EndpointParams.new,
        body: input.make_xml_body,
        content_type: "application/xml",
      )
    end

    OPERATIONS = {
      {name: :all_query_string_types, input: AllQueryStringTypesRequest, output: Nil, kind: :request},
      {name: :body_with_xml_name, input: BodyWithXmlNameInputOutput, output: BodyWithXmlNameInputOutput, kind: :request},
      {name: :constant_and_variable_query_string, input: ConstantAndVariableQueryStringRequest, output: Nil, kind: :request},
      {name: :constant_query_string, input: ConstantQueryStringRequest, output: Nil, kind: :request},
      {name: :content_type_parameters, input: ContentTypeParametersRequest, output: ContentTypeParametersResponse, kind: :request},
      {name: :datetime_offsets, input: ::Nil, output: DatetimeOffsetsResponse, kind: :unit_input},
      {name: :empty_input_and_empty_output, input: EmptyInputAndEmptyOutputRequest, output: EmptyInputAndEmptyOutputResponse, kind: :request},
      {name: :endpoint_operation, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :endpoint_with_host_label_header_operation, input: HostLabelHeaderRequest, output: Nil, kind: :request},
      {name: :endpoint_with_host_label_operation, input: EndpointWithHostLabelOperationRequest, output: Nil, kind: :request},
      {name: :flattened_xml_map, input: FlattenedXmlMapRequest, output: FlattenedXmlMapResponse, kind: :request},
      {name: :flattened_xml_map_with_xml_name, input: FlattenedXmlMapWithXmlNameRequest, output: FlattenedXmlMapWithXmlNameResponse, kind: :request},
      {name: :flattened_xml_map_with_xml_namespace, input: ::Nil, output: FlattenedXmlMapWithXmlNamespaceResponse, kind: :unit_input},
      {name: :fractional_seconds, input: ::Nil, output: FractionalSecondsResponse, kind: :unit_input},
      {name: :greeting_with_errors, input: ::Nil, output: GreetingWithErrorsResponse, kind: :unit_input},
      {name: :http_empty_prefix_headers, input: HttpEmptyPrefixHeadersRequest, output: HttpEmptyPrefixHeadersResponse, kind: :request},
      {name: :http_enum_payload, input: EnumPayloadInput, output: EnumPayloadInput, kind: :request},
      {name: :http_payload_traits, input: HttpPayloadTraitsInputOutput, output: HttpPayloadTraitsInputOutput, kind: :request},
      {name: :http_payload_traits_with_media_type, input: HttpPayloadTraitsWithMediaTypeInputOutput, output: HttpPayloadTraitsWithMediaTypeInputOutput, kind: :request},
      {name: :http_payload_with_member_xml_name, input: HttpPayloadWithMemberXmlNameInputOutput, output: HttpPayloadWithMemberXmlNameInputOutput, kind: :request},
      {name: :http_payload_with_structure, input: HttpPayloadWithStructureInputOutput, output: HttpPayloadWithStructureInputOutput, kind: :request},
      {name: :http_payload_with_union, input: HttpPayloadWithUnionInputOutput, output: HttpPayloadWithUnionInputOutput, kind: :request},
      {name: :http_payload_with_xml_name, input: HttpPayloadWithXmlNameInputOutput, output: HttpPayloadWithXmlNameInputOutput, kind: :request},
      {name: :http_payload_with_xml_namespace, input: HttpPayloadWithXmlNamespaceInputOutput, output: HttpPayloadWithXmlNamespaceInputOutput, kind: :request},
      {name: :http_payload_with_xml_namespace_and_prefix, input: HttpPayloadWithXmlNamespaceAndPrefixInputOutput, output: HttpPayloadWithXmlNamespaceAndPrefixInputOutput, kind: :request},
      {name: :http_prefix_headers, input: HttpPrefixHeadersInputOutput, output: HttpPrefixHeadersInputOutput, kind: :request},
      {name: :http_request_with_float_labels, input: HttpRequestWithFloatLabelsRequest, output: Nil, kind: :request},
      {name: :http_request_with_greedy_label_in_path, input: HttpRequestWithGreedyLabelInPathRequest, output: Nil, kind: :request},
      {name: :http_request_with_labels, input: HttpRequestWithLabelsRequest, output: Nil, kind: :request},
      {name: :http_request_with_labels_and_timestamp_format, input: HttpRequestWithLabelsAndTimestampFormatRequest, output: Nil, kind: :request},
      {name: :http_response_code, input: ::Nil, output: HttpResponseCodeResponse, kind: :unit_input},
      {name: :http_string_payload, input: StringPayloadInput, output: StringPayloadInput, kind: :request},
      {name: :ignore_query_params_in_response, input: ::Nil, output: IgnoreQueryParamsInResponseResponse, kind: :unit_input},
      {name: :input_and_output_with_headers, input: InputAndOutputWithHeadersIO, output: InputAndOutputWithHeadersIO, kind: :request},
      {name: :nested_xml_maps, input: NestedXmlMapsRequest, output: NestedXmlMapsResponse, kind: :request},
      {name: :nested_xml_map_with_xml_name, input: NestedXmlMapWithXmlNameRequest, output: NestedXmlMapWithXmlNameResponse, kind: :request},
      {name: :no_input_and_no_output, input: ::Nil, output: Nil, kind: :unit_input},
      {name: :no_input_and_output, input: ::Nil, output: NoInputAndOutputResponse, kind: :unit_input},
      {name: :null_and_empty_headers_client, input: NullAndEmptyHeadersIO, output: NullAndEmptyHeadersIO, kind: :request},
      {name: :null_and_empty_headers_server, input: NullAndEmptyHeadersIO, output: NullAndEmptyHeadersIO, kind: :request},
      {name: :omits_null_serializes_empty_string, input: OmitsNullSerializesEmptyStringRequest, output: Nil, kind: :request},
      {name: :put_with_content_encoding, input: PutWithContentEncodingRequest, output: Nil, kind: :request},
      {name: :query_idempotency_token_auto_fill, input: QueryIdempotencyTokenAutoFillRequest, output: Nil, kind: :request},
      {name: :query_params_as_string_list_map, input: QueryParamsAsStringListMapRequest, output: Nil, kind: :request},
      {name: :query_precedence, input: QueryPrecedenceRequest, output: Nil, kind: :request},
      {name: :recursive_shapes, input: RecursiveShapesRequest, output: RecursiveShapesResponse, kind: :request},
      {name: :simple_scalar_properties, input: SimpleScalarPropertiesRequest, output: SimpleScalarPropertiesResponse, kind: :request},
      {name: :timestamp_format_headers, input: TimestampFormatHeadersIO, output: TimestampFormatHeadersIO, kind: :request},
      {name: :xml_attributes, input: XmlAttributesRequest, output: XmlAttributesResponse, kind: :request},
      {name: :xml_attributes_in_middle, input: XmlAttributesInMiddleRequest, output: XmlAttributesInMiddleResponse, kind: :request},
      {name: :xml_attributes_on_payload, input: XmlAttributesOnPayloadRequest, output: XmlAttributesOnPayloadResponse, kind: :request},
      {name: :xml_blobs, input: XmlBlobsRequest, output: XmlBlobsResponse, kind: :request},
      {name: :xml_empty_blobs, input: XmlEmptyBlobsRequest, output: XmlEmptyBlobsResponse, kind: :request},
      {name: :xml_empty_lists, input: XmlEmptyListsRequest, output: XmlEmptyListsResponse, kind: :request},
      {name: :xml_empty_maps, input: XmlEmptyMapsRequest, output: XmlEmptyMapsResponse, kind: :request},
      {name: :xml_empty_strings, input: XmlEmptyStringsRequest, output: XmlEmptyStringsResponse, kind: :request},
      {name: :xml_enums, input: XmlEnumsRequest, output: XmlEnumsResponse, kind: :request},
      {name: :xml_int_enums, input: XmlIntEnumsRequest, output: XmlIntEnumsResponse, kind: :request},
      {name: :xml_lists, input: XmlListsRequest, output: XmlListsResponse, kind: :request},
      {name: :xml_maps, input: XmlMapsRequest, output: XmlMapsResponse, kind: :request},
      {name: :xml_maps_xml_name, input: XmlMapsXmlNameRequest, output: XmlMapsXmlNameResponse, kind: :request},
      {name: :xml_map_with_xml_namespace, input: XmlMapWithXmlNamespaceRequest, output: XmlMapWithXmlNamespaceResponse, kind: :request},
      {name: :xml_namespaces, input: XmlNamespacesRequest, output: XmlNamespacesResponse, kind: :request},
      {name: :xml_timestamps, input: XmlTimestampsRequest, output: XmlTimestampsResponse, kind: :request},
      {name: :xml_unions, input: XmlUnionsRequest, output: XmlUnionsResponse, kind: :request},
    }
  end
end
