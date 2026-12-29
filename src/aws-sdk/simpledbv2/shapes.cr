require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SimpleDBv2
  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates a conflict with one or more parameters of the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The current state of the export. Current possible values include :
  # PENDING - export request received, IN_PROGRESS - export is being
  # processed, SUCCEEDED - export completed successfully, and FAILED -
  # export encountered an error.
  ::AWS::Core.define_aws_enum(::AWS::SimpleDBv2::ExportStatus, ExportStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information about an export, including its unique identifier,
  # current status, creation time, and the domain being exported.
  class ExportSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique ARN identifier of the export.
    member export_arn : ::String, "exportArn", required: true

    # **Required.**
    # The current state of the export. Current possible values include :
    # PENDING - export request received, IN_PROGRESS - export is being
    # processed, SUCCEEDED - export completed successfully, and FAILED -
    # export encountered an error.
    member export_status : (AWS::SimpleDBv2::ExportStatus | ::String), "exportStatus", converter: AWS::SimpleDBv2::Converters::ExportStatus, required: true

    # **Required.**
    # Timestamp when the export request was received by the service
    member requested_at : ::Time, "requestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the domain for which the export was created.
    member domain_name : ::String, "domainName", required: true

    define_shape_methods
  end

  class GetExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique ARN identifier of the export.
    member export_arn : ::String, "exportArn", required: true

    define_shape_methods
  end

  class GetExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique ARN identifier of the export.
    member export_arn : ::String, "exportArn", required: true

    # **Required.**
    # The client token provided for this export.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The current state of the export. Current possible values include :
    # PENDING - export request received, IN_PROGRESS - export is being
    # processed, SUCCEEDED - export completed successfully, and FAILED -
    # export encountered an error.
    member export_status : (AWS::SimpleDBv2::ExportStatus | ::String), "exportStatus", converter: AWS::SimpleDBv2::Converters::ExportStatus, required: true

    # **Required.**
    # The name of the domain that was exported.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # Timestamp when the export request was received by the service.
    member requested_at : ::Time, "requestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the S3 bucket for this export.
    member s3_bucket : ::String, "s3Bucket", required: true

    # The S3 key prefix provided in the corresponding StartDomainExport
    # request.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    # The S3 SSE encryption algorithm for this export.
    member s3_sse_algorithm : (AWS::SimpleDBv2::S3SseAlgorithm | ::String), "s3SseAlgorithm", converter: AWS::SimpleDBv2::Converters::S3SseAlgorithm

    # The KMS key ID for this export.
    member s3_sse_kms_key_id : ::String, "s3SseKmsKeyId"

    # The S3 bucket owner account ID for this export.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    # Failure code for the result of the failed export.
    member failure_code : ::String, "failureCode"

    # Export failure reason description.
    member failure_message : ::String, "failureMessage"

    # The name of the manifest summary file for the export.
    member export_manifest : ::String, "exportManifest"

    # Total number of exported items.
    member items_count : ::Int64, "itemsCount"

    # The timestamp indicating the cutoff point for data inclusion in the
    # export. All data inserted or modified before this time will be present
    # in the exported data. Data insertions or modifications after this
    # timestamp may or may not be present in the export.
    member export_data_cutoff_time : ::Time, "exportDataCutoffTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified next token is not valid.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Parameters that must not be used together were used together in the
  # request.
  class InvalidParameterCombinationException < ServiceError
    json_error InvalidParameterCombinationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter value is not valid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  class ListExportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the domain to filter exports. If not provided, exports for
    # all the domains will be listed.
    member domain_name : ::String, "domainName"

    # The maximum number of exports to return in a single response.
    member max_results : ::Int32, "maxResults"

    # A pagination token used to retrieve the next page of results. This
    # token is obtained from the nextToken field in the previous
    # ListExportsResponse. Leave empty for the first request.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListExportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of export summaries containing export ARN, status, request
    # timestamp, and associated domain name.
    member export_summaries : ::Array(AWS::SimpleDBv2::ExportSummary), "exportSummaries", required: true

    # A pagination token indicating that more results are available. To
    # retrieve the next page of results, provide this token in a subsequent
    # ListExports request. If null or empty, there are no more results to
    # retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct NoSuchDomainExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified domain does not exist.
  class NoSuchDomainException < ServiceError
    json_error NoSuchDomainExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchExportExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Export with specified ARN does not exist.
  class NoSuchExportException < ServiceError
    json_error NoSuchExportExceptionPayload, message: message, message_key: "message"
  end

  struct NumberExportsLimitExceededPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # Cannot start export as export quota limit was exceeded
  class NumberExportsLimitExceeded < ServiceError
    json_error NumberExportsLimitExceededPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SimpleDBv2::S3SseAlgorithm, S3SseAlgorithm,
    {Aes256, "AES256", ""},
    {Kms, "KMS", ""},
  )

  class StartDomainExportRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Providing a ClientToken makes the call to StartDomainExport API
    # idempotent, meaning that multiple identical calls have the same effect
    # as one single call. A client token is valid for 8 hours after the
    # first request that uses it is completed. After 8 hours, any request
    # with the same client token is treated as a new request. Do not
    # resubmit the same request with the same client token for more than 8
    # hours, or the result might not be idempotent. If you submit a request
    # with the same client token but a change in other parameters within the
    # 8-hour idempotency window, a ConflictException will be returned.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The name of the domain to export.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The name of the S3 bucket where the domain data will be exported.
    member s3_bucket : ::String, "s3Bucket", required: true

    # The prefix string to be used to generate the S3 object keys for export
    # artifacts.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    # The server-side encryption algorithm to use for the exported data in
    # S3. Valid values are: AES256 (SSE-S3) and KMS (SSE-KMS). If not
    # specified, bucket's default encryption will apply.
    member s3_sse_algorithm : (AWS::SimpleDBv2::S3SseAlgorithm | ::String), "s3SseAlgorithm", converter: AWS::SimpleDBv2::Converters::S3SseAlgorithm

    # The KMS key ID to use for server-side encryption with AWS KMS-managed
    # keys (SSE-KMS). This parameter is only expected with KMS as the S3 SSE
    # algorithm.
    member s3_sse_kms_key_id : ::String, "s3SseKmsKeyId"

    # The ID of the AWS account that owns the bucket the export will be
    # stored in.
    member s3_bucket_owner : ::String, "s3BucketOwner"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDomainExportResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The client token that was provided in the request.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # Unique ARN identifier of the export.
    member export_arn : ::String, "exportArn", required: true

    # **Required.**
    # Timestamp when the export request was received by the service.
    member requested_at : ::Time, "requestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end
end
