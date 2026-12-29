require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::CloudFrontKeyValueStore
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("cloudfront-keyvaluestore", config, sdk_id: "CloudFront KeyValueStore")
    end

    # Deletes the key-value pair specified by the key.
    rest_operation delete_key, "DeleteKey", ::AWS::CloudFrontKeyValueStore::DeleteKeyRequest, ::AWS::CloudFrontKeyValueStore::DeleteKeyResponse, "DELETE", "/key-value-stores/{KvsARN}/keys/{Key}", path_shape: "DeleteKeyRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      endpoint_params: input.context_params

    # Returns metadata information about the key value store.
    rest_operation describe_key_value_store, "DescribeKeyValueStore", ::AWS::CloudFrontKeyValueStore::DescribeKeyValueStoreRequest, ::AWS::CloudFrontKeyValueStore::DescribeKeyValueStoreResponse, "GET", "/key-value-stores/{KvsARN}", path_shape: "DescribeKeyValueStoreRequest", decode: :response,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Returns a key-value pair.
    rest_operation get_key, "GetKey", ::AWS::CloudFrontKeyValueStore::GetKeyRequest, ::AWS::CloudFrontKeyValueStore::GetKeyResponse, "GET", "/key-value-stores/{KvsARN}/keys/{Key}", path_shape: "GetKeyRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true},
      endpoint_params: input.context_params

    # Returns a list of key-value pairs.
    rest_operation list_keys, "ListKeys", ::AWS::CloudFrontKeyValueStore::ListKeysRequest, ::AWS::CloudFrontKeyValueStore::ListKeysResponse, "GET", "/key-value-stores/{KvsARN}/keys", path_shape: "ListKeysRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ValidationException],
      traits: {response_contains_sensitive: true},
      endpoint_params: input.context_params

    # Creates a new key-value pair or replaces the value of an existing key.
    rest_operation put_key, "PutKey", ::AWS::CloudFrontKeyValueStore::PutKeyRequest, ::AWS::CloudFrontKeyValueStore::PutKeyResponse, "PUT", "/key-value-stores/{KvsARN}/keys/{Key}", path_shape: "PutKeyRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      endpoint_params: input.context_params

    # Puts or deletes multiple key-value pairs in a single, all-or-nothing
    # operation.
    rest_operation update_keys, "UpdateKeys", ::AWS::CloudFrontKeyValueStore::UpdateKeysRequest, ::AWS::CloudFrontKeyValueStore::UpdateKeysResponse, "POST", "/key-value-stores/{KvsARN}/keys", path_shape: "UpdateKeysRequest", decode: :response,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      endpoint_params: input.context_params

    def list_keys_pages(input : ListKeysRequest) : ::Iterator(ListKeysResponse)
      Paginators::ListKeys.new(self, input)
    end

    define_kwargs_overload(:list_keys_pages, ListKeysRequest, ::Iterator(ListKeysResponse))

    def list_keys_each_item(input : ListKeysRequest) : ::Iterator(ListKeysResponseListItem)
      list_keys_pages(input).flat_map do |page|
        page.items || ::Array(ListKeysResponseListItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_keys_each_item, ListKeysRequest, ::Iterator(ListKeysResponseListItem))
    OPERATIONS = {
      {name: :delete_key, input: DeleteKeyRequest, output: DeleteKeyResponse, kind: :request},
      {name: :describe_key_value_store, input: DescribeKeyValueStoreRequest, output: DescribeKeyValueStoreResponse, kind: :request},
      {name: :get_key, input: GetKeyRequest, output: GetKeyResponse, kind: :request},
      {name: :list_keys, input: ListKeysRequest, output: ListKeysResponse, kind: :request},
      {name: :put_key, input: PutKeyRequest, output: PutKeyResponse, kind: :request},
      {name: :update_keys, input: UpdateKeysRequest, output: UpdateKeysResponse, kind: :request},
    }
  end
end
