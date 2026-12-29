require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DynamoDBStreams
  # Represents the data for an attribute.
  #
  # Each attribute value is described as a name-value pair. The name is the
  # data type, and the value is the data itself.
  #
  # For more information, see [Data
  # Types](https://docs.aws.amazon.com/amazondynamodb/latest/developerguide/HowItWorks.NamingRulesDataTypes.html#HowItWorks.DataTypes)
  # in the *Amazon DynamoDB Developer Guide*.
  module AttributeValue
    module Readers
      define_variant_readers(
        {as_s, Variants::S, ::String},
        {as_n, Variants::N, ::String},
        {as_b, Variants::B, ::Bytes},
        {as_ss, Variants::SS, ::Array(::String)},
        {as_ns, Variants::NS, ::Array(::String)},
        {as_bs, Variants::BS, ::Array(::Bytes)},
        {as_m, Variants::M, ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type)},
        {as_l, Variants::L, ::Array(AWS::DynamoDBStreams::AttributeValue::Type)},
        {as_null, Variants::NULL, ::Bool},
        {as_bool, Variants::BOOL, ::Bool},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An attribute of type String. For example:
      #
      # `"S": "Hello"`
      class S
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute of type Number. For example:
      #
      # `"N": "123.45"`
      #
      # Numbers are sent across the network to DynamoDB as strings, to
      # maximize compatibility across languages and libraries. However,
      # DynamoDB treats them as number type attributes for mathematical
      # operations.
      class N
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_n, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute of type Binary. For example:
      #
      # `"B": "dGhpcyB0ZXh0IGlzIGJhc2U2NC1lbmNvZGVk"`
      class B
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_b, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # An attribute of type String Set. For example:
      #
      # `"SS": ["Giraffe", "Hippo" ,"Zebra"]`
      class SS
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_ss, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute of type Number Set. For example:
      #
      # `"NS": ["42.2", "-19", "7.5", "3.14"]`
      #
      # Numbers are sent across the network to DynamoDB as strings, to
      # maximize compatibility across languages and libraries. However,
      # DynamoDB treats them as number type attributes for mathematical
      # operations.
      class NS
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_ns, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute of type Binary Set. For example:
      #
      # `"BS": ["U3Vubnk=", "UmFpbnk=", "U25vd3k="]`
      class BS
        getter value : ::Array(::Bytes)

        def initialize(@value : ::Array(::Bytes))
        end

        include Readers
        override_variant_reader(as_bs, ::Array(::Bytes))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::Bytes
          pull.read_array { arr << AWS::JSON::Base64Converter.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::JSON::Base64Converter).to_json(value, json)
        end
      end

      # An attribute of type Map. For example:
      #
      # `"M": {"Name": {"S": "Joe"}, "Age": {"N": "35"}}`
      class M
        getter value : ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type)

        def initialize(@value : ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type))
        end

        include Readers
        override_variant_reader(as_m, ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type))

        def self.new(pull : ::JSON::PullParser)
          h = {} of ::String => AWS::DynamoDBStreams::AttributeValue::Type
          pull.read_object do |__key|
            h[__key] = AWS::DynamoDBStreams::AttributeValue.from_json(pull)
          end
          new(h)
        end

        def to_json(json : ::JSON::Builder)
          AWS::DynamoDBStreams::AttributeValue::JSONHashValueConverter.to_json(value, json)
        end
      end

      # An attribute of type List. For example:
      #
      # `"L": [ {"S": "Cookies"} , {"S": "Coffee"}, {"N": "3.14159"}]`
      class L
        getter value : ::Array(AWS::DynamoDBStreams::AttributeValue::Type)

        def initialize(@value : ::Array(AWS::DynamoDBStreams::AttributeValue::Type))
        end

        include Readers
        override_variant_reader(as_l, ::Array(AWS::DynamoDBStreams::AttributeValue::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::DynamoDBStreams::AttributeValue::Type
          pull.read_array { arr << AWS::DynamoDBStreams::AttributeValue.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::DynamoDBStreams::AttributeValue::JSONArrayConverter.to_json(value, json)
        end
      end

      # An attribute of type Null. For example:
      #
      # `"NULL": true`
      class NULL
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_null, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An attribute of type Boolean. For example:
      #
      # `"BOOL": true`
      class BOOL
        getter value : ::Bool

        def initialize(@value : ::Bool)
        end

        include Readers
        override_variant_reader(as_bool, ::Bool)

        def self.new(pull : ::JSON::PullParser)
          new(::Bool.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S | Variants::N | Variants::B | Variants::SS | Variants::NS | Variants::BS | Variants::M | Variants::L | Variants::NULL | Variants::BOOL | Unknown

    define_variant_factories(
      {s, S, ::String},
      {n, N, ::String},
      {b, B, ::Bytes},
      {ss, SS, ::Array(::String)},
      {ns, NS, ::Array(::String)},
      {bs, BS, ::Array(::Bytes)},
      {m, M, ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type)},
      {l, L, ::Array(AWS::DynamoDBStreams::AttributeValue::Type)},
      {null, NULL, ::Bool},
      {bool, BOOL, ::Bool},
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
                 when "S"    then Variants::S.new(pull)
                 when "N"    then Variants::N.new(pull)
                 when "B"    then Variants::B.new(pull)
                 when "SS"   then Variants::SS.new(pull)
                 when "NS"   then Variants::NS.new(pull)
                 when "BS"   then Variants::BS.new(pull)
                 when "M"    then Variants::M.new(pull)
                 when "L"    then Variants::L.new(pull)
                 when "NULL" then Variants::NULL.new(pull)
                 when "BOOL" then Variants::BOOL.new(pull)
                 else             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AttributeValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AttributeValue",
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
              in Variants::S    then "S"
              in Variants::N    then "N"
              in Variants::B    then "B"
              in Variants::SS   then "SS"
              in Variants::NS   then "NS"
              in Variants::BS   then "BS"
              in Variants::M    then "M"
              in Variants::L    then "L"
              in Variants::NULL then "NULL"
              in Variants::BOOL then "BOOL"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DynamoDBStreams::AttributeValue::Unknown"))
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
        pull.read_array { arr << ::AWS::DynamoDBStreams::AttributeValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DynamoDBStreams::AttributeValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DynamoDBStreams::AttributeValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DynamoDBStreams::AttributeValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents the input of a `DescribeStream` operation.
  class DescribeStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the stream.
    member stream_arn : ::String, "StreamArn", required: true, nonblank: true

    # The maximum number of shard objects to return. The upper limit is 100.
    member limit : ::Int32, "Limit"

    # The shard ID of the first item that this operation will evaluate. Use
    # the value that was returned for `LastEvaluatedShardId` in the previous
    # operation.
    member exclusive_start_shard_id : ::String, "ExclusiveStartShardId"

    # This optional field contains the filter definition for the
    # `DescribeStream` API.
    member shard_filter : AWS::DynamoDBStreams::ShardFilter, "ShardFilter"

    define_shape_methods

    def context_params : ::AWS::DynamoDBStreams::Client::EndpointParams
      ::AWS::DynamoDBStreams::Client::EndpointParams.new(
        stream_arn: @stream_arn,
      )
    end
  end

  # Represents the output of a `DescribeStream` operation.
  class DescribeStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A complete description of the stream, including its creation date and
    # time, the DynamoDB table associated with the stream, the shard IDs
    # within the stream, and the beginning and ending sequence numbers of
    # stream records within the shards.
    member stream_description : AWS::DynamoDBStreams::StreamDescription, "StreamDescription"

    define_shape_methods
  end

  struct ExpiredIteratorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The provided iterator exceeds the maximum age allowed.
    member message : ::String, "message"

    define_shape_methods
  end

  # The shard iterator has expired and can no longer be used to retrieve
  # stream records. A shard iterator expires 15 minutes after it is
  # retrieved using the `GetShardIterator` action.
  class ExpiredIteratorException < ServiceError
    json_error ExpiredIteratorExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input of a `GetRecords` operation.
  class GetRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A shard iterator that was retrieved from a previous GetShardIterator
    # operation. This iterator can be used to access the stream records in
    # this shard.
    member shard_iterator : ::String, "ShardIterator", required: true, nonblank: true

    # The maximum number of records to return from the shard. The upper
    # limit is 1000.
    member limit : ::Int32, "Limit"

    define_shape_methods

    def context_params : ::AWS::DynamoDBStreams::Client::EndpointParams
      ::AWS::DynamoDBStreams::Client::EndpointParams.new(
        shard_iterator: @shard_iterator,
      )
    end
  end

  # Represents the output of a `GetRecords` operation.
  class GetRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stream records from the shard, which were retrieved using the
    # shard iterator.
    member records : ::Array(AWS::DynamoDBStreams::Record), "Records"

    # The next position in the shard from which to start sequentially
    # reading stream records. If set to `null`, the shard has been closed
    # and the requested iterator will not return any more data.
    member next_shard_iterator : ::String, "NextShardIterator"

    define_shape_methods
  end

  # Represents the input of a `GetShardIterator` operation.
  class GetShardIteratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the stream.
    member stream_arn : ::String, "StreamArn", required: true, nonblank: true

    # **Required.**
    # The identifier of the shard. The iterator will be returned for this
    # shard ID.
    member shard_id : ::String, "ShardId", required: true

    # **Required.**
    # Determines how the shard iterator is used to start reading stream
    # records from the shard:
    #
    # - `AT_SEQUENCE_NUMBER` - Start reading exactly from the position
    #   denoted by a specific sequence number.
    # - `AFTER_SEQUENCE_NUMBER` - Start reading right after the position
    #   denoted by a specific sequence number.
    # - `TRIM_HORIZON` - Start reading at the last (untrimmed) stream
    #   record, which is the oldest record in the shard. In DynamoDB
    #   Streams, there is a 24 hour limit on data retention. Stream records
    #   whose age exceeds this limit are subject to removal (trimming) from
    #   the stream.
    # - `LATEST` - Start reading just after the most recent stream record in
    #   the shard, so that you always read the most recent data in the
    #   shard.
    # - `AT_TIMESTAMP` - Start reading from the position denoted by a
    #   specific timestamp, provided in the parameter `Timestamp`.
    member shard_iterator_type : (AWS::DynamoDBStreams::ShardIteratorType | ::String), "ShardIteratorType", converter: AWS::DynamoDBStreams::Converters::ShardIteratorType, required: true

    # The sequence number of a stream record in the shard from which to
    # start reading.
    member sequence_number : ::String, "SequenceNumber"

    # The timestamp of the stream record from which to start reading. Used
    # with shard iterator type `AT_TIMESTAMP`. A timestamp is the Unix epoch
    # date with precision in milliseconds. For example, `1791316726.480`.
    # The iterator points to the first stream record whose
    # `ApproximateCreationDateTime` is at or after the specified timestamp.
    # If no record with that exact timestamp exists, the iterator points to
    # the next (later) record. If the timestamp is older than the current
    # trim horizon, the iterator points to the oldest untrimmed stream
    # record (`TRIM_HORIZON`). If the timestamp is in the future, the
    # request returns a `ValidationException`.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def context_params : ::AWS::DynamoDBStreams::Client::EndpointParams
      ::AWS::DynamoDBStreams::Client::EndpointParams.new(
        stream_arn: @stream_arn,
      )
    end
  end

  # Represents the output of a `GetShardIterator` operation.
  class GetShardIteratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The position in the shard from which to start reading stream records
    # sequentially. A shard iterator specifies this position using the
    # sequence number of a stream record in a shard.
    member shard_iterator : ::String, "ShardIterator"

    define_shape_methods
  end

  # Contains details about the type of identity that made the request.
  class Identity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the entity that made the call. For Time To
    # Live, the principalId is "dynamodb.amazonaws.com".
    member principal_id : ::String, "PrincipalId"

    # The type of the identity. For Time To Live, the type is "Service".
    member type_ : ::String, "Type"

    define_shape_methods
  end

  struct InternalServerErrorPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The server encountered an internal error trying to fulfill the
    # request.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred on the server side.
  class InternalServerError < ServiceError
    json_error InternalServerErrorPayload, message: message, message_key: "message"
  end

  # Represents *a single element* of a key schema. A key schema specifies
  # the attributes that make up the primary key of a table, or the key
  # attributes of an index.
  #
  # A `KeySchemaElement` represents exactly one attribute of the primary
  # key. For example, a simple primary key would be represented by one
  # `KeySchemaElement` (for the partition key). A composite primary key
  # would require one `KeySchemaElement` for the partition key, and another
  # `KeySchemaElement` for the sort key.
  #
  # A `KeySchemaElement` must be a scalar, top-level attribute (not a nested
  # attribute). The data type must be one of String, Number, or Binary. The
  # attribute cannot be nested within a List or a Map.
  class KeySchemaElement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a key attribute.
    member attribute_name : ::String, "AttributeName", required: true

    # **Required.**
    # The role that this key attribute will assume:
    #
    # - `HASH` - partition key
    # - `RANGE` - sort key
    #
    # **Note:**
    #
    # The partition key of an item is also known as its *hash attribute*.
    # The term "hash attribute" derives from DynamoDB's usage of an internal
    # hash function to evenly distribute data items across partitions, based
    # on their partition key values.
    #
    # The sort key of an item is also known as its *range attribute*. The
    # term "range attribute" derives from the way DynamoDB stores items with
    # the same partition key physically close together, in sorted order by
    # the sort key value.
    member key_type : (AWS::DynamoDBStreams::KeyType | ::String), "KeyType", converter: AWS::DynamoDBStreams::Converters::KeyType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::KeyType, KeyType,
    {Hash, "HASH", ""},
    {Range, "RANGE", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Too many operations for a given subscriber.
    member message : ::String, "message"

    define_shape_methods
  end

  # There is no limit to the number of daily on-demand backups that can be
  # taken.
  #
  # For most purposes, up to 500 simultaneous table operations are allowed
  # per account. These operations include `CreateTable`, `UpdateTable`,
  # `DeleteTable`,`UpdateTimeToLive`, `RestoreTableFromBackup`, and
  # `RestoreTableToPointInTime`.
  #
  # When you are creating a table with one or more secondary indexes, you
  # can have up to 250 such requests running at a time. However, if the
  # table or index specifications are complex, then DynamoDB might
  # temporarily reduce the number of concurrent operations.
  #
  # When importing into DynamoDB, up to 50 simultaneous import table
  # operations are allowed per account.
  #
  # There is a soft account quota of 2,500 tables.
  #
  # GetRecords was called with a value of more than 1000 for the limit
  # request parameter.
  #
  # More than 2 processes are reading from the same streams shard at the
  # same time. Exceeding this limit may result in request throttling.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Represents the input of a `ListStreams` operation.
  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If this parameter is provided, then only the streams associated with
    # this table name are returned.
    member table_name : ::String, "TableName"

    # The maximum number of streams to return. The upper limit is 100.
    member limit : ::Int32, "Limit"

    # The ARN (Amazon Resource Name) of the first item that this operation
    # will evaluate. Use the value that was returned for
    # `LastEvaluatedStreamArn` in the previous operation.
    member exclusive_start_stream_arn : ::String, "ExclusiveStartStreamArn"

    define_shape_methods
  end

  # Represents the output of a `ListStreams` operation.
  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of stream descriptors associated with the current account and
    # endpoint.
    member streams : ::Array(AWS::DynamoDBStreams::Stream), "Streams"

    # The stream ARN of the item where the operation stopped, inclusive of
    # the previous result set. Use this value to start a new operation,
    # excluding this value in the new request.
    #
    # If `LastEvaluatedStreamArn` is empty, then the "last page" of results
    # has been processed and there is no more data to be retrieved.
    #
    # If `LastEvaluatedStreamArn` is not empty, it does not necessarily mean
    # that there is more data in the result set. The only way to know when
    # you have reached the end of the result set is when
    # `LastEvaluatedStreamArn` is empty.
    member last_evaluated_stream_arn : ::String, "LastEvaluatedStreamArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::OperationType, OperationType,
    {Insert, "INSERT", ""},
    {Modify, "MODIFY", ""},
    {Remove, "REMOVE", ""},
  )

  # A description of a unique event within a stream.
  class Record
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A globally unique identifier for the event that was recorded in this
    # stream record.
    member event_id : ::String, "eventID"

    # The type of data modification that was performed on the DynamoDB
    # table:
    #
    # - `INSERT` - a new item was added to the table.
    # - `MODIFY` - one or more of an existing item's attributes were
    #   modified.
    # - `REMOVE` - the item was deleted from the table
    member event_name : (AWS::DynamoDBStreams::OperationType | ::String), "eventName", converter: AWS::DynamoDBStreams::Converters::OperationType

    # The version number of the stream record format. This number is updated
    # whenever the structure of `Record` is modified.
    #
    # Client applications must not assume that `eventVersion` will remain at
    # a particular value, as this number is subject to change at any time.
    # In general, `eventVersion` will only increase as the low-level
    # DynamoDB Streams API evolves.
    member event_version : ::String, "eventVersion"

    # The Amazon Web Services service from which the stream record
    # originated. For DynamoDB Streams, this is `aws:dynamodb`.
    member event_source : ::String, "eventSource"

    # The region in which the `GetRecords` request was received.
    member aws_region : ::String, "awsRegion"

    # The main body of the stream record, containing all of the
    # DynamoDB-specific fields.
    member dynamodb : AWS::DynamoDBStreams::StreamRecord, "dynamodb"

    # Items that are deleted by the Time to Live process after expiration
    # have the following fields:
    #
    # - Records[].userIdentity.type "Service"
    # - Records[].userIdentity.principalId "dynamodb.amazonaws.com"
    member user_identity : AWS::DynamoDBStreams::Identity, "userIdentity"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource which is being requested does not exist.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation tried to access a nonexistent table or index. The resource
  # might not be specified correctly, or its status might not be `ACTIVE`.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The beginning and ending sequence numbers for the stream records
  # contained within a shard.
  class SequenceNumberRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The first sequence number for the stream records contained within a
    # shard. String contains numeric characters only.
    member starting_sequence_number : ::String, "StartingSequenceNumber"

    # The last sequence number for the stream records contained within a
    # shard. String contains numeric characters only.
    member ending_sequence_number : ::String, "EndingSequenceNumber"

    define_shape_methods
  end

  # A uniquely identified group of stream records within a stream.
  class Shard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The system-generated identifier for this shard.
    member shard_id : ::String, "ShardId"

    # The range of possible sequence numbers for the shard.
    member sequence_number_range : AWS::DynamoDBStreams::SequenceNumberRange, "SequenceNumberRange"

    # The shard ID of the current shard's parent.
    member parent_shard_id : ::String, "ParentShardId"

    define_shape_methods
  end

  # This optional field contains the filter definition for the
  # `DescribeStream` API.
  class ShardFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the type of filter to be applied on the `DescribeStream` API.
    # Currently, the only value this parameter accepts is `CHILD_SHARDS`.
    member type_ : (AWS::DynamoDBStreams::ShardFilterType | ::String), "Type", converter: AWS::DynamoDBStreams::Converters::ShardFilterType

    # Contains the `shardId` of the parent shard for which you are
    # requesting child shards.
    #
    # *Sample request:*
    member shard_id : ::String, "ShardId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::ShardFilterType, ShardFilterType,
    {ChildShards, "CHILD_SHARDS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::ShardIteratorType, ShardIteratorType,
    {TrimHorizon, "TRIM_HORIZON", ""},
    {Latest, "LATEST", ""},
    {AtSequenceNumber, "AT_SEQUENCE_NUMBER", ""},
    {AfterSequenceNumber, "AFTER_SEQUENCE_NUMBER", ""},
    {AtTimestamp, "AT_TIMESTAMP", ""},
  )

  # Represents all of the data describing a particular stream.
  class Stream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the stream.
    member stream_arn : ::String, "StreamArn"

    # The DynamoDB table with which the stream is associated.
    member table_name : ::String, "TableName"

    # A timestamp, in ISO 8601 format, for this stream.
    #
    # Note that `LatestStreamLabel` is not a unique identifier for the
    # stream, because it is possible that a stream from another table might
    # have the same timestamp. However, the combination of the following
    # three elements is guaranteed to be unique:
    #
    # - the Amazon Web Services customer ID.
    # - the table name
    # - the `StreamLabel`
    member stream_label : ::String, "StreamLabel"

    define_shape_methods
  end

  # Represents all of the data describing a particular stream.
  class StreamDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the stream.
    member stream_arn : ::String, "StreamArn"

    # A timestamp, in ISO 8601 format, for this stream.
    #
    # Note that `LatestStreamLabel` is not a unique identifier for the
    # stream, because it is possible that a stream from another table might
    # have the same timestamp. However, the combination of the following
    # three elements is guaranteed to be unique:
    #
    # - the Amazon Web Services customer ID.
    # - the table name
    # - the `StreamLabel`
    member stream_label : ::String, "StreamLabel"

    # Indicates the current status of the stream:
    #
    # - `ENABLING` - Streams is currently being enabled on the DynamoDB
    #   table.
    # - `ENABLED` - the stream is enabled.
    # - `DISABLING` - Streams is currently being disabled on the DynamoDB
    #   table.
    # - `DISABLED` - the stream is disabled.
    member stream_status : (AWS::DynamoDBStreams::StreamStatus | ::String), "StreamStatus", converter: AWS::DynamoDBStreams::Converters::StreamStatus

    # Indicates the format of the records within this stream:
    #
    # - `KEYS_ONLY` - only the key attributes of items that were modified in
    #   the DynamoDB table.
    # - `NEW_IMAGE` - entire items from the table, as they appeared after
    #   they were modified.
    # - `OLD_IMAGE` - entire items from the table, as they appeared before
    #   they were modified.
    # - `NEW_AND_OLD_IMAGES` - both the new and the old images of the items
    #   from the table.
    member stream_view_type : (AWS::DynamoDBStreams::StreamViewType | ::String), "StreamViewType", converter: AWS::DynamoDBStreams::Converters::StreamViewType

    # The date and time when the request to create this stream was issued.
    member creation_request_date_time : ::Time, "CreationRequestDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The DynamoDB table with which the stream is associated.
    member table_name : ::String, "TableName"

    # The key attribute(s) of the stream's DynamoDB table.
    member key_schema : ::Array(AWS::DynamoDBStreams::KeySchemaElement), "KeySchema"

    # The shards that comprise the stream.
    member shards : ::Array(AWS::DynamoDBStreams::Shard), "Shards"

    # The shard ID of the item where the operation stopped, inclusive of the
    # previous result set. Use this value to start a new operation,
    # excluding this value in the new request.
    #
    # If `LastEvaluatedShardId` is empty, then the "last page" of results
    # has been processed and there is currently no more data to be
    # retrieved.
    #
    # If `LastEvaluatedShardId` is not empty, it does not necessarily mean
    # that there is more data in the result set. The only way to know when
    # you have reached the end of the result set is when
    # `LastEvaluatedShardId` is empty.
    member last_evaluated_shard_id : ::String, "LastEvaluatedShardId"

    define_shape_methods
  end

  # A description of a single data modification that was performed on an
  # item in a DynamoDB table.
  class StreamRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate date and time when the stream record was created, in
    # [UNIX epoch time](http://www.epochconverter.com/) format and rounded
    # down to the closest second. Some tools and SDKs may convert this value
    # to a different format, such as [ISO
    # 8601](https://www.iso.org/iso-8601-date-and-time-format.html).
    member approximate_creation_date_time : ::Time, "ApproximateCreationDateTime", converter: AWS::JSON::EpochSecondsConverter

    # The primary key attribute(s) for the DynamoDB item that was modified.
    member keys : ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type), "Keys", converter: AWS::DynamoDBStreams::AttributeValue::JSONHashValueConverter

    # The item in the DynamoDB table as it appeared after it was modified.
    member new_image : ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type), "NewImage", converter: AWS::DynamoDBStreams::AttributeValue::JSONHashValueConverter

    # The item in the DynamoDB table as it appeared before it was modified.
    member old_image : ::Hash(::String, AWS::DynamoDBStreams::AttributeValue::Type), "OldImage", converter: AWS::DynamoDBStreams::AttributeValue::JSONHashValueConverter

    # The sequence number of the stream record.
    member sequence_number : ::String, "SequenceNumber"

    # The size of the stream record, in bytes.
    member size_bytes : ::Int64, "SizeBytes"

    # The type of data from the modified DynamoDB item that was captured in
    # this stream record:
    #
    # - `KEYS_ONLY` - only the key attributes of the modified item.
    # - `NEW_IMAGE` - the entire item, as it appeared after it was modified.
    # - `OLD_IMAGE` - the entire item, as it appeared before it was
    #   modified.
    # - `NEW_AND_OLD_IMAGES` - both the new and the old item images of the
    #   item.
    member stream_view_type : (AWS::DynamoDBStreams::StreamViewType | ::String), "StreamViewType", converter: AWS::DynamoDBStreams::Converters::StreamViewType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::StreamStatus, StreamStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DynamoDBStreams::StreamViewType, StreamViewType,
    {NewImage, "NEW_IMAGE", ""},
    {OldImage, "OLD_IMAGE", ""},
    {NewAndOldImages, "NEW_AND_OLD_IMAGES", ""},
    {KeysOnly, "KEYS_ONLY", ""},
  )

  struct TrimmedDataAccessExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # "The data you are trying to access has been trimmed.
    member message : ::String, "message"

    define_shape_methods
  end

  # The operation attempted to read past the oldest stream record in a
  # shard.
  #
  # In DynamoDB Streams, there is a 24 hour limit on data retention. Stream
  # records whose age exceeds this limit are subject to removal (trimming)
  # from the stream. You might receive a TrimmedDataAccessException if:
  #
  # - You request a shard iterator with a sequence number older than the
  #   trim point (24 hours).
  # - You obtain a shard iterator, but before you use the iterator in a
  #   `GetRecords` request, a stream record in the shard exceeds the 24 hour
  #   period and is trimmed. This causes the iterator to access a record
  #   that no longer exists.
  class TrimmedDataAccessException < ServiceError
    json_error TrimmedDataAccessExceptionPayload, message: message, message_key: "message"
  end
end
