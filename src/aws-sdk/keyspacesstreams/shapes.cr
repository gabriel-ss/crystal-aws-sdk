require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::KeyspacesStreams
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # You don't have sufficient permissions to perform this action.
    member message : ::String, "message"

    define_shape_methods
  end

  # You don't have sufficient access permissions to perform this operation.
  #
  # This exception occurs when your IAM user or role lacks the required
  # permissions to access the Amazon Keyspaces resource or perform the
  # requested action. Check your IAM policies and ensure they grant the
  # necessary permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class GetRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the shard iterator. A shard iterator
    # specifies the position in the shard from which you want to start
    # reading data records sequentially. You obtain this value by calling
    # the `GetShardIterator` operation. Each shard iterator is valid for 15
    # minutes after creation.
    member shard_iterator : ::String, "shardIterator", required: true

    # The maximum number of records to return in a single `GetRecords`
    # request. The default value is 100. You can specify a limit between 1
    # and 1000, but the actual number returned might be less than the
    # specified maximum if the size of the data for the returned records
    # exceeds the internal size limit.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of change data records retrieved from the specified shard.
    # Each record represents a single data modification (insert, update, or
    # delete) to a row in the Amazon Keyspaces table. Records include the
    # primary key columns and information about what data was modified.
    member change_records : ::Array(AWS::KeyspacesStreams::Record), "changeRecords"

    # The next position in the shard from which to start sequentially
    # reading data records. If null, the shard has been closed and the
    # requested iterator will not return any more data.
    member next_shard_iterator : ::String, "nextShardIterator"

    # Provides information about the current iterator at the time GetRecords
    # request was processed by Keyspaces.
    member iterator_description : AWS::KeyspacesStreams::IteratorDescription, "iteratorDescription"

    define_shape_methods
  end

  class GetShardIteratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the stream for which to get the
    # shard iterator. The ARN uniquely identifies the stream within Amazon
    # Keyspaces.
    member stream_arn : ::String, "streamArn", required: true

    # **Required.**
    # The identifier of the shard within the stream. The shard ID uniquely
    # identifies a subset of the stream's data records that you want to
    # access.
    member shard_id : ::String, "shardId", required: true

    # **Required.**
    # Determines how the shard iterator is positioned. Must be one of the
    # following:
    #
    # - `TRIM_HORIZON` - Start reading at the last untrimmed record in the
    #   shard, which is the oldest data record in the shard.
    # - `AT_SEQUENCE_NUMBER` - Start reading exactly from the specified
    #   sequence number.
    # - `AFTER_SEQUENCE_NUMBER` - Start reading right after the specified
    #   sequence number.
    # - `LATEST` - Start reading just after the most recent record in the
    #   shard, so that you always read the most recent data.
    member shard_iterator_type : (AWS::KeyspacesStreams::ShardIteratorType | ::String), "shardIteratorType", converter: AWS::KeyspacesStreams::Converters::ShardIteratorType, required: true

    # The sequence number of the data record in the shard from which to
    # start reading. Required if `ShardIteratorType` is `AT_SEQUENCE_NUMBER`
    # or `AFTER_SEQUENCE_NUMBER`. This parameter is ignored for other
    # iterator types.
    member sequence_number : ::String, "sequenceNumber"

    define_shape_methods
  end

  class GetShardIteratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the shard iterator. This value is used in
    # the `GetRecords` operation to retrieve data records from the specified
    # shard. Each shard iterator expires 15 minutes after it is returned to
    # the requester.
    member shard_iterator : ::String, "shardIterator"

    define_shape_methods
  end

  class GetStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the stream for which detailed
    # information is requested. This uniquely identifies the specific stream
    # you want to get information about.
    member stream_arn : ::String, "streamArn", required: true

    # The maximum number of shard objects to return in a single `GetStream`
    # request. The default value is 100. The minimum value is 1 and the
    # maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # Optional filter criteria to apply when retrieving shards. You can
    # filter shards based on their parent `shardID` to get a list of
    # children shards to narrow down the results returned by the `GetStream`
    # operation.
    member shard_filter : AWS::KeyspacesStreams::ShardFilter, "shardFilter"

    # An optional pagination token provided by a previous `GetStream`
    # operation. If this parameter is specified, the response includes only
    # records beyond the token, up to the value specified by `MaxResults`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the stream
    # within Amazon Keyspaces. This ARN can be used in other API operations
    # to reference this specific stream.
    member stream_arn : ::String, "streamArn", required: true

    # **Required.**
    # A timestamp that serves as a unique identifier for this stream, used
    # for debugging and monitoring purposes. The stream label represents the
    # point in time when the stream was created.
    member stream_label : ::String, "streamLabel", required: true

    # **Required.**
    # The current status of the stream. Values can be `ENABLING`, `ENABLED`,
    # `DISABLING`, or `DISABLED`. Operations on the stream depend on its
    # current status.
    member stream_status : (AWS::KeyspacesStreams::StreamStatus | ::String), "streamStatus", converter: AWS::KeyspacesStreams::Converters::StreamStatus, required: true

    # **Required.**
    # The format of the data records in this stream. Currently, this can be
    # one of the following options:
    #
    # - `NEW_AND_OLD_IMAGES` - both versions of the row, before and after
    #   the change. This is the default.
    # - `NEW_IMAGE` - the version of the row after the change.
    # - `OLD_IMAGE` - the version of the row before the change.
    # - `KEYS_ONLY` - the partition and clustering keys of the row that was
    #   changed.
    member stream_view_type : (AWS::KeyspacesStreams::StreamViewType | ::String), "streamViewType", converter: AWS::KeyspacesStreams::Converters::StreamViewType, required: true

    # **Required.**
    # The date and time when the request to create this stream was issued.
    # The value is represented in ISO 8601 format.
    member creation_request_date_time : ::Time, "creationRequestDateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the keyspace containing the table associated with this
    # stream. The keyspace name is part of the table's hierarchical
    # identifier in Amazon Keyspaces.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table associated with this stream. The stream captures
    # changes to rows in this Amazon Keyspaces table.
    member table_name : ::String, "tableName", required: true

    # An array of shard objects associated with this stream. Each shard
    # contains a subset of the stream's data records and has its own unique
    # identifier. The collection of shards represents the complete stream
    # data.
    member shards : ::Array(AWS::KeyspacesStreams::Shard), "shards"

    # A pagination token that can be used in a subsequent `GetStream`
    # request. This token is returned if the response contains more shards
    # than can be returned in a single response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service encountered an internal error. Try your request again.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Amazon Keyspaces service encountered an unexpected error while
  # processing the request.
  #
  # This internal server error is not related to your request parameters.
  # Retry your request after a brief delay. If the issue persists, contact
  # Amazon Web Services Support with details of your request to help
  # identify and resolve the problem.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Provides information about the current iterator.
  class IteratorDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the current iterator's position within the shard. The
    # possible values are:
    #
    # - `AT_TIP` - No more records are currently available.
    # - `BEHIND_TIP` - Additional records may be available.
    #
    # Stream progresses in absence of customer records. `BEHIND_TIP` with an
    # empty `changeRecords` list indicates the stream is progressing but no
    # customer records are available at this position. Continue polling
    # normally.
    member iterator_position : (AWS::KeyspacesStreams::IteratorPosition | ::String), "iteratorPosition", converter: AWS::KeyspacesStreams::Converters::IteratorPosition

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::IteratorPosition, IteratorPosition,
    {AtTip, "AT_TIP", ""},
    {BehindTip, "BEHIND_TIP", ""},
  )

  # Represents a cell in an Amazon Keyspaces table, containing both the
  # value and metadata about the cell.
  class KeyspacesCell
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value stored in this cell, which can be of various data types
    # supported by Amazon Keyspaces.
    member value : AWS::KeyspacesStreams::KeyspacesCellValue::Type, "value", converter: AWS::KeyspacesStreams::KeyspacesCellValue

    # Metadata associated with this cell, such as time-to-live (TTL)
    # expiration time and write timestamp.
    member metadata : AWS::KeyspacesStreams::KeyspacesMetadata, "metadata"

    define_shape_methods
  end

  # Represents a key-value pair within a map data type in Amazon Keyspaces,
  # including the associated metadata.
  class KeyspacesCellMapDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key of this map entry in the Amazon Keyspaces cell.
    member key : AWS::KeyspacesStreams::KeyspacesCellValue::Type, "key", converter: AWS::KeyspacesStreams::KeyspacesCellValue

    # The value associated with the key in this map entry.
    member value : AWS::KeyspacesStreams::KeyspacesCellValue::Type, "value", converter: AWS::KeyspacesStreams::KeyspacesCellValue

    # Metadata for this specific key-value pair within the map, such as
    # timestamps and TTL information.
    member metadata : AWS::KeyspacesStreams::KeyspacesMetadata, "metadata"

    define_shape_methods
  end

  # Represents the value of a cell in an Amazon Keyspaces table, supporting
  # various data types with type-specific fields.
  module KeyspacesCellValue
    module Readers
      define_variant_readers(
        {as_ascii_t, Variants::AsciiT, ::String},
        {as_bigint_t, Variants::BigintT, ::String},
        {as_blob_t, Variants::BlobT, ::Bytes},
        {as_bool_t, Variants::BoolT, ::Bool},
        {as_counter_t, Variants::CounterT, ::String},
        {as_date_t, Variants::DateT, ::String},
        {as_decimal_t, Variants::DecimalT, ::String},
        {as_double_t, Variants::DoubleT, ::String},
        {as_duration_t, Variants::DurationT, ::String},
        {as_float_t, Variants::FloatT, ::String},
        {as_inet_t, Variants::InetT, ::String},
        {as_int_t, Variants::IntT, ::String},
        {as_list_t, Variants::ListT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
        {as_map_t, Variants::MapT, ::Array(AWS::KeyspacesStreams::KeyspacesCellMapDefinition)},
        {as_set_t, Variants::SetT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
        {as_smallint_t, Variants::SmallintT, ::String},
        {as_text_t, Variants::TextT, ::String},
        {as_time_t, Variants::TimeT, ::String},
        {as_timestamp_t, Variants::TimestampT, ::String},
        {as_timeuuid_t, Variants::TimeuuidT, ::String},
        {as_tinyint_t, Variants::TinyintT, ::String},
        {as_tuple_t, Variants::TupleT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
        {as_uuid_t, Variants::UuidT, ::String},
        {as_varchar_t, Variants::VarcharT, ::String},
        {as_varint_t, Variants::VarintT, ::String},
        {as_udt_t, Variants::UdtT, ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A value of ASCII text type, containing US-ASCII characters.
      class AsciiT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_ascii_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A 64-bit signed integer value.
      class BigintT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_bigint_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A binary large object (BLOB) value stored as a Base64-encoded string.
      class BlobT
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob_t, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # A Boolean value, either `true` or `false`.
      class BoolT
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bool_t, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A distributed counter value that can be incremented and decremented.
      class CounterT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_counter_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A date value without a time component, represented as days since epoch
      # (January 1, 1970).
      class DateT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_date_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A variable-precision decimal number value.
      class DecimalT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_decimal_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A 64-bit double-precision floating point value.
      class DoubleT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_double_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A duration value with nanosecond precision, representing a period of
      # time encoded as 32-bit months, 32-bit days, and 64-bit nanoseconds.
      class DurationT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_duration_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A 32-bit single-precision floating point value.
      class FloatT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_float_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An IP address value, either IPv4 or IPv6 format.
      class InetT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_inet_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A 32-bit signed integer value.
      class IntT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_int_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An ordered collection of elements that can contain duplicate values.
      class ListT
        getter value : ::Array(AWS::KeyspacesStreams::KeyspacesCell)

        def initialize(@value : ::Array(AWS::KeyspacesStreams::KeyspacesCell))
        end

        include Readers
        override_variant_reader(as_list_t, ::Array(AWS::KeyspacesStreams::KeyspacesCell))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::KeyspacesStreams::KeyspacesCell
          pull.read_array { arr << AWS::KeyspacesStreams::KeyspacesCell.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A collection of key-value pairs where each key is unique.
      class MapT
        getter value : ::Array(AWS::KeyspacesStreams::KeyspacesCellMapDefinition)

        def initialize(@value : ::Array(AWS::KeyspacesStreams::KeyspacesCellMapDefinition))
        end

        include Readers
        override_variant_reader(as_map_t, ::Array(AWS::KeyspacesStreams::KeyspacesCellMapDefinition))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::KeyspacesStreams::KeyspacesCellMapDefinition
          pull.read_array { arr << AWS::KeyspacesStreams::KeyspacesCellMapDefinition.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An unordered collection of unique elements.
      class SetT
        getter value : ::Array(AWS::KeyspacesStreams::KeyspacesCell)

        def initialize(@value : ::Array(AWS::KeyspacesStreams::KeyspacesCell))
        end

        include Readers
        override_variant_reader(as_set_t, ::Array(AWS::KeyspacesStreams::KeyspacesCell))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::KeyspacesStreams::KeyspacesCell
          pull.read_array { arr << AWS::KeyspacesStreams::KeyspacesCell.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A 16-bit signed integer value.
      class SmallintT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_smallint_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A UTF-8 encoded string value.
      class TextT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A time value without a date component, with nanosecond precision.
      class TimeT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_time_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A timestamp value representing date and time with millisecond
      # precision.
      class TimestampT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_timestamp_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A universally unique identifier (UUID) that includes a timestamp
      # component, ensuring both uniqueness and time ordering.
      class TimeuuidT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_timeuuid_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An 8-bit signed integer value.
      class TinyintT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_tinyint_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A fixed-length ordered list of elements, where each element can be of
      # a different data type.
      class TupleT
        getter value : ::Array(AWS::KeyspacesStreams::KeyspacesCell)

        def initialize(@value : ::Array(AWS::KeyspacesStreams::KeyspacesCell))
        end

        include Readers
        override_variant_reader(as_tuple_t, ::Array(AWS::KeyspacesStreams::KeyspacesCell))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::KeyspacesStreams::KeyspacesCell
          pull.read_array { arr << AWS::KeyspacesStreams::KeyspacesCell.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A universally unique identifier (UUID) value.
      class UuidT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_uuid_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A UTF-8 encoded string value, functionally equivalent to text type.
      class VarcharT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_varchar_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An integer value within the +/-10^38 range.
      class VarintT
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_varint_t, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A user-defined type (UDT) value consisting of named fields, each with
      # its own data type.
      class UdtT
        getter value : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell)

        def initialize(@value : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell))
        end

        include Readers
        override_variant_reader(as_udt_t, ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::KeyspacesStreams::KeyspacesCell
          pull.read_object do |__key|
            h[__key] = AWS::KeyspacesStreams::KeyspacesCell.new(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AsciiT | Variants::BigintT | Variants::BlobT | Variants::BoolT | Variants::CounterT | Variants::DateT | Variants::DecimalT | Variants::DoubleT | Variants::DurationT | Variants::FloatT | Variants::InetT | Variants::IntT | Variants::ListT | Variants::MapT | Variants::SetT | Variants::SmallintT | Variants::TextT | Variants::TimeT | Variants::TimestampT | Variants::TimeuuidT | Variants::TinyintT | Variants::TupleT | Variants::UuidT | Variants::VarcharT | Variants::VarintT | Variants::UdtT | Unknown

    define_variant_factories(
      {ascii_t, AsciiT, ::String},
      {bigint_t, BigintT, ::String},
      {blob_t, BlobT, ::Bytes},
      {bool_t, BoolT, ::Bool},
      {counter_t, CounterT, ::String},
      {date_t, DateT, ::String},
      {decimal_t, DecimalT, ::String},
      {double_t, DoubleT, ::String},
      {duration_t, DurationT, ::String},
      {float_t, FloatT, ::String},
      {inet_t, InetT, ::String},
      {int_t, IntT, ::String},
      {list_t, ListT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
      {map_t, MapT, ::Array(AWS::KeyspacesStreams::KeyspacesCellMapDefinition)},
      {set_t, SetT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
      {smallint_t, SmallintT, ::String},
      {text_t, TextT, ::String},
      {time_t, TimeT, ::String},
      {timestamp_t, TimestampT, ::String},
      {timeuuid_t, TimeuuidT, ::String},
      {tinyint_t, TinyintT, ::String},
      {tuple_t, TupleT, ::Array(AWS::KeyspacesStreams::KeyspacesCell)},
      {uuid_t, UuidT, ::String},
      {varchar_t, VarcharT, ::String},
      {varint_t, VarintT, ::String},
      {udt_t, UdtT, ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell)},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "asciiT"     then Variants::AsciiT.new(pull)
                 when "bigintT"    then Variants::BigintT.new(pull)
                 when "blobT"      then Variants::BlobT.new(pull)
                 when "boolT"      then Variants::BoolT.new(pull)
                 when "counterT"   then Variants::CounterT.new(pull)
                 when "dateT"      then Variants::DateT.new(pull)
                 when "decimalT"   then Variants::DecimalT.new(pull)
                 when "doubleT"    then Variants::DoubleT.new(pull)
                 when "durationT"  then Variants::DurationT.new(pull)
                 when "floatT"     then Variants::FloatT.new(pull)
                 when "inetT"      then Variants::InetT.new(pull)
                 when "intT"       then Variants::IntT.new(pull)
                 when "listT"      then Variants::ListT.new(pull)
                 when "mapT"       then Variants::MapT.new(pull)
                 when "setT"       then Variants::SetT.new(pull)
                 when "smallintT"  then Variants::SmallintT.new(pull)
                 when "textT"      then Variants::TextT.new(pull)
                 when "timeT"      then Variants::TimeT.new(pull)
                 when "timestampT" then Variants::TimestampT.new(pull)
                 when "timeuuidT"  then Variants::TimeuuidT.new(pull)
                 when "tinyintT"   then Variants::TinyintT.new(pull)
                 when "tupleT"     then Variants::TupleT.new(pull)
                 when "uuidT"      then Variants::UuidT.new(pull)
                 when "varcharT"   then Variants::VarcharT.new(pull)
                 when "varintT"    then Variants::VarintT.new(pull)
                 when "udtT"       then Variants::UdtT.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "KeyspacesCellValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "KeyspacesCellValue",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::AsciiT     then "asciiT"
              in Variants::BigintT    then "bigintT"
              in Variants::BlobT      then "blobT"
              in Variants::BoolT      then "boolT"
              in Variants::CounterT   then "counterT"
              in Variants::DateT      then "dateT"
              in Variants::DecimalT   then "decimalT"
              in Variants::DoubleT    then "doubleT"
              in Variants::DurationT  then "durationT"
              in Variants::FloatT     then "floatT"
              in Variants::InetT      then "inetT"
              in Variants::IntT       then "intT"
              in Variants::ListT      then "listT"
              in Variants::MapT       then "mapT"
              in Variants::SetT       then "setT"
              in Variants::SmallintT  then "smallintT"
              in Variants::TextT      then "textT"
              in Variants::TimeT      then "timeT"
              in Variants::TimestampT then "timestampT"
              in Variants::TimeuuidT  then "timeuuidT"
              in Variants::TinyintT   then "tinyintT"
              in Variants::TupleT     then "tupleT"
              in Variants::UuidT      then "uuidT"
              in Variants::VarcharT   then "varcharT"
              in Variants::VarintT    then "varintT"
              in Variants::UdtT       then "udtT"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("KeyspacesStreams::KeyspacesCellValue::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::KeyspacesStreams::KeyspacesCellValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::KeyspacesStreams::KeyspacesCellValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::KeyspacesStreams::KeyspacesCellValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::KeyspacesStreams::KeyspacesCellValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains metadata information associated with Amazon Keyspaces cells and
  # rows.
  class KeyspacesMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time at which the associated data will expire, based on the
    # time-to-live (TTL) setting.
    member expiration_time : ::String, "expirationTime"

    # The timestamp at which the associated data was written to the
    # database.
    member write_time : ::String, "writeTime"

    define_shape_methods
  end

  # Represents a row in an Amazon Keyspaces table, containing regular column
  # values, static column values, and row-level metadata.
  class KeyspacesRow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of regular (non-static) column cells in the row, where keys are
    # column names and values are the corresponding cells.
    member value_cells : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell), "valueCells"

    # A map of static column cells shared by all rows with the same
    # partition key, where keys are column names and values are the
    # corresponding cells.
    member static_cells : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCell), "staticCells"

    # Metadata that applies to the entire row, such as timestamps and TTL
    # information.
    member row_metadata : AWS::KeyspacesStreams::KeyspacesMetadata, "rowMetadata"

    define_shape_methods
  end

  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the keyspace for which to list streams. If specified, only
    # streams associated with tables in this keyspace are returned. If
    # omitted, streams from all keyspaces are included in the results.
    member keyspace_name : ::String, "keyspaceName"

    # The name of the table for which to list streams. Must be used together
    # with `keyspaceName`. If specified, only streams associated with this
    # specific table are returned.
    member table_name : ::String, "tableName"

    # The maximum number of streams to return in a single `ListStreams`
    # request. The default value is 100. The minimum value is 1 and the
    # maximum value is 100.
    member max_results : ::Int32, "maxResults"

    # An optional pagination token provided by a previous `ListStreams`
    # operation. If this parameter is specified, the response includes only
    # records beyond the token, up to the value specified by `maxResults`.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of stream objects, each containing summary information about
    # a stream including its ARN, status, and associated table information.
    # This list includes all streams that match the request criteria.
    member streams : ::Array(AWS::KeyspacesStreams::Stream), "streams"

    # A pagination token that can be used in a subsequent `ListStreams`
    # request. This token is returned if the response contains more streams
    # than can be returned in a single response based on the `maxResults`
    # parameter.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::OriginType, OriginType,
    {User, "USER", ""},
    {Replication, "REPLICATION", ""},
    {Ttl, "TTL", ""},
  )

  # Represents a change data capture record for a row in an Amazon Keyspaces
  # table, containing both the new and old states of the row.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the record format, used to track the evolution of the
    # record structure over time.
    member event_version : ::String, "eventVersion"

    # The timestamp indicating when this change data capture record was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The origin or source of this change data capture record.
    member origin : (AWS::KeyspacesStreams::OriginType | ::String), "origin", converter: AWS::KeyspacesStreams::Converters::OriginType

    # The partition key columns and their values for the affected row.
    member partition_keys : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCellValue::Type), "partitionKeys", converter: AWS::KeyspacesStreams::KeyspacesCellValue::JSONHashValueConverter

    # The clustering key columns and their values for the affected row,
    # which determine the order of rows within a partition.
    member clustering_keys : ::Hash(::String, AWS::KeyspacesStreams::KeyspacesCellValue::Type), "clusteringKeys", converter: AWS::KeyspacesStreams::KeyspacesCellValue::JSONHashValueConverter

    # The state of the row after the change operation that generated this
    # record.
    member new_image : AWS::KeyspacesStreams::KeyspacesRow, "newImage"

    # The state of the row before the change operation that generated this
    # record.
    member old_image : AWS::KeyspacesStreams::KeyspacesRow, "oldImage"

    # A unique identifier assigned to this record within the shard, used for
    # ordering and tracking purposes.
    member sequence_number : ::String, "sequenceNumber"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested resource wasn't found. Verify that the resource exists
    # and try again.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource doesn't exist or could not be found.
  #
  # This exception occurs when you attempt to access a keyspace, table,
  # stream, or other Amazon Keyspaces resource that doesn't exist or that
  # has been deleted. Verify that the resource identifier is correct and
  # that the resource exists in your account.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Defines a range of sequence numbers within a change data capture
  # stream's shard for Amazon Keyspaces.
  class SequenceNumberRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The starting sequence number of the range.
    member starting_sequence_number : ::String, "startingSequenceNumber"

    # The ending sequence number of the range, which may be null for
    # open-ended ranges.
    member ending_sequence_number : ::String, "endingSequenceNumber"

    define_shape_methods
  end

  # Represents a uniquely identified group of change records within a change
  # data capture stream for Amazon Keyspaces.
  class Shard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for this shard within the stream.
    member shard_id : ::String, "shardId"

    # The range of sequence numbers contained within this shard.
    member sequence_number_range : AWS::KeyspacesStreams::SequenceNumberRange, "sequenceNumberRange"

    # The identifiers of parent shards that this shard evolved from, if this
    # shard was created through resharding.
    member parent_shard_ids : ::Array(::String), "parentShardIds"

    define_shape_methods
  end

  # A filter used to limit the shards returned by a `GetStream` operation.
  class ShardFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of shard filter to use, which determines how the shardId
    # parameter is interpreted.
    member type_ : (AWS::KeyspacesStreams::ShardFilterType | ::String), "type", converter: AWS::KeyspacesStreams::Converters::ShardFilterType

    # The identifier of a specific shard used to filter results based on the
    # specified filter type.
    member shard_id : ::String, "shardId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::ShardFilterType, ShardFilterType,
    {ChildShards, "CHILD_SHARDS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::ShardIteratorType, ShardIteratorType,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtSequenceNumber, "AT_SEQUENCE_NUMBER", ""},
    {AfterSequenceNumber, "AFTER_SEQUENCE_NUMBER", ""},
  )

  # Represents a change data capture stream for an Amazon Keyspaces table,
  # which enables tracking and processing of data changes.
  class Stream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies this stream.
    member stream_arn : ::String, "streamArn", required: true

    # **Required.**
    # The name of the keyspace containing the table associated with this
    # stream.
    member keyspace_name : ::String, "keyspaceName", required: true

    # **Required.**
    # The name of the table associated with this stream.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # A unique identifier for this stream that can be used in stream
    # operations.
    member stream_label : ::String, "streamLabel", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::StreamStatus, StreamStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::StreamViewType, StreamViewType,
    {NewImage, "NEW_IMAGE", ""},
    {OldImage, "OLD_IMAGE", ""},
    {NewAndOldImages, "NEW_AND_OLD_IMAGES", ""},
    {KeysOnly, "KEYS_ONLY", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request was denied due to request throttling. Reduce the frequency
    # of requests and try again.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request rate is too high and exceeds the service's throughput
  # limits.
  #
  # This exception occurs when you send too many requests in a short period
  # of time. Implement exponential backoff in your retry strategy to handle
  # this exception. Reducing your request frequency or distributing requests
  # more evenly can help avoid throughput exceptions.
  #
  # This exception can also occur when more than two processes are reading
  # from the same stream shard at the same time. Ensure that only one
  # process reads from a stream shard at the same time.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The input fails to satisfy the constraints specified by the service.
    # Check the error details and modify your request.
    member message : ::String, "message"

    # An error occurred validating your request. See the error message for
    # details.
    member error_code : (AWS::KeyspacesStreams::ValidationExceptionType | ::String), "errorCode", converter: AWS::KeyspacesStreams::Converters::ValidationExceptionType

    define_shape_methods
  end

  # The request validation failed because one or more input parameters
  # failed validation.
  #
  # This exception occurs when there are syntax errors in the request, field
  # constraints are violated, or required parameters are missing. To help
  # you fix the issue, the exception message provides details about which
  # parameter failed and why.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::KeyspacesStreams::ValidationExceptionType, ValidationExceptionType,
    {InvalidFormat, "InvalidFormat", ""},
    {TrimmedDataAccess, "TrimmedDataAccess", ""},
    {ExpiredIterator, "ExpiredIterator", ""},
    {ExpiredNextToken, "ExpiredNextToken", ""},
  )
end
