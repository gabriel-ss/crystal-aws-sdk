require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::KeyspacesStreams
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("KeyspacesStreams", "cassandra-streams", "1.0", config, signing_name: "cassandra", sdk_id: "KeyspacesStreams")
    end

    # Retrieves data records from a specified shard in an Amazon Keyspaces
    # data stream. This operation returns a collection of data records from
    # the shard, including the primary key columns and information about
    # modifications made to the captured table data. Each record represents
    # a single data modification in the Amazon Keyspaces table and includes
    # metadata about when the change occurred.
    json_operation get_records, "GetRecords", ::AWS::KeyspacesStreams::GetRecordsRequest, ::AWS::KeyspacesStreams::GetRecordsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a shard iterator that serves as a bookmark for reading data
    # from a specific position in an Amazon Keyspaces data stream's shard.
    # The shard iterator specifies the shard position from which to start
    # reading data records sequentially. You can specify whether to begin
    # reading at the latest record, the oldest record, or at a particular
    # sequence number within the shard.
    json_operation get_shard_iterator, "GetShardIterator", ::AWS::KeyspacesStreams::GetShardIteratorRequest, ::AWS::KeyspacesStreams::GetShardIteratorResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns detailed information about a specific data capture stream for
    # an Amazon Keyspaces table. The information includes the stream's
    # Amazon Resource Name (ARN), creation time, current status, retention
    # period, shard composition, and associated table details. This
    # operation helps you monitor and manage the configuration of your
    # Amazon Keyspaces data streams.
    json_operation get_stream, "GetStream", ::AWS::KeyspacesStreams::GetStreamRequest, ::AWS::KeyspacesStreams::GetStreamResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of all data capture streams associated with your Amazon
    # Keyspaces account or for a specific keyspace or table. The response
    # includes information such as stream ARNs, table associations, creation
    # timestamps, and current status. This operation helps you discover and
    # manage all active data streams in your Amazon Keyspaces environment.
    json_operation list_streams, "ListStreams", ::AWS::KeyspacesStreams::ListStreamsRequest, ::AWS::KeyspacesStreams::ListStreamsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_stream_pages(input : GetStreamRequest) : ::Iterator(GetStreamResponse)
      Paginators::GetStream.new(self, input)
    end

    define_kwargs_overload(:get_stream_pages, GetStreamRequest, ::Iterator(GetStreamResponse))

    def get_stream_each_item(input : GetStreamRequest) : ::Iterator(Shard)
      get_stream_pages(input).flat_map do |page|
        page.shards || ::Array(Shard?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_stream_each_item, GetStreamRequest, ::Iterator(Shard))

    def list_streams_pages(input : ListStreamsRequest) : ::Iterator(ListStreamsResponse)
      Paginators::ListStreams.new(self, input)
    end

    define_kwargs_overload(:list_streams_pages, ListStreamsRequest, ::Iterator(ListStreamsResponse))

    def list_streams_each_item(input : ListStreamsRequest) : ::Iterator(Stream)
      list_streams_pages(input).flat_map do |page|
        page.streams || ::Array(Stream?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_streams_each_item, ListStreamsRequest, ::Iterator(Stream))
    OPERATIONS = {
      {name: :get_records, input: GetRecordsRequest, output: GetRecordsResponse, kind: :request},
      {name: :get_shard_iterator, input: GetShardIteratorRequest, output: GetShardIteratorResponse, kind: :request},
      {name: :get_stream, input: GetStreamRequest, output: GetStreamResponse, kind: :request},
      {name: :list_streams, input: ListStreamsRequest, output: ListStreamsResponse, kind: :request},
    }
  end
end
