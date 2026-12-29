require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BackupSearch
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # User does not have sufficient access to perform this action.
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # This filters by recovery points within the CreatedAfter and
  # CreatedBefore timestamps.
  class BackupCreationTimeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This timestamp includes recovery points only created after the
    # specified time.
    member created_after : ::Time, "CreatedAfter", converter: AWS::JSON::EpochSecondsConverter

    # This timestamp includes recovery points only created before the
    # specified time.
    member created_before : ::Time, "CreatedBefore", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Updating or deleting a resource can cause an inconsistent state.
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # This exception occurs when a conflict with a previous successful
  # operation is detected. This generally occurs when the previous operation
  # did not have time to propagate to the host serving the current request.
  #
  # A retry (with appropriate backoff logic) is the recommended response to
  # this exception.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # This contains information results retrieved from a search job that may
  # not have completed.
  class CurrentSearchProgress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This number is the sum of all backups that have been scanned so far
    # during a search job.
    member recovery_points_scanned_count : ::Int32, "RecoveryPointsScannedCount"

    # This number is the sum of all items that have been scanned so far
    # during a search job.
    member items_scanned_count : ::Int64, "ItemsScannedCount"

    # This number is the sum of all items that match the item filters in a
    # search job in progress.
    member items_matched_count : ::Int64, "ItemsMatchedCount"

    define_shape_methods
  end

  # This contains arrays of objects, which may include CreationTimes time
  # condition objects, FilePaths string objects, LastModificationTimes time
  # condition objects,
  class EBSItemFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can include 1 to 10 values.
    #
    # If one file path is included, the results will return only items that
    # match the file path.
    #
    # If more than one file path is included, the results will return all
    # items that match any of the file paths.
    member file_paths : ::Array(AWS::BackupSearch::StringCondition), "FilePaths"

    # You can include 1 to 10 values.
    #
    # If one is included, the results will return only items that match.
    #
    # If more than one is included, the results will return all items that
    # match any of the included values.
    member sizes : ::Array(AWS::BackupSearch::LongCondition), "Sizes"

    # You can include 1 to 10 values.
    #
    # If one is included, the results will return only items that match.
    #
    # If more than one is included, the results will return all items that
    # match any of the included values.
    member creation_times : ::Array(AWS::BackupSearch::TimeCondition), "CreationTimes"

    # You can include 1 to 10 values.
    #
    # If one is included, the results will return only items that match.
    #
    # If more than one is included, the results will return all items that
    # match any of the included values.
    member last_modification_times : ::Array(AWS::BackupSearch::TimeCondition), "LastModificationTimes"

    define_shape_methods
  end

  # These are the items returned in the results of a search of Amazon EBS
  # backup metadata.
  class EBSResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # These are one or more items in the results that match values for the
    # Amazon Resource Name (ARN) of recovery points returned in a search of
    # Amazon EBS backup metadata.
    member backup_resource_arn : ::String, "BackupResourceArn"

    # These are one or more items in the results that match values for the
    # Amazon Resource Name (ARN) of source resources returned in a search of
    # Amazon EBS backup metadata.
    member source_resource_arn : ::String, "SourceResourceArn"

    # The name of the backup vault.
    member backup_vault_name : ::String, "BackupVaultName"

    # These are one or more items in the results that match values for file
    # systems returned in a search of Amazon EBS backup metadata.
    member file_system_identifier : ::String, "FileSystemIdentifier"

    # These are one or more items in the results that match values for file
    # paths returned in a search of Amazon EBS backup metadata.
    member file_path : ::String, "FilePath"

    # These are one or more items in the results that match values for file
    # sizes returned in a search of Amazon EBS backup metadata.
    member file_size : ::Int64, "FileSize"

    # These are one or more items in the results that match values for
    # creation times returned in a search of Amazon EBS backup metadata.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # These are one or more items in the results that match values for Last
    # Modified Time returned in a search of Amazon EBS backup metadata.
    member last_modified_time : ::Time, "LastModifiedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_resource_arn="
      @backup_resource_arn.inspect(io)
      io << ", source_resource_arn="
      @source_resource_arn.inspect(io)
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", file_system_identifier="
      @file_system_identifier.inspect(io)
      io << ", file_path="
      io << "[REDACTED]"
      io << ", file_size="
      @file_size.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", last_modified_time="
      @last_modified_time.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::ExportJobStatus, ExportJobStatus,
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
  )

  # This is the summary of an export job.
  class ExportJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the unique string that identifies a specific export job.
    member export_job_identifier : ::String, "ExportJobIdentifier", required: true

    # This is the unique ARN (Amazon Resource Name) that belongs to the new
    # export job.
    member export_job_arn : ::String, "ExportJobArn"

    # The status of the export job is one of the following:
    #
    # `CREATED`; `RUNNING`; `FAILED`; or `COMPLETED`.
    member status : (AWS::BackupSearch::ExportJobStatus | ::String), "Status", converter: AWS::BackupSearch::Converters::ExportJobStatus

    # This is a timestamp of the time the export job was created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # This is a timestamp of the time the export job compeleted.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # A status message is a string that is returned for an export job.
    #
    # A status message is included for any status other than `COMPLETED`
    # without issues.
    member status_message : ::String, "StatusMessage"

    # The unique string that identifies the Amazon Resource Name (ARN) of
    # the specified search job.
    member search_job_arn : ::String, "SearchJobArn"

    define_shape_methods
  end

  # This contains the export specification object.
  module ExportSpecification
    module Readers
      define_variant_readers(
        {as_s3_export_specification, Variants::S3ExportSpecification, AWS::BackupSearch::S3ExportSpecification},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # This specifies the destination Amazon S3 bucket for the export job.
      # And, if included, it also specifies the destination prefix.
      class S3ExportSpecification
        getter value : AWS::BackupSearch::S3ExportSpecification

        def initialize(@value : AWS::BackupSearch::S3ExportSpecification)
        end

        include Readers
        override_variant_reader(as_s3_export_specification, AWS::BackupSearch::S3ExportSpecification)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupSearch::S3ExportSpecification.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3ExportSpecification | Unknown

    define_variant_factories(
      {s3_export_specification, S3ExportSpecification, AWS::BackupSearch::S3ExportSpecification},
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
                 when "s3ExportSpecification" then Variants::S3ExportSpecification.new(pull)
                 else                              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ExportSpecification",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ExportSpecification",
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
              in Variants::S3ExportSpecification then "s3ExportSpecification"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupSearch::ExportSpecification::Unknown"))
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
        pull.read_array { arr << ::AWS::BackupSearch::ExportSpecification.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupSearch::ExportSpecification.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupSearch::ExportSpecification.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupSearch::ExportSpecification.to_json(__v, json) } }
        end
      end
    end
  end

  class GetSearchJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Required unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "SearchJobIdentifier"}

    define_shape_methods
  end

  class GetSearchJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the specified search job.
    #
    # A search job may have one of the following statuses: `RUNNING`;
    # `COMPLETED`; `STOPPED`; `FAILED`; `TIMED_OUT`; or `EXPIRED` .
    member status : (AWS::BackupSearch::SearchJobState | ::String), "Status", converter: AWS::BackupSearch::Converters::SearchJobState, required: true

    # **Required.**
    # The search scope is all backup properties input into a search.
    member search_scope : AWS::BackupSearch::SearchScope, "SearchScope", required: true

    # **Required.**
    # Item Filters represent all input item properties specified when the
    # search was created.
    member item_filters : AWS::BackupSearch::ItemFilters, "ItemFilters", required: true

    # **Required.**
    # The date and time that a search job was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The unique string that identifies the specified search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", required: true

    # **Required.**
    # The unique string that identifies the Amazon Resource Name (ARN) of
    # the specified search job.
    member search_job_arn : ::String, "SearchJobArn", required: true

    # Returned name of the specified search job.
    member name : ::String, "Name"

    # Returned summary of the specified search job scope, including:
    #
    # - TotalBackupsToScanCount, the number of recovery points returned by
    #   the search.
    # - TotalItemsToScanCount, the number of items returned by the search.
    member search_scope_summary : AWS::BackupSearch::SearchScopeSummary, "SearchScopeSummary"

    # Returns numbers representing BackupsScannedCount, ItemsScanned, and
    # ItemsMatched.
    member current_search_progress : AWS::BackupSearch::CurrentSearchProgress, "CurrentSearchProgress"

    # A status message will be returned for either a earch job with a status
    # of `ERRORED` or a status of `COMPLETED` jobs with issues.
    #
    # For example, a message may say that a search contained recovery points
    # unable to be scanned because of a permissions issue.
    member status_message : ::String, "StatusMessage"

    # The encryption key for the specified search job.
    #
    # Example:
    # `arn:aws:kms:us-west-2:111122223333:key/1234abcd-12ab-34cd-56ef-1234567890ab`.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # The date and time that a search job completed, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetSearchResultExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is the unique string that identifies a specific export job.
    #
    # Required for this operation.
    member export_job_identifier : ::String, "ExportJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "ExportJobIdentifier"}

    define_shape_methods
  end

  class GetSearchResultExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the unique string that identifies the specified export job.
    member export_job_identifier : ::String, "ExportJobIdentifier", required: true

    # The unique Amazon Resource Name (ARN) that uniquely identifies the
    # export job.
    member export_job_arn : ::String, "ExportJobArn"

    # This is the current status of the export job.
    member status : (AWS::BackupSearch::ExportJobStatus | ::String), "Status", converter: AWS::BackupSearch::Converters::ExportJobStatus

    # The date and time that an export job was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that an export job completed, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CreationTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # A status message is a string that is returned for search job with a
    # status of `FAILED`, along with steps to remedy and retry the
    # operation.
    member status_message : ::String, "StatusMessage"

    # The export specification consists of the destination S3 bucket to
    # which the search results were exported, along with the destination
    # prefix.
    member export_specification : AWS::BackupSearch::ExportSpecification::Type, "ExportSpecification", converter: AWS::BackupSearch::ExportSpecification

    # The unique string that identifies the Amazon Resource Name (ARN) of
    # the specified search job.
    member search_job_arn : ::String, "SearchJobArn"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unexpected error during processing of request.
    member message : ::String, "message"

    # Retry the call after number of seconds.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal server error occurred. Retry your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # Item Filters represent all input item properties specified when the
  # search was created.
  #
  # Contains either EBSItemFilters or S3ItemFilters
  class ItemFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This array can contain CreationTimes, ETags, ObjectKeys, Sizes, or
    # VersionIds objects.
    member s3_item_filters : ::Array(AWS::BackupSearch::S3ItemFilter), "S3ItemFilters"

    # This array can contain CreationTimes, FilePaths,
    # LastModificationTimes, or Sizes objects.
    member ebs_item_filters : ::Array(AWS::BackupSearch::EBSItemFilter), "EBSItemFilters"

    define_shape_methods
  end

  class ListSearchJobBackupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "SearchJobIdentifier"}

    # The next item following a partial list of returned backups included in
    # a search job.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSearchJobBackupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recovery points returned the results of a search job
    member results : ::Array(AWS::BackupSearch::SearchJobBackupsResult), "Results", required: true

    # The next item following a partial list of returned backups included in
    # a search job.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSearchJobResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "SearchJobIdentifier"}

    # The next item following a partial list of returned search job results.
    #
    # For example, if a request is made to return `MaxResults` number of
    # search job results, `NextToken` allows you to return more items in
    # your list starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSearchJobResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results consist of either EBSResultItem or S3ResultItem.
    member results : ::Array(AWS::BackupSearch::ResultItem::Type), "Results", converter: AWS::BackupSearch::ResultItem::JSONArrayConverter, required: true

    # The next item following a partial list of search job results.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " results="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSearchJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Include this parameter to filter list by search job status.
    member by_status : (AWS::BackupSearch::SearchJobState | ::String), "ByStatus", converter: AWS::BackupSearch::Converters::SearchJobState, ignore_serialize: true, http: {location: :query, wire: "Status"}

    # The next item following a partial list of returned search jobs.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListSearchJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The search jobs among the list, with details of the returned search
    # jobs.
    member search_jobs : ::Array(AWS::BackupSearch::SearchJobSummary), "SearchJobs", required: true

    # The next item following a partial list of returned backups included in
    # a search job.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSearchResultExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The search jobs to be included in the export job can be filtered by
    # including this parameter.
    member status : (AWS::BackupSearch::ExportJobStatus | ::String), "Status", converter: AWS::BackupSearch::Converters::ExportJobStatus, ignore_serialize: true, http: {location: :query, wire: "Status"}

    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", ignore_serialize: true, http: {location: :query, wire: "SearchJobIdentifier"}

    # The next item following a partial list of returned backups included in
    # a search job.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "NextToken"}

    # The maximum number of resource list items to be returned.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "MaxResults"}

    define_shape_methods
  end

  class ListSearchResultExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The operation returns the included export jobs.
    member export_jobs : ::Array(AWS::BackupSearch::ExportJobSummary), "ExportJobs", required: true

    # The next item following a partial list of returned backups included in
    # a search job.
    #
    # For example, if a request is made to return `MaxResults` number of
    # backups, `NextToken` allows you to return more items in your list
    # starting at the location pointed to by the next token.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource.>
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of tags returned by the operation.
    member tags : ::Hash(::String, ::String?), "Tags"

    define_shape_methods
  end

  # The long condition contains a `Value` and can optionally contain an
  # `Operator`.
  class LongCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of an item included in one of the search item filters.
    member value : ::Int64, "Value", required: true

    # A string that defines what values will be returned.
    #
    # If this is included, avoid combinations of operators that will return
    # all possible values. For example, including both `EQUALS_TO` and
    # `NOT_EQUALS_TO` with a value of `4` will return all values.
    member operator : (AWS::BackupSearch::LongConditionOperator | ::String), "Operator", default: AWS::BackupSearch::LongConditionOperator::EqualsTo, converter: AWS::BackupSearch::Converters::LongConditionOperator

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::LongConditionOperator, LongConditionOperator,
    {EqualsTo, "EQUALS_TO", ""},
    {NotEqualsTo, "NOT_EQUALS_TO", ""},
    {LessThanEqualTo, "LESS_THAN_EQUAL_TO", ""},
    {GreaterThanEqualTo, "GREATER_THAN_EQUAL_TO", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Request references a resource which does not exist.
    member message : ::String, "message"

    # **Required.**
    # Hypothetical identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Hypothetical type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource was not found for this request.
  #
  # Confirm the resource information, such as the ARN or type is correct and
  # exists, then retry the request.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::ResourceType, ResourceType,
    {S3, "S3", ""},
    {Ebs, "EBS", ""},
  )

  # This is an object representing the item returned in the results of a
  # search for a specific resource type.
  module ResultItem
    module Readers
      define_variant_readers(
        {as_s3_result_item, Variants::S3ResultItem, AWS::BackupSearch::S3ResultItem},
        {as_ebs_result_item, Variants::EBSResultItem, AWS::BackupSearch::EBSResultItem},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # These are items returned in the search results of an Amazon S3 search.
      class S3ResultItem
        getter value : AWS::BackupSearch::S3ResultItem

        def initialize(@value : AWS::BackupSearch::S3ResultItem)
        end

        include Readers
        override_variant_reader(as_s3_result_item, AWS::BackupSearch::S3ResultItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupSearch::S3ResultItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # These are items returned in the search results of an Amazon EBS
      # search.
      class EBSResultItem
        getter value : AWS::BackupSearch::EBSResultItem

        def initialize(@value : AWS::BackupSearch::EBSResultItem)
        end

        include Readers
        override_variant_reader(as_ebs_result_item, AWS::BackupSearch::EBSResultItem)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::BackupSearch::EBSResultItem.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3ResultItem | Variants::EBSResultItem | Unknown

    define_variant_factories(
      {s3_result_item, S3ResultItem, AWS::BackupSearch::S3ResultItem},
      {ebs_result_item, EBSResultItem, AWS::BackupSearch::EBSResultItem},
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
                 when "S3ResultItem"  then Variants::S3ResultItem.new(pull)
                 when "EBSResultItem" then Variants::EBSResultItem.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResultItem",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResultItem",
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
              in Variants::S3ResultItem  then "S3ResultItem"
              in Variants::EBSResultItem then "EBSResultItem"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("BackupSearch::ResultItem::Unknown"))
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
        pull.read_array { arr << ::AWS::BackupSearch::ResultItem.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::BackupSearch::ResultItem.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::BackupSearch::ResultItem.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::BackupSearch::ResultItem.to_json(__v, json) } }
        end
      end
    end
  end

  # This specification contains a required string of the destination bucket;
  # optionally, you can include the destination prefix.
  class S3ExportSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This specifies the destination Amazon S3 bucket for the export job.
    member destination_bucket : ::String, "DestinationBucket", required: true

    # This specifies the prefix for the destination Amazon S3 bucket for the
    # export job.
    member destination_prefix : ::String, "DestinationPrefix"

    define_shape_methods
  end

  # This contains arrays of objects, which may include ObjectKeys, Sizes,
  # CreationTimes, VersionIds, and/or Etags.
  class S3ItemFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can include 1 to 10 values.
    #
    # If one value is included, the results will return only items that
    # match the value.
    #
    # If more than one value is included, the results will return all items
    # that match any of the values.
    member object_keys : ::Array(AWS::BackupSearch::StringCondition), "ObjectKeys"

    # You can include 1 to 10 values.
    #
    # If one value is included, the results will return only items that
    # match the value.
    #
    # If more than one value is included, the results will return all items
    # that match any of the values.
    member sizes : ::Array(AWS::BackupSearch::LongCondition), "Sizes"

    # You can include 1 to 10 values.
    #
    # If one value is included, the results will return only items that
    # match the value.
    #
    # If more than one value is included, the results will return all items
    # that match any of the values.
    member creation_times : ::Array(AWS::BackupSearch::TimeCondition), "CreationTimes"

    # You can include 1 to 10 values.
    #
    # If one value is included, the results will return only items that
    # match the value.
    #
    # If more than one value is included, the results will return all items
    # that match any of the values.
    member version_ids : ::Array(AWS::BackupSearch::StringCondition), "VersionIds"

    # You can include 1 to 10 values.
    #
    # If one value is included, the results will return only items that
    # match the value.
    #
    # If more than one value is included, the results will return all items
    # that match any of the values.
    member e_tags : ::Array(AWS::BackupSearch::StringCondition), "ETags"

    define_shape_methods
  end

  # These are the items returned in the results of a search of Amazon S3
  # backup metadata.
  class S3ResultItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # These are items in the returned results that match recovery point
    # Amazon Resource Names (ARN) input during a search of Amazon S3 backup
    # metadata.
    member backup_resource_arn : ::String, "BackupResourceArn"

    # These are items in the returned results that match source Amazon
    # Resource Names (ARN) input during a search of Amazon S3 backup
    # metadata.
    member source_resource_arn : ::String, "SourceResourceArn"

    # The name of the backup vault.
    member backup_vault_name : ::String, "BackupVaultName"

    # This is one or more items returned in the results of a search of
    # Amazon S3 backup metadata that match the values input for object key.
    member object_key : ::String, "ObjectKey"

    # These are items in the returned results that match values for object
    # size(s) input during a search of Amazon S3 backup metadata.
    member object_size : ::Int64, "ObjectSize"

    # These are one or more items in the returned results that match values
    # for item creation time input during a search of Amazon S3 backup
    # metadata.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # These are one or more items in the returned results that match values
    # for ETags input during a search of Amazon S3 backup metadata.
    member e_tag : ::String, "ETag"

    # These are one or more items in the returned results that match values
    # for version IDs input during a search of Amazon S3 backup metadata.
    member version_id : ::String, "VersionId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " backup_resource_arn="
      @backup_resource_arn.inspect(io)
      io << ", source_resource_arn="
      @source_resource_arn.inspect(io)
      io << ", backup_vault_name="
      @backup_vault_name.inspect(io)
      io << ", object_key="
      io << "[REDACTED]"
      io << ", object_size="
      @object_size.inspect(io)
      io << ", creation_time="
      @creation_time.inspect(io)
      io << ", e_tag="
      @e_tag.inspect(io)
      io << ", version_id="
      @version_id.inspect(io)
      io << ">"
    end
  end

  # This contains the information about recovery points returned in results
  # of a search job.
  class SearchJobBackupsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is the status of the search job backup result.
    member status : (AWS::BackupSearch::SearchJobState | ::String), "Status", converter: AWS::BackupSearch::Converters::SearchJobState

    # This is the status message included with the results.
    member status_message : ::String, "StatusMessage"

    # This is the resource type of the search.
    member resource_type : (AWS::BackupSearch::ResourceType | ::String), "ResourceType", converter: AWS::BackupSearch::Converters::ResourceType

    # The Amazon Resource Name (ARN) that uniquely identifies the backup
    # resources.
    member backup_resource_arn : ::String, "BackupResourceArn"

    # The Amazon Resource Name (ARN) that uniquely identifies the source
    # resources.
    member source_resource_arn : ::String, "SourceResourceArn"

    # This is the creation time of the backup index.
    member index_creation_time : ::Time, "IndexCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # This is the creation time of the backup (recovery point).
    member backup_creation_time : ::Time, "BackupCreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::SearchJobState, SearchJobState,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Stopping, "STOPPING", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
  )

  # This is information pertaining to a search job.
  class SearchJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier"

    # The unique string that identifies the Amazon Resource Name (ARN) of
    # the specified search job.
    member search_job_arn : ::String, "SearchJobArn"

    # This is the name of the search job.
    member name : ::String, "Name"

    # This is the status of the search job.
    member status : (AWS::BackupSearch::SearchJobState | ::String), "Status", converter: AWS::BackupSearch::Converters::SearchJobState

    # This is the creation time of the search job.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # This is the completion time of the search job.
    member completion_time : ::Time, "CompletionTime", converter: AWS::JSON::EpochSecondsConverter

    # Returned summary of the specified search job scope, including:
    #
    # - TotalBackupsToScanCount, the number of recovery points returned by
    #   the search.
    # - TotalItemsToScanCount, the number of items returned by the search.
    member search_scope_summary : AWS::BackupSearch::SearchScopeSummary, "SearchScopeSummary"

    # A status message will be returned for either a earch job with a status
    # of `ERRORED` or a status of `COMPLETED` jobs with issues.
    #
    # For example, a message may say that a search contained recovery points
    # unable to be scanned because of a permissions issue.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  # The search scope is all backup properties input into a search.
  class SearchScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource types included in a search.
    #
    # Eligible resource types include S3 and EBS.
    member backup_resource_types : ::Array((AWS::BackupSearch::ResourceType | ::String)), "BackupResourceTypes", converter: ::JSON::ArrayConverter(AWS::BackupSearch::Converters::ResourceType), required: true

    # This is the time a backup resource was created.
    member backup_resource_creation_time : AWS::BackupSearch::BackupCreationTimeFilter, "BackupResourceCreationTime"

    # The Amazon Resource Name (ARN) that uniquely identifies the source
    # resources.
    member source_resource_arns : ::Array(::String), "SourceResourceArns"

    # The Amazon Resource Name (ARN) that uniquely identifies the backup
    # resources.
    member backup_resource_arns : ::Array(::String), "BackupResourceArns"

    # These are one or more tags on the backup (recovery point).
    member backup_resource_tags : ::Hash(::String, ::String?), "BackupResourceTags"

    define_shape_methods
  end

  # The summary of the specified search job scope, including:
  #
  # - TotalBackupsToScanCount, the number of recovery points returned by the
  #   search.
  # - TotalItemsToScanCount, the number of items returned by the search.
  class SearchScopeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # This is the count of the total number of backups that will be scanned
    # in a search.
    member total_recovery_points_to_scan_count : ::Int32, "TotalRecoveryPointsToScanCount"

    # This is the count of the total number of items that will be scanned in
    # a search.
    member total_items_to_scan_count : ::Int64, "TotalItemsToScanCount"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This request was not successful due to a service quota exceeding
    # limits.
    member message : ::String, "message"

    # **Required.**
    # Identifier of the resource.
    member resource_id : ::String, "resourceId"

    # **Required.**
    # Type of resource.
    member resource_type : ::String, "resourceType"

    # **Required.**
    # This is the code unique to the originating service with the quota.
    member service_code : ::String, "serviceCode"

    # **Required.**
    # This is the code specific to the quota type.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The request denied due to exceeding the quota limits permitted.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  class StartSearchJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of tags returned by the operation.
    member tags : ::Hash(::String, ::String?), "Tags"

    # Include alphanumeric characters to create a name for this search job.
    member name : ::String, "Name"

    # The encryption key for the specified search job.
    member encryption_key_arn : ::String, "EncryptionKeyArn"

    # Include this parameter to allow multiple identical calls for
    # idempotency.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it is completed. After this time, any request with the same token is
    # treated as a new request.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # This object can contain BackupResourceTypes, BackupResourceArns,
    # BackupResourceCreationTime, BackupResourceTags, and SourceResourceArns
    # to filter the recovery points returned by the search job.
    member search_scope : AWS::BackupSearch::SearchScope, "SearchScope", required: true

    # Item Filters represent all input item properties specified when the
    # search was created.
    #
    # Contains either EBSItemFilters or S3ItemFilters
    member item_filters : AWS::BackupSearch::ItemFilters, "ItemFilters"

    define_shape_methods
  end

  class StartSearchJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique string that identifies the Amazon Resource Name (ARN) of
    # the specified search job.
    member search_job_arn : ::String, "SearchJobArn"

    # The date and time that a job was created, in Unix format and
    # Coordinated Universal Time (UTC). The value of `CompletionTime` is
    # accurate to milliseconds. For example, the value 1516925490.087
    # represents Friday, January 26, 2018 12:11:30.087 AM.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier"

    define_shape_methods
  end

  class StartSearchResultExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", required: true

    # **Required.**
    # This specification contains a required string of the destination
    # bucket; optionally, you can include the destination prefix.
    member export_specification : AWS::BackupSearch::ExportSpecification::Type, "ExportSpecification", converter: AWS::BackupSearch::ExportSpecification, required: true

    # Include this parameter to allow multiple identical calls for
    # idempotency.
    #
    # A client token is valid for 8 hours after the first request that uses
    # it is completed. After this time, any request with the same token is
    # treated as a new request.
    member client_token : ::String, "ClientToken"

    # Optional tags to include. A tag is a key-value pair you can use to
    # manage, filter, and search for your resources. Allowed characters
    # include UTF-8 letters, numbers, spaces, and the following characters:
    # + - = . _ : /.
    member tags : ::Hash(::String, ::String?), "Tags"

    # This parameter specifies the role ARN used to start the search results
    # export jobs.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  class StartSearchResultExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the unique identifier that specifies the new export job.
    member export_job_identifier : ::String, "ExportJobIdentifier", required: true

    # This is the unique ARN (Amazon Resource Name) that belongs to the new
    # export job.
    member export_job_arn : ::String, "ExportJobArn"

    define_shape_methods
  end

  class StopSearchJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique string that specifies the search job.
    member search_job_identifier : ::String, "SearchJobIdentifier", ignore_serialize: true, required: true, http: {location: :label, wire: "SearchJobIdentifier"}

    define_shape_methods
  end

  class StopSearchJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # This contains the value of the string and can contain one or more
  # operators.
  class StringCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the string.
    member value : ::String, "Value", required: true

    # A string that defines what values will be returned.
    #
    # If this is included, avoid combinations of operators that will return
    # all possible values. For example, including both `EQUALS_TO` and
    # `NOT_EQUALS_TO` with a value of `4` will return all values.
    member operator : (AWS::BackupSearch::StringConditionOperator | ::String), "Operator", default: AWS::BackupSearch::StringConditionOperator::EqualsTo, converter: AWS::BackupSearch::Converters::StringConditionOperator

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::StringConditionOperator, StringConditionOperator,
    {EqualsTo, "EQUALS_TO", ""},
    {NotEqualsTo, "NOT_EQUALS_TO", ""},
    {Contains, "CONTAINS", ""},
    {DoesNotContain, "DOES_NOT_CONTAIN", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
    {DoesNotBeginWith, "DOES_NOT_BEGIN_WITH", ""},
    {DoesNotEndWith, "DOES_NOT_END_WITH", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource.
    #
    # This is the resource that will have the indicated tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # Required tags to include. A tag is a key-value pair you can use to
    # manage, filter, and search for your resources. Allowed characters
    # include UTF-8 letters, numbers, spaces, and the following characters:
    # + - = . _ : /.
    member tags : ::Hash(::String, ::String?), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Request was unsuccessful due to request throttling.
    member message : ::String, "message"

    # This is the code unique to the originating service.
    member service_code : ::String, "serviceCode"

    # This is the code unique to the originating service with the quota.
    member quota_code : ::String, "quotaCode"

    # Retry the call after number of seconds.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  # A time condition denotes a creation time, last modification time, or
  # other time.
  class TimeCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is the timestamp value of the time condition.
    member value : ::Time, "Value", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A string that defines what values will be returned.
    #
    # If this is included, avoid combinations of operators that will return
    # all possible values. For example, including both `EQUALS_TO` and
    # `NOT_EQUALS_TO` with a value of `4` will return all values.
    member operator : (AWS::BackupSearch::TimeConditionOperator | ::String), "Operator", default: AWS::BackupSearch::TimeConditionOperator::EqualsTo, converter: AWS::BackupSearch::Converters::TimeConditionOperator

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BackupSearch::TimeConditionOperator, TimeConditionOperator,
    {EqualsTo, "EQUALS_TO", ""},
    {NotEqualsTo, "NOT_EQUALS_TO", ""},
    {LessThanEqualTo, "LESS_THAN_EQUAL_TO", ""},
    {GreaterThanEqualTo, "GREATER_THAN_EQUAL_TO", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the resource
    # where you want to remove tags.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # This required parameter contains the tag keys you want to remove from
    # the source.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The input fails to satisfy the constraints specified by an Amazon
    # service.
    member message : ::String, "message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by a service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
