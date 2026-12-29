require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EBS
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason for the exception.
    member reason : (AWS::EBS::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::EBS::Converters::AccessDeniedExceptionReason

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {UnauthorizedAccount, "UNAUTHORIZED_ACCOUNT", ""},
    {DependencyAccessDenied, "DEPENDENCY_ACCESS_DENIED", ""},
  )

  # A block of data in an Amazon Elastic Block Store snapshot.
  class Block
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The block index.
    member block_index : ::Int32, "BlockIndex"

    # The block token for the block index.
    member block_token : ::String, "BlockToken"

    define_shape_methods
  end

  # A block of data in an Amazon Elastic Block Store snapshot that is
  # different from another snapshot of the same volume/snapshot lineage.
  class ChangedBlock
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The block index.
    member block_index : ::Int32, "BlockIndex"

    # The block token for the block index of the `FirstSnapshotId` specified
    # in the `ListChangedBlocks` operation. This value is absent if the
    # first snapshot does not have the changed block that is on the second
    # snapshot.
    member first_block_token : ::String, "FirstBlockToken"

    # The block token for the block index of the `SecondSnapshotId`
    # specified in the `ListChangedBlocks` operation.
    member second_block_token : ::String, "SecondBlockToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " block_index="
      io << "[REDACTED]"
      io << ", first_block_token="
      io << "[REDACTED]"
      io << ", second_block_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::ChecksumAggregationMethod, ChecksumAggregationMethod,
    {ChecksumAggregationLinear, "LINEAR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EBS::ChecksumAlgorithm, ChecksumAlgorithm,
    {ChecksumAlgorithmSha256, "SHA256", ""},
  )

  class CompleteSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the snapshot.
    member snapshot_id : ::String, "SnapshotId", ignore_serialize: true, required: true, http: {location: :label, wire: "SnapshotId"}

    # **Required.**
    # The number of blocks that were written to the snapshot.
    member changed_blocks_count : ::Int32, "ChangedBlocksCount", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amz-ChangedBlocksCount"}

    # An aggregated Base-64 SHA256 checksum based on the checksums of each
    # written block.
    #
    # To generate the aggregated checksum using the linear aggregation
    # method, arrange the checksums for each written block in ascending
    # order of their block index, concatenate them to form a single string,
    # and then generate the checksum on the entire string using the SHA256
    # algorithm.
    member checksum : ::String, "Checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-Checksum"}

    # The algorithm used to generate the checksum. Currently, the only
    # supported algorithm is `SHA256`.
    member checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String), "ChecksumAlgorithm", converter: AWS::EBS::Converters::ChecksumAlgorithm, ignore_serialize: true, http: {location: :header, wire: "x-amz-Checksum-Algorithm"}

    # The aggregation method used to generate the checksum. Currently, the
    # only supported aggregation method is `LINEAR`.
    member checksum_aggregation_method : (AWS::EBS::ChecksumAggregationMethod | ::String), "ChecksumAggregationMethod", converter: AWS::EBS::Converters::ChecksumAggregationMethod, ignore_serialize: true, http: {location: :header, wire: "x-amz-Checksum-Aggregation-Method"}

    define_shape_methods
  end

  class CompleteSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the snapshot.
    member status : (AWS::EBS::Status | ::String), "Status", converter: AWS::EBS::Converters::Status

    define_shape_methods
  end

  struct ConcurrentLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You have reached the limit for concurrent API requests. For more
  # information, see [Optimizing performance of the EBS direct
  # APIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-accessing-snapshot.html#ebsapi-performance)
  # in the *Amazon Elastic Compute Cloud User Guide*.
  class ConcurrentLimitExceededException < ServiceError
    json_error ConcurrentLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request uses the same client token as a previous, but non-identical
  # request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class GetSnapshotBlockRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the snapshot containing the block from which to get data.
    #
    # **Important:**
    #
    # If the specified snapshot is encrypted, you must have permission to
    # use the KMS key that was used to encrypt the snapshot. For more
    # information, see [Using
    # encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapis-using-encryption.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member snapshot_id : ::String, "SnapshotId", ignore_serialize: true, required: true, http: {location: :label, wire: "SnapshotId"}

    # **Required.**
    # The block index of the block in which to read the data. A block index
    # is a logical index in units of `512` KiB blocks. To identify the block
    # index, divide the logical offset of the data in the logical volume by
    # the block size (logical offset of data/`524288`). The logical offset
    # of the data must be `512` KiB aligned.
    member block_index : ::Int32, "BlockIndex", ignore_serialize: true, required: true, http: {location: :label, wire: "BlockIndex"}

    # **Required.**
    # The block token of the block from which to get data. You can obtain
    # the `BlockToken` by running the `ListChangedBlocks` or
    # `ListSnapshotBlocks` operations.
    member block_token : ::String, "BlockToken", ignore_serialize: true, required: true, http: {location: :query, wire: "blockToken"}

    define_shape_methods
  end

  class GetSnapshotBlockResponse
    include ::JSON::Serializable

    # The size of the data in the block.
    @[::JSON::Field(key: "DataLength", ignore_serialize: true)]
    @data_length : ::Int32? = nil
    define_field_accessors(data_length, ::Int32)

    # The data content of the block.
    @[::JSON::Field(key: "BlockData", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @block_data : ::IO? = nil
    define_field_accessors(block_data, ::IO)

    # The checksum generated for the block, which is Base64 encoded.
    @[::JSON::Field(key: "Checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    # The algorithm used to generate the checksum for the block, such as
    # SHA256.
    @[::JSON::Field(key: "ChecksumAlgorithm", ignore_serialize: true, converter: AWS::EBS::Converters::ChecksumAlgorithm)]
    @checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String)? = nil
    define_field_accessors(checksum_algorithm, (AWS::EBS::ChecksumAlgorithm | ::String))

    def initialize(
      @data_length : ::Int32? = nil,
      @block_data : ::IO? = nil,
      @checksum : ::String? = nil,
      @checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.data_length = AWS::Core::HttpField.from_header(response.headers["x-amz-Data-Length"]?, ::Int32)
      result.block_data = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum"]?, ::String)
      result.checksum_algorithm = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum-Algorithm"]?, (AWS::EBS::ChecksumAlgorithm | ::String))
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.block_data = __body_io
      result.data_length = AWS::Core::HttpField.from_header(response.headers["x-amz-Data-Length"]?, ::Int32)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum"]?, ::String)
      result.checksum_algorithm = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum-Algorithm"]?, (AWS::EBS::ChecksumAlgorithm | ::String))
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_length="
      @data_length.inspect(io)
      io << ", block_data="
      io << "[REDACTED]"
      io << ", checksum="
      @checksum.inspect(io)
      io << ", checksum_algorithm="
      @checksum_algorithm.inspect(io)
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal error has occurred. For more information see [Error
  # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html).
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListChangedBlocksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the first snapshot to use for the comparison.
    #
    # **Important:**
    #
    # The `FirstSnapshotID` parameter must be specified with a
    # `SecondSnapshotId` parameter; otherwise, an error occurs.
    member first_snapshot_id : ::String, "FirstSnapshotId", ignore_serialize: true, http: {location: :query, wire: "firstSnapshotId"}

    # **Required.**
    # The ID of the second snapshot to use for the comparison.
    #
    # **Important:**
    #
    # The `SecondSnapshotId` parameter must be specified with a
    # `FirstSnapshotID` parameter; otherwise, an error occurs.
    member second_snapshot_id : ::String, "SecondSnapshotId", ignore_serialize: true, required: true, http: {location: :label, wire: "SecondSnapshotId"}

    # The token to request the next page of results.
    #
    # If you specify **NextToken**, then **StartingBlockIndex** is ignored.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "pageToken"}

    # The maximum number of blocks to be returned by the request.
    #
    # Even if additional blocks can be retrieved from the snapshot, the
    # request can return less blocks than **MaxResults** or an empty array
    # of blocks.
    #
    # To retrieve the next set of blocks from the snapshot, make another
    # request with the returned **NextToken** value. The value of
    # **NextToken** is `null` when there are no more blocks to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The block index from which the comparison should start.
    #
    # The list in the response will start from this block index or the next
    # valid block index in the snapshots.
    #
    # If you specify **NextToken**, then **StartingBlockIndex** is ignored.
    member starting_block_index : ::Int32, "StartingBlockIndex", ignore_serialize: true, http: {location: :query, wire: "startingBlockIndex"}

    define_shape_methods
  end

  class ListChangedBlocksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects containing information about the changed blocks.
    member changed_blocks : ::Array(AWS::EBS::ChangedBlock), "ChangedBlocks"

    # The time when the `BlockToken` expires.
    member expiry_time : ::Time, "ExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The size of the volume in GB.
    member volume_size : ::Int64, "VolumeSize"

    # The size of the blocks in the snapshot, in bytes.
    member block_size : ::Int32, "BlockSize"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " changed_blocks="
      io << "[REDACTED]"
      io << ", expiry_time="
      @expiry_time.inspect(io)
      io << ", volume_size="
      @volume_size.inspect(io)
      io << ", block_size="
      @block_size.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSnapshotBlocksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the snapshot from which to get block indexes and block
    # tokens.
    member snapshot_id : ::String, "SnapshotId", ignore_serialize: true, required: true, http: {location: :label, wire: "SnapshotId"}

    # The token to request the next page of results.
    #
    # If you specify **NextToken**, then **StartingBlockIndex** is ignored.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "pageToken"}

    # The maximum number of blocks to be returned by the request.
    #
    # Even if additional blocks can be retrieved from the snapshot, the
    # request can return less blocks than **MaxResults** or an empty array
    # of blocks.
    #
    # To retrieve the next set of blocks from the snapshot, make another
    # request with the returned **NextToken** value. The value of
    # **NextToken** is `null` when there are no more blocks to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The block index from which the list should start. The list in the
    # response will start from this block index or the next valid block
    # index in the snapshot.
    #
    # If you specify **NextToken**, then **StartingBlockIndex** is ignored.
    member starting_block_index : ::Int32, "StartingBlockIndex", ignore_serialize: true, http: {location: :query, wire: "startingBlockIndex"}

    define_shape_methods
  end

  class ListSnapshotBlocksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of objects containing information about the blocks.
    member blocks : ::Array(AWS::EBS::Block), "Blocks"

    # The time when the `BlockToken` expires.
    member expiry_time : ::Time, "ExpiryTime", converter: AWS::JSON::EpochSecondsConverter

    # The size of the volume in GB.
    member volume_size : ::Int64, "VolumeSize"

    # The size of the blocks in the snapshot, in bytes.
    member block_size : ::Int32, "BlockSize"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blocks="
      io << "[REDACTED]"
      io << ", expiry_time="
      @expiry_time.inspect(io)
      io << ", volume_size="
      @volume_size.inspect(io)
      io << ", block_size="
      @block_size.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class PutSnapshotBlockRequest
    include ::JSON::Serializable

    # **Required.**
    # The ID of the snapshot.
    #
    # **Important:**
    #
    # If the specified snapshot is encrypted, you must have permission to
    # use the KMS key that was used to encrypt the snapshot. For more
    # information, see [Using
    # encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapis-using-encryption.html)
    # in the *Amazon Elastic Compute Cloud User Guide*..
    @[::JSON::Field(key: "SnapshotId", ignore_serialize: true)]
    @snapshot_id : ::String? = nil
    define_field_accessors(snapshot_id, ::String)

    # **Required.**
    # The block index of the block in which to write the data. A block index
    # is a logical 	index in units of `512` KiB blocks. To identify the
    # block index, divide 	the logical offset of the data in the logical
    # volume by the block size (logical offset of 	data/`524288`). The
    # logical offset of the data must be `512` 	KiB aligned.
    @[::JSON::Field(key: "BlockIndex", ignore_serialize: true)]
    @block_index : ::Int32? = nil
    define_field_accessors(block_index, ::Int32)

    # **Required.**
    # The data to write to the block.
    #
    # The block data is not signed as part of the Signature Version 4
    # signing process. As a result, you must generate and provide a
    # Base64-encoded SHA256 checksum for the block data using the
    # **x-amz-Checksum** header. Also, you 	must specify the checksum
    # algorithm using the **x-amz-Checksum-Algorithm** 	header. The checksum
    # that you provide is part of the Signature Version 4 signing process.
    # 	It is validated against a checksum generated by Amazon EBS to ensure
    # the validity and authenticity 	of the data. If the checksums do not
    # correspond, the request fails. For more information, 	see [Using
    # checksums with the EBS direct
    # APIs](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-accessing-snapshot.html#ebsapis-using-checksums)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    @[::JSON::Field(key: "BlockData", ignore_serialize: true, converter: AWS::JSON::Base64IOConverter)]
    @block_data : ::IO? = nil
    define_field_accessors(block_data, ::IO)

    # **Required.**
    # The size of the data to write to the block, in bytes. Currently, the
    # only supported size is `524288` bytes.
    #
    # Valid values: `524288`
    @[::JSON::Field(key: "DataLength", ignore_serialize: true)]
    @data_length : ::Int32? = nil
    define_field_accessors(data_length, ::Int32)

    # The progress of the write process, as a percentage.
    @[::JSON::Field(key: "Progress", ignore_serialize: true)]
    @progress : ::Int32? = nil
    define_field_accessors(progress, ::Int32)

    # **Required.**
    # A Base64-encoded SHA256 checksum of the data. Only SHA256 checksums
    # are supported.
    @[::JSON::Field(key: "Checksum", ignore_serialize: true)]
    @checksum : ::String? = nil
    define_field_accessors(checksum, ::String)

    # **Required.**
    # The algorithm used to generate the checksum. Currently, the only
    # supported algorithm is `SHA256`.
    @[::JSON::Field(key: "ChecksumAlgorithm", ignore_serialize: true, converter: AWS::EBS::Converters::ChecksumAlgorithm)]
    @checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String)? = nil
    define_field_accessors(checksum_algorithm, (AWS::EBS::ChecksumAlgorithm | ::String))

    def initialize(
      @snapshot_id : ::String? = nil,
      @block_index : ::Int32? = nil,
      @block_data : ::IO? = nil,
      @data_length : ::Int32? = nil,
      @progress : ::Int32? = nil,
      @checksum : ::String? = nil,
      @checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String)? = nil,
    )
    end

    def make_headers
      headers = HTTP::Headers.new
      __data_length = @data_length
      headers.add("x-amz-Data-Length", AWS::Core::HttpField.to_header(__data_length)) unless __data_length.nil?
      __progress = @progress
      headers.add("x-amz-Progress", AWS::Core::HttpField.to_header(__progress)) unless __progress.nil?
      __checksum = @checksum
      headers.add("x-amz-Checksum", AWS::Core::HttpField.to_header(__checksum)) unless __checksum.nil?
      __checksum_algorithm = @checksum_algorithm
      headers.add("x-amz-Checksum-Algorithm", AWS::Core::HttpField.to_header(__checksum_algorithm)) unless __checksum_algorithm.nil?
      headers
    end

    def make_params
    end

    def validate! : Nil
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "snapshot_id") if @snapshot_id.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "block_index") if @block_index.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "block_data") if @block_data.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "data_length") if @data_length.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "checksum") if @checksum.nil?
      raise ::AWS::MissingRequiredFieldError.new("PutSnapshotBlockRequest", "checksum_algorithm") if @checksum_algorithm.nil?
    end

    def self.from_response(response : ::HTTP::Client::Response) : self
      result = new
      result.block_data = response.body.try { |__b| __b.empty? ? nil : ::IO::Memory.new(__b.to_slice.dup) }
      result.data_length = AWS::Core::HttpField.from_header(response.headers["x-amz-Data-Length"]?, ::Int32)
      result.progress = AWS::Core::HttpField.from_header(response.headers["x-amz-Progress"]?, ::Int32)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum"]?, ::String)
      result.checksum_algorithm = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum-Algorithm"]?, (AWS::EBS::ChecksumAlgorithm | ::String))
      result
    end

    def self.from_streaming_response(response : ::HTTP::Client::Response) : self
      __body_io = response.body_io? || ::IO::Memory.new(response.body || "")
      result = new
      result.block_data = __body_io
      result.data_length = AWS::Core::HttpField.from_header(response.headers["x-amz-Data-Length"]?, ::Int32)
      result.progress = AWS::Core::HttpField.from_header(response.headers["x-amz-Progress"]?, ::Int32)
      result.checksum = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum"]?, ::String)
      result.checksum_algorithm = AWS::Core::HttpField.from_header(response.headers["x-amz-Checksum-Algorithm"]?, (AWS::EBS::ChecksumAlgorithm | ::String))
      result
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " snapshot_id="
      @snapshot_id.inspect(io)
      io << ", block_index="
      @block_index.inspect(io)
      io << ", block_data="
      io << "[REDACTED]"
      io << ", data_length="
      @data_length.inspect(io)
      io << ", progress="
      @progress.inspect(io)
      io << ", checksum="
      @checksum.inspect(io)
      io << ", checksum_algorithm="
      @checksum_algorithm.inspect(io)
      io << ">"
    end
  end

  class PutSnapshotBlockResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SHA256 checksum generated for the block data by Amazon EBS.
    member checksum : ::String, "Checksum", ignore_serialize: true, http: {location: :header, wire: "x-amz-Checksum"}

    # The algorithm used by Amazon EBS to generate the checksum.
    member checksum_algorithm : (AWS::EBS::ChecksumAlgorithm | ::String), "ChecksumAlgorithm", converter: AWS::EBS::Converters::ChecksumAlgorithm, ignore_serialize: true, http: {location: :header, wire: "x-amz-Checksum-Algorithm"}

    define_shape_methods
  end

  struct RequestThrottledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::EBS::RequestThrottledExceptionReason | ::String), "Reason", converter: AWS::EBS::Converters::RequestThrottledExceptionReason

    define_shape_methods
  end

  # The number of API requests has exceeded the maximum allowed API request
  # throttling limit for the snapshot. For more information see [Error
  # retries](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/error-retries.html).
  class RequestThrottledException < ServiceError
    json_error RequestThrottledExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::RequestThrottledExceptionReason, RequestThrottledExceptionReason,
    {AccountThrottled, "ACCOUNT_THROTTLED", ""},
    {DependencyRequestThrottled, "DEPENDENCY_REQUEST_THROTTLED", ""},
    {ResourceLevelThrottle, "RESOURCE_LEVEL_THROTTLE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::EBS::ResourceNotFoundExceptionReason | ::String), "Reason", converter: AWS::EBS::Converters::ResourceNotFoundExceptionReason

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::ResourceNotFoundExceptionReason, ResourceNotFoundExceptionReason,
    {SnapshotNotFound, "SNAPSHOT_NOT_FOUND", ""},
    {GrantNotFound, "GRANT_NOT_FOUND", ""},
    {DependencyResourceNotFound, "DEPENDENCY_RESOURCE_NOT_FOUND", ""},
    {ImageNotFound, "IMAGE_NOT_FOUND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::EBS::SSEType, SSEType,
    {SseEbs, "sse-ebs", ""},
    {SseKms, "sse-kms", ""},
    {None, "none", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::EBS::ServiceQuotaExceededExceptionReason | ::String), "Reason", converter: AWS::EBS::Converters::ServiceQuotaExceededExceptionReason

    define_shape_methods
  end

  # Your current service quotas do not allow you to perform this action.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {DependencyServiceQuotaExceeded, "DEPENDENCY_SERVICE_QUOTA_EXCEEDED", ""},
  )

  class StartSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The size of the volume, in GiB. The maximum size is `65536` GiB (64
    # TiB).
    member volume_size : ::Int64, "VolumeSize", required: true

    # The ID of the parent snapshot. If there is no parent snapshot, or if
    # you are creating the first snapshot for an on-premises volume, omit
    # this parameter.
    #
    # You can't specify **ParentSnapshotId** and **Encrypted** in the same
    # request. If you specify both parameters, the request fails with
    # `ValidationException`.
    #
    # The encryption status of the snapshot depends on the values that you
    # specify for **Encrypted**, **KmsKeyArn**, and **ParentSnapshotId**,
    # and whether your Amazon Web Services account is enabled for
    # [encryption by
    # default](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSEncryption.html#encryption-by-default).
    # For more information, see [Using
    # encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapis-using-encryption.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # **Important:**
    #
    # If you specify an encrypted parent snapshot, you must have permission
    # to use the KMS key that was used to encrypt the parent snapshot. For
    # more information, see [Permissions to use Key Management Service
    # keys](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapi-permissions.html#ebsapi-kms-permissions)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member parent_snapshot_id : ::String, "ParentSnapshotId"

    # The tags to apply to the snapshot.
    member tags : ::Array(AWS::EBS::Tag), "Tags"

    # A description for the snapshot.
    member description : ::String, "Description"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully. The subsequent retries with the same
    # client token return the result from the original successful request
    # and they have no additional effect.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    #
    # For more information, see [Idempotency for StartSnapshot
    # API](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebs-direct-api-idempotency.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member client_token : ::String, "ClientToken"

    # Indicates whether to encrypt the snapshot.
    #
    # You can't specify **Encrypted** and **ParentSnapshotId** in the same
    # request. If you specify both parameters, the request fails with
    # `ValidationException`.
    #
    # The encryption status of the snapshot depends on the values that you
    # specify for **Encrypted**, **KmsKeyArn**, and **ParentSnapshotId**,
    # and whether your Amazon Web Services account is enabled for
    # [encryption by
    # default](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSEncryption.html#encryption-by-default).
    # For more information, see [Using
    # encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapis-using-encryption.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # **Important:**
    #
    # To create an encrypted snapshot, you must have permission to use the
    # KMS key. For more information, see [Permissions to use Key Management
    # Service
    # keys](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapi-permissions.html#ebsapi-kms-permissions)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member encrypted : ::Bool, "Encrypted"

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # to be used to encrypt the snapshot.
    #
    # The encryption status of the snapshot depends on the values that you
    # specify for **Encrypted**, **KmsKeyArn**, and **ParentSnapshotId**,
    # and whether your Amazon Web Services account is enabled for
    # [encryption by
    # default](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/EBSEncryption.html#encryption-by-default).
    # For more information, see [Using
    # encryption](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapis-using-encryption.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    #
    # **Important:**
    #
    # To create an encrypted snapshot, you must have permission to use the
    # KMS key. For more information, see [Permissions to use Key Management
    # Service
    # keys](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ebsapi-permissions.html#ebsapi-kms-permissions)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member kms_key_arn : ::String, "KmsKeyArn"

    # The amount of time (in minutes) after which the snapshot is
    # automatically cancelled if:
    #
    # - No blocks are written to the snapshot.
    # - The snapshot is not completed after writing the last block of data.
    #
    # If no value is specified, the timeout defaults to `60` minutes.
    member timeout : ::Int32, "Timeout"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " volume_size="
      @volume_size.inspect(io)
      io << ", parent_snapshot_id="
      @parent_snapshot_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", encrypted="
      @encrypted.inspect(io)
      io << ", kms_key_arn="
      io << "[REDACTED]"
      io << ", timeout="
      @timeout.inspect(io)
      io << ">"
    end
  end

  class StartSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the snapshot.
    member description : ::String, "Description"

    # The ID of the snapshot.
    member snapshot_id : ::String, "SnapshotId"

    # The Amazon Web Services account ID of the snapshot owner.
    member owner_id : ::String, "OwnerId"

    # The status of the snapshot.
    member status : (AWS::EBS::Status | ::String), "Status", converter: AWS::EBS::Converters::Status

    # The timestamp when the snapshot was created.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The size of the volume, in GiB.
    member volume_size : ::Int64, "VolumeSize"

    # The size of the blocks in the snapshot, in bytes.
    member block_size : ::Int32, "BlockSize"

    # The tags applied to the snapshot. You can specify up to 50 tags per
    # snapshot. For more information, see [Tagging your Amazon EC2
    # resources](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/Using_Tags.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member tags : ::Array(AWS::EBS::Tag), "Tags"

    # The ID of the parent snapshot.
    member parent_snapshot_id : ::String, "ParentSnapshotId"

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS) key
    # used to encrypt the snapshot.
    member kms_key_arn : ::String, "KmsKeyArn"

    # Reserved for future use.
    member sse_type : (AWS::EBS::SSEType | ::String), "SseType", converter: AWS::EBS::Converters::SSEType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", snapshot_id="
      @snapshot_id.inspect(io)
      io << ", owner_id="
      @owner_id.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", volume_size="
      @volume_size.inspect(io)
      io << ", block_size="
      @block_size.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", parent_snapshot_id="
      @parent_snapshot_id.inspect(io)
      io << ", kms_key_arn="
      io << "[REDACTED]"
      io << ", sse_type="
      @sse_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::Status, Status,
    {Completed, "completed", ""},
    {Pending, "pending", ""},
    {Error, "error", ""},
  )

  # Describes a tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the tag.
    member key : ::String, "Key"

    # The value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the validation exception.
    member reason : (AWS::EBS::ValidationExceptionReason | ::String), "Reason", converter: AWS::EBS::Converters::ValidationExceptionReason

    define_shape_methods
  end

  # The input fails to satisfy the constraints of the EBS direct APIs.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::EBS::ValidationExceptionReason, ValidationExceptionReason,
    {InvalidCustomerKey, "INVALID_CUSTOMER_KEY", ""},
    {InvalidPageToken, "INVALID_PAGE_TOKEN", ""},
    {InvalidBlockToken, "INVALID_BLOCK_TOKEN", ""},
    {InvalidGrantToken, "INVALID_GRANT_TOKEN", ""},
    {InvalidSnapshotId, "INVALID_SNAPSHOT_ID", ""},
    {UnrelatedSnapshots, "UNRELATED_SNAPSHOTS", ""},
    {InvalidBlock, "INVALID_BLOCK", ""},
    {InvalidContentEncoding, "INVALID_CONTENT_ENCODING", ""},
    {InvalidTag, "INVALID_TAG", ""},
    {InvalidDependencyRequest, "INVALID_DEPENDENCY_REQUEST", ""},
    {InvalidParameterValue, "INVALID_PARAMETER_VALUE", ""},
    {InvalidVolumeSize, "INVALID_VOLUME_SIZE", ""},
    {ConflictingBlockUpdate, "CONFLICTING_BLOCK_UPDATE", ""},
    {InvalidImageId, "INVALID_IMAGE_ID", ""},
    {WriteRequestTimeout, "WRITE_REQUEST_TIMEOUT", ""},
  )
end
