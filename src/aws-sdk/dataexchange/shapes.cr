require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DataExchange
  class AcceptDataGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant to accept.
    member data_grant_arn : ::String, "DataGrantArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DataGrantArn"}

    define_shape_methods
  end

  class AcceptDataGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the accepted data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The distribution scope for the data grant.
    member grant_distribution_scope : (AWS::DataExchange::GrantDistributionScope | ::String), "GrantDistributionScope", converter: AWS::DataExchange::Converters::GrantDistributionScope, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the accepted data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal"

    # The description of the accepted data grant.
    member description : ::String, "Description"

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::AcceptanceStateFilterValue, AcceptanceStateFilterValue,
    {PendingReceiverAcceptance, "PENDING_RECEIVER_ACCEPTANCE", ""},
    {Accepted, "ACCEPTED", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Access to the resource is denied.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to the resource is denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # What occurs after a certain event.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details for the export revision to Amazon S3 action.
    member export_revision_to_s3 : AWS::DataExchange::AutoExportRevisionToS3RequestDetails, "ExportRevisionToS3"

    define_shape_methods
  end

  # The API Gateway API that is the asset.
  class ApiGatewayApiAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The API description of the API asset.
    member api_description : ::String, "ApiDescription"

    # The API endpoint of the API asset.
    member api_endpoint : ::String, "ApiEndpoint"

    # The unique identifier of the API asset.
    member api_id : ::String, "ApiId"

    # The API key of the API asset.
    member api_key : ::String, "ApiKey"

    # The API name of the API asset.
    member api_name : ::String, "ApiName"

    # The download URL of the API specification of the API asset.
    member api_specification_download_url : ::String, "ApiSpecificationDownloadUrl"

    # The date and time that the upload URL expires, in ISO 8601 format.
    member api_specification_download_url_expires_at : ::Time, "ApiSpecificationDownloadUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The protocol type of the API asset.
    member protocol_type : (AWS::DataExchange::ProtocolType | ::String), "ProtocolType", converter: AWS::DataExchange::Converters::ProtocolType

    # The stage of the API asset.
    member stage : ::String, "Stage"

    define_shape_methods
  end

  # The configuration for the asset, which can include tags.
  class AssetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tags to be applied to assets created by the job.
    member tags : ::Array(AWS::DataExchange::Tag), "Tags"

    define_shape_methods
  end

  # The destination for the asset.
  class AssetDestinationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the asset.
    member asset_id : ::String, "AssetId", required: true

    # **Required.**
    # The Amazon S3 bucket that is the destination for the asset.
    member bucket : ::String, "Bucket", required: true

    # The name of the object in Amazon S3 for the asset.
    member key : ::String, "Key"

    define_shape_methods
  end

  # Details about the asset.
  class AssetDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon S3 object that is the asset.
    member s3_snapshot_asset : AWS::DataExchange::S3SnapshotAsset, "S3SnapshotAsset"

    # The Amazon Redshift datashare that is the asset.
    member redshift_data_share_asset : AWS::DataExchange::RedshiftDataShareAsset, "RedshiftDataShareAsset"

    # Information about the API Gateway API asset.
    member api_gateway_api_asset : AWS::DataExchange::ApiGatewayApiAsset, "ApiGatewayApiAsset"

    # The Amazon S3 data access that is the asset.
    member s3_data_access_asset : AWS::DataExchange::S3DataAccessAsset, "S3DataAccessAsset"

    # The AWS Lake Formation data permission that is the asset.
    member lake_formation_data_permission_asset : AWS::DataExchange::LakeFormationDataPermissionAsset, "LakeFormationDataPermissionAsset"

    define_shape_methods
  end

  # An asset in AWS Data Exchange is a piece of data (Amazon S3 object) or a
  # means of fulfilling data (Amazon Redshift datashare or Amazon API
  # Gateway API, AWS Lake Formation data permission, or Amazon S3 data
  # access). The asset can be a structured data file, an image file, or some
  # other data file that can be stored as an Amazon S3 object, an Amazon API
  # Gateway API, or an Amazon Redshift datashare, an AWS Lake Formation data
  # permission, or an Amazon S3 data access. When you create an import job
  # for your files, API Gateway APIs, Amazon Redshift datashares, AWS Lake
  # Formation data permission, or Amazon S3 data access, you create an asset
  # in AWS Data Exchange.
  class AssetEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the asset.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # Details about the asset.
    member asset_details : AWS::DataExchange::AssetDetails, "AssetDetails", required: true

    # **Required.**
    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType, required: true

    # **Required.**
    # The date and time that the asset was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier for the data set associated with this asset.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the asset.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the asset. When importing from Amazon S3, the Amazon S3
    # object key is used as the asset name. When exporting to Amazon S3, the
    # asset name is used as default target Amazon S3 object key. When
    # importing from Amazon API Gateway API, the API name is used as the
    # asset name. When importing from Amazon Redshift, the datashare name is
    # used as the asset name. When importing from AWS Lake Formation, the
    # static values of "Database(s) included in LF-tag policy" or "Table(s)
    # included in LF-tag policy" are used as the asset name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier for the revision associated with this asset.
    member revision_id : ::String, "RevisionId", required: true

    # **Required.**
    # The date and time that the asset was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The asset ID of the owned asset corresponding to the entitled asset
    # being viewed. This parameter is returned when an asset owner is
    # viewing the entitled copy of its owned asset.
    member source_id : ::String, "SourceId"

    define_shape_methods
  end

  # The source of the assets.
  class AssetSourceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket that's part of the source of the asset.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The name of the object in Amazon S3 for the asset.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::AssetType, AssetType,
    {S3Snapshot, "S3_SNAPSHOT", ""},
    {RedshiftDataShare, "REDSHIFT_DATA_SHARE", ""},
    {ApiGatewayApi, "API_GATEWAY_API", ""},
    {S3DataAccess, "S3_DATA_ACCESS", ""},
    {LakeFormationDataPermission, "LAKE_FORMATION_DATA_PERMISSION", ""},
  )

  # A revision destination is the Amazon S3 bucket folder destination to
  # where the export will be sent.
  class AutoExportRevisionDestinationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket that is the destination for the event action.
    member bucket : ::String, "Bucket", required: true

    # A string representing the pattern for generated names of the
    # individual assets in the revision. For more information about key
    # patterns, see [Key patterns when exporting
    # revisions](https://docs.aws.amazon.com/data-exchange/latest/userguide/jobs.html#revision-export-keypatterns).
    member key_pattern : ::String, "KeyPattern"

    define_shape_methods
  end

  # Details of the operation to be performed by the job.
  class AutoExportRevisionToS3RequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A revision destination is the Amazon S3 bucket folder destination to
    # where the export will be sent.
    member revision_destination : AWS::DataExchange::AutoExportRevisionDestinationEntry, "RevisionDestination", required: true

    # Encryption configuration for the auto export job.
    member encryption : AWS::DataExchange::ExportServerSideEncryption, "Encryption"

    define_shape_methods
  end

  class CancelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::Code, Code,
    {AccessDeniedException, "ACCESS_DENIED_EXCEPTION", ""},
    {InternalServerException, "INTERNAL_SERVER_EXCEPTION", ""},
    {MalwareDetected, "MALWARE_DETECTED", ""},
    {ResourceNotFoundException, "RESOURCE_NOT_FOUND_EXCEPTION", ""},
    {ServiceQuotaExceededException, "SERVICE_QUOTA_EXCEEDED_EXCEPTION", ""},
    {ValidationException, "VALIDATION_EXCEPTION", ""},
    {MalwareScanEncryptedFile, "MALWARE_SCAN_ENCRYPTED_FILE", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request couldn't be completed because it conflicted with the
    # current state of the resource.
    member message : ::String, "Message"

    # The unique identifier for the resource with the conflict.
    member resource_id : ::String, "ResourceId"

    # The type of the resource with the conflict.
    member resource_type : (AWS::DataExchange::ResourceType | ::String), "ResourceType", converter: AWS::DataExchange::Converters::ResourceType

    define_shape_methods
  end

  # The request couldn't be completed because it conflicted with the current
  # state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class CreateDataGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The distribution scope of the data grant.
    member grant_distribution_scope : (AWS::DataExchange::GrantDistributionScope | ::String), "GrantDistributionScope", converter: AWS::DataExchange::Converters::GrantDistributionScope, required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The ID of the data set used to create the data grant.
    member source_data_set_id : ::String, "SourceDataSetId", required: true

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    # The description of the data grant.
    member description : ::String, "Description"

    # The tags to add to the data grant. A tag is a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDataGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The distribution scope for the data grant.
    member grant_distribution_scope : (AWS::DataExchange::GrantDistributionScope | ::String), "GrantDistributionScope", converter: AWS::DataExchange::Converters::GrantDistributionScope, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data set used to create the data grant.
    member source_data_set_id : ::String, "SourceDataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data grant.
    member description : ::String, "Description"

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    # The tags associated to the data grant. A tag is a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDataSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType, required: true

    # **Required.**
    # A description for the data set. This value can be up to 16,348
    # characters long.
    member description : ::String, "Description", required: true

    # **Required.**
    # The name of the data set.
    member name : ::String, "Name", required: true

    # A data set tag is an optional label that you can assign to a data set
    # when you create it. Each tag consists of a key and an optional value,
    # both of which you define. When you use tagging, you can also use
    # tag-based access control in IAM policies to control access to these
    # data sets and revisions.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDataSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the data set.
    member arn : ::String, "Arn"

    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType

    # The date and time that the data set was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The description for the data set.
    member description : ::String, "Description"

    # The unique identifier for the data set.
    member id : ::String, "Id"

    # The name of the data set.
    member name : ::String, "Name"

    # A property that defines the data set as OWNED by the account (for
    # providers) or ENTITLED to the account (for subscribers).
    member origin : (AWS::DataExchange::Origin | ::String), "Origin", converter: AWS::DataExchange::Converters::Origin

    # If the origin of this data set is ENTITLED, includes the details for
    # the product on AWS Marketplace.
    member origin_details : AWS::DataExchange::OriginDetails, "OriginDetails"

    # The data set ID of the owned data set corresponding to the entitled
    # data set being viewed. This parameter is returned when a data set
    # owner is viewing the entitled copy of its owned data set.
    member source_id : ::String, "SourceId"

    # The tags for the data set.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the data set was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateEventActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action", required: true

    # **Required.**
    # What occurs to start an action.
    member event : AWS::DataExchange::Event, "Event", required: true

    # Key-value pairs that you can associate with the event action.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateEventActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action"

    # The ARN for the event action.
    member arn : ::String, "Arn"

    # The date and time that the event action was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # What occurs to start an action.
    member event : AWS::DataExchange::Event, "Event"

    # The unique identifier for the event action.
    member id : ::String, "Id"

    # The tags for the event action.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the event action was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The details for the CreateJob request.
    member details : AWS::DataExchange::RequestDetails, "Details", required: true

    # **Required.**
    # The type of job to be created.
    member type_ : (AWS::DataExchange::Type | ::String), "Type", converter: AWS::DataExchange::Converters::Type, required: true

    # The configuration for the asset, including tags to be applied to
    # assets created by the job.
    member asset_configuration : AWS::DataExchange::AssetConfiguration, "AssetConfiguration"

    define_shape_methods
  end

  class CreateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the job.
    member arn : ::String, "Arn"

    # The configuration for the asset, including tags applied to assets
    # created by the job.
    member asset_configuration : AWS::DataExchange::AssetConfiguration, "AssetConfiguration"

    # The date and time that the job was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Details about the job.
    member details : AWS::DataExchange::ResponseDetails, "Details"

    # The errors associated with jobs.
    member errors : ::Array(AWS::DataExchange::JobError), "Errors"

    # The unique identifier for the job.
    member id : ::String, "Id"

    # The state of the job.
    member state : (AWS::DataExchange::State | ::String), "State", converter: AWS::DataExchange::Converters::State

    # The job type.
    member type_ : (AWS::DataExchange::Type | ::String), "Type", converter: AWS::DataExchange::Converters::Type

    # The date and time that the job was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class CreateRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # A revision tag is an optional label that you can assign to a revision
    # when you create it. Each tag consists of a key and an optional value,
    # both of which you define. When you use tagging, you can also use
    # tag-based access control in IAM policies to control access to these
    # data sets and revisions.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the revision.
    member arn : ::String, "Arn"

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # The date and time that the revision was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with the data set
    # revision.
    member data_set_id : ::String, "DataSetId"

    # To publish a revision to a data set in a product, the revision must
    # first be finalized. Finalizing a revision tells AWS Data Exchange that
    # your changes to the assets in the revision are complete. After it's in
    # this read-only state, you can publish the revision to your products.
    # Finalized revisions can be published through the AWS Data Exchange
    # console or the AWS Marketplace Catalog API, using the StartChangeSet
    # AWS Marketplace Catalog API action. When using the API, revisions are
    # uniquely identified by their ARN.
    member finalized : ::Bool, "Finalized", default: false

    # The unique identifier for the revision.
    member id : ::String, "Id"

    # The revision ID of the owned revision corresponding to the entitled
    # revision being viewed. This parameter is returned when a revision
    # owner is viewing the entitled copy of its owned revision.
    member source_id : ::String, "SourceId"

    # The tags for the revision.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the revision was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment"

    # A status indicating that subscribers' access to the revision was
    # revoked.
    member revoked : ::Bool, "Revoked", default: false

    # The date and time that the revision was revoked, in ISO 8601 format.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Details of the operation to create an Amazon S3 data access from an S3
  # bucket.
  class CreateS3DataAccessFromS3BucketRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Details about the S3 data access source asset.
    member asset_source : AWS::DataExchange::S3DataAccessAssetSourceEntry, "AssetSource", required: true

    # **Required.**
    # The unique identifier for the data set associated with the creation of
    # this Amazon S3 data access.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Details about the response of the operation to create an S3 data access
  # from an S3 bucket.
  class CreateS3DataAccessFromS3BucketResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the asset source from an Amazon S3 bucket.
    member asset_source : AWS::DataExchange::S3DataAccessAssetSourceEntry, "AssetSource", required: true

    # **Required.**
    # The unique identifier for this data set.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::DataGrantAcceptanceState, DataGrantAcceptanceState,
    {PendingReceiverAcceptance, "PENDING_RECEIVER_ACCEPTANCE", ""},
    {Accepted, "ACCEPTED", ""},
  )

  # Information about a data grant.
  class DataGrantSummaryEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data set used to create the data grant.
    member source_data_set_id : ::String, "SourceDataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A data set is an AWS resource with one or more revisions.
  class DataSetEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the data set.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType, required: true

    # **Required.**
    # The date and time that the data set was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The description for the data set.
    member description : ::String, "Description", required: true

    # **Required.**
    # The unique identifier for the data set.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the data set.
    member name : ::String, "Name", required: true

    # **Required.**
    # A property that defines the data set as OWNED by the account (for
    # providers) or ENTITLED to the account (for subscribers).
    member origin : (AWS::DataExchange::Origin | ::String), "Origin", converter: AWS::DataExchange::Converters::Origin, required: true

    # **Required.**
    # The date and time that the data set was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # If the origin of this data set is ENTITLED, includes the details for
    # the product on AWS Marketplace.
    member origin_details : AWS::DataExchange::OriginDetails, "OriginDetails"

    # The data set ID of the owned data set corresponding to the entitled
    # data set being viewed. This parameter is returned when a data set
    # owner is viewing the entitled copy of its owned data set.
    member source_id : ::String, "SourceId"

    define_shape_methods
  end

  # Extra details specific to a data update type notification.
  class DataUpdateRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A datetime in the past when the data was updated. This typically means
    # that the underlying resource supporting the data set was updated.
    member data_updated_at : ::Time, "DataUpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The LF-tag policy for database resources.
  class DatabaseLFTagPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of LF-tag conditions that apply to database resources.
    member expression : ::Array(AWS::DataExchange::LFTag), "Expression", required: true

    define_shape_methods
  end

  # The LF-tag policy and permissions for database resources.
  class DatabaseLFTagPolicyAndPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of LF-tag conditions that apply to database resources.
    member expression : ::Array(AWS::DataExchange::LFTag), "Expression", required: true

    # **Required.**
    # The permissions granted to subscribers on database resources.
    member permissions : ::Array((AWS::DataExchange::DatabaseLFTagPolicyPermission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::DataExchange::Converters::DatabaseLFTagPolicyPermission), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::DatabaseLFTagPolicyPermission, DatabaseLFTagPolicyPermission,
    {Describe, "DESCRIBE", ""},
  )

  class DeleteAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for an asset.
    member asset_id : ::String, "AssetId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssetId"}

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    define_shape_methods
  end

  class DeleteDataGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the data grant to delete.
    member data_grant_id : ::String, "DataGrantId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataGrantId"}

    define_shape_methods
  end

  class DeleteDataSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    define_shape_methods
  end

  class DeleteEventActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the event action.
    member event_action_id : ::String, "EventActionId", ignore_serialize: true, required: true, http: {location: :label, wire: "EventActionId"}

    define_shape_methods
  end

  class DeleteRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    define_shape_methods
  end

  # Extra details specific to a deprecation type notification.
  class DeprecationRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A datetime in the future when the data set will be deprecated.
    member deprecation_at : ::Time, "DeprecationAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Information about the job error.
  class Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the job error.
    member import_asset_from_signed_url_job_error_details : AWS::DataExchange::ImportAssetFromSignedUrlJobErrorDetails, "ImportAssetFromSignedUrlJobErrorDetails"

    # Details about the job error.
    member import_assets_from_s3_job_error_details : ::Array(AWS::DataExchange::AssetSourceEntry), "ImportAssetsFromS3JobErrorDetails"

    define_shape_methods
  end

  # What occurs to start an action.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # What occurs to start the revision publish action.
    member revision_published : AWS::DataExchange::RevisionPublished, "RevisionPublished"

    define_shape_methods
  end

  # An event action is an object that defines the relationship between a
  # specific event and an automated action that will be taken on behalf of
  # the customer.
  class EventActionEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) for the event action.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the event action was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # What occurs to start an action.
    member event : AWS::DataExchange::Event, "Event", required: true

    # **Required.**
    # The unique identifier for the event action.
    member id : ::String, "Id", required: true

    # **Required.**
    # The date and time that the event action was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::ExceptionCause, ExceptionCause,
    {InsufficientS3BucketPolicy, "InsufficientS3BucketPolicy", ""},
    {S3AccessDenied, "S3AccessDenied", ""},
  )

  # Details of the operation to be performed by the job.
  class ExportAssetToSignedUrlRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the asset that is exported to a signed URL.
    member asset_id : ::String, "AssetId", required: true

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this export
    # request.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # The details of the export to signed URL response.
  class ExportAssetToSignedUrlResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the asset associated with this export job.
    member asset_id : ::String, "AssetId", required: true

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this export
    # response.
    member revision_id : ::String, "RevisionId", required: true

    # The signed URL for the export request.
    member signed_url : ::String, "SignedUrl"

    # The date and time that the signed URL expires, in ISO 8601 format.
    member signed_url_expires_at : ::Time, "SignedUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Details of the operation to be performed by the job.
  class ExportAssetsToS3RequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination for the asset.
    member asset_destinations : ::Array(AWS::DataExchange::AssetDestinationEntry), "AssetDestinations", required: true

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this export
    # request.
    member revision_id : ::String, "RevisionId", required: true

    # Encryption configuration for the export job.
    member encryption : AWS::DataExchange::ExportServerSideEncryption, "Encryption"

    define_shape_methods
  end

  # Details about the export to Amazon S3 response.
  class ExportAssetsToS3ResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination in Amazon S3 where the asset is exported.
    member asset_destinations : ::Array(AWS::DataExchange::AssetDestinationEntry), "AssetDestinations", required: true

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this export
    # response.
    member revision_id : ::String, "RevisionId", required: true

    # Encryption configuration of the export job.
    member encryption : AWS::DataExchange::ExportServerSideEncryption, "Encryption"

    define_shape_methods
  end

  # Details of the operation to be performed by the job.
  class ExportRevisionsToS3RequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The destination for the revision.
    member revision_destinations : ::Array(AWS::DataExchange::RevisionDestinationEntry), "RevisionDestinations", required: true

    # Encryption configuration for the export job.
    member encryption : AWS::DataExchange::ExportServerSideEncryption, "Encryption"

    define_shape_methods
  end

  # Details about the export revisions to Amazon S3 response.
  class ExportRevisionsToS3ResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the data set associated with this export
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The destination in Amazon S3 where the revision is exported.
    member revision_destinations : ::Array(AWS::DataExchange::RevisionDestinationEntry), "RevisionDestinations", required: true

    # Encryption configuration of the export job.
    member encryption : AWS::DataExchange::ExportServerSideEncryption, "Encryption"

    # The Amazon Resource Name (ARN) of the event action.
    member event_action_arn : ::String, "EventActionArn"

    define_shape_methods
  end

  # Encryption configuration of the export job. Includes the encryption type
  # in addition to the AWS KMS key. The KMS key is only necessary if you
  # chose the KMS encryption type.
  class ExportServerSideEncryption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of server side encryption used for encrypting the objects in
    # Amazon S3.
    member type_ : (AWS::DataExchange::ServerSideEncryptionTypes | ::String), "Type", converter: AWS::DataExchange::Converters::ServerSideEncryptionTypes, required: true

    # The Amazon Resource Name (ARN) of the AWS KMS key you want to use to
    # encrypt the Amazon S3 objects. This parameter is required if you
    # choose aws:kms as an encryption type.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  class GetAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for an asset.
    member asset_id : ::String, "AssetId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssetId"}

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    define_shape_methods
  end

  class GetAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the asset.
    member arn : ::String, "Arn"

    # Details about the asset.
    member asset_details : AWS::DataExchange::AssetDetails, "AssetDetails"

    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType

    # The date and time that the asset was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with this asset.
    member data_set_id : ::String, "DataSetId"

    # The unique identifier for the asset.
    member id : ::String, "Id"

    # The name of the asset. When importing from Amazon S3, the Amazon S3
    # object key is used as the asset name. When exporting to Amazon S3, the
    # asset name is used as default target Amazon S3 object key. When
    # importing from Amazon API Gateway API, the API name is used as the
    # asset name. When importing from Amazon Redshift, the datashare name is
    # used as the asset name. When importing from AWS Lake Formation, the
    # static values of "Database(s) included in the LF-tag policy" or
    # "Table(s) included in the LF-tag policy" are used as the asset name.
    member name : ::String, "Name"

    # The unique identifier for the revision associated with this asset.
    member revision_id : ::String, "RevisionId"

    # The asset ID of the owned asset corresponding to the entitled asset
    # being viewed. This parameter is returned when an asset owner is
    # viewing the entitled copy of its owned asset.
    member source_id : ::String, "SourceId"

    # The tags for the asset.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the asset was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetDataGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the data grant.
    member data_grant_id : ::String, "DataGrantId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataGrantId"}

    define_shape_methods
  end

  class GetDataGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The distribution scope for the data grant.
    member grant_distribution_scope : (AWS::DataExchange::GrantDistributionScope | ::String), "GrantDistributionScope", converter: AWS::DataExchange::Converters::GrantDistributionScope, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data set used to create the data grant.
    member source_data_set_id : ::String, "SourceDataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The description of the data grant.
    member description : ::String, "Description"

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    # The tags associated to the data grant. A tag is a key-value pair.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetDataSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    define_shape_methods
  end

  class GetDataSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the data set.
    member arn : ::String, "Arn"

    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType

    # The date and time that the data set was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The description for the data set.
    member description : ::String, "Description"

    # The unique identifier for the data set.
    member id : ::String, "Id"

    # The name of the data set.
    member name : ::String, "Name"

    # A property that defines the data set as OWNED by the account (for
    # providers) or ENTITLED to the account (for subscribers).
    member origin : (AWS::DataExchange::Origin | ::String), "Origin", converter: AWS::DataExchange::Converters::Origin

    # If the origin of this data set is ENTITLED, includes the details for
    # the product on AWS Marketplace.
    member origin_details : AWS::DataExchange::OriginDetails, "OriginDetails"

    # The data set ID of the owned data set corresponding to the entitled
    # data set being viewed. This parameter is returned when a data set
    # owner is viewing the entitled copy of its owned data set.
    member source_id : ::String, "SourceId"

    # The tags for the data set.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the data set was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetEventActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the event action.
    member event_action_id : ::String, "EventActionId", ignore_serialize: true, required: true, http: {location: :label, wire: "EventActionId"}

    define_shape_methods
  end

  class GetEventActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action"

    # The ARN for the event action.
    member arn : ::String, "Arn"

    # The date and time that the event action was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # What occurs to start an action.
    member event : AWS::DataExchange::Event, "Event"

    # The unique identifier for the event action.
    member id : ::String, "Id"

    # The tags for the event action.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the event action was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the job.
    member arn : ::String, "Arn"

    # The configuration for the asset, including tags applied to assets
    # created by the job.
    member asset_configuration : AWS::DataExchange::AssetConfiguration, "AssetConfiguration"

    # The date and time that the job was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # Details about the job.
    member details : AWS::DataExchange::ResponseDetails, "Details"

    # The errors associated with jobs.
    member errors : ::Array(AWS::DataExchange::JobError), "Errors"

    # The unique identifier for the job.
    member id : ::String, "Id"

    # The state of the job.
    member state : (AWS::DataExchange::State | ::String), "State", converter: AWS::DataExchange::Converters::State

    # The job type.
    member type_ : (AWS::DataExchange::Type | ::String), "Type", converter: AWS::DataExchange::Converters::Type

    # The date and time that the job was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetReceivedDataGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member data_grant_arn : ::String, "DataGrantArn", ignore_serialize: true, required: true, http: {location: :label, wire: "DataGrantArn"}

    define_shape_methods
  end

  class GetReceivedDataGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The distribution scope for the data grant.
    member grant_distribution_scope : (AWS::DataExchange::GrantDistributionScope | ::String), "GrantDistributionScope", converter: AWS::DataExchange::Converters::GrantDistributionScope, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal"

    # The description of the data grant.
    member description : ::String, "Description"

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class GetRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    define_shape_methods
  end

  class GetRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the revision.
    member arn : ::String, "Arn"

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # The date and time that the revision was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with the data set
    # revision.
    member data_set_id : ::String, "DataSetId"

    # To publish a revision to a data set in a product, the revision must
    # first be finalized. Finalizing a revision tells AWS Data Exchange that
    # your changes to the assets in the revision are complete. After it's in
    # this read-only state, you can publish the revision to your products.
    # Finalized revisions can be published through the AWS Data Exchange
    # console or the AWS Marketplace Catalog API, using the StartChangeSet
    # AWS Marketplace Catalog API action. When using the API, revisions are
    # uniquely identified by their ARN.
    member finalized : ::Bool, "Finalized", default: false

    # The unique identifier for the revision.
    member id : ::String, "Id"

    # The revision ID of the owned revision corresponding to the entitled
    # revision being viewed. This parameter is returned when a revision
    # owner is viewing the entitled copy of its owned revision.
    member source_id : ::String, "SourceId"

    # The tags for the revision.
    member tags : ::Hash(::String, ::String), "Tags"

    # The date and time that the revision was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment"

    # A status indicating that subscribers' access to the revision was
    # revoked.
    member revoked : ::Bool, "Revoked", default: false

    # The date and time that the revision was revoked, in ISO 8601 format.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::GrantDistributionScope, GrantDistributionScope,
    {AwsOrganization, "AWS_ORGANIZATION", ""},
    {None, "NONE", ""},
  )

  # The request details.
  class ImportAssetFromApiGatewayApiRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API Gateway API ID.
    member api_id : ::String, "ApiId", required: true

    # **Required.**
    # The API name.
    member api_name : ::String, "ApiName", required: true

    # **Required.**
    # The Base64-encoded MD5 hash of the OpenAPI 3.0 JSON API specification
    # file. It is used to ensure the integrity of the file.
    member api_specification_md5_hash : ::String, "ApiSpecificationMd5Hash", required: true

    # **Required.**
    # The data set ID.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The protocol type.
    member protocol_type : (AWS::DataExchange::ProtocolType | ::String), "ProtocolType", converter: AWS::DataExchange::Converters::ProtocolType, required: true

    # **Required.**
    # The revision ID.
    member revision_id : ::String, "RevisionId", required: true

    # **Required.**
    # The API stage.
    member stage : ::String, "Stage", required: true

    # The API description. Markdown supported.
    member api_description : ::String, "ApiDescription"

    # The API Gateway API key.
    member api_key : ::String, "ApiKey"

    define_shape_methods
  end

  # The response details.
  class ImportAssetFromApiGatewayApiResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API ID.
    member api_id : ::String, "ApiId", required: true

    # **Required.**
    # The API name.
    member api_name : ::String, "ApiName", required: true

    # **Required.**
    # The Base64-encoded Md5 hash for the API asset, used to ensure the
    # integrity of the API at that location.
    member api_specification_md5_hash : ::String, "ApiSpecificationMd5Hash", required: true

    # **Required.**
    # The upload URL of the API specification.
    member api_specification_upload_url : ::String, "ApiSpecificationUploadUrl", required: true

    # **Required.**
    # The date and time that the upload URL expires, in ISO 8601 format.
    member api_specification_upload_url_expires_at : ::Time, "ApiSpecificationUploadUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The data set ID.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The protocol type.
    member protocol_type : (AWS::DataExchange::ProtocolType | ::String), "ProtocolType", converter: AWS::DataExchange::Converters::ProtocolType, required: true

    # **Required.**
    # The revision ID.
    member revision_id : ::String, "RevisionId", required: true

    # **Required.**
    # The API stage.
    member stage : ::String, "Stage", required: true

    # The API description.
    member api_description : ::String, "ApiDescription"

    # The API key.
    member api_key : ::String, "ApiKey"

    define_shape_methods
  end

  # Details about the job error.
  class ImportAssetFromSignedUrlJobErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the job error.
    member asset_name : ::String, "AssetName", required: true

    define_shape_methods
  end

  # Details of the operation to be performed by the job.
  class ImportAssetFromSignedUrlRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the asset. When importing from Amazon S3, the Amazon S3
    # object key is used as the asset name.
    member asset_name : ::String, "AssetName", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The Base64-encoded Md5 hash for the asset, used to ensure the
    # integrity of the file at that location.
    member md5_hash : ::String, "Md5Hash", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # request.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # The details in the response for an import request, including the signed
  # URL and other information.
  class ImportAssetFromSignedUrlResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the asset associated with this import job.
    member asset_name : ::String, "AssetName", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # response.
    member revision_id : ::String, "RevisionId", required: true

    # The Base64-encoded Md5 hash for the asset, used to ensure the
    # integrity of the file at that location.
    member md5_hash : ::String, "Md5Hash"

    # The signed URL.
    member signed_url : ::String, "SignedUrl"

    # The time and date at which the signed URL expires, in ISO 8601 format.
    member signed_url_expires_at : ::Time, "SignedUrlExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Details about the assets imported from an AWS Lake Formation tag policy
  # request.
  class ImportAssetsFromLakeFormationTagPolicyRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier for the AWS Glue Data Catalog.
    member catalog_id : ::String, "CatalogId", required: true

    # **Required.**
    # The IAM role's ARN that allows AWS Data Exchange to assume the role
    # and grant and revoke permissions of subscribers to AWS Lake Formation
    # data permissions.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # job.
    member revision_id : ::String, "RevisionId", required: true

    # A structure for the database object.
    member database : AWS::DataExchange::DatabaseLFTagPolicyAndPermissions, "Database"

    # A structure for the table object.
    member table : AWS::DataExchange::TableLFTagPolicyAndPermissions, "Table"

    define_shape_methods
  end

  # Details from an import AWS Lake Formation tag policy job response.
  class ImportAssetsFromLakeFormationTagPolicyResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the AWS Glue Data Catalog.
    member catalog_id : ::String, "CatalogId", required: true

    # **Required.**
    # The IAM role's ARN that allows AWS Data Exchange to assume the role
    # and grant and revoke permissions to AWS Lake Formation data
    # permissions.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # job.
    member revision_id : ::String, "RevisionId", required: true

    # A structure for the database object.
    member database : AWS::DataExchange::DatabaseLFTagPolicyAndPermissions, "Database"

    # A structure for the table object.
    member table : AWS::DataExchange::TableLFTagPolicyAndPermissions, "Table"

    define_shape_methods
  end

  # Details from an import from Amazon Redshift datashare request.
  class ImportAssetsFromRedshiftDataSharesRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of Amazon Redshift datashare assets.
    member asset_sources : ::Array(AWS::DataExchange::RedshiftDataShareAssetSourceEntry), "AssetSources", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # job.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Details from an import from Amazon Redshift datashare response.
  class ImportAssetsFromRedshiftDataSharesResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Amazon Redshift datashare asset sources.
    member asset_sources : ::Array(AWS::DataExchange::RedshiftDataShareAssetSourceEntry), "AssetSources", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # job.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Details of the operation to be performed by the job.
  class ImportAssetsFromS3RequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Is a list of Amazon S3 bucket and object key pairs.
    member asset_sources : ::Array(AWS::DataExchange::AssetSourceEntry), "AssetSources", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # request.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  # Details from an import from Amazon S3 response.
  class ImportAssetsFromS3ResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Is a list of Amazon S3 bucket and object key pairs.
    member asset_sources : ::Array(AWS::DataExchange::AssetSourceEntry), "AssetSources", required: true

    # **Required.**
    # The unique identifier for the data set associated with this import
    # job.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision associated with this import
    # response.
    member revision_id : ::String, "RevisionId", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message identifying the service exception that occurred.
    member message : ::String, "Message"

    define_shape_methods
  end

  # An exception occurred with the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # AWS Data Exchange Jobs are asynchronous import or export operations used
  # to create or copy assets. A data set owner can both import and export as
  # they see fit. Someone with an entitlement to a data set can only export.
  # Jobs are deleted 90 days after they are created.
  class JobEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the job was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Details of the operation to be performed by the job, such as export
    # destination details or import source details.
    member details : AWS::DataExchange::ResponseDetails, "Details", required: true

    # **Required.**
    # The unique identifier for the job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The state of the job.
    member state : (AWS::DataExchange::State | ::String), "State", converter: AWS::DataExchange::Converters::State, required: true

    # **Required.**
    # The job type.
    member type_ : (AWS::DataExchange::Type | ::String), "Type", converter: AWS::DataExchange::Converters::Type, required: true

    # **Required.**
    # The date and time that the job was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The configuration for the asset, including tags applied to assets
    # created by the job.
    member asset_configuration : AWS::DataExchange::AssetConfiguration, "AssetConfiguration"

    # Errors for jobs.
    member errors : ::Array(AWS::DataExchange::JobError), "Errors"

    define_shape_methods
  end

  # An error that occurred with the job request.
  class JobError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code for the job error.
    member code : (AWS::DataExchange::Code | ::String), "Code", converter: AWS::DataExchange::Converters::Code, required: true

    # **Required.**
    # The message related to the job error.
    member message : ::String, "Message", required: true

    # The details about the job error.
    member details : AWS::DataExchange::Details, "Details"

    # The name of the limit that was reached.
    member limit_name : (AWS::DataExchange::JobErrorLimitName | ::String), "LimitName", converter: AWS::DataExchange::Converters::JobErrorLimitName

    # The value of the exceeded limit.
    member limit_value : ::Float64, "LimitValue", default: 0.0, converter: AWS::JSON::Float64Converter

    # The unique identifier for the resource related to the error.
    member resource_id : ::String, "ResourceId"

    # The type of resource related to the error.
    member resource_type : (AWS::DataExchange::JobErrorResourceTypes | ::String), "ResourceType", converter: AWS::DataExchange::Converters::JobErrorResourceTypes

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::JobErrorLimitName, JobErrorLimitName,
    {AssetsPerRevision, "Assets per revision", ""},
    {AssetSizeInGb, "Asset size in GB", ""},
    {AmazonRedshiftDatashareAssetsPerRevision, "Amazon Redshift datashare assets per revision", ""},
    {AwsLakeFormationDataPermissionAssetsPerRevision, "AWS Lake Formation data permission assets per revision", ""},
    {AmazonS3DataAccessAssetsPerRevision, "Amazon S3 data access assets per revision", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::JobErrorResourceTypes, JobErrorResourceTypes,
    {Revision, "REVISION", ""},
    {Asset, "ASSET", ""},
    {DataSet, "DATA_SET", ""},
  )

  # The Amazon Resource Name (ARN) of the AWS KMS key used to encrypt the
  # shared S3 objects.
  class KmsKeyToGrant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS KMS CMK (Key Management System Customer Managed Key) used to
    # encrypt S3 objects in the shared S3 Bucket. AWS Data exchange will
    # create a KMS grant for each subscriber to allow them to access and
    # decrypt their entitled data that is encrypted using this KMS key
    # specified.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::LFPermission, LFPermission,
    {Describe, "DESCRIBE", ""},
    {Select, "SELECT", ""},
  )

  # Details about the AWS Lake Formation resource (Table or Database)
  # included in the AWS Lake Formation data permission.
  class LFResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the database resource included in the AWS Lake Formation
    # data permission.
    member database : AWS::DataExchange::DatabaseLFTagPolicy, "Database"

    # Details about the table resource included in the AWS Lake Formation
    # data permission.
    member table : AWS::DataExchange::TableLFTagPolicy, "Table"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::LFResourceType, LFResourceType,
    {Table, "TABLE", ""},
    {Database, "DATABASE", ""},
  )

  # A structure that allows an LF-admin to grant permissions on certain
  # conditions.
  class LFTag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key name for the LF-tag.
    member tag_key : ::String, "TagKey", required: true

    # **Required.**
    # A list of LF-tag values.
    member tag_values : ::Array(::String), "TagValues", required: true

    define_shape_methods
  end

  # Details about the LF-tag policy.
  class LFTagPolicyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier for the AWS Glue Data Catalog.
    member catalog_id : ::String, "CatalogId", required: true

    # **Required.**
    # The resource type for which the LF-tag policy applies.
    member resource_type : (AWS::DataExchange::LFResourceType | ::String), "ResourceType", converter: AWS::DataExchange::Converters::LFResourceType, required: true

    # **Required.**
    # Details for the Lake Formation Resources included in the LF-tag
    # policy.
    member resource_details : AWS::DataExchange::LFResourceDetails, "ResourceDetails", required: true

    define_shape_methods
  end

  # The AWS Lake Formation data permission asset.
  class LakeFormationDataPermissionAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Details about the AWS Lake Formation data permission.
    member lake_formation_data_permission_details : AWS::DataExchange::LakeFormationDataPermissionDetails, "LakeFormationDataPermissionDetails", required: true

    # **Required.**
    # The data permission type.
    member lake_formation_data_permission_type : (AWS::DataExchange::LakeFormationDataPermissionType | ::String), "LakeFormationDataPermissionType", converter: AWS::DataExchange::Converters::LakeFormationDataPermissionType, required: true

    # **Required.**
    # The permissions granted to the subscribers on the resource.
    member permissions : ::Array((AWS::DataExchange::LFPermission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::DataExchange::Converters::LFPermission), required: true

    # The IAM role's ARN that allows AWS Data Exchange to assume the role
    # and grant and revoke permissions to AWS Lake Formation data
    # permissions.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Details about the AWS Lake Formation data permission.
  class LakeFormationDataPermissionDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the LF-tag policy.
    member lf_tag_policy : AWS::DataExchange::LFTagPolicyDetails, "LFTagPolicy"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::LakeFormationDataPermissionType, LakeFormationDataPermissionType,
    {LfTagPolicy, "LFTagPolicy", ""},
  )

  # Extra details specific to the affected scope in this LF data set.
  class LakeFormationTagPolicyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The underlying Glue database that the notification is referring to.
    member database : ::String, "Database"

    # The underlying Glue table that the notification is referring to.
    member table : ::String, "Table"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::LimitName, LimitName,
    {ProductsPerAccount, "Products per account", ""},
    {DataSetsPerAccount, "Data sets per account", ""},
    {DataSetsPerProduct, "Data sets per product", ""},
    {RevisionsPerDataSet, "Revisions per data set", ""},
    {AssetsPerRevision, "Assets per revision", ""},
    {AssetsPerImportJobFromAmazonS3, "Assets per import job from Amazon S3", ""},
    {AssetPerExportJobFromAmazonS3, "Asset per export job from Amazon S3", ""},
    {AssetSizeInGb, "Asset size in GB", ""},
    {ConcurrentInProgressJobsToExportAssetsToAmazonS3, "Concurrent in progress jobs to export assets to Amazon S3", ""},
    {ConcurrentInProgressJobsToExportAssetsToASignedUrl, "Concurrent in progress jobs to export assets to a signed URL", ""},
    {ConcurrentInProgressJobsToImportAssetsFromAmazonS3, "Concurrent in progress jobs to import assets from Amazon S3", ""},
    {ConcurrentInProgressJobsToImportAssetsFromASignedUrl, "Concurrent in progress jobs to import assets from a signed URL", ""},
    {ConcurrentInProgressJobsToExportRevisionsToAmazonS3, "Concurrent in progress jobs to export revisions to Amazon S3", ""},
    {EventActionsPerAccount, "Event actions per account", ""},
    {AutoExportEventActionsPerDataSet, "Auto export event actions per data set", ""},
    {AmazonRedshiftDatashareAssetsPerImportJobFromRedshift, "Amazon Redshift datashare assets per import job from Redshift", ""},
    {ConcurrentInProgressJobsToImportAssetsFromAmazonRedshiftDatashares, "Concurrent in progress jobs to import assets from Amazon Redshift datashares", ""},
    {RevisionsPerAmazonRedshiftDatashareDataSet, "Revisions per Amazon Redshift datashare data set", ""},
    {AmazonRedshiftDatashareAssetsPerRevision, "Amazon Redshift datashare assets per revision", ""},
    {ConcurrentInProgressJobsToImportAssetsFromAnApiGatewayApi, "Concurrent in progress jobs to import assets from an API Gateway API", ""},
    {AmazonApiGatewayApiAssetsPerRevision, "Amazon API Gateway API assets per revision", ""},
    {RevisionsPerAmazonApiGatewayApiDataSet, "Revisions per Amazon API Gateway API data set", ""},
    {ConcurrentInProgressJobsToImportAssetsFromAnAwsLakeFormationTagPolicy, "Concurrent in progress jobs to import assets from an AWS Lake Formation tag policy", ""},
    {AwsLakeFormationDataPermissionAssetsPerRevision, "AWS Lake Formation data permission assets per revision", ""},
    {RevisionsPerAwsLakeFormationDataPermissionDataSet, "Revisions per AWS Lake Formation data permission data set", ""},
    {RevisionsPerAmazonS3DataAccessDataSet, "Revisions per Amazon S3 data access data set", ""},
    {AmazonS3DataAccessAssetsPerRevision, "Amazon S3 data access assets per revision", ""},
    {ConcurrentInProgressJobsToCreateAmazonS3DataAccessAssetsFromS3Buckets, "Concurrent in progress jobs to create Amazon S3 data access assets from S3 buckets", ""},
    {ActiveAndPendingDataGrants, "Active and pending data grants", ""},
    {PendingDataGrantsPerConsumer, "Pending data grants per consumer", ""},
  )

  class ListDataGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDataGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains a list of data grant information.
    member data_grant_summaries : ::Array(AWS::DataExchange::DataGrantSummaryEntry), "DataGrantSummaries"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDataSetRevisionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # The maximum number of results returned by a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDataSetRevisionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The asset objects listed by the request.
    member revisions : ::Array(AWS::DataExchange::RevisionEntry), "Revisions"

    define_shape_methods
  end

  class ListDataSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results returned by a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A property that defines the data set as OWNED by the account (for
    # providers) or ENTITLED to the account (for subscribers).
    member origin : ::String, "Origin", ignore_serialize: true, http: {location: :query, wire: "origin"}

    define_shape_methods
  end

  class ListDataSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data set objects listed by the request.
    member data_sets : ::Array(AWS::DataExchange::DataSetEntry), "DataSets"

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEventActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the event source.
    member event_source_id : ::String, "EventSourceId", ignore_serialize: true, http: {location: :query, wire: "eventSourceId"}

    # The maximum number of results returned by a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEventActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event action objects listed by the request.
    member event_actions : ::Array(AWS::DataExchange::EventActionEntry), "EventActions"

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, http: {location: :query, wire: "dataSetId"}

    # The maximum number of results returned by a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, http: {location: :query, wire: "revisionId"}

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The jobs listed by the request.
    member jobs : ::Array(AWS::DataExchange::JobEntry), "Jobs"

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReceivedDataGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The acceptance state of the data grants to list.
    member acceptance_state : ::Array((AWS::DataExchange::AcceptanceStateFilterValue | ::String)), "AcceptanceState", converter: ::JSON::ArrayConverter(AWS::DataExchange::Converters::AcceptanceStateFilterValue), ignore_serialize: true, http: {location: :query, wire: "acceptanceState", list: true}

    define_shape_methods
  end

  class ListReceivedDataGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains a list of received data grant information.
    member data_grant_summaries : ::Array(AWS::DataExchange::ReceivedDataGrantSummariesEntry), "DataGrantSummaries"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRevisionAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    # The maximum number of results returned by a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRevisionAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The asset objects listed by the request.
    member assets : ::Array(AWS::DataExchange::AssetEntry), "Assets"

    # The token value retrieved from a previous call to access the next page
    # of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies an AWS
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A label that consists of a customer-defined key and an optional value.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Extra details specific to this notification.
  class NotificationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Extra details specific to a data update type notification.
    member data_update : AWS::DataExchange::DataUpdateRequestDetails, "DataUpdate"

    # Extra details specific to a deprecation type notification.
    member deprecation : AWS::DataExchange::DeprecationRequestDetails, "Deprecation"

    # Extra details specific to a schema change type notification.
    member schema_change : AWS::DataExchange::SchemaChangeRequestDetails, "SchemaChange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::NotificationType, NotificationType,
    {DataDelay, "DATA_DELAY", ""},
    {DataUpdate, "DATA_UPDATE", ""},
    {Deprecation, "DEPRECATION", ""},
    {SchemaChange, "SCHEMA_CHANGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::Origin, Origin,
    {Owned, "OWNED", ""},
    {Entitled, "ENTITLED", ""},
  )

  # Details about the origin of the data set.
  class OriginDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The product ID of the origin of the data set.
    member product_id : ::String, "ProductId"

    # The ID of the data grant.
    member data_grant_id : ::String, "DataGrantId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::ProtocolType, ProtocolType,
    {Rest, "REST", ""},
  )

  # Information about a received data grant.
  class ReceivedDataGrantSummariesEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the data grant.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant sender.
    member sender_principal : ::String, "SenderPrincipal", required: true

    # **Required.**
    # The Amazon Web Services account ID of the data grant receiver.
    member receiver_principal : ::String, "ReceiverPrincipal", required: true

    # **Required.**
    # The acceptance state of the data grant.
    member acceptance_state : (AWS::DataExchange::DataGrantAcceptanceState | ::String), "AcceptanceState", converter: AWS::DataExchange::Converters::DataGrantAcceptanceState, required: true

    # **Required.**
    # The ID of the data set associated to the data grant.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The ID of the data grant.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the data grant.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The timestamp of when the data grant was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp of when the data grant was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp of when the data grant was accepted.
    member accepted_at : ::Time, "AcceptedAt", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp of when access to the associated data set ends.
    member ends_at : ::Time, "EndsAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The Amazon Redshift datashare asset.
  class RedshiftDataShareAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare asset.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # The source of the Amazon Redshift datashare asset.
  class RedshiftDataShareAssetSourceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the datashare asset.
    member data_share_arn : ::String, "DataShareArn", required: true

    define_shape_methods
  end

  # Extra details specific to the affected scope in this Redshift data set.
  class RedshiftDataShareDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the underlying Redshift data share that is being affected
    # by this notification.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The database name in the Redshift data share that is being affected by
    # this notification.
    member database : ::String, "Database", required: true

    # A function name in the Redshift database that is being affected by
    # this notification.
    member function : ::String, "Function"

    # A table name in the Redshift database that is being affected by this
    # notification.
    member table : ::String, "Table"

    # A schema name in the Redshift database that is being affected by this
    # notification.
    member schema : ::String, "Schema"

    # A view name in the Redshift database that is being affected by this
    # notification.
    member view : ::String, "View"

    define_shape_methods
  end

  # The details for the request.
  class RequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Details about the export to signed URL request.
    member export_asset_to_signed_url : AWS::DataExchange::ExportAssetToSignedUrlRequestDetails, "ExportAssetToSignedUrl"

    # Details about the export to Amazon S3 request.
    member export_assets_to_s3 : AWS::DataExchange::ExportAssetsToS3RequestDetails, "ExportAssetsToS3"

    # Details about the export to Amazon S3 request.
    member export_revisions_to_s3 : AWS::DataExchange::ExportRevisionsToS3RequestDetails, "ExportRevisionsToS3"

    # Details about the import from Amazon S3 request.
    member import_asset_from_signed_url : AWS::DataExchange::ImportAssetFromSignedUrlRequestDetails, "ImportAssetFromSignedUrl"

    # Details about the import asset from API Gateway API request.
    member import_assets_from_s3 : AWS::DataExchange::ImportAssetsFromS3RequestDetails, "ImportAssetsFromS3"

    # Details from an import from Amazon Redshift datashare request.
    member import_assets_from_redshift_data_shares : AWS::DataExchange::ImportAssetsFromRedshiftDataSharesRequestDetails, "ImportAssetsFromRedshiftDataShares"

    # Details about the import from signed URL request.
    member import_asset_from_api_gateway_api : AWS::DataExchange::ImportAssetFromApiGatewayApiRequestDetails, "ImportAssetFromApiGatewayApi"

    # Details of the request to create S3 data access from the Amazon S3
    # bucket.
    member create_s3_data_access_from_s3_bucket : AWS::DataExchange::CreateS3DataAccessFromS3BucketRequestDetails, "CreateS3DataAccessFromS3Bucket"

    # Request details for the ImportAssetsFromLakeFormationTagPolicy job.
    member import_assets_from_lake_formation_tag_policy : AWS::DataExchange::ImportAssetsFromLakeFormationTagPolicyRequestDetails, "ImportAssetsFromLakeFormationTagPolicy"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource couldn't be found.
    member message : ::String, "Message"

    # The unique identifier for the resource that couldn't be found.
    member resource_id : ::String, "ResourceId"

    # The type of resource that couldn't be found.
    member resource_type : (AWS::DataExchange::ResourceType | ::String), "ResourceType", converter: AWS::DataExchange::Converters::ResourceType

    define_shape_methods
  end

  # The resource couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::ResourceType, ResourceType,
    {DataSet, "DATA_SET", ""},
    {Revision, "REVISION", ""},
    {Asset, "ASSET", ""},
    {Job, "JOB", ""},
    {EventAction, "EVENT_ACTION", ""},
    {DataGrant, "DATA_GRANT", ""},
  )

  # Details for the response.
  class ResponseDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details for the export to signed URL response.
    member export_asset_to_signed_url : AWS::DataExchange::ExportAssetToSignedUrlResponseDetails, "ExportAssetToSignedUrl"

    # Details for the export to Amazon S3 response.
    member export_assets_to_s3 : AWS::DataExchange::ExportAssetsToS3ResponseDetails, "ExportAssetsToS3"

    # Details for the export revisions to Amazon S3 response.
    member export_revisions_to_s3 : AWS::DataExchange::ExportRevisionsToS3ResponseDetails, "ExportRevisionsToS3"

    # Details for the import from signed URL response.
    member import_asset_from_signed_url : AWS::DataExchange::ImportAssetFromSignedUrlResponseDetails, "ImportAssetFromSignedUrl"

    # Details for the import from Amazon S3 response.
    member import_assets_from_s3 : AWS::DataExchange::ImportAssetsFromS3ResponseDetails, "ImportAssetsFromS3"

    # Details from an import from Amazon Redshift datashare response.
    member import_assets_from_redshift_data_shares : AWS::DataExchange::ImportAssetsFromRedshiftDataSharesResponseDetails, "ImportAssetsFromRedshiftDataShares"

    # The response details.
    member import_asset_from_api_gateway_api : AWS::DataExchange::ImportAssetFromApiGatewayApiResponseDetails, "ImportAssetFromApiGatewayApi"

    # Response details from the CreateS3DataAccessFromS3Bucket job.
    member create_s3_data_access_from_s3_bucket : AWS::DataExchange::CreateS3DataAccessFromS3BucketResponseDetails, "CreateS3DataAccessFromS3Bucket"

    # Response details from the ImportAssetsFromLakeFormationTagPolicy job.
    member import_assets_from_lake_formation_tag_policy : AWS::DataExchange::ImportAssetsFromLakeFormationTagPolicyResponseDetails, "ImportAssetsFromLakeFormationTagPolicy"

    define_shape_methods
  end

  # The destination where the assets in the revision will be exported.
  class RevisionDestinationEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket that is the destination for the assets in the
    # revision.
    member bucket : ::String, "Bucket", required: true

    # **Required.**
    # The unique identifier for the revision.
    member revision_id : ::String, "RevisionId", required: true

    # A string representing the pattern for generated names of the
    # individual assets in the revision. For more information about key
    # patterns, see [Key patterns when exporting
    # revisions](https://docs.aws.amazon.com/data-exchange/latest/userguide/jobs.html#revision-export-keypatterns).
    member key_pattern : ::String, "KeyPattern"

    define_shape_methods
  end

  # A revision is a container for one or more assets.
  class RevisionEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN for the revision.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time that the revision was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier for the data set associated with the data set
    # revision.
    member data_set_id : ::String, "DataSetId", required: true

    # **Required.**
    # The unique identifier for the revision.
    member id : ::String, "Id", required: true

    # **Required.**
    # The date and time that the revision was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # To publish a revision to a data set in a product, the revision must
    # first be finalized. Finalizing a revision tells AWS Data Exchange that
    # your changes to the assets in the revision are complete. After it's in
    # this read-only state, you can publish the revision to your products.
    # Finalized revisions can be published through the AWS Data Exchange
    # console or the AWS Marketplace Catalog API, using the StartChangeSet
    # AWS Marketplace Catalog API action. When using the API, revisions are
    # uniquely identified by their ARN.
    member finalized : ::Bool, "Finalized", default: false

    # The revision ID of the owned revision corresponding to the entitled
    # revision being viewed. This parameter is returned when a revision
    # owner is viewing the entitled copy of its owned revision.
    member source_id : ::String, "SourceId"

    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment"

    # A status indicating that subscribers' access to the revision was
    # revoked.
    member revoked : ::Bool, "Revoked", default: false

    # The date and time that the revision was revoked, in ISO 8601 format.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Information about the published revision.
  class RevisionPublished
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data set ID of the published revision.
    member data_set_id : ::String, "DataSetId", required: true

    define_shape_methods
  end

  class RevokeRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    # **Required.**
    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment", required: true

    define_shape_methods
  end

  class RevokeRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the revision.
    member arn : ::String, "Arn"

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # The date and time that the revision was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with the data set
    # revision.
    member data_set_id : ::String, "DataSetId"

    # To publish a revision to a data set in a product, the revision must
    # first be finalized. Finalizing a revision tells AWS Data Exchange that
    # changes to the assets in the revision are complete. After it's in this
    # read-only state, you can publish the revision to your products.
    # Finalized revisions can be published through the AWS Data Exchange
    # console or the AWS Marketplace Catalog API, using the StartChangeSet
    # AWS Marketplace Catalog API action. When using the API, revisions are
    # uniquely identified by their ARN.
    member finalized : ::Bool, "Finalized", default: false

    # The unique identifier for the revision.
    member id : ::String, "Id"

    # The revision ID of the owned revision corresponding to the entitled
    # revision being viewed. This parameter is returned when a revision
    # owner is viewing the entitled copy of its owned revision.
    member source_id : ::String, "SourceId"

    # The date and time that the revision was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment"

    # A status indicating that subscribers' access to the revision was
    # revoked.
    member revoked : ::Bool, "Revoked", default: false

    # The date and time that the revision was revoked, in ISO 8601 format.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The Amazon S3 data access that is the asset.
  class S3DataAccessAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 bucket hosting data to be shared in the S3 data access.
    member bucket : ::String, "Bucket", required: true

    # The Amazon S3 bucket used for hosting shared data in the Amazon S3
    # data access.
    member key_prefixes : ::Array(::String), "KeyPrefixes"

    # S3 keys made available using this asset.
    member keys : ::Array(::String), "Keys"

    # The automatically-generated bucket-style alias for your Amazon S3
    # Access Point. Customers can access their entitled data using the S3
    # Access Point alias.
    member s3_access_point_alias : ::String, "S3AccessPointAlias"

    # The ARN for your Amazon S3 Access Point. Customers can also access
    # their entitled data using the S3 Access Point ARN.
    member s3_access_point_arn : ::String, "S3AccessPointArn"

    # List of AWS KMS CMKs (Key Management System Customer Managed Keys) and
    # ARNs used to encrypt S3 objects being shared in this S3 Data Access
    # asset. Providers must include all AWS KMS keys used to encrypt these
    # shared S3 objects.
    member kms_keys_to_grant : ::Array(AWS::DataExchange::KmsKeyToGrant), "KmsKeysToGrant"

    define_shape_methods
  end

  # Source details for an Amazon S3 data access asset.
  class S3DataAccessAssetSourceEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 bucket used for hosting shared data in the Amazon S3
    # data access.
    member bucket : ::String, "Bucket", required: true

    # Organizes Amazon S3 asset key prefixes stored in an Amazon S3 bucket.
    member key_prefixes : ::Array(::String), "KeyPrefixes"

    # The keys used to create the Amazon S3 data access.
    member keys : ::Array(::String), "Keys"

    # List of AWS KMS CMKs (Key Management System Customer Managed Keys) and
    # ARNs used to encrypt S3 objects being shared in this S3 Data Access
    # asset.
    member kms_keys_to_grant : ::Array(AWS::DataExchange::KmsKeyToGrant), "KmsKeysToGrant"

    define_shape_methods
  end

  # Extra details specific to the affected scope in this S3 Data Access data
  # set.
  class S3DataAccessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of the key prefixes affected by this notification. This can
    # have up to 50 entries.
    member key_prefixes : ::Array(::String), "KeyPrefixes"

    # A list of the keys affected by this notification. This can have up to
    # 50 entries.
    member keys : ::Array(::String), "Keys"

    define_shape_methods
  end

  # The Amazon S3 object that is the asset.
  class S3SnapshotAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The size of the Amazon S3 object that is the object.
    member size : ::Float64, "Size", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Object encompassing information about a schema change to a single,
  # particular field, a notification can have up to 100 of these.
  class SchemaChangeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the changing field. This value can be up to 255 characters
    # long.
    member name : ::String, "Name", required: true

    # **Required.**
    # Is the field being added, removed, or modified?
    member type_ : (AWS::DataExchange::SchemaChangeType | ::String), "Type", converter: AWS::DataExchange::Converters::SchemaChangeType, required: true

    # Description of what's changing about this field. This value can be up
    # to 512 characters long.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Extra details specific to this schema change type notification.
  class SchemaChangeRequestDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A date in the future when the schema change is taking effect.
    member schema_change_at : ::Time, "SchemaChangeAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # List of schema changes happening in the scope of this notification.
    # This can have up to 100 entries.
    member changes : ::Array(AWS::DataExchange::SchemaChangeDetails), "Changes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::SchemaChangeType, SchemaChangeType,
    {Add, "ADD", ""},
    {Remove, "REMOVE", ""},
    {Modify, "MODIFY", ""},
  )

  # Details about the scope of the notifications such as the affected
  # resources.
  class ScopeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Underlying LF resources that will be affected by this notification.
    member lake_formation_tag_policies : ::Array(AWS::DataExchange::LakeFormationTagPolicyDetails), "LakeFormationTagPolicies"

    # Underlying Redshift resources that will be affected by this
    # notification.
    member redshift_data_shares : ::Array(AWS::DataExchange::RedshiftDataShareDetails), "RedshiftDataShares"

    # Underlying S3 resources that will be affected by this notification.
    member s3_data_accesses : ::Array(AWS::DataExchange::S3DataAccessDetails), "S3DataAccesses"

    define_shape_methods
  end

  class SendApiAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Asset ID value for the API request.
    member asset_id : ::String, "AssetId", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-dataexchange-asset-id"}

    # **Required.**
    # Data set ID value for the API request.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-dataexchange-data-set-id"}

    # **Required.**
    # Revision ID value for the API request.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-dataexchange-revision-id"}

    # The request body.
    member body : ::String, "Body", ignore_serialize: true, http: {location: :payload, payload: :string}

    # Attach query string parameters to the end of the URI (for example,
    # /v1/examplePath?exampleParam=exampleValue).
    member query_string_parameters : ::Hash(::String, ::String), "QueryStringParameters", ignore_serialize: true, http: {location: :query_params}

    # Any header value prefixed with x-amzn-dataexchange-header- will have
    # that stripped before sending the Asset API request. Use this when you
    # want to override a header that AWS Data Exchange uses. Alternatively,
    # you can use the header without a prefix to the HTTP request.
    #
    # **Key normalization is asymmetric by design:**
    #   - **Send side:** keys are written to the wire VERBATIM. The user-
    #     supplied case is preserved on the wire and in any server-side
    #     store that retains it (S3 metadata, for example).
    #   - **Receive side:** keys are stripped of the
    #     `x-amzn-dataexchange-header-` prefix and lowercased per RFC 9110 §5.1
    #     (header names are case-insensitive on the wire, and Crystal's
    #     stdlib `HTTP::Headers` lowercases on parse).
    #
    # Lowercasing on send would lose the user's case in a way visible
    # via other tools, so the asymmetry is intentional.
    member request_headers : ::Hash(::String, ::String), "RequestHeaders", ignore_serialize: true, http: {location: :prefix_headers, wire: "x-amzn-dataexchange-header-"}

    # HTTP method value for the API request. Alternatively, you can use the
    # appropriate verb in your request.
    member method : ::String, "Method", ignore_serialize: true, http: {location: :header, wire: "x-amzn-dataexchange-http-method"}

    # URI path value for the API request. Alternatively, you can set the URI
    # path directly by invoking /v1/{pathValue}.
    member path : ::String, "Path", ignore_serialize: true, http: {location: :header, wire: "x-amzn-dataexchange-path"}

    define_shape_methods
  end

  class SendApiAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The response body from the underlying API tracked by the API asset.
    member body : ::String, "Body", ignore_serialize: true, http: {location: :payload, payload: :string}

    # The response headers from the underlying API tracked by the API asset.
    #
    # **Key normalization is asymmetric by design:**
    #   - **Send side:** keys are written to the wire VERBATIM. The user-
    #     supplied case is preserved on the wire and in any server-side
    #     store that retains it (S3 metadata, for example).
    #   - **Receive side:** keys are stripped of the
    #     `` prefix and lowercased per RFC 9110 §5.1
    #     (header names are case-insensitive on the wire, and Crystal's
    #     stdlib `HTTP::Headers` lowercases on parse).
    #
    # Lowercasing on send would lose the user's case in a way visible
    # via other tools, so the asymmetry is intentional.
    member response_headers : ::Hash(::String, ::String), "ResponseHeaders", ignore_serialize: true, http: {location: :prefix_headers, wire: ""}

    define_shape_methods
  end

  class SendDataSetNotificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Affected scope of this notification such as the underlying resources
    # affected by the notification event.
    member scope : AWS::DataExchange::ScopeDetails, "Scope"

    # Idempotency key for the notification, this key allows us to
    # deduplicate notifications that are sent in quick succession
    # erroneously.
    member client_token : ::String, "ClientToken"

    # Free-form text field for providers to add information about their
    # notifications.
    member comment : ::String, "Comment"

    # **Required.**
    # Affected data set of the notification.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # Extra details specific to this notification type.
    member details : AWS::DataExchange::NotificationDetails, "Details"

    # **Required.**
    # The type of the notification. Describing the kind of event the
    # notification is alerting you to.
    member type_ : (AWS::DataExchange::NotificationType | ::String), "Type", converter: AWS::DataExchange::Converters::NotificationType, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SendDataSetNotificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::ServerSideEncryptionTypes, ServerSideEncryptionTypes,
    {AwsKms, "aws:kms", ""},
    {Aes256, "AES256", ""},
  )

  struct ServiceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The request has exceeded the quotas imposed by the service.
    member message : ::String, "Message"

    # The name of the limit that was reached.
    member limit_name : (AWS::DataExchange::LimitName | ::String), "LimitName", converter: AWS::DataExchange::Converters::LimitName

    # The value of the exceeded limit.
    member limit_value : ::Float64, "LimitValue", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The request has exceeded the quotas imposed by the service.
  class ServiceLimitExceededException < ServiceError
    json_error ServiceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class StartJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class StartJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::State, State,
    {Waiting, "WAITING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Error, "ERROR", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # The LF-tag policy for a table resource.
  class TableLFTagPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of LF-tag conditions that apply to table resources.
    member expression : ::Array(AWS::DataExchange::LFTag), "Expression", required: true

    define_shape_methods
  end

  # The LF-tag policy and permissions that apply to table resources.
  class TableLFTagPolicyAndPermissions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of LF-tag conditions that apply to table resources.
    member expression : ::Array(AWS::DataExchange::LFTag), "Expression", required: true

    # **Required.**
    # The permissions granted to subscribers on table resources.
    member permissions : ::Array((AWS::DataExchange::TableTagPolicyLFPermission | ::String)), "Permissions", converter: ::JSON::ArrayConverter(AWS::DataExchange::Converters::TableTagPolicyLFPermission), required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::TableTagPolicyLFPermission, TableTagPolicyLFPermission,
    {Describe, "DESCRIBE", ""},
    {Select, "SELECT", ""},
  )

  # A tag consisting of a key-value pair that can be applied to a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies an AWS
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # A label that consists of a customer-defined key and an optional value.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The limit on the number of requests per second was exceeded.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The limit on the number of requests per second was exceeded.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DataExchange::Type, Type,
    {ImportAssetsFromS3, "IMPORT_ASSETS_FROM_S3", ""},
    {ImportAssetFromSignedUrl, "IMPORT_ASSET_FROM_SIGNED_URL", ""},
    {ExportAssetsToS3, "EXPORT_ASSETS_TO_S3", ""},
    {ExportAssetToSignedUrl, "EXPORT_ASSET_TO_SIGNED_URL", ""},
    {ExportRevisionsToS3, "EXPORT_REVISIONS_TO_S3", ""},
    {ImportAssetsFromRedshiftDataShares, "IMPORT_ASSETS_FROM_REDSHIFT_DATA_SHARES", ""},
    {ImportAssetFromApiGatewayApi, "IMPORT_ASSET_FROM_API_GATEWAY_API", ""},
    {CreateS3DataAccessFromS3Bucket, "CREATE_S3_DATA_ACCESS_FROM_S3_BUCKET", ""},
    {ImportAssetsFromLakeFormationTagPolicy, "IMPORT_ASSETS_FROM_LAKE_FORMATION_TAG_POLICY", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Resource Name (ARN) that uniquely identifies an AWS
    # resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key tags.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for an asset.
    member asset_id : ::String, "AssetId", ignore_serialize: true, required: true, http: {location: :label, wire: "AssetId"}

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The name of the asset. When importing from Amazon S3, the Amazon S3
    # object key is used as the asset name. When exporting to Amazon S3, the
    # asset name is used as default target Amazon S3 object key. When
    # importing from Amazon API Gateway API, the API name is used as the
    # asset name. When importing from Amazon Redshift, the datashare name is
    # used as the asset name. When importing from AWS Lake Formation, the
    # static values of "Database(s) included in the LF-tag policy" or
    # "Table(s) included in LF-tag policy" are used as the name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    define_shape_methods
  end

  class UpdateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the asset.
    member arn : ::String, "Arn"

    # Details about the asset.
    member asset_details : AWS::DataExchange::AssetDetails, "AssetDetails"

    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType

    # The date and time that the asset was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with this asset.
    member data_set_id : ::String, "DataSetId"

    # The unique identifier for the asset.
    member id : ::String, "Id"

    # The name of the asset. When importing from Amazon S3, the Amazon S3
    # object key is used as the asset name. When exporting to Amazon S3, the
    # asset name is used as default target Amazon S3 object key. When
    # importing from Amazon API Gateway API, the API name is used as the
    # asset name. When importing from Amazon Redshift, the datashare name is
    # used as the asset name. When importing from AWS Lake Formation, the
    # static values of "Database(s) included in the LF-tag policy"- or
    # "Table(s) included in LF-tag policy" are used as the asset name.
    member name : ::String, "Name"

    # The unique identifier for the revision associated with this asset.
    member revision_id : ::String, "RevisionId"

    # The asset ID of the owned asset corresponding to the entitled asset
    # being viewed. This parameter is returned when an asset owner is
    # viewing the entitled copy of its owned asset.
    member source_id : ::String, "SourceId"

    # The date and time that the asset was last updated, in ISO 8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateDataSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # The description for the data set.
    member description : ::String, "Description"

    # The name of the data set.
    member name : ::String, "Name"

    define_shape_methods
  end

  class UpdateDataSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the data set.
    member arn : ::String, "Arn"

    # The type of asset that is added to a data set.
    member asset_type : (AWS::DataExchange::AssetType | ::String), "AssetType", converter: AWS::DataExchange::Converters::AssetType

    # The date and time that the data set was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The description for the data set.
    member description : ::String, "Description"

    # The unique identifier for the data set.
    member id : ::String, "Id"

    # The name of the data set.
    member name : ::String, "Name"

    # A property that defines the data set as OWNED by the account (for
    # providers) or ENTITLED to the account (for subscribers).
    member origin : (AWS::DataExchange::Origin | ::String), "Origin", converter: AWS::DataExchange::Converters::Origin

    # If the origin of this data set is ENTITLED, includes the details for
    # the product on AWS Marketplace.
    member origin_details : AWS::DataExchange::OriginDetails, "OriginDetails"

    # The data set ID of the owned data set corresponding to the entitled
    # data set being viewed. This parameter is returned when a data set
    # owner is viewing the entitled copy of its owned data set.
    member source_id : ::String, "SourceId"

    # The date and time that the data set was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateEventActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the event action.
    member event_action_id : ::String, "EventActionId", ignore_serialize: true, required: true, http: {location: :label, wire: "EventActionId"}

    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action"

    define_shape_methods
  end

  class UpdateEventActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # What occurs after a certain event.
    member action : AWS::DataExchange::Action, "Action"

    # The ARN for the event action.
    member arn : ::String, "Arn"

    # The date and time that the event action was created, in ISO 8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # What occurs to start an action.
    member event : AWS::DataExchange::Event, "Event"

    # The unique identifier for the event action.
    member id : ::String, "Id"

    # The date and time that the event action was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  class UpdateRevisionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a data set.
    member data_set_id : ::String, "DataSetId", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSetId"}

    # **Required.**
    # The unique identifier for a revision.
    member revision_id : ::String, "RevisionId", ignore_serialize: true, required: true, http: {location: :label, wire: "RevisionId"}

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # Finalizing a revision tells AWS Data Exchange that your changes to the
    # assets in the revision are complete. After it's in this read-only
    # state, you can publish the revision to your products.
    member finalized : ::Bool, "Finalized"

    define_shape_methods
  end

  class UpdateRevisionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the revision.
    member arn : ::String, "Arn"

    # An optional comment about the revision.
    member comment : ::String, "Comment"

    # The date and time that the revision was created, in ISO 8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier for the data set associated with the data set
    # revision.
    member data_set_id : ::String, "DataSetId"

    # To publish a revision to a data set in a product, the revision must
    # first be finalized. Finalizing a revision tells AWS Data Exchange that
    # changes to the assets in the revision are complete. After it's in this
    # read-only state, you can publish the revision to your products.
    # Finalized revisions can be published through the AWS Data Exchange
    # console or the AWS Marketplace Catalog API, using the StartChangeSet
    # AWS Marketplace Catalog API action. When using the API, revisions are
    # uniquely identified by their ARN.
    member finalized : ::Bool, "Finalized", default: false

    # The unique identifier for the revision.
    member id : ::String, "Id"

    # The revision ID of the owned revision corresponding to the entitled
    # revision being viewed. This parameter is returned when a revision
    # owner is viewing the entitled copy of its owned revision.
    member source_id : ::String, "SourceId"

    # The date and time that the revision was last updated, in ISO 8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    # A required comment to inform subscribers of the reason their access to
    # the revision was revoked.
    member revocation_comment : ::String, "RevocationComment"

    # A status indicating that subscribers' access to the revision was
    # revoked.
    member revoked : ::Bool, "Revoked", default: false

    # The date and time that the revision was revoked, in ISO 8601 format.
    member revoked_at : ::Time, "RevokedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The message that informs you about what was invalid about the request.
    member message : ::String, "Message"

    # The unique identifier for the resource that couldn't be found.
    member exception_cause : (AWS::DataExchange::ExceptionCause | ::String), "ExceptionCause", converter: AWS::DataExchange::Converters::ExceptionCause

    define_shape_methods
  end

  # The request was invalid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
