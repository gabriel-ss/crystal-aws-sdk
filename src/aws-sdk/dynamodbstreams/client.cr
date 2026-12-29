require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DynamoDBStreams
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("DynamoDBStreams_20120810", "streams.dynamodb", "1.0", config, signing_name: "dynamodb", sdk_id: "DynamoDB Streams")
    end

    # Returns information about a stream, including the current status of
    # the stream, its Amazon Resource Name (ARN), the composition of its
    # shards, and its corresponding DynamoDB table.
    #
    # **Note:**
    #
    # You can call `DescribeStream` at a maximum rate of 10 times per
    # second.
    #
    # Each shard in the stream has a `SequenceNumberRange` associated with
    # it. If the `SequenceNumberRange` has a `StartingSequenceNumber` but no
    # `EndingSequenceNumber`, then the shard is still open (able to receive
    # more stream records). If both `StartingSequenceNumber` and
    # `EndingSequenceNumber` are present, then that shard is closed and can
    # no longer receive more data.
    json_operation describe_stream, "DescribeStream", ::AWS::DynamoDBStreams::DescribeStreamRequest, ::AWS::DynamoDBStreams::DescribeStreamResponse,
      errors: [InternalServerError, ResourceNotFoundException],
      endpoint_params: input.context_params

    # Retrieves the stream records from a given shard.
    #
    # Specify a shard iterator using the `ShardIterator` parameter. The
    # shard iterator specifies the position in the shard from which you want
    # to start reading stream records sequentially. If there are no stream
    # records available in the portion of the shard that the iterator points
    # to, `GetRecords` returns an empty list. Note that it might take
    # multiple calls to get to a portion of the shard that contains stream
    # records.
    #
    # **Note:**
    #
    # `GetRecords` can retrieve a maximum of 1 MB of data or 1000 stream
    # records, whichever comes first.
    json_operation get_records, "GetRecords", ::AWS::DynamoDBStreams::GetRecordsRequest, ::AWS::DynamoDBStreams::GetRecordsResponse,
      errors: [ExpiredIteratorException, InternalServerError, LimitExceededException, ResourceNotFoundException, TrimmedDataAccessException],
      endpoint_params: input.context_params

    # Returns a shard iterator. A shard iterator provides information about
    # how to retrieve the stream records from within a shard. Use the shard
    # iterator in a subsequent `GetRecords` request to read the stream
    # records from the shard.
    #
    # **Note:**
    #
    # A shard iterator expires 15 minutes after it is returned to the
    # requester.
    json_operation get_shard_iterator, "GetShardIterator", ::AWS::DynamoDBStreams::GetShardIteratorRequest, ::AWS::DynamoDBStreams::GetShardIteratorResponse,
      errors: [InternalServerError, ResourceNotFoundException, TrimmedDataAccessException],
      endpoint_params: input.context_params

    # Returns an array of stream ARNs associated with the current account
    # and endpoint. If the `TableName` parameter is present, then
    # `ListStreams` will return only the streams ARNs for that table.
    #
    # **Note:**
    #
    # You can call `ListStreams` at a maximum rate of 5 times per second.
    json_operation list_streams, "ListStreams", ::AWS::DynamoDBStreams::ListStreamsRequest, ::AWS::DynamoDBStreams::ListStreamsResponse,
      errors: [InternalServerError, ResourceNotFoundException]

    OPERATIONS = {
      {name: :describe_stream, input: DescribeStreamRequest, output: DescribeStreamResponse, kind: :request},
      {name: :get_records, input: GetRecordsRequest, output: GetRecordsResponse, kind: :request},
      {name: :get_shard_iterator, input: GetShardIteratorRequest, output: GetShardIteratorResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
    }
  end
end
