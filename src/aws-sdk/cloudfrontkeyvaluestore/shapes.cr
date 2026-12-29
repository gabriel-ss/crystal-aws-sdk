require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CloudFrontKeyValueStore
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource is not in expected state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class DeleteKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    # **Required.**
    # The key to delete.
    member key : ::String, "Key", ignore_serialize: true, required: true, http: {location: :label, wire: "Key"}

    # **Required.**
    # The current version (`ETag`) of the key value store that you are
    # deleting keys from, which you can get by using the
    # `DescribeKeyValueStore` API operation.
    member if_match : ::String, "IfMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end
  end

  # List item for keys to delete.
  class DeleteKeyRequestListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the key-value pair to be deleted.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  # Metadata information about a key value store.
  class DeleteKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of key-value pairs in the key value store after the successful
    # delete.
    member item_count : ::Int32, "ItemCount", required: true

    # **Required.**
    # Total size of the key value store after the successful delete, in
    # bytes.
    member total_size_in_bytes : ::Int64, "TotalSizeInBytes", required: true

    # **Required.**
    # The current version identifier of the key value store after the
    # successful delete.
    member e_tag : ::String, "ETag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  class DescribeKeyValueStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end
  end

  # Metadata information about a key value store.
  class DescribeKeyValueStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of key-value pairs in the key value store.
    member item_count : ::Int32, "ItemCount", required: true

    # **Required.**
    # Total size of the key value store in bytes.
    member total_size_in_bytes : ::Int64, "TotalSizeInBytes", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", required: true

    # **Required.**
    # Date and time when the key value store was created.
    member created : ::Time, "Created", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The version identifier for the current version of the key value store.
    member e_tag : ::String, "ETag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    # Date and time when the key-value pairs in the key value store was last
    # modified.
    member last_modified : ::Time, "LastModified", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the key value store.
    member status : ::String, "Status"

    # The reason why the key value store wasn't created.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  class GetKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    # **Required.**
    # The key to get.
    member key : ::String, "Key", ignore_serialize: true, required: true, http: {location: :label, wire: "Key"}

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end
  end

  # A key-value pair.
  class GetKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the key-value pair.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the key-value pair.
    member value : ::String, "Value", required: true

    # **Required.**
    # Number of key-value pairs in the key value store.
    member item_count : ::Int32, "ItemCount", required: true

    # **Required.**
    # Total size of the key value store in bytes.
    member total_size_in_bytes : ::Int64, "TotalSizeInBytes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", item_count="
      @item_count.inspect(io)
      io << ", total_size_in_bytes="
      @total_size_in_bytes.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    # If `nextToken` is returned in the response, there are more results
    # available. Make the next call using the returned token to retrieve the
    # next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # Maximum number of results that are returned per call. The default is
    # 10 and maximum allowed page is 50.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end
  end

  class ListKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If `nextToken` is returned in the response, there are more results
    # available. Make the next call using the returned token to retrieve the
    # next page.
    member next_token : ::String, "NextToken"

    # The key-value pairs.
    member items : ::Array(AWS::CloudFrontKeyValueStore::ListKeysResponseListItem), "Items"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A key-value pair.
  class ListKeysResponseListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the key-value pair.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the key-value pair.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A key-value pair.
  class PutKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key to put.
    member key : ::String, "Key", ignore_serialize: true, required: true, http: {location: :label, wire: "Key"}

    # **Required.**
    # The value to put.
    member value : ::String, "Value", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    # **Required.**
    # The current version (`ETag`) of the key value store that you are
    # putting keys into, which you can get by using the
    # `DescribeKeyValueStore` API operation.
    member if_match : ::String, "IfMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", kvs_arn="
      @kvs_arn.inspect(io)
      io << ", if_match="
      @if_match.inspect(io)
      io << ">"
    end
  end

  # List item for key-value pair to put.
  class PutKeyRequestListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the key-value pair list item to put.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for the key-value pair to put.
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Metadata information about a key value store.
  class PutKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of key-value pairs in the key value store after the successful
    # put.
    member item_count : ::Int32, "ItemCount", required: true

    # **Required.**
    # Total size of the key value store after the successful put, in bytes.
    member total_size_in_bytes : ::Int64, "TotalSizeInBytes", required: true

    # **Required.**
    # The current version identifier of the key value store after the
    # successful put.
    member e_tag : ::String, "ETag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Limit exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  class UpdateKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the key value store.
    member kvs_arn : ::String, "KvsARN", ignore_serialize: true, required: true, nonblank: true, http: {location: :label, wire: "KvsARN"}

    # **Required.**
    # The current version (`ETag`) of the key value store that you are
    # updating keys of, which you can get by using the
    # `DescribeKeyValueStore` API operation.
    member if_match : ::String, "IfMatch", ignore_serialize: true, required: true, http: {location: :header, wire: "If-Match"}

    # List of key-value pairs to put.
    member puts : ::Array(AWS::CloudFrontKeyValueStore::PutKeyRequestListItem), "Puts"

    # List of keys to delete.
    member deletes : ::Array(AWS::CloudFrontKeyValueStore::DeleteKeyRequestListItem), "Deletes"

    define_shape_methods

    def context_params : ::AWS::CloudFrontKeyValueStore::Client::EndpointParams
      ::AWS::CloudFrontKeyValueStore::Client::EndpointParams.new(
        kvs_arn: @kvs_arn,
      )
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kvs_arn="
      @kvs_arn.inspect(io)
      io << ", if_match="
      @if_match.inspect(io)
      io << ", puts="
      io << "[REDACTED]"
      io << ", deletes="
      @deletes.inspect(io)
      io << ">"
    end
  end

  # Metadata information about a key value store.
  class UpdateKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Number of key-value pairs in the key value store after the successful
    # update.
    member item_count : ::Int32, "ItemCount", required: true

    # **Required.**
    # Total size of the key value store after the successful update, in
    # bytes.
    member total_size_in_bytes : ::Int64, "TotalSizeInBytes", required: true

    # **Required.**
    # The current version identifier of the key value store after the
    # successful update.
    member e_tag : ::String, "ETag", ignore_serialize: true, required: true, http: {location: :header, wire: "ETag"}

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Validation failed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
