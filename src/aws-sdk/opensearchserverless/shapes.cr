require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::OpenSearchServerless
  # Details about an OpenSearch Serverless access policy.
  class AccessPolicyDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of access policy.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType

    # The name of the policy.
    member name : ::String, "name"

    # The version of the policy.
    member policy_version : ::String, "policyVersion"

    # The description of the policy.
    member description : ::String, "description"

    # The JSON policy document without any whitespaces.
    member policy : ::AWS::Document, "policy"

    # The date the policy was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the policy was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  # Statistics for an OpenSearch Serverless access policy.
  class AccessPolicyStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of data access policies in the current account.
    member data_policy_count : ::Int64, "DataPolicyCount"

    define_shape_methods
  end

  # A summary of the data access policy.
  class AccessPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of access policy. Currently, the only available type is
    # `data`.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType

    # The name of the access policy.
    member name : ::String, "name"

    # The version of the policy.
    member policy_version : ::String, "policyVersion"

    # The description of the access policy.
    member description : ::String, "description"

    # The Epoch time when the access policy was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the collection was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::AccessPolicyType, AccessPolicyType,
    {Data, "data", "data policy type"},
  )

  # OpenSearch Serverless-related information for the current account.
  class AccountSettingsDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member capacity_limits : AWS::OpenSearchServerless::CapacityLimits, "capacityLimits"

    define_shape_methods
  end

  # The autoscaling status of an OpenSearch Serverless collection group:
  # `ACTION_SCALING_UP`, `ACTION_SCALING_DOWN`, or `NO_ACTION`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::AutoscalingStatus, AutoscalingStatus,
    {ActionScalingUp, "ACTION_SCALING_UP", ""},
    {ActionScalingDown, "ACTION_SCALING_DOWN", ""},
    {NoAction, "NO_ACTION", ""},
  )

  class BatchGetCollectionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of collection group IDs. You can't provide names and IDs in the
    # same request.
    member ids : ::Array(::String), "ids"

    # A list of collection group names. You can't provide names and IDs in
    # the same request.
    member names : ::Array(::String), "names"

    define_shape_methods
  end

  class BatchGetCollectionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each collection group.
    member collection_group_details : ::Array(AWS::OpenSearchServerless::CollectionGroupDetail), "collectionGroupDetails"

    # Error information for the request.
    member collection_group_error_details : ::Array(AWS::OpenSearchServerless::CollectionGroupErrorDetail), "collectionGroupErrorDetails"

    define_shape_methods
  end

  class BatchGetCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of collection IDs. You can't provide names and IDs in the same
    # request. The ID is part of the collection endpoint. You can also
    # retrieve it using the
    # [ListCollections](https://docs.aws.amazon.com/opensearch-service/latest/ServerlessAPIReference/API_ListCollections.html)
    # API.
    member ids : ::Array(::String), "ids"

    # A list of collection names. You can't provide names and IDs in the
    # same request.
    member names : ::Array(::String), "names"

    define_shape_methods
  end

  class BatchGetCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each collection.
    member collection_details : ::Array(AWS::OpenSearchServerless::CollectionDetail), "collectionDetails"

    # Error information for the request.
    member collection_error_details : ::Array(AWS::OpenSearchServerless::CollectionErrorDetail), "collectionErrorDetails"

    define_shape_methods
  end

  class BatchGetEffectiveLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifiers of policy types and resource names.
    member resource_identifiers : ::Array(AWS::OpenSearchServerless::LifecyclePolicyResourceIdentifier), "resourceIdentifiers", required: true

    define_shape_methods
  end

  class BatchGetEffectiveLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lifecycle policies applied to the OpenSearch Serverless
    # indexes.
    member effective_lifecycle_policy_details : ::Array(AWS::OpenSearchServerless::EffectiveLifecyclePolicyDetail), "effectiveLifecyclePolicyDetails"

    # A list of resources for which retrieval failed.
    member effective_lifecycle_policy_error_details : ::Array(AWS::OpenSearchServerless::EffectiveLifecyclePolicyErrorDetail), "effectiveLifecyclePolicyErrorDetails"

    define_shape_methods
  end

  class BatchGetLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifiers of policy types and policy names.
    member identifiers : ::Array(AWS::OpenSearchServerless::LifecyclePolicyIdentifier), "identifiers", required: true

    define_shape_methods
  end

  class BatchGetLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lifecycle policies matched to the input policy name and
    # policy type.
    member lifecycle_policy_details : ::Array(AWS::OpenSearchServerless::LifecyclePolicyDetail), "lifecyclePolicyDetails"

    # A list of lifecycle policy names and policy types for which retrieval
    # failed.
    member lifecycle_policy_error_details : ::Array(AWS::OpenSearchServerless::LifecyclePolicyErrorDetail), "lifecyclePolicyErrorDetails"

    define_shape_methods
  end

  class BatchGetVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of VPC endpoint identifiers.
    member ids : ::Array(::String), "ids", required: true

    define_shape_methods
  end

  class BatchGetVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the specified VPC endpoint.
    member vpc_endpoint_details : ::Array(AWS::OpenSearchServerless::VpcEndpointDetail), "vpcEndpointDetails"

    # Error information for a failed request.
    member vpc_endpoint_error_details : ::Array(AWS::OpenSearchServerless::VpcEndpointErrorDetail), "vpcEndpointErrorDetails"

    define_shape_methods
  end

  class CancelIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection that the ingestion job belongs
    # to.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The unique identifier of the ingestion job to cancel.
    member ingestion_job_id : ::String, "ingestionJobId", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the cancelled ingestion job.
    member ingestion_job_id : ::String, "ingestionJobId"

    # The unique identifier of the collection that the ingestion job belongs
    # to.
    member collection_id : ::String, "collectionId"

    # The name of the cancelled ingestion job.
    member ingestion_job_name : ::String, "ingestionJobName"

    # The current status of the ingestion job.
    member status : (AWS::OpenSearchServerless::IngestionJobStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionJobStatus

    define_shape_methods
  end

  # Capacity details for an OpenSearch Serverless collection group,
  # including the current capacity and autoscaling status.
  class CapacityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current capacity in OpenSearch Compute Units (OCUs).
    member capacity_in_ocu : ::Float32, "capacityInOcu", converter: AWS::JSON::Float32Converter

    # The current autoscaling status for the collection group.
    member autoscaling_status : (AWS::OpenSearchServerless::AutoscalingStatus | ::String), "autoscalingStatus", converter: AWS::OpenSearchServerless::Converters::AutoscalingStatus

    define_shape_methods
  end

  # The maximum capacity limits for all OpenSearch Serverless collections,
  # in OpenSearch Compute Units (OCUs). These limits are used to scale your
  # collections based on the current workload. For more information, see
  # [Managing capacity limits for Amazon OpenSearch
  # Serverless](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-scaling.html).
  class CapacityLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum indexing capacity for collections.
    member max_indexing_capacity_in_ocu : ::Int32, "maxIndexingCapacityInOCU"

    # The maximum search capacity for collections.
    member max_search_capacity_in_ocu : ::Int32, "maxSearchCapacityInOCU"

    define_shape_methods
  end

  # Details about each OpenSearch Serverless collection, including the
  # collection endpoint, the OpenSearch Dashboards endpoint, and
  # FIPS-compliant endpoints for federal government workloads.
  class CollectionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the collection.
    member id : ::String, "id"

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # The type of collection.
    member type_ : (AWS::OpenSearchServerless::CollectionType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::CollectionType

    # A description of the collection.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the collection.
    member arn : ::String, "arn"

    # The ARN of the Amazon Web Services KMS key used to encrypt the
    # collection.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Details about an OpenSearch Serverless collection.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas

    # Indicates whether deletion protection is `ENABLED` or `DISABLED` for
    # the collection.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    # Configuration options for vector search capabilities in the
    # collection.
    member vector_options : AWS::OpenSearchServerless::VectorOptions, "vectorOptions"

    # The Epoch time when the collection was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the collection was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    # Collection-specific endpoint used to submit index, search, and data
    # upload requests to an OpenSearch Serverless collection.
    member collection_endpoint : ::String, "collectionEndpoint"

    # Collection-specific endpoint used to access OpenSearch Dashboards.
    member dashboard_endpoint : ::String, "dashboardEndpoint"

    # FIPS-compliant endpoints for the collection. These endpoints use FIPS
    # 140-3 validated cryptographic modules and are required for federal
    # government workloads that must comply with FedRAMP security standards.
    member fips_endpoints : AWS::OpenSearchServerless::FipsEndpoints, "fipsEndpoints"

    # A failure code associated with the request.
    member failure_code : ::String, "failureCode"

    # A message associated with the failure code.
    member failure_message : ::String, "failureMessage"

    # The name of the collection group that contains this collection.
    member collection_group_name : ::String, "collectionGroupName"

    define_shape_methods
  end

  # Error information for an OpenSearch Serverless request.
  class CollectionErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request contains collection IDs, the response includes the IDs
    # provided in the request.
    member id : ::String, "id"

    # If the request contains collection names, the response includes the
    # names provided in the request.
    member name : ::String, "name"

    # A description of the error. For example, `The specified Collection is
    # not found.`
    member error_message : ::String, "errorMessage"

    # The error code for the request. For example, `NOT_FOUND`.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # A list of filter keys that you can use for LIST, UPDATE, and DELETE
  # requests to OpenSearch Serverless collections.
  class CollectionFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # The name of the collection group to filter by.
    member collection_group_name : ::String, "collectionGroupName"

    define_shape_methods
  end

  # Capacity limits for a collection group. These limits define the minimum
  # and maximum OpenSearch Compute Units (OCUs) for indexing and search
  # operations that can be used by collections in the group.
  class CollectionGroupCapacityLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum indexing capacity for collections in the group.
    member max_indexing_capacity_in_ocu : ::Float32, "maxIndexingCapacityInOCU", converter: AWS::JSON::Float32Converter

    # The maximum search capacity for collections in the group.
    member max_search_capacity_in_ocu : ::Float32, "maxSearchCapacityInOCU", converter: AWS::JSON::Float32Converter

    # The minimum indexing capacity for collections in the group.
    member min_indexing_capacity_in_ocu : ::Float32, "minIndexingCapacityInOCU", converter: AWS::JSON::Float32Converter

    # The minimum search capacity for collections in the group.
    member min_search_capacity_in_ocu : ::Float32, "minSearchCapacityInOCU", converter: AWS::JSON::Float32Converter

    define_shape_methods
  end

  # Details about a collection group.
  class CollectionGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the collection group.
    member arn : ::String, "arn"

    # The name of the collection group.
    member name : ::String, "name"

    # Indicates whether standby replicas are used for the collection group.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas

    # The description of the collection group.
    member description : ::String, "description"

    # A map of key-value pairs associated with the collection group.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # The Epoch time when the collection group was created.
    member created_date : ::Int64, "createdDate"

    # The capacity limits for the collection group, in OpenSearch Compute
    # Units (OCUs).
    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # Current search and indexing capacity for the collection group.
    member current_capacity : AWS::OpenSearchServerless::CurrentCapacity, "currentCapacity"

    # The number of collections associated with the collection group.
    member number_of_collections : ::Int32, "numberOfCollections"

    # The generation of Amazon OpenSearch Serverless for the collection
    # group.
    member generation : (AWS::OpenSearchServerless::ServerlessGeneration | ::String), "generation", converter: AWS::OpenSearchServerless::Converters::ServerlessGeneration

    define_shape_methods
  end

  # Error details for a collection group operation.
  class CollectionGroupErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the request contains collection group IDs, the response includes
    # the IDs provided in the request.
    member id : ::String, "id"

    # If the request contains collection group names, the response includes
    # the names provided in the request.
    member name : ::String, "name"

    # A description of the error. For example, `The specified Collection
    # Group is not found.`
    member error_message : ::String, "errorMessage"

    # The error code for the request. For example, `NOT_FOUND`.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # Summary information about a collection group.
  class CollectionGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the collection group.
    member arn : ::String, "arn"

    # The name of the collection group.
    member name : ::String, "name"

    # The number of collections within the collection group.
    member number_of_collections : ::Int32, "numberOfCollections"

    # The Epoch time when the collection group was created.
    member created_date : ::Int64, "createdDate"

    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # The generation of Amazon OpenSearch Serverless for the collection
    # group.
    member generation : (AWS::OpenSearchServerless::ServerlessGeneration | ::String), "generation", converter: AWS::OpenSearchServerless::Converters::ServerlessGeneration

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::CollectionStatus, CollectionStatus,
    {Creating, "CREATING", "Creating collection resource"},
    {Updating, "UPDATING", "Updating collection resource"},
    {Deleting, "DELETING", "Deleting collection resource"},
    {Active, "ACTIVE", "Collection resource is ready to use"},
    {Failed, "FAILED", "Collection resource create or delete failed"},
    {UpdateFailed, "UPDATE_FAILED", "Collection resource update failed"},
  )

  # Details about each OpenSearch Serverless collection.
  class CollectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection.
    member id : ::String, "id"

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # The Amazon Resource Name (ARN) of the collection.
    member arn : ::String, "arn"

    # The ARN of the Amazon Web Services Key Management Service key used to
    # encrypt the collection.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The name of the collection group that contains this collection.
    member collection_group_name : ::String, "collectionGroupName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::CollectionType, CollectionType,
    {Search, "SEARCH", "Search collection type"},
    {Timeseries, "TIMESERIES", "Timeseries collection type"},
    {Vectorsearch, "VECTORSEARCH", "Vectorsearch collection type"},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # When creating a resource, thrown when a resource with the same name
  # already exists or is being created. When deleting a resource, thrown
  # when the resource is not in the ACTIVE, FAILED, or UPDATE_FAILED state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType, required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The JSON policy document to use as the content for the policy.
    member policy : ::String, "policy", required: true

    # A description of the policy. Typically used to store information about
    # the permissions defined in the policy.
    member description : ::String, "description"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created access policy.
    member access_policy_detail : AWS::OpenSearchServerless::AccessPolicyDetail, "accessPolicyDetail"

    define_shape_methods
  end

  # Details about the created OpenSearch Serverless collection.
  class CreateCollectionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection.
    member id : ::String, "id"

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # The type of collection.
    member type_ : (AWS::OpenSearchServerless::CollectionType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::CollectionType

    # A description of the collection.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the collection.
    member arn : ::String, "arn"

    # The Amazon Resource Name (ARN) of the KMS key with which to encrypt
    # the collection.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Creates details about an OpenSearch Serverless collection.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas

    # Indicates whether deletion protection is `ENABLED` or `DISABLED` for
    # the collection.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    # Configuration options for vector search capabilities in the
    # collection.
    member vector_options : AWS::OpenSearchServerless::VectorOptions, "vectorOptions"

    # The Epoch time when the collection was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the collection was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    # The name of the collection group that contains this collection.
    member collection_group_name : ::String, "collectionGroupName"

    define_shape_methods
  end

  # Details about the created collection group.
  class CreateCollectionGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the collection group.
    member arn : ::String, "arn"

    # The name of the collection group.
    member name : ::String, "name"

    # Indicates whether standby replicas are used for the collection group.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas

    # The description of the collection group.
    member description : ::String, "description"

    # A map of key-value pairs associated with the collection group.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # The Epoch time when the collection group was created.
    member created_date : ::Int64, "createdDate"

    # The capacity limits for the collection group, in OpenSearch Compute
    # Units (OCUs).
    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # The generation of Amazon OpenSearch Serverless for the collection
    # group.
    member generation : (AWS::OpenSearchServerless::ServerlessGeneration | ::String), "generation", converter: AWS::OpenSearchServerless::Converters::ServerlessGeneration

    define_shape_methods
  end

  class CreateCollectionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the collection group.
    member name : ::String, "name", required: true

    # **Required.**
    # Indicates whether standby replicas should be used for a collection
    # group.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas, required: true

    # A description of the collection group.
    member description : ::String, "description"

    # An arbitrary set of tags (key–value pairs) to associate with the
    # OpenSearch Serverless collection group.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # The capacity limits for the collection group, in OpenSearch Compute
    # Units (OCUs). These limits control the maximum and minimum capacity
    # for collections within the group.
    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # The generation of Amazon OpenSearch Serverless for the collection
    # group. Valid values are `CLASSIC` and `NEXTGEN`.
    member generation : (AWS::OpenSearchServerless::ServerlessGeneration | ::String), "generation", converter: AWS::OpenSearchServerless::Converters::ServerlessGeneration

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCollectionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created collection group.
    member create_collection_group_detail : AWS::OpenSearchServerless::CreateCollectionGroupDetail, "createCollectionGroupDetail"

    define_shape_methods
  end

  class CreateCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the collection.
    member name : ::String, "name", required: true

    # The type of collection.
    member type_ : (AWS::OpenSearchServerless::CollectionType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::CollectionType

    # Description of the collection.
    member description : ::String, "description"

    # An arbitrary set of tags (key–value pairs) to associate with the
    # OpenSearch Serverless collection.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # Indicates whether standby replicas should be used for a collection.
    member standby_replicas : (AWS::OpenSearchServerless::StandbyReplicas | ::String), "standbyReplicas", converter: AWS::OpenSearchServerless::Converters::StandbyReplicas

    # Configuration options for vector search capabilities in the
    # collection.
    member vector_options : AWS::OpenSearchServerless::VectorOptions, "vectorOptions"

    # The name of the collection group to associate with the collection.
    member collection_group_name : ::String, "collectionGroupName"

    # Encryption settings for the collection.
    member encryption_config : AWS::OpenSearchServerless::EncryptionConfig, "encryptionConfig"

    # Indicates whether to enable deletion protection for the collection.
    # When set to `ENABLED`, the collection cannot be deleted.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the collection.
    member create_collection_detail : AWS::OpenSearchServerless::CreateCollectionDetail, "createCollectionDetail"

    define_shape_methods
  end

  # Describes IAM Identity Center options for creating an OpenSearch
  # Serverless security configuration in the form of a key-value map.
  class CreateIamIdentityCenterConfigOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IAM Identity Center instance used to integrate with
    # OpenSearch Serverless.
    member instance_arn : ::String, "instanceArn", required: true

    # The user attribute for this IAM Identity Center integration. Defaults
    # to `UserId`.
    member user_attribute : (AWS::OpenSearchServerless::IamIdentityCenterUserAttribute | ::String), "userAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterUserAttribute

    # The group attribute for this IAM Identity Center integration. Defaults
    # to `GroupId`.
    member group_attribute : (AWS::OpenSearchServerless::IamIdentityCenterGroupAttribute | ::String), "groupAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterGroupAttribute

    define_shape_methods
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection in which to create the index.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the index to create. Index names must be lowercase and
    # can't begin with underscores (_) or hyphens (-).
    member index_name : ::String, "indexName", required: true

    # The JSON schema definition for the index, including field mappings and
    # settings.
    member index_schema : ::AWS::Document, "indexSchema"

    define_shape_methods
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection to ingest data into.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The name of the ingestion job. The name must be unique within the
    # collection.
    member ingestion_job_name : ::String, "ingestionJobName", required: true

    # **Required.**
    # The name of the index to ingest documents into.
    member index_name : ::String, "indexName", required: true

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "failureIndexName"

    # **Required.**
    # The Amazon S3 source to ingest data from.
    member source : AWS::OpenSearchServerless::IngestionJobSource, "source", required: true

    # An arbitrary set of tags (key–value pairs) to associate with the
    # ingestion job.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created ingestion job.
    member ingestion_job_detail : AWS::OpenSearchServerless::IngestionJobDetail, "ingestionJobDetail"

    define_shape_methods
  end

  class CreateIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection to ingest data into.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The name of the ingestion stream. The name must be unique within the
    # collection.
    member ingestion_stream_name : ::String, "ingestionStreamName", required: true

    # **Required.**
    # The name of the index to ingest documents into.
    member index_name : ::String, "indexName", required: true

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "failureIndexName"

    # **Required.**
    # The Amazon S3 source to ingest data from, including the Amazon SQS
    # queue that receives S3 event notifications.
    member source : AWS::OpenSearchServerless::IngestionStreamSource, "source", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that OpenSearch
    # Serverless assumes to read data from the source. The role must be in
    # the same account as the collection.
    member role_arn : ::String, "roleArn", required: true

    # An arbitrary set of tags (key–value pairs) to associate with the
    # ingestion stream.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created ingestion stream.
    member ingestion_stream_detail : AWS::OpenSearchServerless::IngestionStreamDetail, "ingestionStreamDetail"

    define_shape_methods
  end

  class CreateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # **Required.**
    # The name of the lifecycle policy.
    member name : ::String, "name", required: true

    # A description of the lifecycle policy.
    member description : ::String, "description"

    # **Required.**
    # The JSON policy document to use as the content for the lifecycle
    # policy.
    member policy : ::String, "policy", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created lifecycle policy.
    member lifecycle_policy_detail : AWS::OpenSearchServerless::LifecyclePolicyDetail, "lifecyclePolicyDetail"

    define_shape_methods
  end

  class CreateSecurityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of security configuration.
    member type_ : (AWS::OpenSearchServerless::SecurityConfigType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityConfigType, required: true

    # **Required.**
    # The name of the security configuration.
    member name : ::String, "name", required: true

    # A description of the security configuration.
    member description : ::String, "description"

    # Describes SAML options in the form of a key-value map. This field is
    # required if you specify `SAML` for the `type` parameter.
    member saml_options : AWS::OpenSearchServerless::SamlConfigOptions, "samlOptions"

    # Describes IAM Identity Center options in the form of a key-value map.
    # This field is required if you specify `iamidentitycenter` for the
    # `type` parameter.
    member iam_identity_center_options : AWS::OpenSearchServerless::CreateIamIdentityCenterConfigOptions, "iamIdentityCenterOptions"

    # Describes IAM federation options in the form of a key-value map. This
    # field is required if you specify `iamFederation` for the `type`
    # parameter.
    member iam_federation_options : AWS::OpenSearchServerless::IamFederationConfigOptions, "iamFederationOptions"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSecurityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created security configuration.
    member security_config_detail : AWS::OpenSearchServerless::SecurityConfigDetail, "securityConfigDetail"

    define_shape_methods
  end

  class CreateSecurityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of security policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType, required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The JSON policy document to use as the content for the new policy.
    member policy : ::String, "policy", required: true

    # A description of the policy. Typically used to store information about
    # the permissions defined in the policy.
    member description : ::String, "description"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateSecurityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created security policy.
    member security_policy_detail : AWS::OpenSearchServerless::SecurityPolicyDetail, "securityPolicyDetail"

    define_shape_methods
  end

  # Creation details for an OpenSearch Serverless-managed interface
  # endpoint. For more information, see [Access Amazon OpenSearch Serverless
  # using an interface
  # endpoint](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/serverless-vpc.html).
  class CreateVpcEndpointDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The current status in the endpoint creation process.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    define_shape_methods
  end

  class CreateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the interface endpoint.
    member name : ::String, "name", required: true

    # **Required.**
    # The ID of the VPC from which you'll access OpenSearch Serverless.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The ID of one or more subnets from which you'll access OpenSearch
    # Serverless.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # The unique identifiers of the security groups that define the ports,
    # protocols, and sources for inbound traffic that you are authorizing
    # into your endpoint.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created interface VPC endpoint.
    member create_vpc_endpoint_detail : AWS::OpenSearchServerless::CreateVpcEndpointDetail, "createVpcEndpointDetail"

    define_shape_methods
  end

  # Current search and indexing capacity for an OpenSearch Serverless
  # collection group. Measured in OpenSearch Compute Units (OCUs).
  class CurrentCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The search capacity for the collection group.
    member search : AWS::OpenSearchServerless::CapacityDetails, "search"

    # The indexing capacity for the collection group.
    member indexing : AWS::OpenSearchServerless::CapacityDetails, "indexing"

    define_shape_methods
  end

  class DeleteAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType, required: true

    # **Required.**
    # The name of the policy to delete.
    member name : ::String, "name", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Details about a deleted OpenSearch Serverless collection.
  class DeleteCollectionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection.
    member id : ::String, "id"

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # Indicates whether deletion protection is `ENABLED` or `DISABLED` for
    # the collection.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    define_shape_methods
  end

  class DeleteCollectionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection group to delete.
    member id : ::String, "id", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteCollectionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection. For example, `1iu5usc406kd`.
    # The ID is part of the collection endpoint. You can also retrieve it
    # using the
    # [ListCollections](https://docs.aws.amazon.com/opensearch-service/latest/ServerlessAPIReference/API_ListCollections.html)
    # API.
    member id : ::String, "id", required: true

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the deleted collection.
    member delete_collection_detail : AWS::OpenSearchServerless::DeleteCollectionDetail, "deleteCollectionDetail"

    define_shape_methods
  end

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection containing the index to
    # delete.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the index to delete.
    member index_name : ::String, "indexName", required: true

    define_shape_methods
  end

  class DeleteIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection that the ingestion stream
    # belongs to.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The unique identifier of the ingestion stream to delete.
    member ingestion_stream_id : ::String, "ingestionStreamId", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted ingestion stream.
    member ingestion_stream_id : ::String, "ingestionStreamId"

    # The unique identifier of the collection that the ingestion stream
    # belonged to.
    member collection_id : ::String, "collectionId"

    # The name of the deleted ingestion stream.
    member ingestion_stream_name : ::String, "ingestionStreamName"

    # The current status of the ingestion stream.
    member status : (AWS::OpenSearchServerless::IngestionStreamStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionStreamStatus

    define_shape_methods
  end

  class DeleteLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # **Required.**
    # The name of the policy to delete.
    member name : ::String, "name", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSecurityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The security configuration identifier. For SAML the ID will be
    # `saml//`. For example, `saml/123456789123/OKTADev`.
    member id : ::String, "id", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSecurityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSecurityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType, required: true

    # **Required.**
    # The name of the policy to delete.
    member name : ::String, "name", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteSecurityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Deletion details for an OpenSearch Serverless-managed interface
  # endpoint.
  class DeleteVpcEndpointDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The current status of the endpoint deletion process.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    define_shape_methods
  end

  class DeleteVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPC endpoint identifier.
    member id : ::String, "id", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the deleted endpoint.
    member delete_vpc_endpoint_detail : AWS::OpenSearchServerless::DeleteVpcEndpointDetail, "deleteVpcEndpointDetail"

    define_shape_methods
  end

  # Indicates whether deletion protection is `ENABLED` or `DISABLED` for the
  # collection. When deletion protection is `ENABLED`, the collection cannot
  # be deleted.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::DeletionProtection, DeletionProtection,
    {Enabled, "ENABLED", "Deletion protection enabled"},
    {Disabled, "DISABLED", "Deletion protection disabled"},
  )

  # Error information for an OpenSearch Serverless request.
  class EffectiveLifecyclePolicyDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType

    # The name of the OpenSearch Serverless index resource.
    member resource : ::String, "resource"

    # The name of the lifecycle policy.
    member policy_name : ::String, "policyName"

    # The type of OpenSearch Serverless resource. Currently, the only
    # supported resource is `index`.
    member resource_type : (AWS::OpenSearchServerless::ResourceType | ::String), "resourceType", converter: AWS::OpenSearchServerless::Converters::ResourceType

    # The minimum number of index retention in days or hours. This is an
    # optional parameter that will return only if it’s set.
    member retention_period : ::String, "retentionPeriod"

    # The minimum number of index retention days set. That is an optional
    # param that will return as `true` if the minimum number of days or
    # hours is not set to a index resource.
    member no_min_retention_period : ::Bool, "noMinRetentionPeriod"

    define_shape_methods
  end

  # Error information for an OpenSearch Serverless request.
  class EffectiveLifecyclePolicyErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType

    # The name of OpenSearch Serverless index resource.
    member resource : ::String, "resource"

    # A description of the error. For example, `The specified Index resource
    # is not found`.
    member error_message : ::String, "errorMessage"

    # The error code for the request.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # Encryption settings for a collection.
  class EncryptionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether to use an Amazon Web Services-owned key for
    # encryption.
    member a_ws_owned_key : ::Bool, "aWSOwnedKey"

    # The ARN of the Amazon Web Services Key Management Service key used to
    # encrypt the collection.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # FIPS-compliant endpoint URLs for an OpenSearch Serverless collection.
  # These endpoints ensure all data transmission uses FIPS 140-3 validated
  # cryptographic implementations, meeting federal security requirements for
  # government workloads.
  class FipsEndpoints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # FIPS-compliant collection endpoint used to submit index, search, and
    # data upload requests to an OpenSearch Serverless collection. This
    # endpoint uses FIPS 140-3 validated cryptography and is required for
    # federal government workloads.
    member collection_endpoint : ::String, "collectionEndpoint"

    # FIPS-compliant endpoint used to access OpenSearch Dashboards. This
    # endpoint uses FIPS 140-3 validated cryptography and is required for
    # federal government workloads that need dashboard visualization
    # capabilities.
    member dashboard_endpoint : ::String, "dashboardEndpoint"

    define_shape_methods
  end

  class GetAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tye type of policy. Currently, the only supported value is `data`.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType, required: true

    # **Required.**
    # The name of the access policy.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested access policy.
    member access_policy_detail : AWS::OpenSearchServerless::AccessPolicyDetail, "accessPolicyDetail"

    define_shape_methods
  end

  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # OpenSearch Serverless-related details for the current account.
    member account_settings_detail : AWS::OpenSearchServerless::AccountSettingsDetail, "accountSettingsDetail"

    define_shape_methods
  end

  class GetIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection containing the index.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the index to retrieve information about.
    member index_name : ::String, "indexName", required: true

    define_shape_methods
  end

  class GetIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The JSON schema definition for the index, including field mappings and
    # settings.
    member index_schema : ::AWS::Document, "indexSchema"

    define_shape_methods
  end

  class GetIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection that the ingestion job belongs
    # to.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The unique identifier of the ingestion job to retrieve.
    member ingestion_job_id : ::String, "ingestionJobId", required: true

    define_shape_methods
  end

  class GetIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested ingestion job.
    member ingestion_job_detail : AWS::OpenSearchServerless::IngestionJobDetail, "ingestionJobDetail"

    define_shape_methods
  end

  class GetIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection that the ingestion stream
    # belongs to.
    member collection_id : ::String, "collectionId", required: true

    # **Required.**
    # The unique identifier of the ingestion stream to retrieve.
    member ingestion_stream_id : ::String, "ingestionStreamId", required: true

    define_shape_methods
  end

  class GetIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested ingestion stream.
    member ingestion_stream_detail : AWS::OpenSearchServerless::IngestionStreamDetail, "ingestionStreamDetail"

    define_shape_methods
  end

  class GetPoliciesStatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetPoliciesStatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the data access policies in your account.
    member access_policy_stats : AWS::OpenSearchServerless::AccessPolicyStats, "AccessPolicyStats"

    # Information about the security policies in your account.
    member security_policy_stats : AWS::OpenSearchServerless::SecurityPolicyStats, "SecurityPolicyStats"

    # Information about the security configurations in your account.
    member security_config_stats : AWS::OpenSearchServerless::SecurityConfigStats, "SecurityConfigStats"

    # Information about the lifecycle policies in your account.
    member lifecycle_policy_stats : AWS::OpenSearchServerless::LifecyclePolicyStats, "LifecyclePolicyStats"

    # The total number of OpenSearch Serverless security policies and
    # configurations in your account.
    member total_policy_count : ::Int64, "TotalPolicyCount"

    define_shape_methods
  end

  class GetSecurityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the security configuration.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class GetSecurityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the requested security configuration.
    member security_config_detail : AWS::OpenSearchServerless::SecurityConfigDetail, "securityConfigDetail"

    define_shape_methods
  end

  class GetSecurityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of security policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType, required: true

    # **Required.**
    # The name of the security policy.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetSecurityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested security policy.
    member security_policy_detail : AWS::OpenSearchServerless::SecurityPolicyDetail, "securityPolicyDetail"

    define_shape_methods
  end

  # Describes IAM federation options for an OpenSearch Serverless security
  # configuration in the form of a key-value map. These options define how
  # OpenSearch Serverless integrates with external identity providers using
  # federation.
  class IamFederationConfigOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group attribute for this IAM federation integration. This
    # attribute is used to map identity provider groups to OpenSearch
    # Serverless permissions.
    member group_attribute : ::String, "groupAttribute"

    # The user attribute for this IAM federation integration. This attribute
    # is used to identify users in the federated authentication process.
    member user_attribute : ::String, "userAttribute"

    define_shape_methods
  end

  # Describes IAM Identity Center options for an OpenSearch Serverless
  # security configuration in the form of a key-value map.
  class IamIdentityCenterConfigOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM Identity Center instance used to integrate with
    # OpenSearch Serverless.
    member instance_arn : ::String, "instanceArn"

    # The ARN of the IAM Identity Center application used to integrate with
    # OpenSearch Serverless.
    member application_arn : ::String, "applicationArn"

    # The name of the IAM Identity Center application used to integrate with
    # OpenSearch Serverless.
    member application_name : ::String, "applicationName"

    # The description of the IAM Identity Center application used to
    # integrate with OpenSearch Serverless.
    member application_description : ::String, "applicationDescription"

    # The user attribute for this IAM Identity Center integration. Defaults
    # to `UserId`
    member user_attribute : (AWS::OpenSearchServerless::IamIdentityCenterUserAttribute | ::String), "userAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterUserAttribute

    # The group attribute for this IAM Identity Center integration. Defaults
    # to `GroupId`.
    member group_attribute : (AWS::OpenSearchServerless::IamIdentityCenterGroupAttribute | ::String), "groupAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterGroupAttribute

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IamIdentityCenterGroupAttribute, IamIdentityCenterGroupAttribute,
    {GroupId, "GroupId", "Group ID"},
    {GroupName, "GroupName", "Group Name"},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IamIdentityCenterUserAttribute, IamIdentityCenterUserAttribute,
    {UserId, "UserId", "User ID"},
    {UserName, "UserName", "User Name"},
    {Email, "Email", "Email"},
  )

  # An active alert about a running ingestion — operational issues or
  # updates to processing state. Cleared when the issue resolves.
  class IngestionAlert
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code that identifies the alert.
    member code : (AWS::OpenSearchServerless::IngestionAlertCode | ::String), "code", converter: AWS::OpenSearchServerless::Converters::IngestionAlertCode

    # A description of the alert.
    member message : ::String, "message"

    define_shape_methods
  end

  # Codes for active operational issues affecting a running ingestion.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IngestionAlertCode, IngestionAlertCode,
    {SourceAccessDenied, "SOURCE_ACCESS_DENIED", ""},
    {SourceResourceNotFound, "SOURCE_RESOURCE_NOT_FOUND", ""},
    {DestinationAccessDenied, "DESTINATION_ACCESS_DENIED", ""},
    {DestinationResourceNotFound, "DESTINATION_RESOURCE_NOT_FOUND", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Codes explaining why an ingestion reached a terminal failure state.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IngestionFailureCode, IngestionFailureCode,
    {SourceAccessDenied, "SOURCE_ACCESS_DENIED", ""},
    {SourceResourceNotFound, "SOURCE_RESOURCE_NOT_FOUND", ""},
    {DestinationAccessDenied, "DESTINATION_ACCESS_DENIED", ""},
    {DestinationResourceNotFound, "DESTINATION_RESOURCE_NOT_FOUND", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # A terminal failure reason explaining why an ingestion stopped.
  class IngestionFailureReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code that identifies the reason for the failure.
    member code : (AWS::OpenSearchServerless::IngestionFailureCode | ::String), "code", converter: AWS::OpenSearchServerless::Converters::IngestionFailureCode

    # A description of the reason for the failure.
    member message : ::String, "message"

    define_shape_methods
  end

  # Details about an ingestion job.
  class IngestionJobDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion job.
    member ingestion_job_id : ::String, "ingestionJobId"

    # The Amazon Resource Name (ARN) of the ingestion job.
    member arn : ::String, "arn"

    # The unique identifier of the collection that the ingestion job belongs
    # to.
    member collection_id : ::String, "collectionId"

    # The name of the ingestion job.
    member ingestion_job_name : ::String, "ingestionJobName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "indexName"

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "failureIndexName"

    # The Amazon S3 source that the ingestion job ingests data from.
    member source : AWS::OpenSearchServerless::IngestionJobSource, "source"

    # The current lifecycle status of the ingestion job. For example,
    # `CREATING`, `ACTIVE`, `COMPLETED`, or `CANCELLED`.
    member status : (AWS::OpenSearchServerless::IngestionJobStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionJobStatus

    # The current processing state of the ingestion job. For example,
    # `SCANNING`, `INGESTION_IN_PROGRESS`, or `INGESTION_COMPLETE`.
    member state : (AWS::OpenSearchServerless::IngestionState | ::String), "state", converter: AWS::OpenSearchServerless::Converters::IngestionState

    # Processing statistics for the ingestion job, such as the number of
    # Amazon S3 objects discovered, ingested, and failed.
    member statistics : AWS::OpenSearchServerless::IngestionStatistics, "statistics"

    # The revision number of the ingestion job.
    member revision : ::Int64, "revision"

    # The date and time when the ingestion job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reasons that the ingestion job reached a terminal failure state,
    # if applicable.
    member failure_reasons : ::Array(AWS::OpenSearchServerless::IngestionFailureReason), "failureReasons"

    # Active alerts about operational issues that currently affect the
    # ingestion job. Alerts are cleared when the issue is resolved.
    member active_alerts : ::Array(AWS::OpenSearchServerless::IngestionAlert), "activeAlerts"

    define_shape_methods
  end

  # The Amazon S3 source configuration for an ingestion job.
  class IngestionJobS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    # ingest data from.
    member bucket : ::String, "bucket"

    # The Amazon Web Services account ID that owns the Amazon S3 bucket.
    member bucket_owner_account_id : ::String, "bucketOwnerAccountId"

    # A key prefix that limits ingestion to objects in the Amazon S3 bucket
    # whose keys begin with the prefix.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # The source that an ingestion job ingests data from.
  class IngestionJobSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 source configuration for the ingestion job.
    member s3 : AWS::OpenSearchServerless::IngestionJobS3Source, "s3", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IngestionJobStatus, IngestionJobStatus,
    {Creating, "CREATING", "Ingestion job is being created"},
    {Active, "ACTIVE", "Ingestion job is provisioned and ingesting"},
    {Completed, "COMPLETED", "Bulk ingestion finished; job is complete"},
    {Cancelling, "CANCELLING", "Ingestion job is being cancelled"},
    {Cancelled, "CANCELLED", "Ingestion job was cancelled"},
    {Failed, "FAILED", "Ingestion job failed terminally (no retry)"},
    {CreateFailed, "CREATE_FAILED", "Ingestion job creation failed"},
    {CancelFailed, "CANCEL_FAILED", "Ingestion job cancellation failed"},
  )

  # Summary information about an ingestion job.
  class IngestionJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion job.
    member ingestion_job_id : ::String, "ingestionJobId"

    # The Amazon Resource Name (ARN) of the ingestion job.
    member arn : ::String, "arn"

    # The name of the ingestion job.
    member ingestion_job_name : ::String, "ingestionJobName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "indexName"

    # The current lifecycle status of the ingestion job.
    member status : (AWS::OpenSearchServerless::IngestionJobStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionJobStatus

    # The date and time when the ingestion job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IngestionState, IngestionState,
    {Starting, "STARTING", "Ingestion is initializing"},
    {Scanning, "SCANNING", "Bulk source scan in progress"},
    {IngestionInProgress, "INGESTION_IN_PROGRESS", "Documents are being read, chunked and indexed"},
    {IngestionComplete, "INGESTION_COMPLETE", "Bulk ingestion finished"},
    {Stopped, "STOPPED", "Ingestion halted (recoverable)"},
    {Failed, "FAILED", "Ingestion runtime failure (terminal)"},
  )

  # Processing statistics for an ingestion job or ingestion stream.
  class IngestionStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Processing statistics for the Amazon S3 source.
    member s3 : AWS::OpenSearchServerless::S3Statistics, "s3"

    define_shape_methods
  end

  # Details about an ingestion stream.
  class IngestionStreamDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion stream.
    member ingestion_stream_id : ::String, "ingestionStreamId"

    # The Amazon Resource Name (ARN) of the ingestion stream.
    member arn : ::String, "arn"

    # The unique identifier of the collection that the ingestion stream
    # belongs to.
    member collection_id : ::String, "collectionId"

    # The name of the ingestion stream.
    member ingestion_stream_name : ::String, "ingestionStreamName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "indexName"

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "failureIndexName"

    # The Amazon S3 source that the ingestion stream ingests data from.
    member source : AWS::OpenSearchServerless::IngestionStreamSource, "source"

    # The Amazon Resource Name (ARN) of the IAM role that OpenSearch
    # Serverless assumes to read data from the source.
    member role_arn : ::String, "roleArn"

    # The current lifecycle status of the ingestion stream. For example,
    # `CREATING`, `ACTIVE`, or `DELETING`.
    member status : (AWS::OpenSearchServerless::IngestionStreamStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionStreamStatus

    # The current processing state of the ingestion stream. For example,
    # `STARTING` or `INGESTION_IN_PROGRESS`.
    member state : (AWS::OpenSearchServerless::IngestionState | ::String), "state", converter: AWS::OpenSearchServerless::Converters::IngestionState

    # Processing statistics for the ingestion stream, such as the number of
    # Amazon S3 objects discovered, ingested, and failed.
    member statistics : AWS::OpenSearchServerless::IngestionStatistics, "statistics"

    # The revision number of the ingestion stream.
    member revision : ::Int64, "revision"

    # The date and time when the ingestion stream was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion stream was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reasons that the ingestion stream reached a terminal failure
    # state, if applicable.
    member failure_reasons : ::Array(AWS::OpenSearchServerless::IngestionFailureReason), "failureReasons"

    # Active alerts about operational issues that currently affect the
    # ingestion stream. Alerts are cleared when the issue is resolved.
    member active_alerts : ::Array(AWS::OpenSearchServerless::IngestionAlert), "activeAlerts"

    define_shape_methods
  end

  # The Amazon S3 source configuration for an ingestion stream.
  class IngestionStreamS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SQS queue that receives
    # Amazon S3 event notifications for the source buckets.
    member sqs_arn : ::String, "sqsArn", required: true

    # The configuration for each Amazon S3 bucket that the ingestion stream
    # ingests data from.
    member buckets : ::Array(AWS::OpenSearchServerless::StreamBucketConfig), "buckets"

    define_shape_methods
  end

  # The source that an ingestion stream ingests data from.
  class IngestionStreamSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon S3 source configuration for the ingestion stream.
    member s3 : AWS::OpenSearchServerless::IngestionStreamS3Source, "s3", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::IngestionStreamStatus, IngestionStreamStatus,
    {Creating, "CREATING", "Ingestion stream is being created"},
    {Active, "ACTIVE", "Ingestion stream is provisioned and ingesting"},
    {Deleting, "DELETING", "Ingestion stream is being deleted"},
    {Deleted, "DELETED", "Ingestion stream was deleted"},
    {CreateFailed, "CREATE_FAILED", "Ingestion stream creation failed"},
    {DeleteFailed, "DELETE_FAILED", "Ingestion stream deletion failed"},
  )

  # Summary information about an ingestion stream.
  class IngestionStreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion stream.
    member ingestion_stream_id : ::String, "ingestionStreamId"

    # The Amazon Resource Name (ARN) of the ingestion stream.
    member arn : ::String, "arn"

    # The name of the ingestion stream.
    member ingestion_stream_name : ::String, "ingestionStreamName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "indexName"

    # The current lifecycle status of the ingestion stream.
    member status : (AWS::OpenSearchServerless::IngestionStreamStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::IngestionStreamStatus

    # The date and time when the ingestion stream was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion stream was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Controls whether to perform a one-time delta scan of existing S3 objects
  # before continuous ingestion processes SQS notifications.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::InitialScan, InitialScan,
    {Enabled, "ENABLED", "Perform a one-time delta scan of existing S3 objects before processing SQS\nnotifications"},
    {Disabled, "DISABLED", "Skip the one-time delta scan and process SQS notifications only"},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when an error internal to the service occurs while processing a
  # request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Details about an OpenSearch Serverless lifecycle policy.
  class LifecyclePolicyDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType

    # The name of the lifecycle policy.
    member name : ::String, "name"

    # The version of the lifecycle policy.
    member policy_version : ::String, "policyVersion"

    # The description of the lifecycle policy.
    member description : ::String, "description"

    # The JSON policy document without any whitespaces.
    member policy : ::AWS::Document, "policy"

    # The date the lifecycle policy was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the lifecycle policy was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  # Error information for an OpenSearch Serverless request.
  class LifecyclePolicyErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType

    # The name of the lifecycle policy.
    member name : ::String, "name"

    # A description of the error. For example, `The specified Lifecycle
    # Policy is not found`.
    member error_message : ::String, "errorMessage"

    # The error code for the request. For example, `NOT_FOUND`.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # The unique identifiers of policy types and policy names.
  class LifecyclePolicyIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # **Required.**
    # The name of the lifecycle policy.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  # The unique identifiers of policy types and resource names.
  class LifecyclePolicyResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # **Required.**
    # The name of the OpenSearch Serverless ilndex resource.
    member resource : ::String, "resource", required: true

    define_shape_methods
  end

  # Statistics for an OpenSearch Serverless lifecycle policy.
  class LifecyclePolicyStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of retention lifecycle policies in the current account.
    member retention_policy_count : ::Int64, "RetentionPolicyCount"

    define_shape_methods
  end

  # A summary of the lifecycle policy.
  class LifecyclePolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType

    # The name of the lifecycle policy.
    member name : ::String, "name"

    # The version of the lifecycle policy.
    member policy_version : ::String, "policyVersion"

    # The description of the lifecycle policy.
    member description : ::String, "description"

    # The Epoch time when the lifecycle policy was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the lifecycle policy was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::LifecyclePolicyType, LifecyclePolicyType,
    {Retention, "retention", "retention policy type"},
  )

  class ListAccessPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of access policy.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType, required: true

    # Resource filters (can be collections or indexes) that policies can
    # apply to.
    member resource : ::Array(::String), "resource"

    # If your initial `ListAccessPolicies` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListAccessPolicies` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results. The
    # default is 20.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAccessPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested access policies.
    member access_policy_summaries : ::Array(AWS::OpenSearchServerless::AccessPolicySummary), "accessPolicySummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollectionGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If your initial `ListCollectionGroups` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListCollectionGroups` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. Default is 20. You can use
    # `nextToken` to get the next page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCollectionGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each collection group.
    member collection_group_summaries : ::Array(AWS::OpenSearchServerless::CollectionGroupSummary), "collectionGroupSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCollectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of filter names and values that you can use for requests.
    member collection_filters : AWS::OpenSearchServerless::CollectionFilters, "collectionFilters"

    # If your initial `ListCollections` operation returns a `nextToken`, you
    # can include the returned `nextToken` in subsequent `ListCollections`
    # operations, which returns results in the next page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. Default is 20. You can use
    # `nextToken` to get the next page of results.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListCollectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each collection.
    member collection_summaries : ::Array(AWS::OpenSearchServerless::CollectionSummary), "collectionSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection to list ingestion jobs for.
    member collection_id : ::String, "collectionId", required: true

    # If your initial `ListIngestionJobs` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListIngestionJobs` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. Valid values are 1–100. If
    # you don't specify a value, the default is 100. You can use `nextToken`
    # to get the next page of results.
    #
    # A response can contain fewer results than `maxResults`, or no results,
    # and still include a `nextToken`. To retrieve all results, continue to
    # make the call with the returned `nextToken` until no `nextToken` is
    # returned.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListIngestionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each ingestion job.
    member ingestion_job_summaries : ::Array(AWS::OpenSearchServerless::IngestionJobSummary), "ingestionJobSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIngestionStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection to list ingestion streams for.
    member collection_id : ::String, "collectionId", required: true

    # If your initial `ListIngestionStreams` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListIngestionStreams` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return. Valid values are 1–100. If
    # you don't specify a value, the default is 100. You can use `nextToken`
    # to get the next page of results.
    #
    # A response can contain fewer results than `maxResults`, or no results,
    # and still include a `nextToken`. To retrieve all results, continue to
    # make the call with the returned `nextToken` until no `nextToken` is
    # returned.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListIngestionStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each ingestion stream.
    member ingestion_stream_summaries : ::Array(AWS::OpenSearchServerless::IngestionStreamSummary), "ingestionStreamSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecyclePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # Resource filters that policies can apply to. Currently, the only
    # supported resource type is `index`.
    member resources : ::Array(::String), "resources"

    # If your initial `ListLifecyclePolicies` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListLifecyclePolicies` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use use `nextToken` to get the next page of results.
    # The default is 10.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListLifecyclePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested lifecycle policies.
    member lifecycle_policy_summaries : ::Array(AWS::OpenSearchServerless::LifecyclePolicySummary), "lifecyclePolicySummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityConfigsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of security configuration.
    member type_ : (AWS::OpenSearchServerless::SecurityConfigType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityConfigType, required: true

    # If your initial `ListSecurityConfigs` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListSecurityConfigs` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results. The
    # default is 20.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSecurityConfigsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the security configurations in your account.
    member security_config_summaries : ::Array(AWS::OpenSearchServerless::SecurityConfigSummary), "securityConfigSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType, required: true

    # Resource filters (can be collection or indexes) that policies can
    # apply to.
    member resource : ::Array(::String), "resource"

    # If your initial `ListSecurityPolicies` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListSecurityPolicies` operations, which returns results in the next
    # page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results. The
    # default is 20.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListSecurityPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the security policies in your account.
    member security_policy_summaries : ::Array(AWS::OpenSearchServerless::SecurityPolicySummary), "securityPolicySummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. The resource must be
    # active (not in the `DELETING` state), and must be owned by the account
    # ID included in the request.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags associated with the resource.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags"

    define_shape_methods
  end

  class ListVpcEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter the results according to the current status of the VPC
    # endpoint. Possible statuses are `CREATING`, `DELETING`, `UPDATING`,
    # `ACTIVE`, and `FAILED`.
    member vpc_endpoint_filters : AWS::OpenSearchServerless::VpcEndpointFilters, "vpcEndpointFilters"

    # If your initial `ListVpcEndpoints` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListVpcEndpoints` operations, which returns results in the next page.
    member next_token : ::String, "nextToken"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results. The
    # default is 20.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListVpcEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about each VPC endpoint, including the name and current
    # status.
    member vpc_endpoint_summaries : ::Array(AWS::OpenSearchServerless::VpcEndpointSummary), "vpcEndpointSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct OcuLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the collection you're attempting to create results in a
  # number of search or indexing OCUs that exceeds the account limit.
  class OcuLimitExceededException < ServiceError
    json_error OcuLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when accessing or deleting a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::ResourceType, ResourceType,
    {Index, "index", "index resource type"},
  )

  # Processing statistics for the Amazon S3 objects in an ingestion source.
  class S3Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Amazon S3 objects discovered for ingestion.
    member objects_discovered : ::Int64, "objectsDiscovered"

    # The number of Amazon S3 objects successfully ingested.
    member objects_ingested : ::Int64, "objectsIngested"

    # The number of Amazon S3 objects that failed to be ingested.
    member objects_failed : ::Int64, "objectsFailed"

    define_shape_methods
  end

  # Describes SAML options for an OpenSearch Serverless security
  # configuration in the form of a key-value map.
  class SamlConfigOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The XML IdP metadata file generated from your identity provider.
    member metadata : ::String, "metadata", required: true

    # A user attribute for this SAML integration.
    member user_attribute : ::String, "userAttribute"

    # The group attribute for this SAML integration.
    member group_attribute : ::String, "groupAttribute"

    # Custom entity ID attribute to override the default entity ID for this
    # SAML integration.
    member open_search_serverless_entity_id : ::String, "openSearchServerlessEntityId"

    # The session timeout, in minutes. Default is 60 minutes (12 hours).
    member session_timeout : ::Int32, "sessionTimeout"

    define_shape_methods
  end

  # Details about a security configuration for OpenSearch Serverless.
  class SecurityConfigDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the security configuration.
    member id : ::String, "id"

    # The type of security configuration.
    member type_ : (AWS::OpenSearchServerless::SecurityConfigType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityConfigType

    # The version of the security configuration.
    member config_version : ::String, "configVersion"

    # The description of the security configuration.
    member description : ::String, "description"

    # SAML options for the security configuration in the form of a key-value
    # map.
    member saml_options : AWS::OpenSearchServerless::SamlConfigOptions, "samlOptions"

    # Describes IAM Identity Center options in the form of a key-value map.
    member iam_identity_center_options : AWS::OpenSearchServerless::IamIdentityCenterConfigOptions, "iamIdentityCenterOptions"

    # Describes IAM federation options in the form of a key-value map.
    # Contains configuration details about how OpenSearch Serverless
    # integrates with external identity providers through federation.
    member iam_federation_options : AWS::OpenSearchServerless::IamFederationConfigOptions, "iamFederationOptions"

    # The date the configuration was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the configuration was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  # Statistics for an OpenSearch Serverless security configuration.
  class SecurityConfigStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of security configurations in the current account.
    member saml_config_count : ::Int64, "SamlConfigCount"

    define_shape_methods
  end

  # A summary of a security configuration for OpenSearch Serverless.
  class SecurityConfigSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the security configuration.
    member id : ::String, "id"

    # The type of security configuration.
    member type_ : (AWS::OpenSearchServerless::SecurityConfigType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityConfigType

    # The version of the security configuration.
    member config_version : ::String, "configVersion"

    # The description of the security configuration.
    member description : ::String, "description"

    # The Epoch time when the security configuration was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the configuration was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::SecurityConfigType, SecurityConfigType,
    {Saml, "saml", "saml provider"},
    {Iamidentitycenter, "iamidentitycenter", "iam identity center"},
    {Iamfederation, "iamfederation", "iam federation"},
  )

  # Details about an OpenSearch Serverless security policy.
  class SecurityPolicyDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of security policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType

    # The name of the policy.
    member name : ::String, "name"

    # The version of the policy.
    member policy_version : ::String, "policyVersion"

    # The description of the security policy.
    member description : ::String, "description"

    # The JSON policy document without any whitespaces.
    member policy : ::AWS::Document, "policy"

    # The date the policy was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the policy was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  # Statistics for an OpenSearch Serverless security policy.
  class SecurityPolicyStats
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of encryption policies in the current account.
    member encryption_policy_count : ::Int64, "EncryptionPolicyCount"

    # The number of network policies in the current account.
    member network_policy_count : ::Int64, "NetworkPolicyCount"

    define_shape_methods
  end

  # A summary of a security policy for OpenSearch Serverless.
  class SecurityPolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of security policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType

    # The name of the policy.
    member name : ::String, "name"

    # The version of the policy.
    member policy_version : ::String, "policyVersion"

    # The description of the security policy.
    member description : ::String, "description"

    # The date the policy was created.
    member created_date : ::Int64, "createdDate"

    # The timestamp of when the policy was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::SecurityPolicyType, SecurityPolicyType,
    {Encryption, "encryption", "encryption policy type"},
    {Network, "network", "network policy type"},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::ServerlessGeneration, ServerlessGeneration,
    {Classic, "CLASSIC", ""},
    {Nextgen, "NEXTGEN", ""},
  )

  # Specifies whether serverless vector acceleration is enabled for the
  # collection.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::ServerlessVectorAccelerationStatus, ServerlessVectorAccelerationStatus,
    {Enabled, "ENABLED", "Serverless vector acceleration is enabled by default"},
    {Disabled, "DISABLED", "Serverless vector acceleration is disabled"},
    {Allowed, "ALLOWED", "Serverless vector acceleration is allowed but not enabled by default"},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Description of the error.
    member message : ::String, "message"

    # **Required.**
    # Service Quotas requirement to identify originating service.
    member service_code : ::String, "serviceCode"

    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    # Service Quotas requirement to identify originating quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # Thrown when you attempt to create more resources than the service allows
  # based on service quotas.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::StandbyReplicas, StandbyReplicas,
    {Enabled, "ENABLED", "Standby replicas enabled"},
    {Disabled, "DISABLED", "Standby replicas disabled"},
  )

  # S3 bucket configuration for SQS-driven ingestion. The scan mode controls
  # only the optional one-time delta scan of existing objects in this
  # bucket.
  class StreamBucketConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    # ingest data from.
    member bucket : ::String, "bucket", required: true

    # The AWS account ID that owns the S3 bucket. Optional. If omitted, the
    # control plane derives it from the account segment of sqsArn.
    member bucket_owner_account_id : ::String, "bucketOwnerAccountId"

    # Specifies whether to perform a one-time scan of the objects that
    # already exist in the bucket before the stream begins processing Amazon
    # S3 event notifications. If `DISABLED`, only new objects are ingested.
    member initial_scan : (AWS::OpenSearchServerless::InitialScan | ::String), "initialScan", converter: AWS::OpenSearchServerless::Converters::InitialScan

    define_shape_methods
  end

  # A map of key-value pairs associated to an OpenSearch Serverless
  # resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key to use in the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource. The resource must be
    # active (not in the `DELETING` state), and must be owned by the account
    # ID included in the request.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of tags (key-value pairs) to add to the resource. All tag keys
    # in the request must be unique.
    member tags : ::Array(AWS::OpenSearchServerless::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    # The resource must be active (not in the `DELETING` state), and must be
    # owned by the account ID included in the request.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tag or set of tags to remove from the resource. All tag keys in
    # the request must be unique.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of policy.
    member type_ : (AWS::OpenSearchServerless::AccessPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::AccessPolicyType, required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the policy being updated.
    member policy_version : ::String, "policyVersion", required: true

    # A description of the policy. Typically used to store information about
    # the permissions defined in the policy.
    member description : ::String, "description"

    # The JSON policy document to use as the content for the policy.
    member policy : ::String, "policy"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateAccessPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated access policy.
    member access_policy_detail : AWS::OpenSearchServerless::AccessPolicyDetail, "accessPolicyDetail"

    define_shape_methods
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member capacity_limits : AWS::OpenSearchServerless::CapacityLimits, "capacityLimits"

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # OpenSearch Serverless-related settings for the current Amazon Web
    # Services account.
    member account_settings_detail : AWS::OpenSearchServerless::AccountSettingsDetail, "accountSettingsDetail"

    define_shape_methods
  end

  # Details about an updated OpenSearch Serverless collection.
  class UpdateCollectionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection.
    member id : ::String, "id"

    # The name of the collection.
    member name : ::String, "name"

    # The current status of the collection.
    member status : (AWS::OpenSearchServerless::CollectionStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::CollectionStatus

    # The collection type.
    member type_ : (AWS::OpenSearchServerless::CollectionType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::CollectionType

    # The description of the collection.
    member description : ::String, "description"

    # Configuration options for vector search capabilities in the
    # collection.
    member vector_options : AWS::OpenSearchServerless::VectorOptions, "vectorOptions"

    # The Amazon Resource Name (ARN) of the Amazon Web Services Key
    # Management Service (Amazon Web Services KMS) key used to encrypt the
    # collection.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The Amazon Resource Name (ARN) of the collection.
    member arn : ::String, "arn"

    # The date and time when the collection was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the collection was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    # Indicates whether deletion protection is `ENABLED` or `DISABLED` for
    # the collection.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    define_shape_methods
  end

  # Details about the updated collection group.
  class UpdateCollectionGroupDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the collection group.
    member id : ::String, "id"

    # The Amazon Resource Name (ARN) of the collection group.
    member arn : ::String, "arn"

    # The name of the collection group.
    member name : ::String, "name"

    # The description of the collection group.
    member description : ::String, "description"

    # The capacity limits for the collection group, in OpenSearch Compute
    # Units (OCUs).
    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # The Epoch time when the collection group was created.
    member created_date : ::Int64, "createdDate"

    # The date and time when the collection group was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    # The generation of Amazon OpenSearch Serverless for the collection
    # group.
    member generation : (AWS::OpenSearchServerless::ServerlessGeneration | ::String), "generation", converter: AWS::OpenSearchServerless::Converters::ServerlessGeneration

    define_shape_methods
  end

  class UpdateCollectionGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection group to update.
    member id : ::String, "id", required: true

    # A new description for the collection group.
    member description : ::String, "description"

    # The updated capacity limits for the collection group, in OpenSearch
    # Compute Units (OCUs). Updates to capacity limits are not incremental.
    # Any field not specified resets to its default value.
    member capacity_limits : AWS::OpenSearchServerless::CollectionGroupCapacityLimits, "capacityLimits"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateCollectionGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated collection group.
    member update_collection_group_detail : AWS::OpenSearchServerless::UpdateCollectionGroupDetail, "updateCollectionGroupDetail"

    define_shape_methods
  end

  class UpdateCollectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection.
    member id : ::String, "id", required: true

    # A description of the collection.
    member description : ::String, "description"

    # Configuration options for vector search capabilities in the
    # collection.
    member vector_options : AWS::OpenSearchServerless::VectorOptions, "vectorOptions"

    # Indicates whether to enable or disable deletion protection for the
    # collection. When set to `ENABLED`, the collection cannot be deleted.
    member deletion_protection : (AWS::OpenSearchServerless::DeletionProtection | ::String), "deletionProtection", converter: AWS::OpenSearchServerless::Converters::DeletionProtection

    member encryption_config : AWS::OpenSearchServerless::EncryptionConfig, "encryptionConfig"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateCollectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated collection.
    member update_collection_detail : AWS::OpenSearchServerless::UpdateCollectionDetail, "updateCollectionDetail"

    define_shape_methods
  end

  # Describes IAM Identity Center options for updating an OpenSearch
  # Serverless security configuration in the form of a key-value map.
  class UpdateIamIdentityCenterConfigOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user attribute for this IAM Identity Center integration. Defaults
    # to `UserId`.
    member user_attribute : (AWS::OpenSearchServerless::IamIdentityCenterUserAttribute | ::String), "userAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterUserAttribute

    # The group attribute for this IAM Identity Center integration. Defaults
    # to `GroupId`.
    member group_attribute : (AWS::OpenSearchServerless::IamIdentityCenterGroupAttribute | ::String), "groupAttribute", converter: AWS::OpenSearchServerless::Converters::IamIdentityCenterGroupAttribute

    define_shape_methods
  end

  class UpdateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the collection containing the index to
    # update.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the index to update.
    member index_name : ::String, "indexName", required: true

    # The updated JSON schema definition for the index, including field
    # mappings and settings.
    member index_schema : ::AWS::Document, "indexSchema"

    define_shape_methods
  end

  class UpdateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of lifecycle policy.
    member type_ : (AWS::OpenSearchServerless::LifecyclePolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::LifecyclePolicyType, required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the policy being updated.
    member policy_version : ::String, "policyVersion", required: true

    # A description of the lifecycle policy.
    member description : ::String, "description"

    # The JSON policy document to use as the content for the lifecycle
    # policy.
    member policy : ::String, "policy"

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated lifecycle policy.
    member lifecycle_policy_detail : AWS::OpenSearchServerless::LifecyclePolicyDetail, "lifecyclePolicyDetail"

    define_shape_methods
  end

  class UpdateSecurityConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The security configuration identifier. For SAML the ID will be
    # `saml//`. For example, `saml/123456789123/OKTADev`.
    member id : ::String, "id", required: true

    # **Required.**
    # The version of the security configuration to be updated. You can find
    # the most recent version of a security configuration using the
    # `GetSecurityPolicy` command.
    member config_version : ::String, "configVersion", required: true

    # A description of the security configuration.
    member description : ::String, "description"

    # SAML options in in the form of a key-value map.
    member saml_options : AWS::OpenSearchServerless::SamlConfigOptions, "samlOptions"

    # Describes IAM Identity Center options in the form of a key-value map.
    member iam_identity_center_options_updates : AWS::OpenSearchServerless::UpdateIamIdentityCenterConfigOptions, "iamIdentityCenterOptionsUpdates"

    # Describes IAM federation options in the form of a key-value map for
    # updating an existing security configuration. Use this field to modify
    # IAM federation settings for the security configuration.
    member iam_federation_options : AWS::OpenSearchServerless::IamFederationConfigOptions, "iamFederationOptions"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSecurityConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated security configuration.
    member security_config_detail : AWS::OpenSearchServerless::SecurityConfigDetail, "securityConfigDetail"

    define_shape_methods
  end

  class UpdateSecurityPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of access policy.
    member type_ : (AWS::OpenSearchServerless::SecurityPolicyType | ::String), "type", converter: AWS::OpenSearchServerless::Converters::SecurityPolicyType, required: true

    # **Required.**
    # The name of the policy.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the policy being updated.
    member policy_version : ::String, "policyVersion", required: true

    # A description of the policy. Typically used to store information about
    # the permissions defined in the policy.
    member description : ::String, "description"

    # The JSON policy document to use as the content for the new policy.
    member policy : ::String, "policy"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateSecurityPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated security policy.
    member security_policy_detail : AWS::OpenSearchServerless::SecurityPolicyDetail, "securityPolicyDetail"

    define_shape_methods
  end

  # Update details for an OpenSearch Serverless-managed interface endpoint.
  class UpdateVpcEndpointDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The current status of the endpoint update process.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    # The ID of the subnets from which you access OpenSearch Serverless.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The unique identifiers of the security groups that define the ports,
    # protocols, and sources for inbound traffic that you are authorizing
    # into your endpoint.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The timestamp of when the endpoint was last modified.
    member last_modified_date : ::Int64, "lastModifiedDate"

    define_shape_methods
  end

  class UpdateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the interface endpoint to update.
    member id : ::String, "id", required: true

    # The ID of one or more subnets to add to the endpoint.
    member add_subnet_ids : ::Array(::String), "addSubnetIds"

    # The unique identifiers of the subnets to remove from the endpoint.
    member remove_subnet_ids : ::Array(::String), "removeSubnetIds"

    # The unique identifiers of the security groups to add to the endpoint.
    # Security groups define the ports, protocols, and sources for inbound
    # traffic that you are authorizing into your endpoint.
    member add_security_group_ids : ::Array(::String), "addSecurityGroupIds"

    # The unique identifiers of the security groups to remove from the
    # endpoint.
    member remove_security_group_ids : ::Array(::String), "removeSecurityGroupIds"

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the updated VPC endpoint.
    member update_vpc_endpoint_detail : AWS::OpenSearchServerless::UpdateVpcEndpointDetail, "UpdateVpcEndpointDetail"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when the HTTP request contains invalid input or is missing
  # required input.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Configuration options for vector search capabilities in an OpenSearch
  # Serverless collection.
  class VectorOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether serverless vector acceleration is enabled for the
    # collection.
    member serverless_vector_acceleration : (AWS::OpenSearchServerless::ServerlessVectorAccelerationStatus | ::String), "ServerlessVectorAcceleration", converter: AWS::OpenSearchServerless::Converters::ServerlessVectorAccelerationStatus, required: true

    define_shape_methods
  end

  # Details about an OpenSearch Serverless-managed interface endpoint.
  class VpcEndpointDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The ID of the VPC from which you access OpenSearch Serverless.
    member vpc_id : ::String, "vpcId"

    # The ID of the subnets from which you access OpenSearch Serverless.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The unique identifiers of the security groups that define the ports,
    # protocols, and sources for inbound traffic that you are authorizing
    # into your endpoint.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The current status of the endpoint.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    # The date the endpoint was created.
    member created_date : ::Int64, "createdDate"

    # A failure code associated with the request.
    member failure_code : ::String, "failureCode"

    # A message associated with the failure code.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Error information for a failed `BatchGetVpcEndpoint` request.
  class VpcEndpointErrorDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the VPC endpoint.
    member id : ::String, "id"

    # An error message describing the reason for the failure.
    member error_message : ::String, "errorMessage"

    # The error code for the failed request.
    member error_code : ::String, "errorCode"

    define_shape_methods
  end

  # Filter the results of a `ListVpcEndpoints` request.
  class VpcEndpointFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the endpoint.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearchServerless::VpcEndpointStatus, VpcEndpointStatus,
    {Pending, "PENDING", "Pending VPCEndpoint resource"},
    {Deleting, "DELETING", "Deleting VPCEndpoint resource"},
    {Active, "ACTIVE", "VPCEndpoint resource is ready to use"},
    {Failed, "FAILED", "VPCEndpoint resource create or delete failed"},
  )

  # The VPC endpoint object.
  class VpcEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member id : ::String, "id"

    # The name of the endpoint.
    member name : ::String, "name"

    # The current status of the endpoint.
    member status : (AWS::OpenSearchServerless::VpcEndpointStatus | ::String), "status", converter: AWS::OpenSearchServerless::Converters::VpcEndpointStatus

    define_shape_methods
  end
end
