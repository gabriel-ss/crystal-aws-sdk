require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MediaStoreData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("data.mediastore", config, signing_name: "mediastore", sdk_id: "MediaStore Data")
    end

    # Deletes an object at the specified path.
    rest_operation delete_object, "DeleteObject", ::AWS::MediaStoreData::DeleteObjectRequest, ::AWS::MediaStoreData::DeleteObjectResponse, "DELETE", "/{Path+}", path_shape: "DeleteObjectRequest",
      errors: [ContainerNotFoundException, InternalServerError, ObjectNotFoundException]

    # Gets the headers for an object at the specified path.
    rest_operation describe_object, "DescribeObject", ::AWS::MediaStoreData::DescribeObjectRequest, ::AWS::MediaStoreData::DescribeObjectResponse, "HEAD", "/{Path+}", path_shape: "DescribeObjectRequest", decode: :response,
      errors: [ContainerNotFoundException, InternalServerError, ObjectNotFoundException]

    # Downloads the object at the specified path. If the object’s upload
    # availability is set to `streaming`, AWS Elemental MediaStore downloads
    # the object even if it’s still uploading the object.
    def get_object(input : GetObjectRequest, &__user_block : GetObjectResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.path, "GetObjectRequest", "path")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetObject", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MediaStoreData::Client::EndpointParams.new, static_endpoint_params: ::AWS::MediaStoreData::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetObjectResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ContainerNotFoundException"            then raise ContainerNotFoundException.from_response(__response, __err_body)
          when "InternalServerError"                   then raise InternalServerError.from_response(__response, __err_body)
          when "ObjectNotFoundException"               then raise ObjectNotFoundException.from_response(__response, __err_body)
          when "RequestedRangeNotSatisfiableException" then raise RequestedRangeNotSatisfiableException.from_response(__response, __err_body)
          else                                              raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_object, ::AWS::MediaStoreData::GetObjectRequest, ::AWS::MediaStoreData::GetObjectResponse)

    def get_object(input : GetObjectRequest) : GetObjectResponse
      input.validate! if @config.validate_input?
      path = {"/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.path, "GetObjectRequest", "path")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetObjectResponse? = nil
      stream_exec("GET", path, "GetObject", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_streaming: true), endpoint_params: ::AWS::MediaStoreData::Client::EndpointParams.new, static_endpoint_params: ::AWS::MediaStoreData::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetObjectResponse.from_streaming_response(__response)
          if __body = __resp.body
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.body = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "ContainerNotFoundException"            then raise ContainerNotFoundException.from_response(__response, __err_body)
          when "InternalServerError"                   then raise InternalServerError.from_response(__response, __err_body)
          when "ObjectNotFoundException"               then raise ObjectNotFoundException.from_response(__response, __err_body)
          when "RequestedRangeNotSatisfiableException" then raise RequestedRangeNotSatisfiableException.from_response(__response, __err_body)
          else                                              raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_object, ::AWS::MediaStoreData::GetObjectRequest, ::AWS::MediaStoreData::GetObjectResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_object_request_parts(input : GetObjectRequest) : ::AWS::PreparedRequest(::AWS::MediaStoreData::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.path, "GetObjectRequest", "path")))}.join("")
      ::AWS::PreparedRequest(::AWS::MediaStoreData::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetObject",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::MediaStoreData::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Provides a list of metadata entries about folders and objects in the
    # specified folder.
    rest_operation list_items, "ListItems", ::AWS::MediaStoreData::ListItemsRequest, ::AWS::MediaStoreData::ListItemsResponse, "GET", "/",
      errors: [ContainerNotFoundException, InternalServerError]

    # Uploads an object to the specified path. Object sizes are limited to
    # 25 MB for standard upload availability and 10 MB for streaming upload
    # availability.
    rest_operation put_object, "PutObject", ::AWS::MediaStoreData::PutObjectRequest, ::AWS::MediaStoreData::PutObjectResponse, "PUT", "/{Path+}",
      path: {"/", URI.encode_path(AWS::Core::HttpField.to_label(::AWS.required_field!(input.path, "PutObjectRequest", "path")))}.join(""),
      body: input.body, content_type: "application/octet-stream",
      errors: [ContainerNotFoundException, InternalServerError],
      traits: {unsigned_payload: true, request_streaming: true}

    def list_items_pages(input : ListItemsRequest) : ::Iterator(ListItemsResponse)
      Paginators::ListItems.new(self, input)
    end

    define_kwargs_overload(:list_items_pages, ListItemsRequest, ::Iterator(ListItemsResponse))

    def list_items_each_item(input : ListItemsRequest) : ::Iterator(Item)
      list_items_pages(input).flat_map do |page|
        page.items || ::Array(Item?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_items_each_item, ListItemsRequest, ::Iterator(Item))
    OPERATIONS = {
      {name: :delete_object, input: DeleteObjectRequest, output: DeleteObjectResponse, kind: :request},
      {name: :describe_object, input: DescribeObjectRequest, output: DescribeObjectResponse, kind: :request},
      {name: :get_object, input: GetObjectRequest, output: GetObjectResponse, kind: :streaming},
      {name: :list_items, input: ListItemsRequest, output: ListItemsResponse, kind: :request},
      {name: :put_object, input: PutObjectRequest, output: PutObjectResponse, kind: :request},
    }
  end
end
