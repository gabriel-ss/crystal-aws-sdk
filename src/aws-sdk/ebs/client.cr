require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::EBS
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("ebs", config, sdk_id: "EBS")
    end

    # Seals and completes the snapshot after all of the required blocks of
    # data have been written to it. Completing the snapshot changes the
    # status to `completed`. You cannot write new blocks to a snapshot after
    # it has been completed.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation complete_snapshot, "CompleteSnapshot", ::AWS::EBS::CompleteSnapshotRequest, ::AWS::EBS::CompleteSnapshotResponse, "POST", "/snapshots/completion/{SnapshotId}", path_shape: "CompleteSnapshotRequest",
      errors: [AccessDeniedException, InternalServerException, RequestThrottledException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException]

    # Returns the data in a block in an Amazon Elastic Block Store snapshot.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    def get_snapshot_block(input : GetSnapshotBlockRequest, &__user_block : GetSnapshotBlockResponse ->) : Nil
      input.validate! if @config.validate_input?
      path = {"/snapshots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.snapshot_id, "GetSnapshotBlockRequest", "snapshot_id"))), "/blocks/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.block_index, "GetSnapshotBlockRequest", "block_index")))}.join("")
      headers = input.make_headers
      body = nil
      stream_exec("GET", path, "GetSnapshotBlock", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::EBS::Client::EndpointParams.new, static_endpoint_params: ::AWS::EBS::Client::EndpointParams.new) do |__response|
        if __response.success?
          __user_block.call(GetSnapshotBlockResponse.from_streaming_response(__response))
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "RequestThrottledException"     then raise RequestThrottledException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
    end

    define_kwargs_overload_with_block(:get_snapshot_block, ::AWS::EBS::GetSnapshotBlockRequest, ::AWS::EBS::GetSnapshotBlockResponse)

    def get_snapshot_block(input : GetSnapshotBlockRequest) : GetSnapshotBlockResponse
      input.validate! if @config.validate_input?
      path = {"/snapshots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.snapshot_id, "GetSnapshotBlockRequest", "snapshot_id"))), "/blocks/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.block_index, "GetSnapshotBlockRequest", "block_index")))}.join("")
      headers = input.make_headers
      body = nil
      __captured : GetSnapshotBlockResponse? = nil
      stream_exec("GET", path, "GetSnapshotBlock", headers, body, input.make_params, content_type: nil, traits: AWS::Middleware::OperationTraits.new(response_contains_sensitive: true, response_streaming: true), endpoint_params: ::AWS::EBS::Client::EndpointParams.new, static_endpoint_params: ::AWS::EBS::Client::EndpointParams.new) do |__response|
        if __response.success?
          __resp = GetSnapshotBlockResponse.from_streaming_response(__response)
          if __body = __resp.block_data
            __buf = ::IO::Memory.new
            ::IO.copy(__body, __buf)
            __buf.rewind
            __resp.block_data = __buf
          end
          __captured = __resp
        else
          __err_body = __response.body_io?.try(&.gets_to_end) || ""
          case get_error_model(__response, __err_body)
          when "AccessDeniedException"         then raise AccessDeniedException.from_response(__response, __err_body)
          when "InternalServerException"       then raise InternalServerException.from_response(__response, __err_body)
          when "RequestThrottledException"     then raise RequestThrottledException.from_response(__response, __err_body)
          when "ResourceNotFoundException"     then raise ResourceNotFoundException.from_response(__response, __err_body)
          when "ServiceQuotaExceededException" then raise ServiceQuotaExceededException.from_response(__response, __err_body)
          when "ValidationException"           then raise ValidationException.from_response(__response, __err_body)
          else                                      raise ServiceError.from_response(__response, __err_body)
          end
        end
      end
      __captured.not_nil!
    end

    define_kwargs_overload(:get_snapshot_block, ::AWS::EBS::GetSnapshotBlockRequest, ::AWS::EBS::GetSnapshotBlockResponse)

    # The request this operation would send, unsent; used by the
    # presigner (`enable_presigning_for`).
    protected def _get_snapshot_block_request_parts(input : GetSnapshotBlockRequest) : ::AWS::PreparedRequest(::AWS::EBS::Client::EndpointParams)
      input.validate! if @config.validate_input?
      path = {"/snapshots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.snapshot_id, "GetSnapshotBlockRequest", "snapshot_id"))), "/blocks/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.block_index, "GetSnapshotBlockRequest", "block_index")))}.join("")
      ::AWS::PreparedRequest(::AWS::EBS::Client::EndpointParams).new(
        http_method: "GET",
        operation_name: "GetSnapshotBlock",
        path: path,
        headers: input.make_headers,
        params: (input.make_params || ::URI::Params.new),
        endpoint_params: ::AWS::EBS::Client::EndpointParams.new,
        body: nil,
      )
    end

    # Returns information about the blocks that are different between two
    # Amazon Elastic Block Store snapshots of the same volume/snapshot
    # lineage.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation list_changed_blocks, "ListChangedBlocks", ::AWS::EBS::ListChangedBlocksRequest, ::AWS::EBS::ListChangedBlocksResponse, "GET", "/snapshots/{SecondSnapshotId}/changedblocks", path_shape: "ListChangedBlocksRequest",
      errors: [AccessDeniedException, InternalServerException, RequestThrottledException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns information about the blocks in an Amazon Elastic Block Store
    # snapshot.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation list_snapshot_blocks, "ListSnapshotBlocks", ::AWS::EBS::ListSnapshotBlocksRequest, ::AWS::EBS::ListSnapshotBlocksResponse, "GET", "/snapshots/{SnapshotId}/blocks", path_shape: "ListSnapshotBlocksRequest",
      errors: [AccessDeniedException, InternalServerException, RequestThrottledException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Writes a block of data to a snapshot. If the specified block contains
    # data, the existing data is overwritten. The target snapshot must be in
    # the `pending` state.
    #
    # Data written to a snapshot must be aligned with 512-KiB sectors.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation put_snapshot_block, "PutSnapshotBlock", ::AWS::EBS::PutSnapshotBlockRequest, ::AWS::EBS::PutSnapshotBlockResponse, "PUT", "/snapshots/{SnapshotId}/blocks/{BlockIndex}",
      path: {"/snapshots/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.snapshot_id, "PutSnapshotBlockRequest", "snapshot_id"))), "/blocks/", URI.encode_path_segment(AWS::Core::HttpField.to_label(::AWS.required_field!(input.block_index, "PutSnapshotBlockRequest", "block_index")))}.join(""), decode: :response,
      body: input.block_data, content_type: "application/octet-stream",
      errors: [AccessDeniedException, InternalServerException, RequestThrottledException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {unsigned_payload: true, request_streaming: true}

    # Creates a new Amazon EBS snapshot. The new snapshot enters the
    # `pending` state after the request completes.
    #
    # After creating the snapshot, use
    # [PutSnapshotBlock](https://docs.aws.amazon.com/ebs/latest/APIReference/API_PutSnapshotBlock.html)
    # to write blocks of data to the snapshot.
    #
    # **Note:**
    #
    # You should always retry requests that receive server (`5xx`) error
    # responses, and `ThrottlingException` and `RequestThrottledException`
    # client error responses. For more information see [Error
    # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    rest_operation start_snapshot, "StartSnapshot", ::AWS::EBS::StartSnapshotRequest, ::AWS::EBS::StartSnapshotResponse, "POST", "/snapshots",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConcurrentLimitExceededException, ConflictException, InternalServerException, RequestThrottledException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    def list_changed_blocks_pages(input : ListChangedBlocksRequest) : ::Iterator(ListChangedBlocksResponse)
      Paginators::ListChangedBlocks.new(self, input)
    end

    define_kwargs_overload(:list_changed_blocks_pages, ListChangedBlocksRequest, ::Iterator(ListChangedBlocksResponse))

    def list_changed_blocks_each_item(input : ListChangedBlocksRequest) : ::Iterator(ChangedBlock)
      list_changed_blocks_pages(input).flat_map do |page|
        page.changed_blocks || ::Array(ChangedBlock?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_changed_blocks_each_item, ListChangedBlocksRequest, ::Iterator(ChangedBlock))

    def list_snapshot_blocks_pages(input : ListSnapshotBlocksRequest) : ::Iterator(ListSnapshotBlocksResponse)
      Paginators::ListSnapshotBlocks.new(self, input)
    end

    define_kwargs_overload(:list_snapshot_blocks_pages, ListSnapshotBlocksRequest, ::Iterator(ListSnapshotBlocksResponse))

    def list_snapshot_blocks_each_item(input : ListSnapshotBlocksRequest) : ::Iterator(Block)
      list_snapshot_blocks_pages(input).flat_map do |page|
        page.blocks || ::Array(Block?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_snapshot_blocks_each_item, ListSnapshotBlocksRequest, ::Iterator(Block))
    OPERATIONS = {
      {name: :complete_snapshot, input: CompleteSnapshotRequest, output: CompleteSnapshotResponse, kind: :request},
      {name: :get_snapshot_block, input: GetSnapshotBlockRequest, output: GetSnapshotBlockResponse, kind: :streaming},
      {name: :list_changed_blocks, input: ListChangedBlocksRequest, output: ListChangedBlocksResponse, kind: :request},
      {name: :list_snapshot_blocks, input: ListSnapshotBlocksRequest, output: ListSnapshotBlocksResponse, kind: :request},
      {name: :put_snapshot_block, input: PutSnapshotBlockRequest, output: PutSnapshotBlockResponse, kind: :request},
      {name: :start_snapshot, input: StartSnapshotRequest, output: StartSnapshotResponse, kind: :request},
    }
  end
end
