require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::MediaStoreData
  struct ContainerNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified container was not found for the specified account.
  class ContainerNotFoundException < ServiceError
    json_error ContainerNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path (including the file name) where the object is stored in the
    # container. Format: //
    member path : ::String, "Path", ignore_serialize: true, required: true, http: {location: :label, wire: "Path"}

    define_shape_methods
  end

  class DeleteObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path (including the file name) where the object is stored in the
    # container. Format: //
    member path : ::String, "Path", ignore_serialize: true, required: true, http: {location: :label, wire: "Path"}

    define_shape_methods
  end

  class DescribeObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ETag that represents a unique instance of the object.
    member e_tag : ::String, "ETag", ignore_serialize: true, http: {location: :header, wire: "ETag"}

    # The content type of the object.
    member content_type : ::String, "ContentType", ignore_serialize: true, http: {location: :header, wire: "Content-Type"}

    # The length of the object in bytes.
    member content_length : ::Int64, "ContentLength", ignore_serialize: true, http: {location: :header, wire: "Content-Length"}

    # An optional `CacheControl` header that allows the caller to control
    # the object's cache behavior. Headers can be passed in as specified in
    # the HTTP at
    # [https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9).
    #
    # Headers with a custom user-defined value are also accepted.
    member cache_control : ::String, "CacheControl", ignore_serialize: true, http: {location: :header, wire: "Cache-Control"}

    # The date and time that the object was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :header, wire: "Last-Modified"}

    define_shape_methods
  end

  class GetObjectRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path (including the file name) where the object is stored in the
    # container. Format: //
    #
    # For example, to upload the file `mlaw.avi` to the folder path
    # `premium\canada` in the container `movies`, enter the path
    # `premium/canada/mlaw.avi`.
    #
    # Do not include the container name in this path.
    #
    # If the path includes any folders that don't exist yet, the service
    # creates them. For example, suppose you have an existing `premium/usa`
    # subfolder. If you specify `premium/canada`, the service creates a
    # `canada` subfolder in the `premium` folder. You then have two
    # subfolders, `usa` and `canada`, in the `premium` folder.
    #
    # There is no correlation between the path to the source and the path
    # (folders) in the container in AWS Elemental MediaStore.
    #
    # For more information about folders and how they exist in a container,
    # see the [AWS Elemental MediaStore User
    # Guide](http://docs.aws.amazon.com/mediastore/latest/ug/).
    #
    # The file name is the name that is assigned to the file that you
    # upload. The file can have the same name inside and outside of AWS
    # Elemental MediaStore, or it can have the same name. The file name can
    # include or omit an extension.
    member path : ::String, "Path", ignore_serialize: true, required: true, http: {location: :label, wire: "Path"}

    # The range bytes of an object to retrieve. For more information about
    # the `Range` header, see
    # [http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.35](http://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.35).
    # AWS Elemental MediaStore ignores this header for partially uploaded
    # objects that have streaming upload availability.
    member range : ::String, "Range", ignore_serialize: true, http: {location: :header, wire: "Range"}

    define_shape_methods
  end

  class GetObjectResponse
    include ::JSON::Serializable

    # **Required.**
    # The HTML status code of the request. Status codes ranging from 200 to
    # 299 indicate success. All other status codes indicate the type of
    # error that occurred.
    @[::JSON::Field(key: "StatusCode", ignore_serialize: true)]
    @status_code : ::Int32? = 0
    define_field_accessors(status_code, ::Int32)

    # The bytes of the object.
    @[::JSON::Field(key: "Body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # An optional `CacheControl` header that allows the caller to control
    # the object's cache behavior. Headers can be passed in as specified in
    # the HTTP spec at
    # [https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9).
    #
    # Headers with a custom user-defined value are also accepted.
    @[::JSON::Field(key: "CacheControl", ignore_serialize: true)]
    @cache_control : ::String? = nil
    define_field_accessors(cache_control, ::String)

    # The range of bytes to retrieve.
    @[::JSON::Field(key: "ContentRange", ignore_serialize: true)]
    @content_range : ::String? = nil
    define_field_accessors(content_range, ::String)

    # The length of the object in bytes.
    @[::JSON::Field(key: "ContentLength", ignore_serialize: true)]
    @content_length : ::Int64? = nil
    define_field_accessors(content_length, ::Int64)

    # The content type of the object.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # The ETag that represents a unique instance of the object.
    @[::JSON::Field(key: "ETag", ignore_serialize: true)]
    @e_tag : ::String? = nil
    define_field_accessors(e_tag, ::String)

    # The date and time that the object was last modified.
    @[::JSON::Field(key: "LastModified", ignore_serialize: true, converter: AWS::JSON::EpochSecondsConverter)]
    @last_modified : ::Time? = nil
    define_field_accessors(last_modified, ::Time)

    def initialize(
      @status_code : ::Int32? = 0,
      @body : ::IO? = nil,
      @cache_control : ::String? = nil,
      @content_range : ::String? = nil,
      @content_length : ::Int64? = nil,
      @content_type : ::String? = nil,
      @e_tag : ::String? = nil,
      @last_modified : ::Time? = nil,
    )
    end

    def correct_required_defaults! : Nil
      @status_code = 0 if @status_code.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.status_code = response.status_code
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.cache_control = AWS::Core::HttpField.from_header(response.headers["Cache-Control"]?, ::String)
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.content_length = AWS::Core::HttpField.from_header(response.headers["Content-Length"]?, ::Int64)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.e_tag = AWS::Core::HttpField.from_header(response.headers["ETag"]?, ::String)
      result.last_modified = AWS::Core::HttpField.from_header(response.headers["Last-Modified"]?, ::Time)
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.status_code = response.status_code
      result.cache_control = AWS::Core::HttpField.from_header(response.headers["Cache-Control"]?, ::String)
      result.content_range = AWS::Core::HttpField.from_header(response.headers["Content-Range"]?, ::String)
      result.content_length = AWS::Core::HttpField.from_header(response.headers["Content-Length"]?, ::Int64)
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.e_tag = AWS::Core::HttpField.from_header(response.headers["ETag"]?, ::String)
      result.last_modified = AWS::Core::HttpField.from_header(response.headers["Last-Modified"]?, ::Time)
      result
    end
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "Message"
  end

  # A metadata entry for a folder or object.
  class Item
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the item.
    member name : ::String, "Name"

    # The item type (folder or object).
    member type_ : (AWS::MediaStoreData::ItemType | ::String), "Type", converter: AWS::MediaStoreData::Converters::ItemType

    # The ETag that represents a unique instance of the item.
    member e_tag : ::String, "ETag"

    # The date and time that the item was last modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The content type of the item.
    member content_type : ::String, "ContentType"

    # The length of the item in bytes.
    member content_length : ::Int64, "ContentLength"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaStoreData::ItemType, ItemType,
    {Object, "OBJECT", ""},
    {Folder, "FOLDER", ""},
  )

  class ListItemsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The path in the container from which to retrieve items. Format: //
    member path : ::String, "Path", ignore_serialize: true, http: {location: :query, wire: "Path"}

    # The maximum number of results to return per API request. For example,
    # you submit a `ListItems` request with `MaxResults` set at 500.
    # Although 2,000 items match your request, the service returns no more
    # than the first 500 items. (The service also returns a `NextToken`
    # value that you can use to fetch the next batch of results.) The
    # service might return fewer results than the `MaxResults` value.
    #
    # If `MaxResults` is not included in the request, the service defaults
    # to pagination with a maximum of 1,000 results per page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    # The token that identifies which batch of results that you want to see.
    # For example, you submit a `ListItems` request with `MaxResults` set at
    # 500. The service returns the first batch of results (up to 500) and a
    # `NextToken` value. To see the next batch of results, you can submit
    # the `ListItems` request a second time and specify the `NextToken`
    # value.
    #
    # Tokens expire after 15 minutes.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    define_shape_methods
  end

  class ListItemsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metadata entries for the folders and objects at the requested
    # path.
    member items : ::Array(AWS::MediaStoreData::Item), "Items"

    # The token that can be used in a request to view the next set of
    # results. For example, you submit a `ListItems` request that matches
    # 2,000 items with `MaxResults` set at 500. The service returns the
    # first batch of results (up to 500) and a `NextToken` value that can be
    # used to fetch the next batch of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct ObjectNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Could not perform an operation on an object that does not exist.
  class ObjectNotFoundException < ServiceError
    json_error ObjectNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  class PutObjectRequest
    include ::JSON::Serializable

    # **Required.**
    # The bytes to be stored.
    @[::JSON::Field(key: "Body", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @body : ::IO? = nil
    define_field_accessors(body, ::IO)

    # **Required.**
    # The path (including the file name) where the object is stored in the
    # container. Format: //
    #
    # For example, to upload the file `mlaw.avi` to the folder path
    # `premium\canada` in the container `movies`, enter the path
    # `premium/canada/mlaw.avi`.
    #
    # Do not include the container name in this path.
    #
    # If the path includes any folders that don't exist yet, the service
    # creates them. For example, suppose you have an existing `premium/usa`
    # subfolder. If you specify `premium/canada`, the service creates a
    # `canada` subfolder in the `premium` folder. You then have two
    # subfolders, `usa` and `canada`, in the `premium` folder.
    #
    # There is no correlation between the path to the source and the path
    # (folders) in the container in AWS Elemental MediaStore.
    #
    # For more information about folders and how they exist in a container,
    # see the [AWS Elemental MediaStore User
    # Guide](http://docs.aws.amazon.com/mediastore/latest/ug/).
    #
    # The file name is the name that is assigned to the file that you
    # upload. The file can have the same name inside and outside of AWS
    # Elemental MediaStore, or it can have the same name. The file name can
    # include or omit an extension.
    @[::JSON::Field(key: "Path", ignore_serialize: true)]
    @path : ::String? = nil
    define_field_accessors(path, ::String)

    # The content type of the object.
    @[::JSON::Field(key: "ContentType", ignore_serialize: true)]
    @content_type : ::String? = nil
    define_field_accessors(content_type, ::String)

    # An optional `CacheControl` header that allows the caller to control
    # the object's cache behavior. Headers can be passed in as specified in
    # the HTTP at
    # [https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9](https://www.w3.org/Protocols/rfc2616/rfc2616-sec14.html#sec14.9).
    #
    # Headers with a custom user-defined value are also accepted.
    @[::JSON::Field(key: "CacheControl", ignore_serialize: true)]
    @cache_control : ::String? = nil
    define_field_accessors(cache_control, ::String)

    # Indicates the storage class of a `Put` request. Defaults to
    # high-performance temporal storage class, and objects are persisted
    # into durable storage shortly after being received.
    @[::JSON::Field(key: "StorageClass", ignore_serialize: true, converter: AWS::MediaStoreData::Converters::StorageClass)]
    @storage_class : (AWS::MediaStoreData::StorageClass | ::String)? = nil
    define_field_accessors(storage_class, (AWS::MediaStoreData::StorageClass | ::String))

    # Indicates the availability of an object while it is still uploading.
    # If the value is set to `streaming`, the object is available for
    # downloading after some initial buffering but before the object is
    # uploaded completely. If the value is set to `standard`, the object is
    # available for downloading only when it is uploaded completely. The
    # default value for this header is `standard`.
    #
    # To use this header, you must also set the HTTP `Transfer-Encoding`
    # header to `chunked`.
    @[::JSON::Field(key: "UploadAvailability", ignore_serialize: true, converter: AWS::MediaStoreData::Converters::UploadAvailability)]
    @upload_availability : (AWS::MediaStoreData::UploadAvailability | ::String)? = nil
    define_field_accessors(upload_availability, (AWS::MediaStoreData::UploadAvailability | ::String))

    def initialize(
      @body : ::IO? = nil,
      @path : ::String? = nil,
      @content_type : ::String? = nil,
      @cache_control : ::String? = nil,
      @storage_class : (AWS::MediaStoreData::StorageClass | ::String)? = nil,
      @upload_availability : (AWS::MediaStoreData::UploadAvailability | ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __content_type = @content_type
      headers.add("Content-Type", AWS::Core::HttpField.to_header(__content_type)) unless __content_type.nil?
      __cache_control = @cache_control
      headers.add("Cache-Control", AWS::Core::HttpField.to_header(__cache_control)) unless __cache_control.nil?
      __storage_class = @storage_class
      headers.add("x-amz-storage-class", AWS::Core::HttpField.to_header(__storage_class)) unless __storage_class.nil?
      __upload_availability = @upload_availability
      headers.add("x-amz-upload-availability", AWS::Core::HttpField.to_header(__upload_availability)) unless __upload_availability.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("PutObjectRequest", "body") if @body.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutObjectRequest", "path") if @path.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.body = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.cache_control = AWS::Core::HttpField.from_header(response.headers["Cache-Control"]?, ::String)
      result.storage_class = AWS::Core::HttpField.from_header(response.headers["x-amz-storage-class"]?, (AWS::MediaStoreData::StorageClass | ::String))
      result.upload_availability = AWS::Core::HttpField.from_header(response.headers["x-amz-upload-availability"]?, (AWS::MediaStoreData::UploadAvailability | ::String))
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.body = __body_io
      result.content_type = AWS::Core::HttpField.from_header(response.headers["Content-Type"]?, ::String)
      result.cache_control = AWS::Core::HttpField.from_header(response.headers["Cache-Control"]?, ::String)
      result.storage_class = AWS::Core::HttpField.from_header(response.headers["x-amz-storage-class"]?, (AWS::MediaStoreData::StorageClass | ::String))
      result.upload_availability = AWS::Core::HttpField.from_header(response.headers["x-amz-upload-availability"]?, (AWS::MediaStoreData::UploadAvailability | ::String))
      result
    end
  end

  class PutObjectResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SHA256 digest of the object that is persisted.
    member content_sha256 : ::String, "ContentSHA256"

    # Unique identifier of the object in the container.
    member e_tag : ::String, "ETag"

    # The storage class where the object was persisted. The class should be
    # “Temporal”.
    member storage_class : (AWS::MediaStoreData::StorageClass | ::String), "StorageClass", converter: AWS::MediaStoreData::Converters::StorageClass

    define_shape_methods
  end

  struct RequestedRangeNotSatisfiableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested content range is not valid.
  class RequestedRangeNotSatisfiableException < ServiceError
    json_error RequestedRangeNotSatisfiableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::MediaStoreData::StorageClass, StorageClass,
    {Temporal, "TEMPORAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::MediaStoreData::UploadAvailability, UploadAvailability,
    {Standard, "STANDARD", ""},
    {Streaming, "STREAMING", ""},
  )
end
