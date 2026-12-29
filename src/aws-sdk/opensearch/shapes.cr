require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::OpenSearch
  # Configuration settings for AI-powered capabilities of an OpenSearch UI
  # application.
  class AIConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Container for parameters required to enable all machine learning
  # features.
  class AIMLOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Container for parameters required for natural language query
    # generation on the specified domain.
    member natural_language_query_generation_options : AWS::OpenSearch::NaturalLanguageQueryGenerationOptionsInput, "NaturalLanguageQueryGenerationOptions"

    # Container for parameters required to enable S3 vectors engine features
    # on the specified domain.
    member s3_vectors_engine : AWS::OpenSearch::S3VectorsEngine, "S3VectorsEngine"

    # Specifies whether to enable serverless vector acceleration for the
    # domain. When enabled, provides
    # [GPU-accelerated](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/gpu-acceleration-vector-index.html)
    # vector search capabilities for improved performance on vector
    # workloads.
    member serverless_vector_acceleration : AWS::OpenSearch::ServerlessVectorAcceleration, "ServerlessVectorAcceleration"

    define_shape_methods
  end

  # Container for parameters representing the state of machine learning
  # features on the specified domain.
  class AIMLOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for parameters required for natural language query
    # generation on the specified domain.
    member natural_language_query_generation_options : AWS::OpenSearch::NaturalLanguageQueryGenerationOptionsOutput, "NaturalLanguageQueryGenerationOptions"

    # Container for parameters representing the state of S3 vectors engine
    # features on the specified domain.
    member s3_vectors_engine : AWS::OpenSearch::S3VectorsEngine, "S3VectorsEngine"

    # The current serverless vector acceleration configuration for the
    # domain.
    member serverless_vector_acceleration : AWS::OpenSearch::ServerlessVectorAcceleration, "ServerlessVectorAcceleration"

    define_shape_methods
  end

  # The status of machine learning options on the specified domain.
  class AIMLOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Machine learning options on the specified domain.
    member options : AWS::OpenSearch::AIMLOptionsOutput, "Options"

    member status : AWS::OpenSearch::OptionStatus, "Status"

    define_shape_methods
  end

  # Information about an Amazon OpenSearch Service domain.
  class AWSDomainInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # The Amazon Web Services account ID of the domain owner.
    member owner_id : ::String, "OwnerId"

    # The Amazon Web Services Region in which the domain is located.
    member region : ::String, "Region"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::AWSServicePrincipal, AWSServicePrincipal,
    {ApplicationOpensearchserviceAmazonawsCom, "application.opensearchservice.amazonaws.com", ""},
  )

  # Container for the parameters to the `AcceptInboundConnection` operation.
  class AcceptInboundConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the inbound connection to accept.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  # Contains details about the accepted inbound connection.
  class AcceptInboundConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the accepted inbound connection.
    member connection : AWS::OpenSearch::InboundConnection, "Connection"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred because you don't have permissions to access the
  # resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The configured access rules for the domain's search endpoint, and the
  # current status of those rules.
  class AccessPoliciesStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access policy configured for the domain. Access policies can be
    # resource-based, IP-based, or IAM-based. For more information, see
    # [Configuring access
    # policies](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-access-policies).
    member options : ::String, "Options", required: true

    # **Required.**
    # The status of the access policy for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ActionSeverity, ActionSeverity,
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ActionStatus, ActionStatus,
    {PendingUpdate, "PENDING_UPDATE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Completed, "COMPLETED", ""},
    {NotEligible, "NOT_ELIGIBLE", ""},
    {Eligible, "ELIGIBLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ActionType, ActionType,
    {ServiceSoftwareUpdate, "SERVICE_SOFTWARE_UPDATE", ""},
    {JvmHeapSizeTuning, "JVM_HEAP_SIZE_TUNING", ""},
    {JvmYoungGenTuning, "JVM_YOUNG_GEN_TUNING", ""},
  )

  # Container for the parameters to the `AddDataSource` operation.
  class AddDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to add the data source to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # A name for the data source.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of data source.
    member data_source_type : AWS::OpenSearch::DataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DataSourceType, required: true

    # A description of the data source.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The result of an `AddDataSource` operation.
  class AddDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message associated with creation of the data source.
    member message : ::String, "Message"

    define_shape_methods
  end

  class AddDirectQueryDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, user-defined label to identify the data source within your
    # OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName", required: true

    # **Required.**
    # The supported Amazon Web Services service that you want to use as the
    # source for direct queries in OpenSearch Service.
    member data_source_type : AWS::OpenSearch::DirectQueryDataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DirectQueryDataSourceType, required: true

    # An optional text field for providing additional context and details
    # about the data source.
    member description : ::String, "Description"

    # An optional list of Amazon Resource Names (ARNs) for the OpenSearch
    # collections that are associated with the direct query data source.
    # This field is required for CloudWatchLogs and SecurityLake datasource
    # types.
    member open_search_arns : ::Array(::String), "OpenSearchArns"

    # An optional IAM access policy document that defines the permissions
    # for accessing the data source. The policy document must be in valid
    # JSON format and follow IAM policy syntax.
    member data_source_access_policy : ::String, "DataSourceAccessPolicy"

    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    define_shape_methods
  end

  class AddDirectQueryDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique, system-generated identifier that represents the data
    # source.
    member data_source_arn : ::String, "DataSourceArn"

    define_shape_methods
  end

  class AddReplicationPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain to replicate to. The peer
    # must be in a different Region from the domain you are calling, and in
    # the same AWS account.
    member peer_domain_arn : ::String, "PeerDomainArn", required: true

    # When `true`, validates the request and reports whether replication
    # could be established, without changing either domain.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class AddReplicationPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain that is now replicating
    # to the peer.
    member domain_arn : ::String, "DomainArn"

    # The state of the replication relationship. This is `PENDING_SETUP`
    # immediately after the request is accepted.
    member status : (AWS::OpenSearch::ReplicationStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ReplicationStatus

    define_shape_methods
  end

  # Container for the parameters to the `AddTags` operation. Specifies the
  # tags to attach to the domain, data source, or application.
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the OpenSearch Service domain, data
    # source, or application to which you want to attach resource tags.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # List of resource tags.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList", required: true

    define_shape_methods
  end

  # List of limits that are specific to a given instance type.
  class AdditionalLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # - `MaximumNumberOfDataNodesSupported` - This attribute only applies to
    #   master nodes and specifies the maximum number of data nodes of a
    #   given instance type a master node can support.
    # - `MaximumNumberOfDataNodesWithoutMasterNode` - This attribute only
    #   applies to data nodes and specifies the maximum number of data nodes
    #   of a given instance type can exist without a master node governing
    #   them.
    member limit_name : ::String, "LimitName"

    # The values of the additional instance type limits.
    member limit_values : ::Array(::String), "LimitValues"

    define_shape_methods
  end

  # Status of the advanced options for the specified domain. The following
  # options are available:
  #
  # - `"rest.action.multi.allow_explicit_index": "true" | "false"` - Note
  #   the use of a string rather than a boolean. Specifies whether explicit
  #   references to indexes are allowed inside the body of HTTP requests. If
  #   you want to configure access policies for domain sub-resources, such
  #   as specific indexes and domain APIs, you must disable this property.
  #   Default is true.
  # - `"indices.fielddata.cache.size": "80"` - Note the use of a string
  #   rather than a boolean. Specifies the percentage of heap space
  #   allocated to field data. Default is unbounded.
  # - `"indices.query.bool.max_clause_count": "1024"` - Note the use of a
  #   string rather than a boolean. Specifies the maximum number of clauses
  #   allowed in a Lucene boolean query. Default is 1,024. Queries with more
  #   than the permitted number of clauses result in a `TooManyClauses`
  #   error.
  # - `"override_main_response_version": "true" | "false"` - Note the use of
  #   a string rather than a boolean. Specifies whether the domain reports
  #   its version as 7.10 to allow Elasticsearch OSS clients and plugins to
  #   continue working with it. Default is false when creating a domain and
  #   true when upgrading a domain.
  #
  # For more information, see [Advanced cluster
  # parameters](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options).
  class AdvancedOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of advanced options for the specified domain.
    member options : ::Hash(::String, ::String), "Options", required: true

    # **Required.**
    # The status of advanced options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for fine-grained access control settings.
  class AdvancedSecurityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if fine-grained access control is enabled.
    member enabled : ::Bool, "Enabled"

    # True if the internal user database is enabled.
    member internal_user_database_enabled : ::Bool, "InternalUserDatabaseEnabled"

    # Container for information about the SAML configuration for OpenSearch
    # Dashboards.
    member saml_options : AWS::OpenSearch::SAMLOptionsOutput, "SAMLOptions"

    # Container for information about the JWT configuration of the Amazon
    # OpenSearch Service.
    member jwt_options : AWS::OpenSearch::JWTOptionsOutput, "JWTOptions"

    # Configuration options for IAM identity federation in advanced security
    # settings.
    member iam_federation_options : AWS::OpenSearch::IAMFederationOptionsOutput, "IAMFederationOptions"

    # Date and time when the migration period will be disabled. Only
    # necessary when [enabling fine-grained access control on an existing
    # domain](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing).
    member anonymous_auth_disable_date : ::Time, "AnonymousAuthDisableDate", converter: AWS::JSON::EpochSecondsConverter

    # True if a 30-day migration period is enabled, during which
    # administrators can create role mappings. Only necessary when [enabling
    # fine-grained access control on an existing
    # domain](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing).
    member anonymous_auth_enabled : ::Bool, "AnonymousAuthEnabled"

    define_shape_methods
  end

  # Options for enabling and configuring fine-grained access control. For
  # more information, see [Fine-grained access control in Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html).
  class AdvancedSecurityOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable fine-grained access control.
    member enabled : ::Bool, "Enabled"

    # True to enable the internal user database.
    member internal_user_database_enabled : ::Bool, "InternalUserDatabaseEnabled"

    # Container for information about the master user.
    member master_user_options : AWS::OpenSearch::MasterUserOptions, "MasterUserOptions"

    # Container for information about the SAML configuration for OpenSearch
    # Dashboards.
    member saml_options : AWS::OpenSearch::SAMLOptionsInput, "SAMLOptions"

    # Container for information about the JWT configuration of the Amazon
    # OpenSearch Service.
    member jwt_options : AWS::OpenSearch::JWTOptionsInput, "JWTOptions"

    # Input configuration for IAM identity federation within advanced
    # security options.
    member iam_federation_options : AWS::OpenSearch::IAMFederationOptionsInput, "IAMFederationOptions"

    # True to enable a 30-day migration period during which administrators
    # can create role mappings. Only necessary when [enabling fine-grained
    # access control on an existing
    # domain](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/fgac.html#fgac-enabling-existing).
    member anonymous_auth_enabled : ::Bool, "AnonymousAuthEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " enabled="
      @enabled.inspect(io)
      io << ", internal_user_database_enabled="
      @internal_user_database_enabled.inspect(io)
      io << ", master_user_options="
      io << "[REDACTED]"
      io << ", saml_options="
      io << "[REDACTED]"
      io << ", jwt_options="
      @jwt_options.inspect(io)
      io << ", iam_federation_options="
      @iam_federation_options.inspect(io)
      io << ", anonymous_auth_enabled="
      @anonymous_auth_enabled.inspect(io)
      io << ">"
    end
  end

  # The status of fine-grained access control settings for a domain.
  class AdvancedSecurityOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Container for fine-grained access control settings.
    member options : AWS::OpenSearch::AdvancedSecurityOptions, "Options", required: true

    # **Required.**
    # Status of the fine-grained access control settings for a domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Configuration settings for an OpenSearch application. For more
  # information, see [Using the OpenSearch user interface in Amazon
  # OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/application.html).
  class AppConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration item to set, such as the admin role for the
    # OpenSearch application.
    member key : (AWS::OpenSearch::AppConfigType | ::String), "key", converter: AWS::OpenSearch::Converters::AppConfigType

    # The value assigned to the configuration key, such as an IAM user ARN.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::AppConfigType, AppConfigType,
    {OpensearchDashboardAdminUsers, "opensearchDashboards.dashboardAdmin.users", ""},
    {OpensearchDashboardAdminGroups, "opensearchDashboards.dashboardAdmin.groups", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ApplicationStatus, ApplicationStatus,
    {Creating, "CREATING", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {Active, "ACTIVE", ""},
    {Failed, "FAILED", ""},
  )

  # Basic details of an OpenSearch application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of an OpenSearch application.
    member id : ::String, "id"

    member arn : ::String, "arn"

    # The name of an OpenSearch application.
    member name : ::String, "name"

    # The endpoint URL of an OpenSearch application.
    member endpoint : ::String, "endpoint"

    # The current status of an OpenSearch application. Possible values:
    # `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and `DELETED`.
    member status : (AWS::OpenSearch::ApplicationStatus | ::String), "status", converter: AWS::OpenSearch::Converters::ApplicationStatus

    # The timestamp when an OpenSearch application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the last update to an OpenSearch application.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Container for the request parameters to the `AssociatePackage`
  # operation.
  class AssociatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package to associate with a domain. Use
    # `DescribePackages` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # **Required.**
    # Name of the domain to associate the package with.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # A list of package IDs that must be associated with the domain before
    # the package specified in the request can be associated.
    member prerequisite_package_id_list : ::Array(::String), "PrerequisitePackageIDList"

    # The configuration for associating a package with an Amazon OpenSearch
    # Service domain.
    member association_configuration : AWS::OpenSearch::PackageAssociationConfiguration, "AssociationConfiguration"

    define_shape_methods
  end

  # Container for the response returned by the `AssociatePackage` operation.
  class AssociatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a package that is associated with a domain.
    member domain_package_details : AWS::OpenSearch::DomainPackageDetails, "DomainPackageDetails"

    define_shape_methods
  end

  class AssociatePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of packages and their prerequisites to be associated with a
    # domain.
    member package_list : ::Array(AWS::OpenSearch::PackageDetailsForAssociation), "PackageList", required: true

    # **Required.**
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class AssociatePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of information about packages that are associated with a domain.
    member domain_package_details_list : ::Array(AWS::OpenSearch::DomainPackageDetails), "DomainPackageDetailsList"

    define_shape_methods
  end

  class AttachDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier or name of the OpenSearch application to attach
    # the data source to. This is the same identifier used with
    # `UpdateApplication`, `GetApplication`, and `DeleteApplication`.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member data_source_arn : ::String, "dataSourceArn", required: true

    # The identifier of an existing workspace to update with the new data
    # source. Mutually exclusive with `workspaceConfiguration`.
    member workspace_id : ::String, "workspaceId"

    # Configuration for creating a new workspace during the attachment. If
    # specified, a workspace is created and linked to the data source after
    # the attachment completes. Mutually exclusive with `workspaceId`.
    member workspace_configuration : AWS::OpenSearch::WorkspaceConfigurationInput, "workspaceConfiguration"

    # A unique, case-sensitive identifier to ensure idempotency of the
    # request. If you retry a request with the same client token and the
    # same parameters, the retry succeeds without performing any further
    # actions.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class AttachDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the data source attachment.
    member attachment_id : ::String, "attachmentId"

    # The unique identifier of the OpenSearch application.
    member id : ::String, "id"

    member arn : ::String, "arn"

    member data_source_arn : ::String, "dataSourceArn"

    # The status of the data source attachment. Valid values are `PENDING`
    # (waiting for resources to become active), `ATTACHED` (successfully
    # attached), and `FAILED` (attachment timed out or encountered a
    # non-retryable error).
    member status : (AWS::OpenSearch::DataSourceAttachmentStatus | ::String), "status", converter: AWS::OpenSearch::Converters::DataSourceAttachmentStatus

    define_shape_methods
  end

  class AuthorizeVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain to provide access to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The Amazon Web Services account ID to grant access to.
    member account : ::String, "Account"

    # The Amazon Web Services service SP to grant access to.
    member service : (AWS::OpenSearch::AWSServicePrincipal | ::String), "Service", converter: AWS::OpenSearch::Converters::AWSServicePrincipal

    # The options for the service, including the supported Regions for the
    # endpoint access.
    member service_options : AWS::OpenSearch::ServiceOptions, "ServiceOptions"

    define_shape_methods
  end

  class AuthorizeVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the Amazon Web Services account or service that was
    # provided access to the domain.
    member authorized_principal : AWS::OpenSearch::AuthorizedPrincipal, "AuthorizedPrincipal", required: true

    define_shape_methods
  end

  # Information about an Amazon Web Services account or service that has
  # access to an Amazon OpenSearch Service domain through the use of an
  # interface VPC endpoint.
  class AuthorizedPrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of principal.
    member principal_type : (AWS::OpenSearch::PrincipalType | ::String), "PrincipalType", converter: AWS::OpenSearch::Converters::PrincipalType

    # The [IAM
    # principal](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html)
    # that is allowed access to the domain.
    member principal : ::String, "Principal"

    # The options for the service, including the supported Regions for the
    # endpoint access.
    member service_options : AWS::OpenSearch::ServiceOptions, "ServiceOptions"

    define_shape_methods
  end

  # Information about an Auto-Tune action. For more information, see
  # [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class AutoTune
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of Auto-Tune action.
    member auto_tune_type : (AWS::OpenSearch::AutoTuneType | ::String), "AutoTuneType", converter: AWS::OpenSearch::Converters::AutoTuneType

    # Details about an Auto-Tune action.
    member auto_tune_details : AWS::OpenSearch::AutoTuneDetails, "AutoTuneDetails"

    define_shape_methods
  end

  # The Auto-Tune desired state. Valid values are ENABLED and DISABLED.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::AutoTuneDesiredState, AutoTuneDesiredState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies details about a scheduled Auto-Tune action. For more
  # information, see [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class AutoTuneDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for details about a scheduled Auto-Tune action.
    member scheduled_auto_tune_details : AWS::OpenSearch::ScheduledAutoTuneDetails, "ScheduledAutoTuneDetails"

    define_shape_methods
  end

  # **Note:**
  #
  # This object is deprecated. Use the domain's [off-peak
  # window](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html)
  # to schedule Auto-Tune optimizations. For migration instructions, see
  # [Migrating from Auto-Tune maintenance
  # windows](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html#off-peak-migrate).
  #
  # The Auto-Tune maintenance schedule. For more information, see [Auto-Tune
  # for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class AutoTuneMaintenanceSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Epoch timestamp at which the Auto-Tune maintenance schedule
    # starts.
    member start_at : ::Time, "StartAt", converter: AWS::JSON::EpochSecondsConverter

    # The duration of the maintenance schedule. For example, `"Duration":
    # {"Value": 2, "Unit": "HOURS"}`.
    member duration : AWS::OpenSearch::Duration, "Duration"

    # A cron expression for a recurring maintenance schedule during which
    # Auto-Tune can deploy changes.
    member cron_expression_for_recurrence : ::String, "CronExpressionForRecurrence"

    define_shape_methods
  end

  # Auto-Tune settings when updating a domain. For more information, see
  # [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class AutoTuneOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether Auto-Tune is enabled or disabled.
    member desired_state : (AWS::OpenSearch::AutoTuneDesiredState | ::String), "DesiredState", converter: AWS::OpenSearch::Converters::AutoTuneDesiredState

    # When disabling Auto-Tune, specify `NO_ROLLBACK` to retain all prior
    # Auto-Tune settings or `DEFAULT_ROLLBACK` to revert to the OpenSearch
    # Service defaults. If you specify `DEFAULT_ROLLBACK`, you must include
    # a `MaintenanceSchedule` in the request. Otherwise, OpenSearch Service
    # is unable to perform the rollback.
    member rollback_on_disable : (AWS::OpenSearch::RollbackOnDisable | ::String), "RollbackOnDisable", converter: AWS::OpenSearch::Converters::RollbackOnDisable

    # DEPRECATED. Use [off-peak
    # window](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html)
    # instead.
    #
    # A list of maintenance schedules during which Auto-Tune can deploy
    # changes.
    member maintenance_schedules : ::Array(AWS::OpenSearch::AutoTuneMaintenanceSchedule), "MaintenanceSchedules"

    # Whether to use the domain's [off-peak
    # window](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html)
    # to deploy configuration changes on the domain rather than a
    # maintenance schedule.
    member use_off_peak_window : ::Bool, "UseOffPeakWindow"

    define_shape_methods
  end

  # Options for configuring Auto-Tune. For more information, see [Auto-Tune
  # for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html)
  class AutoTuneOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether Auto-Tune is enabled or disabled.
    member desired_state : (AWS::OpenSearch::AutoTuneDesiredState | ::String), "DesiredState", converter: AWS::OpenSearch::Converters::AutoTuneDesiredState

    # A list of maintenance schedules during which Auto-Tune can deploy
    # changes. Maintenance windows are deprecated and have been replaced
    # with [off-peak
    # windows](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html).
    member maintenance_schedules : ::Array(AWS::OpenSearch::AutoTuneMaintenanceSchedule), "MaintenanceSchedules"

    # Whether to schedule Auto-Tune optimizations that require blue/green
    # deployments during the domain's configured daily off-peak window.
    member use_off_peak_window : ::Bool, "UseOffPeakWindow"

    define_shape_methods
  end

  # The Auto-Tune settings for a domain, displayed when enabling or
  # disabling Auto-Tune.
  class AutoTuneOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of Auto-Tune on the domain.
    member state : (AWS::OpenSearch::AutoTuneState | ::String), "State", converter: AWS::OpenSearch::Converters::AutoTuneState

    # Any errors that occurred while enabling or disabling Auto-Tune.
    member error_message : ::String, "ErrorMessage"

    # Whether the domain's off-peak window will be used to deploy Auto-Tune
    # changes rather than a maintenance schedule.
    member use_off_peak_window : ::Bool, "UseOffPeakWindow"

    define_shape_methods
  end

  # The Auto-Tune status for the domain.
  class AutoTuneOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Auto-Tune settings for updating a domain.
    member options : AWS::OpenSearch::AutoTuneOptions, "Options"

    # The current status of Auto-Tune for a domain.
    member status : AWS::OpenSearch::AutoTuneStatus, "Status"

    define_shape_methods
  end

  # The Auto-Tune state for the domain. For valid states see [Auto-Tune for
  # Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::AutoTuneState, AutoTuneState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
    {EnableInProgress, "ENABLE_IN_PROGRESS", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
    {DisabledAndRollbackScheduled, "DISABLED_AND_ROLLBACK_SCHEDULED", ""},
    {DisabledAndRollbackInProgress, "DISABLED_AND_ROLLBACK_IN_PROGRESS", ""},
    {DisabledAndRollbackComplete, "DISABLED_AND_ROLLBACK_COMPLETE", ""},
    {DisabledAndRollbackError, "DISABLED_AND_ROLLBACK_ERROR", ""},
    {Error, "ERROR", ""},
  )

  # The current status of Auto-Tune for the domain. For more information,
  # see [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class AutoTuneStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Date and time when Auto-Tune was enabled for the domain.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Date and time when the Auto-Tune options were last updated for the
    # domain.
    member update_date : ::Time, "UpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current state of Auto-Tune on the domain.
    member state : (AWS::OpenSearch::AutoTuneState | ::String), "State", converter: AWS::OpenSearch::Converters::AutoTuneState, required: true

    # The latest version of the Auto-Tune options.
    member update_version : ::Int32, "UpdateVersion", default: 0

    # Any errors that occurred while enabling or disabling Auto-Tune.
    member error_message : ::String, "ErrorMessage"

    # Indicates whether the domain is being deleted.
    member pending_deletion : ::Bool, "PendingDeletion"

    define_shape_methods
  end

  # Specifies the Auto-Tune type. Valid value is SCHEDULED_ACTION.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::AutoTuneType, AutoTuneType,
    {ScheduledAction, "SCHEDULED_ACTION", ""},
  )

  # Specifies the automated snapshot pause options for the domain. These
  # options allow you to temporarily pause automated snapshots for a
  # specified time period.
  class AutomatedSnapshotPauseOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether automated snapshot pause is enabled for the domain.
    member enabled : ::Bool, "Enabled", required: true

    # The timestamp at which the automated snapshot pause begins.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the automated snapshot pause ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the automated snapshot pause. Valid values are
    # `Active`, `Completed`, `Scheduled`, and `Disabled`.
    member state : (AWS::OpenSearch::PauseState | ::String), "State", converter: AWS::OpenSearch::Converters::PauseState

    define_shape_methods
  end

  # The status of automated snapshot pause options for the domain.
  class AutomatedSnapshotPauseOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Automated snapshot pause options for the domain.
    member options : AWS::OpenSearch::AutomatedSnapshotPauseOptions, "Options", required: true

    # **Required.**
    # The current status of the automated snapshot pause options for the
    # domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Specifies the automated snapshot pause request options for the domain.
  #
  # **Important:**
  #
  # Suspending snapshots reduces data protection. You cannot restore your
  # domain to points in time when snapshots are suspended. Use this feature
  # only for short-term operational needs such as migrations or maintenance
  # windows.
  #
  # Maximum suspension duration: 3 days.
  class AutomatedSnapshotPauseRequestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether to enable or disable automated snapshot pause for the domain.
    member enabled : ::Bool, "Enabled", required: true

    # The timestamp at which the automated snapshot pause should begin.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp at which the automated snapshot pause should end. The
    # maximum allowed duration between `StartTime` and `EndTime` is 3 days.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about an Availability Zone on a domain.
  class AvailabilityZoneInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Availability Zone.
    member availability_zone_name : ::String, "AvailabilityZoneName"

    # The current state of the Availability Zone. Current options are
    # `Active` and `StandBy`.
    #
    # - `Active` - Data nodes in the Availability Zone are in use.
    # - `StandBy` - Data nodes in the Availability Zone are in a standby
    #   state.
    # - `NotAvailable` - Unable to retrieve information.
    member zone_status : (AWS::OpenSearch::ZoneStatus | ::String), "ZoneStatus", converter: AWS::OpenSearch::Converters::ZoneStatus

    # The total number of data nodes configured in the Availability Zone.
    member configured_data_node_count : ::String, "ConfiguredDataNodeCount"

    # The number of data nodes active in the Availability Zone.
    member available_data_node_count : ::String, "AvailableDataNodeCount"

    # The total number of primary and replica shards in the Availability
    # Zone.
    member total_shards : ::String, "TotalShards"

    # The total number of primary and replica shards that aren't allocated
    # to any of the nodes in the Availability Zone.
    member total_un_assigned_shards : ::String, "TotalUnAssignedShards"

    define_shape_methods
  end

  struct BaseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred while processing the request.
  class BaseException < ServiceError
    json_error BaseExceptionPayload, message: message, message_key: "message"
  end

  class CancelDomainConfigChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # When set to `True`, returns the list of change IDs and properties that
    # will be cancelled without actually cancelling the change.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class CancelDomainConfigChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifiers of the changes that were cancelled.
    member cancelled_change_ids : ::Array(::String), "CancelledChangeIds"

    # The domain change properties that were cancelled.
    member cancelled_change_properties : ::Array(AWS::OpenSearch::CancelledChangeProperty), "CancelledChangeProperties"

    # Whether or not the request was a dry run. If `True`, the changes were
    # not actually cancelled.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class CancelIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that the ingestion job belongs to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the ingestion job to cancel.
    member ingestion_job_id : ::String, "IngestionJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "IngestionJobId"}

    define_shape_methods
  end

  class CancelIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the cancelled ingestion job.
    member ingestion_job_id : ::String, "IngestionJobId"

    # The name of the domain that the ingestion job belongs to.
    member domain_name : ::String, "DomainName"

    # The name of the cancelled ingestion job.
    member ingestion_job_name : ::String, "IngestionJobName"

    # The current status of the ingestion job.
    member status : (AWS::OpenSearch::IngestionJobStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionJobStatus

    define_shape_methods
  end

  # Container for the request parameters to cancel a service software
  # update.
  class CancelServiceSoftwareUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the OpenSearch Service domain that you want to cancel the
    # service software update on.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # Container for the response to a `CancelServiceSoftwareUpdate` operation.
  # Contains the status of the update.
  class CancelServiceSoftwareUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for the state of your domain relative to the latest service
    # software.
    member service_software_options : AWS::OpenSearch::ServiceSoftwareOptions, "ServiceSoftwareOptions"

    define_shape_methods
  end

  # A property change that was cancelled for an Amazon OpenSearch Service
  # domain.
  class CancelledChangeProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the property whose change was cancelled.
    member property_name : ::String, "PropertyName"

    # The pending value of the property that was cancelled. This would have
    # been the eventual value of the property if the chance had not been
    # cancelled.
    member cancelled_value : ::String, "CancelledValue"

    # The current value of the property, after the change was cancelled.
    member active_value : ::String, "ActiveValue"

    define_shape_methods
  end

  # The base configuration for registering a capability. Contains
  # capability-specific configuration such as AI settings.
  module CapabilityBaseRequestConfig
    module Readers
      define_variant_readers(
        {as_ai_config, Variants::AiConfig, AWS::OpenSearch::AIConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration settings for AI-powered capabilities.
      class AiConfig
        getter value : AWS::OpenSearch::AIConfig

        def initialize(@value : AWS::OpenSearch::AIConfig)
        end

        include Readers
        override_variant_reader(as_ai_config, AWS::OpenSearch::AIConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::AIConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AiConfig | Unknown

    define_variant_factories(
      {ai_config, AiConfig, AWS::OpenSearch::AIConfig},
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
                 when "aiConfig" then Variants::AiConfig.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CapabilityBaseRequestConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CapabilityBaseRequestConfig",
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
              in Variants::AiConfig then "aiConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::CapabilityBaseRequestConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::CapabilityBaseRequestConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::CapabilityBaseRequestConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::CapabilityBaseRequestConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::CapabilityBaseRequestConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The base configuration returned for a registered capability.
  module CapabilityBaseResponseConfig
    module Readers
      define_variant_readers(
        {as_ai_config, Variants::AiConfig, AWS::OpenSearch::AIConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration settings for AI-powered capabilities.
      class AiConfig
        getter value : AWS::OpenSearch::AIConfig

        def initialize(@value : AWS::OpenSearch::AIConfig)
        end

        include Readers
        override_variant_reader(as_ai_config, AWS::OpenSearch::AIConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::AIConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AiConfig | Unknown

    define_variant_factories(
      {ai_config, AiConfig, AWS::OpenSearch::AIConfig},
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
                 when "aiConfig" then Variants::AiConfig.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CapabilityBaseResponseConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CapabilityBaseResponseConfig",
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
              in Variants::AiConfig then "aiConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::CapabilityBaseResponseConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::CapabilityBaseResponseConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::CapabilityBaseResponseConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::CapabilityBaseResponseConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::CapabilityBaseResponseConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The extended configuration returned for a registered capability, including
  # additional details beyond the base configuration.
  module CapabilityExtendedResponseConfig
    module Readers
      define_variant_readers(
        {as_ai_config, Variants::AiConfig, AWS::OpenSearch::AIConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Configuration settings for AI-powered capabilities.
      class AiConfig
        getter value : AWS::OpenSearch::AIConfig

        def initialize(@value : AWS::OpenSearch::AIConfig)
        end

        include Readers
        override_variant_reader(as_ai_config, AWS::OpenSearch::AIConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::AIConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AiConfig | Unknown

    define_variant_factories(
      {ai_config, AiConfig, AWS::OpenSearch::AIConfig},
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
                 when "aiConfig" then Variants::AiConfig.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CapabilityExtendedResponseConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CapabilityExtendedResponseConfig",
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
              in Variants::AiConfig then "aiConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::CapabilityExtendedResponseConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::CapabilityExtendedResponseConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::CapabilityExtendedResponseConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::CapabilityExtendedResponseConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::CapabilityExtendedResponseConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Information about a capability failure.
  class CapabilityFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The reason for the capability failure. Possible values:
    # `KMS_KEY_INSUFFICIENT_PERMISSION`.
    member reason : (AWS::OpenSearch::CapabilityFailureReason | ::String), "reason", converter: AWS::OpenSearch::Converters::CapabilityFailureReason

    # Additional details about the capability failure.
    member details : ::String, "details"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::CapabilityFailureReason, CapabilityFailureReason,
    {KmsKeyInsufficientPermission, "KMS_KEY_INSUFFICIENT_PERMISSION", ""},
  )

  # The status of a capability. Possible values: `creating`,
  # `create_failed`, `active`, `updating`, `update_failed`, `deleting`,
  # `delete_failed`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::CapabilityStatus, CapabilityStatus,
    {Creating, "creating", ""},
    {CreateFailed, "create_failed", ""},
    {Active, "active", ""},
    {Updating, "updating", ""},
    {UpdateFailed, "update_failed", ""},
    {Deleting, "deleting", ""},
    {DeleteFailed, "delete_failed", ""},
  )

  # The catalog that a domain publishes to. Specify exactly one catalog type.
  module CatalogConfiguration
    module Readers
      define_variant_readers(
        {as_service_managed_s3_tables, Variants::ServiceManagedS3Tables, AWS::OpenSearch::ServiceManagedS3TablesCatalog},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon S3 Tables catalog that OpenSearch Service creates and
      # manages for the domain.
      class ServiceManagedS3Tables
        getter value : AWS::OpenSearch::ServiceManagedS3TablesCatalog

        def initialize(@value : AWS::OpenSearch::ServiceManagedS3TablesCatalog)
        end

        include Readers
        override_variant_reader(as_service_managed_s3_tables, AWS::OpenSearch::ServiceManagedS3TablesCatalog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::ServiceManagedS3TablesCatalog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceManagedS3Tables | Unknown

    define_variant_factories(
      {service_managed_s3_tables, ServiceManagedS3Tables, AWS::OpenSearch::ServiceManagedS3TablesCatalog},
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
                 when "ServiceManagedS3Tables" then Variants::ServiceManagedS3Tables.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "CatalogConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "CatalogConfiguration",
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
              in Variants::ServiceManagedS3Tables then "ServiceManagedS3Tables"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::CatalogConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::CatalogConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::CatalogConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::CatalogConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::CatalogConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Container for the parameters that configure the domain's integration
  # with a data catalog, so that the domain can publish its data as tables.
  # The only supported catalog is an Amazon S3 Tables catalog that
  # OpenSearch Service creates and manages for the domain.
  class CatalogOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the domain publishes data to the catalog.
    member enabled : ::Bool, "Enabled", required: true

    # The catalog that the domain publishes to.
    member catalog : AWS::OpenSearch::CatalogConfiguration::Type, "Catalog", converter: AWS::OpenSearch::CatalogConfiguration

    define_shape_methods
  end

  # The configured catalog options for the domain and their current status.
  class CatalogOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog options configured for the domain.
    member options : AWS::OpenSearch::CatalogOptions, "Options"

    # The status of the catalog options for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status"

    define_shape_methods
  end

  # The result of comparing one metadata category between two domains.
  class CategoryDiffResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the category was compared successfully. `compared` means the
    # result is complete; `error` means the category could not be read.
    member status : (AWS::OpenSearch::DiffStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::DiffStatus

    # The number of items that are identical on both domains.
    member in_sync : ::Int32, "InSync", default: 0

    # The number of items that exist only on the source domain.
    member source_only : ::Int32, "SourceOnly", default: 0

    # The number of items that exist only on the target domain.
    member target_only : ::Int32, "TargetOnly", default: 0

    # The number of items that exist on both domains but differ.
    member diverged : ::Int32, "Diverged", default: 0

    # The names of the items that differ, and for diverging items, the
    # fields that differ.
    member items : AWS::OpenSearch::DiffItems, "Items"

    # Whether `Items` omits some differences because the category contained
    # more than the response can carry. The counts remain complete when this
    # is `true`.
    member truncated : ::Bool, "Truncated"

    define_shape_methods
  end

  # Container for information about a configuration change happening on a
  # domain.
  class ChangeProgressDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the configuration change.
    member change_id : ::String, "ChangeId"

    # A message corresponding to the status of the configuration change.
    member message : ::String, "Message"

    # The current status of the configuration change.
    member config_change_status : (AWS::OpenSearch::ConfigChangeStatus | ::String), "ConfigChangeStatus", converter: AWS::OpenSearch::Converters::ConfigChangeStatus

    # The IAM principal who initiated the configuration change.
    member initiated_by : (AWS::OpenSearch::InitiatedBy | ::String), "InitiatedBy", converter: AWS::OpenSearch::Converters::InitiatedBy

    # The time that the configuration change was initiated, in Universal
    # Coordinated Time (UTC).
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time that the configuration change was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Progress details for each stage of a domain update.
  class ChangeProgressStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the stage.
    member name : ::String, "Name"

    # The status of the stage.
    member status : ::String, "Status"

    # The description of the stage.
    member description : ::String, "Description"

    # The most recent updated timestamp of the stage.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The progress details of a specific domain configuration change.
  class ChangeProgressStatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique change identifier associated with a specific domain
    # configuration change.
    member change_id : ::String, "ChangeId"

    # The time at which the configuration change is made on the domain.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The overall status of the domain configuration change.
    member status : (AWS::OpenSearch::OverallChangeStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::OverallChangeStatus

    # The list of properties in the domain configuration change that are
    # still pending.
    member pending_properties : ::Array(::String), "PendingProperties"

    # The list of properties in the domain configuration change that have
    # completed.
    member completed_properties : ::Array(::String), "CompletedProperties"

    # The total number of stages required for the configuration change.
    member total_number_of_stages : ::Int32, "TotalNumberOfStages", default: 0

    # The specific stages that the domain is going through to perform the
    # configuration change.
    member change_progress_stages : ::Array(AWS::OpenSearch::ChangeProgressStage), "ChangeProgressStages"

    # The last time that the status of the configuration change was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the configuration change.
    member config_change_status : (AWS::OpenSearch::ConfigChangeStatus | ::String), "ConfigChangeStatus", converter: AWS::OpenSearch::Converters::ConfigChangeStatus

    # The IAM principal who initiated the configuration change.
    member initiated_by : (AWS::OpenSearch::InitiatedBy | ::String), "InitiatedBy", converter: AWS::OpenSearch::Converters::InitiatedBy

    # Details about a cloned blue/green upgrade, when the change is one.
    member cloned_blue_green_upgrade_details : AWS::OpenSearch::ClonedBlueGreenUpgradeDetails, "ClonedBlueGreenUpgradeDetails"

    # The validation failures that occurred as a result of the configuration
    # change.
    member validation_failures : ::Array(AWS::OpenSearch::ValidationFailure), "ValidationFailures"

    # The list of advisory warning codes that were accepted for the
    # configuration change.
    member accepted_warnings : ::Array(::String), "AcceptedWarnings"

    define_shape_methods
  end

  # Options for a cloned blue/green upgrade.
  class ClonedBlueGreenOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How long to keep the cluster that you cut over from after cutover
    # completes. When you start the upgrade, only `RetentionInHours` is
    # accepted.
    member retention_options : AWS::OpenSearch::RetentionOptions::Type, "RetentionOptions", converter: AWS::OpenSearch::RetentionOptions

    define_shape_methods
  end

  # An action that the service takes automatically at a scheduled time
  # during a cloned blue/green upgrade.
  class ClonedBlueGreenScheduledAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that the service takes.
    member action : (AWS::OpenSearch::ClonedBlueGreenScheduledActionType | ::String), "Action", converter: AWS::OpenSearch::Converters::ClonedBlueGreenScheduledActionType

    # The time at which the service takes the action.
    member scheduled_time : ::Time, "ScheduledTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # `AutomaticCutoverToPrimaryCluster` cuts the domain back over to the
  # primary cluster if you haven't cut over by the scheduled time.
  # `DeletePrimaryCluster` deletes the primary cluster when the retention
  # period ends.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ClonedBlueGreenScheduledActionType, ClonedBlueGreenScheduledActionType,
    {AutomaticCutoverToPrimary, "AutomaticCutoverToPrimaryCluster", ""},
    {DeletePrimaryCluster, "DeletePrimaryCluster", ""},
  )

  # The state of a cloned blue/green upgrade. Members that don't apply are
  # omitted.
  class ClonedBlueGreenUpgradeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current split of search traffic between the primary and cloned
    # clusters.
    member traffic_split : AWS::OpenSearch::TrafficPercents, "TrafficSplit"

    # The action that the service takes automatically if you don't act
    # before the scheduled time.
    member scheduled_action : AWS::OpenSearch::ClonedBlueGreenScheduledAction, "ScheduledAction"

    # The retention period, in hours, for the cluster that you cut over
    # from.
    member retention_in_hours : ::Int32, "RetentionInHours"

    define_shape_methods
  end

  # Configuration details for a CloudWatch Logs data source that can be used
  # for direct queries.
  class CloudWatchDirectQueryDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the IAM role that grants OpenSearch Service
    # permission to access the specified data source.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Container for the cluster configuration of an OpenSearch Service domain.
  # For more information, see [Creating and managing Amazon OpenSearch
  # Service
  # domains](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html).
  class ClusterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Instance type of data nodes in the cluster.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # Number of data nodes in the cluster. This number must be greater than
    # 1, otherwise you receive a validation exception.
    member instance_count : ::Int32, "InstanceCount"

    # Indicates whether dedicated master nodes are enabled for the
    # cluster.`True` if the cluster will use a dedicated master node.`False`
    # if the cluster will not.
    member dedicated_master_enabled : ::Bool, "DedicatedMasterEnabled"

    # Indicates whether multiple Availability Zones are enabled. For more
    # information, see [Configuring a multi-AZ domain in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html).
    member zone_awareness_enabled : ::Bool, "ZoneAwarenessEnabled"

    # Container for zone awareness configuration options. Only required if
    # `ZoneAwarenessEnabled` is `true`.
    member zone_awareness_config : AWS::OpenSearch::ZoneAwarenessConfig, "ZoneAwarenessConfig"

    # OpenSearch Service instance type of the dedicated master nodes in the
    # cluster.
    member dedicated_master_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "DedicatedMasterType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # Number of dedicated master nodes in the cluster. This number must be
    # greater than 2 and not 4, otherwise you receive a validation
    # exception.
    member dedicated_master_count : ::Int32, "DedicatedMasterCount"

    # Whether to enable warm storage for the cluster.
    member warm_enabled : ::Bool, "WarmEnabled"

    # The instance type for the cluster's warm nodes.
    member warm_type : (AWS::OpenSearch::OpenSearchWarmPartitionInstanceType | ::String), "WarmType", converter: AWS::OpenSearch::Converters::OpenSearchWarmPartitionInstanceType

    # The number of warm nodes in the cluster.
    member warm_count : ::Int32, "WarmCount"

    # Container for cold storage configuration options.
    member cold_storage_options : AWS::OpenSearch::ColdStorageOptions, "ColdStorageOptions"

    # A boolean that indicates whether a multi-AZ domain is turned on with a
    # standby AZ. For more information, see [Configuring a multi-AZ domain
    # in Amazon OpenSearch
    # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-multiaz.html).
    member multi_az_with_standby_enabled : ::Bool, "MultiAZWithStandbyEnabled"

    # List of node options for the domain.
    member node_options : ::Array(AWS::OpenSearch::NodeOption), "NodeOptions"

    define_shape_methods
  end

  # The cluster configuration status for a domain.
  class ClusterConfigStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Cluster configuration options for the specified domain.
    member options : AWS::OpenSearch::ClusterConfig, "Options", required: true

    # **Required.**
    # The status of cluster configuration options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for the parameters required to enable Cognito authentication
  # for an OpenSearch Service domain. For more information, see [Configuring
  # Amazon Cognito authentication for OpenSearch
  # Dashboards](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cognito-auth.html).
  class CognitoOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to enable or disable Amazon Cognito authentication for
    # OpenSearch Dashboards.
    member enabled : ::Bool, "Enabled"

    # The Amazon Cognito user pool ID that you want OpenSearch Service to
    # use for OpenSearch Dashboards authentication.
    member user_pool_id : ::String, "UserPoolId"

    # The Amazon Cognito identity pool ID that you want OpenSearch Service
    # to use for OpenSearch Dashboards authentication.
    member identity_pool_id : ::String, "IdentityPoolId"

    # The `AmazonOpenSearchServiceCognitoAccess` role that allows OpenSearch
    # Service to configure your user pool and identity pool.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # The status of the Cognito options for the specified domain.
  class CognitoOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Cognito options for the specified domain.
    member options : AWS::OpenSearch::CognitoOptions, "Options", required: true

    # **Required.**
    # The status of the Cognito options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for the parameters required to enable cold storage for an
  # OpenSearch Service domain. For more information, see [Cold storage for
  # Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cold-storage.html).
  class ColdStorageOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether to enable or disable cold storage on the domain. You must
    # enable UltraWarm storage to enable cold storage.
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  class CompareDomainConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain to compare from.
    member source_domain_arn : ::String, "SourceDomainArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain to compare against.
    member target_domain_arn : ::String, "TargetDomainArn", required: true

    # **Required.**
    # The metadata categories to compare. At least one is required, and only
    # the categories you name are read and returned.
    #
    # - `aliases`
    # - `alerting_monitors`
    # - `cluster_settings`
    # - `component_templates`
    # - `ingest_pipelines`
    # - `ism_policies` — index state management policies
    # - `security_action_groups`
    # - `security_internal_users`
    # - `security_role_mappings`
    # - `security_roles`
    # - `templates` — index templates
    #
    # The set of categories grows over time, so this list is not fixed. A
    # category the service does not recognise is rejected with the supported
    # categories named in the error message.
    member categories : ::Array(::String), "Categories", required: true

    define_shape_methods
  end

  class CompareDomainConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain that was compared from.
    member source_domain_arn : ::String, "SourceDomainArn"

    # The Amazon Resource Name (ARN) of the domain that was compared
    # against.
    member target_domain_arn : ::String, "TargetDomainArn"

    # The comparison result for each category you requested, keyed by
    # category name.
    member categories : ::Hash(::String, AWS::OpenSearch::CategoryDiffResult), "Categories"

    define_shape_methods
  end

  # A map of OpenSearch or Elasticsearch versions and the versions you can
  # upgrade them to.
  class CompatibleVersionsMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current version that the OpenSearch Service domain is running.
    member source_version : ::String, "SourceVersion"

    # The possible versions that you can upgrade the domain to.
    member target_versions : ::Array(::String), "TargetVersions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ConfigChangeStatus, ConfigChangeStatus,
    {Pending, "Pending", ""},
    {Initializing, "Initializing", ""},
    {Validating, "Validating", ""},
    {ValidationFailed, "ValidationFailed", ""},
    {ApplyingChanges, "ApplyingChanges", ""},
    {Completed, "Completed", ""},
    {PendingUserInput, "PendingUserInput", ""},
    {Cancelled, "Cancelled", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred because the client attempts to remove a resource that
  # is currently in use.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # The connection mode for the cross-cluster connection.
  #
  # - **DIRECT** - Used for cross-cluster search or cross-cluster
  #   replication.
  # - **VPC_ENDPOINT** - Used for remote reindex between Amazon OpenSearch
  #   Service VPC domains.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ConnectionMode, ConnectionMode,
    {Direct, "DIRECT", ""},
    {VpcEndpoint, "VPC_ENDPOINT", ""},
  )

  # The connection properties of an outbound connection.
  class ConnectionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Important:**
    #
    # The Endpoint attribute cannot be modified.
    #
    # The endpoint of the remote domain. Applicable for VPC_ENDPOINT
    # connection mode.
    member endpoint : ::String, "Endpoint"

    # The connection properties for cross cluster search.
    member cross_cluster_search : AWS::OpenSearch::CrossClusterSearchConnectionProperties, "CrossClusterSearch"

    define_shape_methods
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "clientToken"

    # **Required.**
    # The unique name of the OpenSearch application. Names must be unique
    # within an Amazon Web Services Region for each account.
    member name : ::String, "name", required: true

    # The data sources to link to the OpenSearch application.
    member data_sources : ::Array(AWS::OpenSearch::DataSource), "dataSources"

    # Configuration settings for integrating Amazon Web Services IAM
    # Identity Center with the OpenSearch application.
    member iam_identity_center_options : AWS::OpenSearch::IamIdentityCenterOptionsInput, "iamIdentityCenterOptions"

    # Configuration settings for the OpenSearch application, including
    # administrative options.
    member app_configs : ::Array(AWS::OpenSearch::AppConfig), "appConfigs"

    member tag_list : ::Array(AWS::OpenSearch::Tag), "tagList"

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # application's data at rest. If provided, the application uses your
    # customer-managed key for encryption. If omitted, the application uses
    # an AWS-managed key. The KMS key must be in the same region as the
    # application.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the OpenSearch application.
    member id : ::String, "id"

    # The name of the OpenSearch application.
    member name : ::String, "name"

    member arn : ::String, "arn"

    # The data sources linked to the OpenSearch application.
    member data_sources : ::Array(AWS::OpenSearch::DataSource), "dataSources"

    # The IAM Identity Center settings configured for the OpenSearch
    # application.
    member iam_identity_center_options : AWS::OpenSearch::IamIdentityCenterOptions, "iamIdentityCenterOptions"

    # Configuration settings for the OpenSearch application, including
    # administrative options.
    member app_configs : ::Array(AWS::OpenSearch::AppConfig), "appConfigs"

    member tag_list : ::Array(AWS::OpenSearch::Tag), "tagList"

    # The timestamp indicating when the OpenSearch application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # application's data at rest.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class CreateDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the OpenSearch Service domain to create. Domain names are
    # unique across the domains owned by an account within an Amazon Web
    # Services Region.
    member domain_name : ::String, "DomainName", required: true

    # String of format Elasticsearch_X.Y or OpenSearch_X.Y to specify the
    # engine version for the OpenSearch Service domain. For example,
    # `OpenSearch_1.0` or `Elasticsearch_7.9`. For more information, see
    # [Creating and managing Amazon OpenSearch Service
    # domains](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomains).
    member engine_version : ::String, "EngineVersion"

    # Container for the cluster configuration of a domain.
    member cluster_config : AWS::OpenSearch::ClusterConfig, "ClusterConfig"

    # Container for the parameters required to enable EBS-based storage for
    # an OpenSearch Service domain.
    member ebs_options : AWS::OpenSearch::EBSOptions, "EBSOptions"

    # Identity and Access Management (IAM) policy document specifying the
    # access policies for the new domain.
    member access_policies : ::String, "AccessPolicies"

    # Specify either dual stack or IPv4 as your IP address type. Dual stack
    # allows you to share domain resources across IPv4 and IPv6 address
    # types, and is the recommended option. If you set your IP address type
    # to dual stack, you can't change your address type later.
    member ip_address_type : (AWS::OpenSearch::IPAddressType | ::String), "IPAddressType", converter: AWS::OpenSearch::Converters::IPAddressType

    # DEPRECATED. Container for the parameters required to configure
    # automated snapshots of domain indexes.
    member snapshot_options : AWS::OpenSearch::SnapshotOptions, "SnapshotOptions"

    # Container for the values required to configure VPC access domains. If
    # you don't specify these values, OpenSearch Service creates the domain
    # with a public endpoint. For more information, see [Launching your
    # Amazon OpenSearch Service domains using a
    # VPC](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html).
    member vpc_options : AWS::OpenSearch::VPCOptions, "VPCOptions"

    # Key-value pairs to configure Amazon Cognito authentication. For more
    # information, see [Configuring Amazon Cognito authentication for
    # OpenSearch
    # Dashboards](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cognito-auth.html).
    member cognito_options : AWS::OpenSearch::CognitoOptions, "CognitoOptions"

    # Key-value pairs to enable encryption at rest.
    member encryption_at_rest_options : AWS::OpenSearch::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Enables node-to-node encryption.
    member node_to_node_encryption_options : AWS::OpenSearch::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Key-value pairs to specify advanced configuration options. The
    # following key-value pairs are supported:
    #
    # - `"rest.action.multi.allow_explicit_index": "true" | "false"` - Note
    #   the use of a string rather than a boolean. Specifies whether
    #   explicit references to indexes are allowed inside the body of HTTP
    #   requests. If you want to configure access policies for domain
    #   sub-resources, such as specific indexes and domain APIs, you must
    #   disable this property. Default is true.
    # - `"indices.fielddata.cache.size": "80"` - Note the use of a string
    #   rather than a boolean. Specifies the percentage of heap space
    #   allocated to field data. Default is unbounded.
    # - `"indices.query.bool.max_clause_count": "1024"` - Note the use of a
    #   string rather than a boolean. Specifies the maximum number of
    #   clauses allowed in a Lucene boolean query. Default is 1,024. Queries
    #   with more than the permitted number of clauses result in a
    #   `TooManyClauses` error.
    # - `"override_main_response_version": "true" | "false"` - Note the use
    #   of a string rather than a boolean. Specifies whether the domain
    #   reports its version as 7.10 to allow Elasticsearch OSS clients and
    #   plugins to continue working with it. Default is false when creating
    #   a domain and true when upgrading a domain.
    #
    # For more information, see [Advanced cluster
    # parameters](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options).
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Key-value pairs to configure log publishing.
    member log_publishing_options : ::Hash((AWS::OpenSearch::LogType | ::String), AWS::OpenSearch::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::OpenSearch::LogType, AWS::JSON::IdentityConverter(AWS::OpenSearch::LogPublishingOption))

    # Options for publishing the domain's data to a data catalog, such as a
    # service-managed Amazon S3 Tables catalog.
    member catalog_options : AWS::OpenSearch::CatalogOptions, "CatalogOptions"

    # Additional options for the domain endpoint, such as whether to require
    # HTTPS for all traffic.
    member domain_endpoint_options : AWS::OpenSearch::DomainEndpointOptions, "DomainEndpointOptions"

    # Options for fine-grained access control.
    member advanced_security_options : AWS::OpenSearch::AdvancedSecurityOptionsInput, "AdvancedSecurityOptions"

    # Configuration options for enabling and managing IAM Identity Center
    # integration within a domain.
    member identity_center_options : AWS::OpenSearch::IdentityCenterOptionsInput, "IdentityCenterOptions"

    # List of tags to add to the domain upon creation.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    # Options for Auto-Tune.
    member auto_tune_options : AWS::OpenSearch::AutoTuneOptionsInput, "AutoTuneOptions"

    # Specifies a daily 10-hour time block during which OpenSearch Service
    # can perform configuration changes on the domain, including service
    # software updates and Auto-Tune enhancements that require a blue/green
    # deployment. If no options are specified, the default start time of
    # 10:00 P.M. local time (for the Region that the domain is created in)
    # is used.
    member off_peak_window_options : AWS::OpenSearch::OffPeakWindowOptions, "OffPeakWindowOptions"

    # Software update options for the domain.
    member software_update_options : AWS::OpenSearch::SoftwareUpdateOptions, "SoftwareUpdateOptions"

    # Options for all machine learning features for the specified domain.
    member aiml_options : AWS::OpenSearch::AIMLOptionsInput, "AIMLOptions"

    # Specifies the deployment strategy options for the domain.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOptions, "DeploymentStrategyOptions"

    # Specifies the automated snapshot pause options for the domain.
    #
    # **Important:**
    #
    # Suspending snapshots reduces data protection. You cannot restore your
    # domain to points in time when snapshots are suspended. Use this
    # feature only for short-term operational needs such as migrations or
    # maintenance windows.
    #
    # Maximum suspension duration: 3 days.
    member automated_snapshot_pause_options : AWS::OpenSearch::AutomatedSnapshotPauseRequestOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain. For valid values, see
    # `DomainUseCase`.
    member use_case : (AWS::OpenSearch::DomainUseCase | ::String), "UseCase", converter: AWS::OpenSearch::Converters::DomainUseCase

    # The engine mode for the domain. For valid values and requirements, see
    # `EngineMode`.
    member engine_mode : (AWS::OpenSearch::EngineMode | ::String), "EngineMode", converter: AWS::OpenSearch::Converters::EngineMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", engine_version="
      @engine_version.inspect(io)
      io << ", cluster_config="
      @cluster_config.inspect(io)
      io << ", ebs_options="
      @ebs_options.inspect(io)
      io << ", access_policies="
      @access_policies.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", snapshot_options="
      @snapshot_options.inspect(io)
      io << ", vpc_options="
      @vpc_options.inspect(io)
      io << ", cognito_options="
      @cognito_options.inspect(io)
      io << ", encryption_at_rest_options="
      @encryption_at_rest_options.inspect(io)
      io << ", node_to_node_encryption_options="
      @node_to_node_encryption_options.inspect(io)
      io << ", advanced_options="
      @advanced_options.inspect(io)
      io << ", log_publishing_options="
      @log_publishing_options.inspect(io)
      io << ", catalog_options="
      @catalog_options.inspect(io)
      io << ", domain_endpoint_options="
      @domain_endpoint_options.inspect(io)
      io << ", advanced_security_options="
      io << "[REDACTED]"
      io << ", identity_center_options="
      @identity_center_options.inspect(io)
      io << ", tag_list="
      @tag_list.inspect(io)
      io << ", auto_tune_options="
      @auto_tune_options.inspect(io)
      io << ", off_peak_window_options="
      @off_peak_window_options.inspect(io)
      io << ", software_update_options="
      @software_update_options.inspect(io)
      io << ", aiml_options="
      @aiml_options.inspect(io)
      io << ", deployment_strategy_options="
      @deployment_strategy_options.inspect(io)
      io << ", automated_snapshot_pause_options="
      @automated_snapshot_pause_options.inspect(io)
      io << ", use_case="
      @use_case.inspect(io)
      io << ", engine_mode="
      @engine_mode.inspect(io)
      io << ">"
    end
  end

  # The result of a `CreateDomain` operation. Contains the status of the
  # newly created domain.
  class CreateDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the newly created domain.
    member domain_status : AWS::OpenSearch::DomainStatus, "DomainStatus"

    define_shape_methods
  end

  class CreateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the index to create. Must be between 1 and 255 characters
    # and follow OpenSearch naming conventions.
    member index_name : ::String, "IndexName", required: true

    # **Required.**
    # The JSON schema defining index mappings, settings, and semantic
    # enrichment configuration. The schema specifies which text fields
    # should be automatically enriched for semantic search capabilities and
    # includes OpenSearch index configuration parameters.
    member index_schema : ::AWS::Document, "IndexSchema", required: true

    define_shape_methods
  end

  class CreateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the index creation operation.
    member status : (AWS::OpenSearch::IndexStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IndexStatus, required: true

    define_shape_methods
  end

  class CreateIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to ingest data into.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the ingestion job. The name must be unique within the
    # domain.
    member ingestion_job_name : ::String, "IngestionJobName", required: true

    # **Required.**
    # The name of the index to ingest documents into.
    member index_name : ::String, "IndexName", required: true

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "FailureIndexName"

    # **Required.**
    # The Amazon S3 source to ingest data from.
    member source : AWS::OpenSearch::IngestionJobSource, "Source", required: true

    # A list of tags to add to the ingestion job upon creation. You can
    # specify up to 50 tags.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    define_shape_methods
  end

  class CreateIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created ingestion job.
    member ingestion_job_detail : AWS::OpenSearch::IngestionJobDetail, "IngestionJobDetail"

    define_shape_methods
  end

  class CreateIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to ingest data into.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the ingestion stream. The name must be unique within the
    # domain.
    member ingestion_stream_name : ::String, "IngestionStreamName", required: true

    # **Required.**
    # The name of the index to ingest documents into.
    member index_name : ::String, "IndexName", required: true

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "FailureIndexName"

    # **Required.**
    # The Amazon S3 source to ingest data from, including the Amazon SQS
    # queue that receives Amazon S3 event notifications.
    member source : AWS::OpenSearch::IngestionStreamSource, "Source", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that OpenSearch Service
    # assumes to read data from the source. You must use a role that is in
    # the same account as the domain.
    member role_arn : ::String, "RoleArn", required: true

    # A list of tags to add to the ingestion stream upon creation. You can
    # specify up to 50 tags.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    define_shape_methods
  end

  class CreateIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the created ingestion stream.
    member ingestion_stream_detail : AWS::OpenSearch::IngestionStreamDetail, "IngestionStreamDetail"

    define_shape_methods
  end

  # Container for the parameters to the `CreateOutboundConnection`
  # operation.
  class CreateOutboundConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name and Region of the source (local) domain.
    member local_domain_info : AWS::OpenSearch::DomainInformationContainer, "LocalDomainInfo", required: true

    # **Required.**
    # Name and Region of the destination (remote) domain.
    member remote_domain_info : AWS::OpenSearch::DomainInformationContainer, "RemoteDomainInfo", required: true

    # **Required.**
    # Name of the connection.
    member connection_alias : ::String, "ConnectionAlias", required: true

    # The connection mode.
    member connection_mode : (AWS::OpenSearch::ConnectionMode | ::String), "ConnectionMode", converter: AWS::OpenSearch::Converters::ConnectionMode

    # The `ConnectionProperties` for the outbound connection.
    member connection_properties : AWS::OpenSearch::ConnectionProperties, "ConnectionProperties"

    define_shape_methods
  end

  # The result of a `CreateOutboundConnection` request. Contains details
  # about the newly created cross-cluster connection.
  class CreateOutboundConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the source (local) domain.
    member local_domain_info : AWS::OpenSearch::DomainInformationContainer, "LocalDomainInfo"

    # Information about the destination (remote) domain.
    member remote_domain_info : AWS::OpenSearch::DomainInformationContainer, "RemoteDomainInfo"

    # Name of the connection.
    member connection_alias : ::String, "ConnectionAlias"

    # The status of the connection.
    member connection_status : AWS::OpenSearch::OutboundConnectionStatus, "ConnectionStatus"

    # The unique identifier for the created outbound connection, which is
    # used for subsequent operations on the connection.
    member connection_id : ::String, "ConnectionId"

    # The connection mode.
    member connection_mode : (AWS::OpenSearch::ConnectionMode | ::String), "ConnectionMode", converter: AWS::OpenSearch::Converters::ConnectionMode

    # The `ConnectionProperties` for the newly created connection.
    member connection_properties : AWS::OpenSearch::ConnectionProperties, "ConnectionProperties"

    define_shape_methods
  end

  # Container for request parameters to the `CreatePackage` operation.
  class CreatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique name for the package.
    member package_name : ::String, "PackageName", required: true

    # **Required.**
    # The type of package.
    member package_type : (AWS::OpenSearch::PackageType | ::String), "PackageType", converter: AWS::OpenSearch::Converters::PackageType, required: true

    # Description of the package.
    member package_description : ::String, "PackageDescription"

    # **Required.**
    # The Amazon S3 location from which to import the package.
    member package_source : AWS::OpenSearch::PackageSource, "PackageSource", required: true

    # The configuration parameters for the package being created.
    member package_configuration : AWS::OpenSearch::PackageConfiguration, "PackageConfiguration"

    # The version of the Amazon OpenSearch Service engine for which is
    # compatible with the package. This can only be specified for package
    # type `ZIP-PLUGIN`
    member engine_version : ::String, "EngineVersion"

    # The vending options for the package being created. They determine if
    # the package can be vended to other users.
    member package_vending_options : AWS::OpenSearch::PackageVendingOptions, "PackageVendingOptions"

    # The encryption parameters for the package being created.
    member package_encryption_options : AWS::OpenSearch::PackageEncryptionOptions, "PackageEncryptionOptions"

    define_shape_methods
  end

  # Container for the response returned by the `CreatePackage` operation.
  class CreatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Basic information about an OpenSearch Service package.
    member package_details : AWS::OpenSearch::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  class CreateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain to create the endpoint
    # for.
    member domain_arn : ::String, "DomainArn", required: true

    # **Required.**
    # Options to specify the subnets and security groups for the endpoint.
    member vpc_options : AWS::OpenSearch::VPCOptions, "VpcOptions", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class CreateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the newly created VPC endpoint.
    member vpc_endpoint : AWS::OpenSearch::VpcEndpoint, "VpcEndpoint", required: true

    define_shape_methods
  end

  # Cross-cluster search specific connection properties.
  class CrossClusterSearchConnectionProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the `SkipUnavailable` setting for the outbound
    # connection. This feature allows you to specify some clusters as
    # optional and ensure that your cross-cluster queries return partial
    # results despite failures on one or more remote clusters.
    member skip_unavailable : (AWS::OpenSearch::SkipUnavailableStatus | ::String), "SkipUnavailable", converter: AWS::OpenSearch::Converters::SkipUnavailableStatus

    define_shape_methods
  end

  # The cutover target and status for a cloned blue/green upgrade.
  class CutoverOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster that the domain is cutting over to.
    member target : (AWS::OpenSearch::CutoverTarget | ::String), "Target", converter: AWS::OpenSearch::Converters::CutoverTarget, required: true

    # **Required.**
    # The status of the cutover.
    member status : (AWS::OpenSearch::CutoverStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::CutoverStatus, required: true

    define_shape_methods
  end

  # The cutover to perform for a cloned blue/green upgrade.
  class CutoverRequestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The cluster to cut over to. `ClonedCluster` makes the cloned cluster
    # serve the domain. `PrimaryCluster` keeps the primary cluster and ends
    # the upgrade.
    member target : (AWS::OpenSearch::CutoverTarget | ::String), "Target", converter: AWS::OpenSearch::Converters::CutoverTarget, required: true

    define_shape_methods
  end

  # The status of a cutover.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::CutoverStatus, CutoverStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # The cluster to cut over to in a cloned blue/green upgrade.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::CutoverTarget, CutoverTarget,
    {ClonedCluster, "ClonedCluster", ""},
    {PrimaryCluster, "PrimaryCluster", ""},
  )

  # Data sources that are associated with an OpenSearch application.
  class DataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member data_source_arn : ::String, "dataSourceArn"

    # Detailed description of a data source.
    member data_source_description : ::String, "dataSourceDescription"

    # The ARN of the IAM role to be used for cross account/region data
    # source association.
    member iam_role_for_data_source_arn : ::String, "iamRoleForDataSourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DataSourceAttachmentStatus, DataSourceAttachmentStatus,
    {Pending, "PENDING", ""},
    {Attached, "ATTACHED", ""},
    {Failed, "FAILED", ""},
  )

  # Summary information about a data source attachment, including its
  # identifier, data source ARN, and current status.
  class DataSourceAttachmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the data source attachment.
    member attachment_id : ::String, "attachmentId"

    member data_source_arn : ::String, "dataSourceArn"

    # The current status of the data source attachment. Valid values are
    # `PENDING`, `ATTACHED`, and `FAILED`.
    member status : (AWS::OpenSearch::DataSourceAttachmentStatus | ::String), "status", converter: AWS::OpenSearch::Converters::DataSourceAttachmentStatus

    define_shape_methods
  end

  # Details about a direct-query data source.
  class DataSourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of data source.
    member data_source_type : AWS::OpenSearch::DataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DataSourceType

    # The name of the data source.
    member name : ::String, "Name"

    # A description of the data source.
    member description : ::String, "Description"

    # The status of the data source.
    member status : (AWS::OpenSearch::DataSourceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::DataSourceStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DataSourceStatus, DataSourceStatus,
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
  )

  # The type of data source.
  module DataSourceType
    module Readers
      define_variant_readers(
        {as_s3_glue_data_catalog, Variants::S3GlueDataCatalog, AWS::OpenSearch::S3GlueDataCatalog},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon S3 data source.
      class S3GlueDataCatalog
        getter value : AWS::OpenSearch::S3GlueDataCatalog

        def initialize(@value : AWS::OpenSearch::S3GlueDataCatalog)
        end

        include Readers
        override_variant_reader(as_s3_glue_data_catalog, AWS::OpenSearch::S3GlueDataCatalog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::S3GlueDataCatalog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3GlueDataCatalog | Unknown

    define_variant_factories(
      {s3_glue_data_catalog, S3GlueDataCatalog, AWS::OpenSearch::S3GlueDataCatalog},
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
                 when "S3GlueDataCatalog" then Variants::S3GlueDataCatalog.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DataSourceType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DataSourceType",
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
              in Variants::S3GlueDataCatalog then "S3GlueDataCatalog"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::DataSourceType::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::DataSourceType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::DataSourceType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::DataSourceType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::DataSourceType.to_json(__v, json) } }
        end
      end
    end
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch application to delete.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class DeleteApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Container for the parameters to the `DeleteDataSource` operation.
  class DeleteDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the data source to delete.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  # The result of a `GetDataSource` operation.
  class DeleteDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message associated with deletion of the data source.
    member message : ::String, "Message"

    define_shape_methods
  end

  class DeleteDirectQueryDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, user-defined label to identify the data source within your
    # OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSourceName"}

    define_shape_methods
  end

  # Container for the parameters to the `DeleteDomain` operation.
  class DeleteDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain you want to permanently delete.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The results of a `DeleteDomain` request. Contains the status of the
  # pending deletion, or a "domain not found" error if the domain and all of
  # its resources have been deleted.
  class DeleteDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the domain being deleted.
    member domain_status : AWS::OpenSearch::DomainStatus, "DomainStatus"

    define_shape_methods
  end

  # Container for the parameters to the `DeleteInboundConnection` operation.
  class DeleteInboundConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the inbound connection to permanently delete.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  # The results of a `DeleteInboundConnection` operation. Contains details
  # about the deleted inbound connection.
  class DeleteInboundConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted inbound connection.
    member connection : AWS::OpenSearch::InboundConnection, "Connection"

    define_shape_methods
  end

  class DeleteIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the index to delete.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    define_shape_methods
  end

  class DeleteIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the index deletion operation.
    member status : (AWS::OpenSearch::IndexStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IndexStatus, required: true

    define_shape_methods
  end

  class DeleteIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that the ingestion stream belongs to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the ingestion stream to delete.
    member ingestion_stream_id : ::String, "IngestionStreamId", ignore_serialize: true, required: true, http: {location: :label, wire: "IngestionStreamId"}

    define_shape_methods
  end

  class DeleteIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the deleted ingestion stream.
    member ingestion_stream_id : ::String, "IngestionStreamId"

    # The name of the domain that the ingestion stream belonged to.
    member domain_name : ::String, "DomainName"

    # The name of the deleted ingestion stream.
    member ingestion_stream_name : ::String, "IngestionStreamName"

    # The current status of the ingestion stream.
    member status : (AWS::OpenSearch::IngestionStreamStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionStreamStatus

    define_shape_methods
  end

  # Container for the parameters to the `DeleteOutboundConnection`
  # operation.
  class DeleteOutboundConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the outbound connection you want to permanently delete.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  # Details about the deleted outbound connection.
  class DeleteOutboundConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted inbound connection.
    member connection : AWS::OpenSearch::OutboundConnection, "Connection"

    define_shape_methods
  end

  # Deletes a package from OpenSearch Service. The package can't be
  # associated with any OpenSearch Service domain.
  class DeletePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The internal ID of the package you want to delete. Use
    # `DescribePackages` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    define_shape_methods
  end

  # Container for the response parameters to the `DeletePackage` operation.
  class DeletePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the deleted package.
    member package_details : AWS::OpenSearch::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  class DeleteVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcEndpointId"}

    define_shape_methods
  end

  class DeleteVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the deleted endpoint, including its current status
    # (`DELETING` or `DELETE_FAILED`).
    member vpc_endpoint_summary : AWS::OpenSearch::VpcEndpointSummary, "VpcEndpointSummary", required: true

    define_shape_methods
  end

  struct DependencyFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for when a failure in one of the dependencies results in
  # the service being unable to fetch details about the resource.
  class DependencyFailureException < ServiceError
    json_error DependencyFailureExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DeploymentStatus, DeploymentStatus,
    {PendingUpdate, "PENDING_UPDATE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {NotEligible, "NOT_ELIGIBLE", ""},
    {Eligible, "ELIGIBLE", ""},
  )

  # Specifies the deployment strategy for the domain. Valid values are
  # `Default` and `CapacityOptimized`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DeploymentStrategy, DeploymentStrategy,
    {Default, "Default", ""},
    {CapacityOptimized, "CapacityOptimized", ""},
  )

  # Specifies the deployment strategy options for the domain.
  class DeploymentStrategyOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the deployment strategy for the domain. Valid values are
    # `Default` and `CapacityOptimized`.
    member deployment_strategy : (AWS::OpenSearch::DeploymentStrategy | ::String), "DeploymentStrategy", converter: AWS::OpenSearch::Converters::DeploymentStrategy, required: true

    define_shape_methods
  end

  # The status of deployment strategy options for the domain.
  class DeploymentStrategyOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Deployment strategy options for the domain.
    member options : AWS::OpenSearch::DeploymentStrategyOptions, "Options", required: true

    # **Required.**
    # The current status of the deployment strategy options for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The deployment strategy override for an operation. The only valid value
  # is `ClonedBlueGreen`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DeploymentStrategyOverride, DeploymentStrategyOverride,
    {ClonedBlueGreen, "ClonedBlueGreen", ""},
  )

  # Overrides the deployment strategy for a single operation, such as a
  # version upgrade.
  class DeploymentStrategyOverrideOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The deployment strategy to use for this operation. The only valid
    # value is `ClonedBlueGreen`, which creates a cloned cluster on the
    # target version next to the primary cluster so that you can validate it
    # and shift traffic to it before you cut over.
    member deployment_strategy : (AWS::OpenSearch::DeploymentStrategyOverride | ::String), "DeploymentStrategy", converter: AWS::OpenSearch::Converters::DeploymentStrategyOverride, required: true

    # Options that apply when `DeploymentStrategy` is `ClonedBlueGreen`.
    member cloned_blue_green_options : AWS::OpenSearch::ClonedBlueGreenOptions, "ClonedBlueGreenOptions"

    define_shape_methods
  end

  # Container for the parameters to the `DeregisterCapability` operation.
  class DeregisterCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch UI application to deregister
    # the capability from.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The name of the capability to deregister.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityName"}

    define_shape_methods
  end

  # The result of a `DeregisterCapability` request.
  class DeregisterCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the deregistration operation. Returns `deleting` when
    # the capability is being removed.
    member status : (AWS::OpenSearch::CapabilityStatus | ::String), "status", converter: AWS::OpenSearch::Converters::CapabilityStatus

    define_shape_methods
  end

  class DescribeDataSourceAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier or name of the OpenSearch application.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member data_source_arn : ::String, "dataSourceArn", required: true

    define_shape_methods
  end

  class DescribeDataSourceAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the data source attachment.
    member attachment_id : ::String, "attachmentId"

    # The unique identifier of the OpenSearch application.
    member id : ::String, "id"

    member arn : ::String, "arn"

    member data_source_arn : ::String, "dataSourceArn"

    # The status of the data source attachment. Valid values are `PENDING`,
    # `ATTACHED`, and `FAILED`.
    member status : (AWS::OpenSearch::DataSourceAttachmentStatus | ::String), "status", converter: AWS::OpenSearch::Converters::DataSourceAttachmentStatus

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainAutoTunes` operation.
  class DescribeDomainAutoTunesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the domain that you want Auto-Tune details about.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `DescribeDomainAutoTunes` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribeDomainAutoTunes` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The result of a `DescribeDomainAutoTunes` request.
  class DescribeDomainAutoTunesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of setting adjustments that Auto-Tune has made to the domain.
    member auto_tunes : ::Array(AWS::OpenSearch::AutoTune), "AutoTunes"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainChangeProgress`
  # operation.
  class DescribeDomainChangeProgressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to get progress information for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The specific change ID for which you want to get progress information.
    # If omitted, the request returns information about the most recent
    # configuration change.
    member change_id : ::String, "ChangeId", ignore_serialize: true, http: {location: :query, wire: "changeid"}

    define_shape_methods
  end

  # The result of a `DescribeDomainChangeProgress` request. Contains
  # progress information for the requested domain change.
  class DescribeDomainChangeProgressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Container for information about the stages of a configuration change
    # happening on a domain.
    member change_progress_status : AWS::OpenSearch::ChangeProgressStatusDetails, "ChangeProgressStatus"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainConfig` operation.
  class DescribeDomainConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the OpenSearch Service domain configuration that you want to
    # describe.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Contains the configuration information of the requested domain.
  class DescribeDomainConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Container for the configuration of the OpenSearch Service domain.
    member domain_config : AWS::OpenSearch::DomainConfig, "DomainConfig", required: true

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainHealth` operation.
  class DescribeDomainHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `DescribeDomainHealth` request. Contains health
  # information for the requested domain.
  class DescribeDomainHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the domain.
    #
    # - `Processing` - The domain has updates in progress.
    # - `Active` - Requested changes have been processed and deployed to the
    #   domain.
    member domain_state : (AWS::OpenSearch::DomainState | ::String), "DomainState", converter: AWS::OpenSearch::Converters::DomainState

    # The number of Availability Zones configured for the domain. If the
    # service is unable to fetch this information, it will return
    # `NotAvailable`.
    member availability_zone_count : ::String, "AvailabilityZoneCount"

    # The number of active Availability Zones configured for the domain. If
    # the service is unable to fetch this information, it will return
    # `NotAvailable`.
    member active_availability_zone_count : ::String, "ActiveAvailabilityZoneCount"

    # The number of standby Availability Zones configured for the domain. If
    # the service is unable to fetch this information, it will return
    # `NotAvailable`.
    member stand_by_availability_zone_count : ::String, "StandByAvailabilityZoneCount"

    # The number of data nodes configured for the domain. If the service is
    # unable to fetch this information, it will return `NotAvailable`.
    member data_node_count : ::String, "DataNodeCount"

    # A boolean that indicates if dedicated master nodes are activated for
    # the domain.
    member dedicated_master : ::Bool, "DedicatedMaster"

    # The number of nodes that can be elected as a master node. If dedicated
    # master nodes is turned on, this value is the number of dedicated
    # master nodes configured for the domain. If the service is unable to
    # fetch this information, it will return `NotAvailable`.
    member master_eligible_node_count : ::String, "MasterEligibleNodeCount"

    # The number of warm nodes configured for the domain.
    member warm_node_count : ::String, "WarmNodeCount"

    # Indicates whether the domain has an elected master node.
    #
    # - **Available** - The domain has an elected master node.
    # - **UnAvailable** - The master node hasn't yet been elected, and a
    #   quorum to elect a new master node hasn't been reached.
    member master_node : (AWS::OpenSearch::MasterNodeStatus | ::String), "MasterNode", converter: AWS::OpenSearch::Converters::MasterNodeStatus

    # The current health status of your cluster.
    #
    # - `Red` - At least one primary shard is not allocated to any node.
    # - `Yellow` - All primary shards are allocated to nodes, but some
    #   replicas aren’t.
    # - `Green` - All primary shards and their replicas are allocated to
    #   nodes.
    # - `NotAvailable` - Unable to retrieve cluster health.
    member cluster_health : (AWS::OpenSearch::DomainHealth | ::String), "ClusterHealth", converter: AWS::OpenSearch::Converters::DomainHealth

    # The total number of primary and replica shards for the domain.
    member total_shards : ::String, "TotalShards"

    # The total number of primary and replica shards not allocated to any of
    # the nodes for the cluster.
    member total_un_assigned_shards : ::String, "TotalUnAssignedShards"

    # A list of `EnvironmentInfo` for the domain.
    member environment_information : ::Array(AWS::OpenSearch::EnvironmentInfo), "EnvironmentInformation"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainNodes` operation.
  class DescribeDomainNodesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `DescribeDomainNodes` request. Contains information
  # about the nodes on the requested domain.
  class DescribeDomainNodesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains nodes information list `DomainNodesStatusList` with details
    # about the all nodes on the requested domain.
    member domain_nodes_status_list : ::Array(AWS::OpenSearch::DomainNodesStatus), "DomainNodesStatusList"

    define_shape_methods
  end

  class DescribeDomainReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DescribeDomainReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain described.
    member domain_arn : ::String, "DomainArn"

    # The domain's role in the arrangement, either `PRIMARY` or `SECONDARY`.
    # Absent when the domain is not replicating.
    member role : (AWS::OpenSearch::ReplicationRole | ::String), "Role", converter: AWS::OpenSearch::Converters::ReplicationRole

    # The domains that this domain replicates with. Each entry carries the
    # state of that one relationship. Empty when the domain is not
    # replicating.
    member peers : ::Array(AWS::OpenSearch::ReplicationPeer), "Peers"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomain` operation.
  class DescribeDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that you want information about.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Contains the status of the domain specified in the request.
  class DescribeDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List that contains the status of each specified OpenSearch Service
    # domain.
    member domain_status : AWS::OpenSearch::DomainStatus, "DomainStatus", required: true

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomains` operation.
  class DescribeDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Array of OpenSearch Service domain names that you want information
    # about. You must specify at least one domain name.
    member domain_names : ::Array(::String), "DomainNames", required: true

    define_shape_methods
  end

  # Contains the status of the specified domains or all domains owned by the
  # account.
  class DescribeDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the requested domains.
    member domain_status_list : ::Array(AWS::OpenSearch::DomainStatus), "DomainStatusList", required: true

    define_shape_methods
  end

  class DescribeDryRunProgressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The unique identifier of the dry run.
    member dry_run_id : ::String, "DryRunId", ignore_serialize: true, http: {location: :query, wire: "dryRunId"}

    # Whether to include the configuration of the dry run in the response.
    # The configuration specifies the updates that you're planning to make
    # on the domain.
    member load_dry_run_config : ::Bool, "LoadDryRunConfig", ignore_serialize: true, http: {location: :query, wire: "loadDryRunConfig"}

    define_shape_methods
  end

  class DescribeDryRunProgressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the dry run, including any validation errors.
    member dry_run_progress_status : AWS::OpenSearch::DryRunProgressStatus, "DryRunProgressStatus"

    # Details about the changes you're planning to make on the domain.
    member dry_run_config : AWS::OpenSearch::DomainStatus, "DryRunConfig"

    # The results of the dry run.
    member dry_run_results : AWS::OpenSearch::DryRunResults, "DryRunResults"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeInboundConnections`
  # operation.
  class DescribeInboundConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filters used to match properties for inbound cross-cluster
    # connections.
    member filters : ::Array(AWS::OpenSearch::Filter), "Filters"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults"

    # If your initial `DescribeInboundConnections` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribeInboundConnections` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains a list of connections matching the filter criteria.
  class DescribeInboundConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of inbound connections.
    member connections : ::Array(AWS::OpenSearch::InboundConnection), "Connections"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeInsightDetails` operation.
  class DescribeInsightDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity for which to retrieve insight details. Specifies the type
    # and value of the entity, such as a domain name or Amazon Web Services
    # account ID.
    member entity : AWS::OpenSearch::InsightEntity, "Entity", required: true

    # **Required.**
    # The unique identifier of the insight to describe.
    member insight_id : ::String, "InsightId", required: true

    # Specifies whether to show response with HTML content in response or
    # not.
    member show_html_content : ::Bool, "ShowHtmlContent"

    define_shape_methods
  end

  # The result of a `DescribeInsightDetails` request. Contains the detailed
  # fields associated with the specified insight.
  class DescribeInsightDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of fields that contain detailed information about the
    # insight.
    member fields : ::Array(AWS::OpenSearch::InsightField), "Fields", required: true

    define_shape_methods
  end

  # Container for the parameters to the `DescribeInstanceTypeLimits`
  # operation.
  class DescribeInstanceTypeLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the domain. Only specify if you need the limits for an
    # existing domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    # **Required.**
    # The OpenSearch Service instance type for which you need limit
    # information.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType, ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceType"}

    # **Required.**
    # Version of OpenSearch or Elasticsearch, in the format
    # Elasticsearch_X.Y or OpenSearch_X.Y. Defaults to the latest version of
    # OpenSearch.
    member engine_version : ::String, "EngineVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "EngineVersion"}

    define_shape_methods
  end

  # Container for the parameters received from the
  # `DescribeInstanceTypeLimits` operation.
  class DescribeInstanceTypeLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Map that contains all applicable instance type limits.`data` refers to
    # data nodes.`master` refers to dedicated master nodes.
    member limits_by_role : ::Hash(::String, AWS::OpenSearch::Limits), "LimitsByRole"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeOutboundConnections`
  # operation.
  class DescribeOutboundConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # List of filter names and values that you can use for requests.
    member filters : ::Array(AWS::OpenSearch::Filter), "Filters"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults"

    # If your initial `DescribeOutboundConnections` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribeOutboundConnections` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains a list of connections matching the filter criteria.
  class DescribeOutboundConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of outbound connections that match the filter criteria.
    member connections : ::Array(AWS::OpenSearch::OutboundConnection), "Connections"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # A filter to apply to the `DescribePackage` response.
  class DescribePackagesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Any field from `PackageDetails`.
    member name : (AWS::OpenSearch::DescribePackagesFilterName | ::String), "Name", converter: AWS::OpenSearch::Converters::DescribePackagesFilterName

    # A non-empty list of values for the specified filter field.
    member value : ::Array(::String), "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DescribePackagesFilterName, DescribePackagesFilterName,
    {Packageid, "PackageID", ""},
    {PackageName, "PackageName", ""},
    {PackageStatus, "PackageStatus", ""},
    {PackageType, "PackageType", ""},
    {EngineVersion, "EngineVersion", ""},
    {PackageOwner, "PackageOwner", ""},
  )

  # Container for the request parameters to the `DescribePackage` operation.
  class DescribePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Only returns packages that match the `DescribePackagesFilterList`
    # values.
    member filters : ::Array(AWS::OpenSearch::DescribePackagesFilter), "Filters"

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults"

    # If your initial `DescribePackageFilters` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribePackageFilters` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the response returned by the `DescribePackages` operation.
  class DescribePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Basic information about a package.
    member package_details_list : ::Array(AWS::OpenSearch::PackageDetails), "PackageDetailsList"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the request parameters to a
  # `DescribeReservedInstanceOfferings` operation.
  class DescribeReservedInstanceOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Reserved Instance identifier filter value. Use this parameter to
    # show only the available instance types that match the specified
    # reservation identifier.
    member reserved_instance_offering_id : ::String, "ReservedInstanceOfferingId", ignore_serialize: true, http: {location: :query, wire: "offeringId"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `DescribeReservedInstanceOfferings` operation returns
    # a `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribeReservedInstanceOfferings` operations, which returns results
    # in the next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for results of a `DescribeReservedInstanceOfferings` request.
  class DescribeReservedInstanceOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # List of Reserved Instance offerings.
    member reserved_instance_offerings : ::Array(AWS::OpenSearch::ReservedInstanceOffering), "ReservedInstanceOfferings"

    define_shape_methods
  end

  # Container for the request parameters to the `DescribeReservedInstances`
  # operation.
  class DescribeReservedInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The reserved instance identifier filter value. Use this parameter to
    # show only the reservation that matches the specified reserved
    # OpenSearch instance ID.
    member reserved_instance_id : ::String, "ReservedInstanceId", ignore_serialize: true, http: {location: :query, wire: "reservationId"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `DescribeReservedInstances` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `DescribeReservedInstances` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for results from `DescribeReservedInstances`
  class DescribeReservedInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    # List of Reserved Instances in the current Region.
    member reserved_instances : ::Array(AWS::OpenSearch::ReservedInstance), "ReservedInstances"

    define_shape_methods
  end

  class DescribeVpcEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifiers of the endpoints to get information about.
    member vpc_endpoint_ids : ::Array(::String), "VpcEndpointIds", required: true

    define_shape_methods
  end

  class DescribeVpcEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each requested VPC endpoint.
    member vpc_endpoints : ::Array(AWS::OpenSearch::VpcEndpoint), "VpcEndpoints", required: true

    # **Required.**
    # Any errors associated with the request.
    member vpc_endpoint_errors : ::Array(AWS::OpenSearch::VpcEndpointError), "VpcEndpointErrors", required: true

    define_shape_methods
  end

  class DetachDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier or name of the OpenSearch application to detach
    # the data source from.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # **Required.**
    member data_source_arn : ::String, "dataSourceArn", required: true

    define_shape_methods
  end

  class DetachDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the OpenSearch application.
    member id : ::String, "id"

    member arn : ::String, "arn"

    member data_source_arn : ::String, "dataSourceArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DiffFieldPolicy, DiffFieldPolicy,
    {Redacted, "redacted", ""},
  )

  # The items that differ within one metadata category.
  class DiffItems
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of items that exist only on the source domain.
    member source_only : ::Array(::String), "SourceOnly"

    # The names of items that exist only on the target domain.
    member target_only : ::Array(::String), "TargetOnly"

    # The items that exist on both domains but differ, with the diverging
    # fields.
    member diverged : ::Array(AWS::OpenSearch::DivergentItem), "Diverged"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DiffStatus, DiffStatus,
    {Compared, "compared", ""},
    {Error, "error", ""},
  )

  # The configuration details for a data source that can be directly
  # queried.
  class DirectQueryDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, user-defined label to identify the data source within your
    # OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName"

    # The supported Amazon Web Services service that is used as the source
    # for direct queries in OpenSearch Service.
    member data_source_type : AWS::OpenSearch::DirectQueryDataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DirectQueryDataSourceType

    # A description that provides additional context and details about the
    # data source.
    member description : ::String, "Description"

    # A list of Amazon Resource Names (ARNs) for the OpenSearch collections
    # that are associated with the direct query data source.
    member open_search_arns : ::Array(::String), "OpenSearchArns"

    # The unique, system-generated identifier that represents the data
    # source.
    member data_source_arn : ::String, "DataSourceArn"

    # A list of tags attached to a direct query data source.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    define_shape_methods
  end

  # The type of data source that is used for direct queries. This is a
  # supported Amazon Web Services service, such as CloudWatch Logs or Security
  # Lake.
  module DirectQueryDataSourceType
    module Readers
      define_variant_readers(
        {as_cloud_watch_log, Variants::CloudWatchLog, AWS::OpenSearch::CloudWatchDirectQueryDataSource},
        {as_security_lake, Variants::SecurityLake, AWS::OpenSearch::SecurityLakeDirectQueryDataSource},
        {as_prometheus, Variants::Prometheus, AWS::OpenSearch::PrometheusDirectQueryDataSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies CloudWatch Logs as a type of data source for direct queries.
      class CloudWatchLog
        getter value : AWS::OpenSearch::CloudWatchDirectQueryDataSource

        def initialize(@value : AWS::OpenSearch::CloudWatchDirectQueryDataSource)
        end

        include Readers
        override_variant_reader(as_cloud_watch_log, AWS::OpenSearch::CloudWatchDirectQueryDataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::CloudWatchDirectQueryDataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies Security Lake as a type of data source for direct queries.
      class SecurityLake
        getter value : AWS::OpenSearch::SecurityLakeDirectQueryDataSource

        def initialize(@value : AWS::OpenSearch::SecurityLakeDirectQueryDataSource)
        end

        include Readers
        override_variant_reader(as_security_lake, AWS::OpenSearch::SecurityLakeDirectQueryDataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::SecurityLakeDirectQueryDataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies Prometheus as a type of data source for direct queries.
      class Prometheus
        getter value : AWS::OpenSearch::PrometheusDirectQueryDataSource

        def initialize(@value : AWS::OpenSearch::PrometheusDirectQueryDataSource)
        end

        include Readers
        override_variant_reader(as_prometheus, AWS::OpenSearch::PrometheusDirectQueryDataSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::PrometheusDirectQueryDataSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CloudWatchLog | Variants::SecurityLake | Variants::Prometheus | Unknown

    define_variant_factories(
      {cloud_watch_log, CloudWatchLog, AWS::OpenSearch::CloudWatchDirectQueryDataSource},
      {security_lake, SecurityLake, AWS::OpenSearch::SecurityLakeDirectQueryDataSource},
      {prometheus, Prometheus, AWS::OpenSearch::PrometheusDirectQueryDataSource},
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
                 when "CloudWatchLog" then Variants::CloudWatchLog.new(pull)
                 when "SecurityLake"  then Variants::SecurityLake.new(pull)
                 when "Prometheus"    then Variants::Prometheus.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DirectQueryDataSourceType",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DirectQueryDataSourceType",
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
              in Variants::CloudWatchLog then "CloudWatchLog"
              in Variants::SecurityLake  then "SecurityLake"
              in Variants::Prometheus    then "Prometheus"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::DirectQueryDataSourceType::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::DirectQueryDataSourceType.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::DirectQueryDataSourceType.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::DirectQueryDataSourceType.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::DirectQueryDataSourceType.to_json(__v, json) } }
        end
      end
    end
  end

  struct DisabledOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occured because the client wanted to access an unsupported
  # operation.
  class DisabledOperationException < ServiceError
    json_error DisabledOperationExceptionPayload, message: message, message_key: "message"
  end

  # Container for the request parameters to the `DissociatePackage`
  # operation.
  class DissociatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package to dissociate from the domain. Use
    # `ListPackagesForDomain` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # **Required.**
    # Name of the domain to dissociate the package from.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Container for the response returned by an `DissociatePackage` operation.
  class DissociatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a package that has been dissociated from the domain.
    member domain_package_details : AWS::OpenSearch::DomainPackageDetails, "DomainPackageDetails"

    define_shape_methods
  end

  class DissociatePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of package IDs to be dissociated from a domain.
    member package_list : ::Array(::String), "PackageList", required: true

    # **Required.**
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  class DissociatePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of package details for the packages that were dissociated from
    # the domain.
    member domain_package_details_list : ::Array(AWS::OpenSearch::DomainPackageDetails), "DomainPackageDetailsList"

    define_shape_methods
  end

  # A single field that differs between the source and target copies of an
  # item.
  class DivergentField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The location of the field within the item.
    member path : ::String, "Path"

    # The field's value on the source domain.
    member source_value : ::String, "SourceValue"

    # The field's value on the target domain.
    member target_value : ::String, "TargetValue"

    # How the comparison treats this field.
    member policy : (AWS::OpenSearch::DiffFieldPolicy | ::String), "Policy", converter: AWS::OpenSearch::Converters::DiffFieldPolicy

    define_shape_methods
  end

  # An item that exists on both domains but whose contents differ.
  class DivergentItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the item.
    member name : ::String, "Name"

    # The fields of the item that differ.
    member fields : ::Array(AWS::OpenSearch::DivergentField), "Fields"

    define_shape_methods
  end

  # Container for the configuration of an OpenSearch Service domain.
  class DomainConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpenSearch or Elasticsearch version that the domain is running.
    member engine_version : AWS::OpenSearch::VersionStatus, "EngineVersion"

    # Container for the cluster configuration of a the domain.
    member cluster_config : AWS::OpenSearch::ClusterConfigStatus, "ClusterConfig"

    # Container for EBS options configured for the domain.
    member ebs_options : AWS::OpenSearch::EBSOptionsStatus, "EBSOptions"

    # Specifies the access policies for the domain.
    member access_policies : AWS::OpenSearch::AccessPoliciesStatus, "AccessPolicies"

    # Choose either dual stack or IPv4 as your IP address type. Dual stack
    # allows you to share domain resources across IPv4 and IPv6 address
    # types, and is the recommended option. If you set your IP address type
    # to dual stack, you can't change your address type later.
    member ip_address_type : AWS::OpenSearch::IPAddressTypeStatus, "IPAddressType"

    # DEPRECATED. Container for parameters required to configure automated
    # snapshots of domain indexes.
    member snapshot_options : AWS::OpenSearch::SnapshotOptionsStatus, "SnapshotOptions"

    # The current VPC options for the domain and the status of any updates
    # to their configuration.
    member vpc_options : AWS::OpenSearch::VPCDerivedInfoStatus, "VPCOptions"

    # Container for Amazon Cognito options for the domain.
    member cognito_options : AWS::OpenSearch::CognitoOptionsStatus, "CognitoOptions"

    # Key-value pairs to enable encryption at rest.
    member encryption_at_rest_options : AWS::OpenSearch::EncryptionAtRestOptionsStatus, "EncryptionAtRestOptions"

    # Whether node-to-node encryption is enabled or disabled.
    member node_to_node_encryption_options : AWS::OpenSearch::NodeToNodeEncryptionOptionsStatus, "NodeToNodeEncryptionOptions"

    # Key-value pairs to specify advanced configuration options. For more
    # information, see [Advanced
    # options](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options).
    member advanced_options : AWS::OpenSearch::AdvancedOptionsStatus, "AdvancedOptions"

    # Key-value pairs to configure log publishing.
    member log_publishing_options : AWS::OpenSearch::LogPublishingOptionsStatus, "LogPublishingOptions"

    # The catalog options configured for the domain and their current
    # status.
    member catalog_options : AWS::OpenSearch::CatalogOptionsStatus, "CatalogOptions"

    # Additional options for the domain endpoint, such as whether to require
    # HTTPS for all traffic.
    member domain_endpoint_options : AWS::OpenSearch::DomainEndpointOptionsStatus, "DomainEndpointOptions"

    # Container for fine-grained access control settings for the domain.
    member advanced_security_options : AWS::OpenSearch::AdvancedSecurityOptionsStatus, "AdvancedSecurityOptions"

    # Configuration options for enabling and managing IAM Identity Center
    # integration within a domain.
    member identity_center_options : AWS::OpenSearch::IdentityCenterOptionsStatus, "IdentityCenterOptions"

    # Container for Auto-Tune settings for the domain.
    member auto_tune_options : AWS::OpenSearch::AutoTuneOptionsStatus, "AutoTuneOptions"

    # Container for information about the progress of an existing
    # configuration change.
    member change_progress_details : AWS::OpenSearch::ChangeProgressDetails, "ChangeProgressDetails"

    # Container for off-peak window options for the domain.
    member off_peak_window_options : AWS::OpenSearch::OffPeakWindowOptionsStatus, "OffPeakWindowOptions"

    # Software update options for the domain.
    member software_update_options : AWS::OpenSearch::SoftwareUpdateOptionsStatus, "SoftwareUpdateOptions"

    # Information about the domain properties that are currently being
    # modified.
    member modifying_properties : ::Array(AWS::OpenSearch::ModifyingProperties), "ModifyingProperties"

    # Container for parameters required to enable all machine learning
    # features.
    member aiml_options : AWS::OpenSearch::AIMLOptionsStatus, "AIMLOptions"

    # Specifies `DeploymentStrategyOptions` for the domain.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOptionsStatus, "DeploymentStrategyOptions"

    # Specifies `AutomatedSnapshotPauseOptions` for the domain.
    member automated_snapshot_pause_options : AWS::OpenSearch::AutomatedSnapshotPauseOptionsStatus, "AutomatedSnapshotPauseOptions"

    # The use case configured for the domain.
    member use_case : AWS::OpenSearch::UseCaseStatus, "UseCase"

    # The engine mode configured for the domain.
    member engine_mode : AWS::OpenSearch::EngineModeStatus, "EngineMode"

    define_shape_methods
  end

  # Options to configure a custom endpoint for an OpenSearch Service domain.
  class DomainEndpointOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to require that all traffic to the domain arrive over HTTPS.
    member enforce_https : ::Bool, "EnforceHTTPS"

    # Specify the TLS security policy to apply to the HTTPS endpoint of the
    # domain. The policy can be one of the following values:
    #
    # - **Policy-Min-TLS-1-0-2019-07:** TLS security policy that supports
    #   TLS version 1.0 to TLS version 1.2
    # - **Policy-Min-TLS-1-2-2019-07:** TLS security policy that supports
    #   only TLS version 1.2
    # - **Policy-Min-TLS-1-2-PFS-2023-10:** TLS security policy that
    #   supports TLS version 1.2 to TLS version 1.3 with perfect forward
    #   secrecy cipher suites
    # - **Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08:** TLS security policy
    #   that supports TLS version 1.3 with FIPS
    # - **Policy-Min-TLS-1-2-FIPS-PQ-2026-10:** TLS security policy that
    #   supports TLS version 1.2 to TLS version 1.3 with FIPS and
    #   post-quantum cipher suites
    member tls_security_policy : (AWS::OpenSearch::TLSSecurityPolicy | ::String), "TLSSecurityPolicy", converter: AWS::OpenSearch::Converters::TLSSecurityPolicy

    # Whether to enable a custom endpoint for the domain.
    member custom_endpoint_enabled : ::Bool, "CustomEndpointEnabled"

    # The fully qualified URL for the custom endpoint.
    member custom_endpoint : ::String, "CustomEndpoint"

    # The ARN for your security certificate, managed in Amazon Web Services
    # Certificate Manager (ACM).
    member custom_endpoint_certificate_arn : ::String, "CustomEndpointCertificateArn"

    define_shape_methods
  end

  # The configured endpoint options for a domain and their current status.
  class DomainEndpointOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Options to configure the endpoint for a domain.
    member options : AWS::OpenSearch::DomainEndpointOptions, "Options", required: true

    # **Required.**
    # The status of the endpoint options for a domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DomainHealth, DomainHealth,
    {Red, "Red", ""},
    {Yellow, "Yellow", ""},
    {Green, "Green", ""},
    {NotAvailable, "NotAvailable", ""},
  )

  # Information about an OpenSearch Service domain.
  class DomainInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the domain.
    member domain_name : ::String, "DomainName"

    # The type of search engine that the domain is running.`OpenSearch` for
    # an OpenSearch engine, or `Elasticsearch` for a legacy Elasticsearch
    # OSS engine.
    member engine_type : (AWS::OpenSearch::EngineType | ::String), "EngineType", converter: AWS::OpenSearch::Converters::EngineType

    define_shape_methods
  end

  # Container for information about an OpenSearch Service domain.
  class DomainInformationContainer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Information about an Amazon OpenSearch Service domain.
    member aws_domain_information : AWS::OpenSearch::AWSDomainInformation, "AWSDomainInformation"

    define_shape_methods
  end

  # Container for the domain maintenance details.
  class DomainMaintenanceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the requested action.
    member maintenance_id : ::String, "MaintenanceId"

    # The name of the domain.
    member domain_name : ::String, "DomainName"

    # The name of the action.
    member action : (AWS::OpenSearch::MaintenanceType | ::String), "Action", converter: AWS::OpenSearch::Converters::MaintenanceType

    # The ID of the data node.
    member node_id : ::String, "NodeId"

    # The status of the action.
    member status : (AWS::OpenSearch::MaintenanceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::MaintenanceStatus

    # The status message for the action.
    member status_message : ::String, "StatusMessage"

    # The time at which the action was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the action was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Container for information about nodes on the domain.
  class DomainNodesStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the node.
    member node_id : ::String, "NodeId"

    # Indicates whether the nodes is a data, master, or UltraWarm node.
    member node_type : (AWS::OpenSearch::NodeType | ::String), "NodeType", converter: AWS::OpenSearch::Converters::NodeType

    # The Availability Zone of the node.
    member availability_zone : ::String, "AvailabilityZone"

    # The instance type information of the node.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # Indicates if the node is active or in standby.
    member node_status : (AWS::OpenSearch::NodeStatus | ::String), "NodeStatus", converter: AWS::OpenSearch::Converters::NodeStatus

    # Indicates if the node has EBS or instance storage.
    member storage_type : ::String, "StorageType"

    # If the nodes has EBS storage, indicates if the volume type is gp2 or
    # gp3. Only applicable for data nodes.
    member storage_volume_type : (AWS::OpenSearch::VolumeType | ::String), "StorageVolumeType", converter: AWS::OpenSearch::Converters::VolumeType

    # The storage size of the node, in GiB.
    member storage_size : ::String, "StorageSize"

    define_shape_methods
  end

  # Information about a package that is associated with a domain. For more
  # information, see [Custom packages for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/custom-packages.html).
  class DomainPackageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Internal ID of the package.
    member package_id : ::String, "PackageID"

    # User-specified name of the package.
    member package_name : ::String, "PackageName"

    # The type of package.
    member package_type : (AWS::OpenSearch::PackageType | ::String), "PackageType", converter: AWS::OpenSearch::Converters::PackageType

    # Timestamp of the most recent update to the package association status.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # Name of the domain that the package is associated with.
    member domain_name : ::String, "DomainName"

    # State of the association.
    member domain_package_status : (AWS::OpenSearch::DomainPackageStatus | ::String), "DomainPackageStatus", converter: AWS::OpenSearch::Converters::DomainPackageStatus

    # The current version of the package.
    member package_version : ::String, "PackageVersion"

    # A list of package IDs that must be associated with the domain before
    # or with the package can be associated.
    member prerequisite_package_id_list : ::Array(::String), "PrerequisitePackageIDList"

    # The relative path of the package on the OpenSearch Service cluster
    # nodes. This is `synonym_path` when the package is for synonym files.
    member reference_path : ::String, "ReferencePath"

    # Additional information if the package is in an error state. Null
    # otherwise.
    member error_details : AWS::OpenSearch::ErrorDetails, "ErrorDetails"

    # The configuration for associating a package with an Amazon OpenSearch
    # Service domain.
    member association_configuration : AWS::OpenSearch::PackageAssociationConfiguration, "AssociationConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DomainPackageStatus, DomainPackageStatus,
    {Associating, "ASSOCIATING", ""},
    {AssociationFailed, "ASSOCIATION_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Dissociating, "DISSOCIATING", ""},
    {DissociationFailed, "DISSOCIATION_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DomainProcessingStatusType, DomainProcessingStatusType,
    {Creating, "Creating", ""},
    {Active, "Active", ""},
    {Modifying, "Modifying", ""},
    {Upgrading, "UpgradingEngineVersion", ""},
    {Updating, "UpdatingServiceSoftware", ""},
    {Isolated, "Isolated", ""},
    {Deleting, "Deleting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DomainState, DomainState,
    {Active, "Active", ""},
    {Processing, "Processing", ""},
    {NotAvailable, "NotAvailable", ""},
  )

  # The current status of an OpenSearch Service domain.
  class DomainStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier for the domain.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # Name of the domain. Domain names are unique across all domains owned
    # by the same account within an Amazon Web Services Region.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain. For more information,
    # see [IAM
    # identifiers](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html)
    # in the *Amazon Web Services Identity and Access Management User
    # Guide*.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # Container for the cluster configuration of the domain.
    member cluster_config : AWS::OpenSearch::ClusterConfig, "ClusterConfig", required: true

    # Creation status of an OpenSearch Service domain. True if domain
    # creation is complete. False if domain creation is still in progress.
    member created : ::Bool, "Created"

    # Deletion status of an OpenSearch Service domain. True if domain
    # deletion is complete. False if domain deletion is still in progress.
    # Once deletion is complete, the status of the domain is no longer
    # returned.
    member deleted : ::Bool, "Deleted"

    # Domain-specific endpoint used to submit index, search, and data upload
    # requests to the domain.
    member endpoint : ::String, "Endpoint"

    # If `IPAddressType` to set to `dualstack`, a version 2 domain endpoint
    # is provisioned. This endpoint functions like a normal endpoint, except
    # that it works with both IPv4 and IPv6 IP addresses. Normal endpoints
    # work only with IPv4 IP addresses.
    member endpoint_v2 : ::String, "EndpointV2"

    # The key-value pair that exists if the OpenSearch Service domain uses
    # VPC endpoints. For example:
    #
    # - **IPv4 IP addresses** -
    #   `'vpc','vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.us-east-1.es.amazonaws.com'`
    # - **Dual stack IP addresses** -
    #   `'vpcv2':'vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.aos.us-east-1.on.aws'`
    member endpoints : ::Hash(::String, ::String), "Endpoints"

    # The dual stack hosted zone ID for the domain.
    member domain_endpoint_v2_hosted_zone_id : ::String, "DomainEndpointV2HostedZoneId"

    # The status of the domain configuration. True if OpenSearch Service is
    # processing configuration changes. False if the configuration is
    # active.
    member processing : ::Bool, "Processing"

    # The status of a domain version upgrade to a new version of OpenSearch
    # or Elasticsearch. True if OpenSearch Service is in the process of a
    # version upgrade. False if the configuration is active.
    member upgrade_processing : ::Bool, "UpgradeProcessing"

    # Version of OpenSearch or Elasticsearch that the domain is running, in
    # the format `Elasticsearch_X.Y` or `OpenSearch_X.Y`.
    member engine_version : ::String, "EngineVersion"

    # Container for EBS-based storage settings for the domain.
    member ebs_options : AWS::OpenSearch::EBSOptions, "EBSOptions"

    # Identity and Access Management (IAM) policy document specifying the
    # access policies for the domain.
    member access_policies : ::String, "AccessPolicies"

    # The type of IP addresses supported by the endpoint for the domain.
    member ip_address_type : (AWS::OpenSearch::IPAddressType | ::String), "IPAddressType", converter: AWS::OpenSearch::Converters::IPAddressType

    # DEPRECATED. Container for parameters required to configure automated
    # snapshots of domain indexes.
    member snapshot_options : AWS::OpenSearch::SnapshotOptions, "SnapshotOptions"

    # The VPC configuration for the domain.
    member vpc_options : AWS::OpenSearch::VPCDerivedInfo, "VPCOptions"

    # Key-value pairs to configure Amazon Cognito authentication for
    # OpenSearch Dashboards.
    member cognito_options : AWS::OpenSearch::CognitoOptions, "CognitoOptions"

    # Encryption at rest settings for the domain.
    member encryption_at_rest_options : AWS::OpenSearch::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Whether node-to-node encryption is enabled or disabled.
    member node_to_node_encryption_options : AWS::OpenSearch::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Key-value pairs that specify advanced configuration options.
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Log publishing options for the domain.
    member log_publishing_options : ::Hash((AWS::OpenSearch::LogType | ::String), AWS::OpenSearch::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::OpenSearch::LogType, AWS::JSON::IdentityConverter(AWS::OpenSearch::LogPublishingOption))

    # The catalog options for the domain.
    member catalog_options : AWS::OpenSearch::CatalogOptions, "CatalogOptions"

    # The current status of the domain's service software.
    member service_software_options : AWS::OpenSearch::ServiceSoftwareOptions, "ServiceSoftwareOptions"

    # Additional options for the domain endpoint, such as whether to require
    # HTTPS for all traffic.
    member domain_endpoint_options : AWS::OpenSearch::DomainEndpointOptions, "DomainEndpointOptions"

    # Settings for fine-grained access control.
    member advanced_security_options : AWS::OpenSearch::AdvancedSecurityOptions, "AdvancedSecurityOptions"

    # Configuration options for controlling IAM Identity Center integration
    # within a domain.
    member identity_center_options : AWS::OpenSearch::IdentityCenterOptions, "IdentityCenterOptions"

    # Auto-Tune settings for the domain.
    member auto_tune_options : AWS::OpenSearch::AutoTuneOptionsOutput, "AutoTuneOptions"

    # Information about a configuration change happening on the domain.
    member change_progress_details : AWS::OpenSearch::ChangeProgressDetails, "ChangeProgressDetails"

    # Options that specify a custom 10-hour window during which OpenSearch
    # Service can perform configuration changes on the domain.
    member off_peak_window_options : AWS::OpenSearch::OffPeakWindowOptions, "OffPeakWindowOptions"

    # Service software update options for the domain.
    member software_update_options : AWS::OpenSearch::SoftwareUpdateOptions, "SoftwareUpdateOptions"

    # The status of any changes that are currently in progress for the
    # domain.
    member domain_processing_status : (AWS::OpenSearch::DomainProcessingStatusType | ::String), "DomainProcessingStatus", converter: AWS::OpenSearch::Converters::DomainProcessingStatusType

    # Information about the domain properties that are currently being
    # modified.
    member modifying_properties : ::Array(AWS::OpenSearch::ModifyingProperties), "ModifyingProperties"

    # Container for parameters required to enable all machine learning
    # features.
    member aiml_options : AWS::OpenSearch::AIMLOptionsOutput, "AIMLOptions"

    # The current status of the domain's deployment strategy options.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOptions, "DeploymentStrategyOptions"

    # The current status of the domain's automated snapshot pause options.
    member automated_snapshot_pause_options : AWS::OpenSearch::AutomatedSnapshotPauseOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain.
    member use_case : (AWS::OpenSearch::DomainUseCase | ::String), "UseCase", converter: AWS::OpenSearch::Converters::DomainUseCase

    # The engine mode for the domain.
    member engine_mode : (AWS::OpenSearch::EngineMode | ::String), "EngineMode", converter: AWS::OpenSearch::Converters::EngineMode

    define_shape_methods
  end

  # The primary use case for the domain, which determines the default
  # configuration and the engine modes that are available. Valid values are
  # `SEARCH` (full-text search, e-commerce, content discovery, and hybrid
  # and semantic search), `VECTOR` (k-NN and semantic search, and
  # retrieval-augmented generation), `OBSERVABILITY` (logs, metrics, traces,
  # and dashboards), and `MIXED` (a combination of search and analytics). If
  # you don't specify a use case, `MIXED` is used.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DomainUseCase, DomainUseCase,
    {Search, "SEARCH", ""},
    {Vector, "VECTOR", ""},
    {Observability, "OBSERVABILITY", ""},
    {Mixed, "MIXED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::DryRunMode, DryRunMode,
    {Basic, "Basic", ""},
    {Verbose, "Verbose", ""},
  )

  # Information about the progress of a pre-upgrade dry run analysis.
  class DryRunProgressStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the dry run.
    member dry_run_id : ::String, "DryRunId", required: true

    # **Required.**
    # The current status of the dry run.
    member dry_run_status : ::String, "DryRunStatus", required: true

    # **Required.**
    # The timestamp when the dry run was initiated.
    member creation_date : ::String, "CreationDate", required: true

    # **Required.**
    # The timestamp when the dry run was last updated.
    member update_date : ::String, "UpdateDate", required: true

    # The validation failures that occurred as a result of the dry run.
    member validation_failures : ::Array(AWS::OpenSearch::ValidationFailure), "ValidationFailures"

    # The list of advisory warning codes that were accepted for the
    # configuration change.
    member accepted_warnings : ::Array(::String), "AcceptedWarnings"

    define_shape_methods
  end

  # Results of a dry run performed in an update domain request.
  class DryRunResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the way in which OpenSearch Service will apply an update.
    # Possible values are:
    #
    # - **Blue/Green** - The update requires a blue/green deployment.
    # - **DynamicUpdate** - No blue/green deployment required
    # - **Undetermined** - The domain is in the middle of an update and
    #   can't predict the deployment type. Try again after the update is
    #   complete.
    # - **None** - The request doesn't include any configuration changes.
    member deployment_type : ::String, "DeploymentType"

    # A message corresponding to the deployment type.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The duration of a maintenance schedule. For more information, see
  # [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class Duration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Integer to specify the value of a maintenance schedule duration.
    member value : ::Int64, "Value"

    # The unit of measurement for the duration of a maintenance schedule.
    member unit : (AWS::OpenSearch::TimeUnit | ::String), "Unit", converter: AWS::OpenSearch::Converters::TimeUnit

    define_shape_methods
  end

  # Container for the parameters required to enable EBS-based storage for an
  # OpenSearch Service domain.
  class EBSOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether EBS volumes are attached to data nodes in an
    # OpenSearch Service domain.
    member ebs_enabled : ::Bool, "EBSEnabled"

    # Specifies the type of EBS volumes attached to data nodes.
    member volume_type : (AWS::OpenSearch::VolumeType | ::String), "VolumeType", converter: AWS::OpenSearch::Converters::VolumeType

    # Specifies the size (in GiB) of EBS volumes attached to data nodes.
    member volume_size : ::Int32, "VolumeSize"

    # Specifies the baseline input/output (I/O) performance of EBS volumes
    # attached to data nodes. Applicable only for the `gp3` and provisioned
    # IOPS EBS volume types.
    member iops : ::Int32, "Iops"

    # Specifies the throughput (in MiB/s) of the EBS volumes attached to
    # data nodes. Applicable only for the `gp3` volume type.
    member throughput : ::Int32, "Throughput"

    define_shape_methods
  end

  # The status of the EBS options for the specified OpenSearch Service
  # domain.
  class EBSOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configured EBS options for the specified domain.
    member options : AWS::OpenSearch::EBSOptions, "Options", required: true

    # **Required.**
    # The status of the EBS options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Specifies whether the domain should encrypt data at rest, and if so, the
  # Key Management Service (KMS) key to use. Can only be used when creating
  # a new domain or enabling encryption at rest for the first time on an
  # existing domain. You can't modify this parameter after it's already been
  # specified.
  class EncryptionAtRestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable encryption at rest.
    member enabled : ::Bool, "Enabled"

    # The KMS key ID. Takes the form `1a2a3a4-1a2a-3a4a-5a6a-1a2a3a4a5a6a`.
    member kms_key_id : ::String, "KmsKeyId"

    # The type of encryption at rest applied to the domain's data. Valid
    # values are `DISK` and `NATIVE`. `DISK` is the default and uses
    # volume-level encryption. `NATIVE` uses engine-native, index-level
    # encryption and requires encryption at rest to be enabled and
    # OpenSearch version 3.3 or later. After the mode is set to `NATIVE`, it
    # can't be changed back to `DISK`.
    member encryption_mode : (AWS::OpenSearch::EncryptionMode | ::String), "EncryptionMode", converter: AWS::OpenSearch::Converters::EncryptionMode

    define_shape_methods
  end

  # Status of the encryption at rest options for the specified OpenSearch
  # Service domain.
  class EncryptionAtRestOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Encryption at rest options for the specified domain.
    member options : AWS::OpenSearch::EncryptionAtRestOptions, "Options", required: true

    # **Required.**
    # The status of the encryption at rest options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The type of encryption at rest applied to a domain's data: `DISK` for
  # volume-level encryption or `NATIVE` for engine-native, index-level
  # encryption.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::EncryptionMode, EncryptionMode,
    {Disk, "DISK", ""},
    {Native, "NATIVE", ""},
  )

  # The engine mode for the domain. Valid values are `GENERAL` (the standard
  # OpenSearch engine) and `OPTIMIZED`. If you don't specify an engine mode,
  # `GENERAL` is used. `OPTIMIZED` requires OpenSearch 3.5 or later,
  # OpenSearch Optimized instance types (OR1, OR2, OM2, or OI2) for the data
  # tier, and is available only for the `OBSERVABILITY` use cases. The
  # engine mode can't be changed after the domain is created.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::EngineMode, EngineMode,
    {General, "GENERAL", ""},
    {Optimized, "OPTIMIZED", ""},
  )

  # The status of the engine mode for the domain.
  class EngineModeStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The engine mode configured for the domain.
    member options : (AWS::OpenSearch::EngineMode | ::String), "Options", converter: AWS::OpenSearch::Converters::EngineMode, required: true

    # **Required.**
    # The current status of the engine mode for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::EngineType, EngineType,
    {OpenSearch, "OpenSearch", ""},
    {Elasticsearch, "Elasticsearch", ""},
  )

  # Information about the active domain environment.
  class EnvironmentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `AvailabilityZoneInfo` for the domain.
    member availability_zone_information : ::Array(AWS::OpenSearch::AvailabilityZoneInfo), "AvailabilityZoneInformation"

    define_shape_methods
  end

  # Additional information if the package is in an error state. Null
  # otherwise.
  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of error that occurred.
    member error_type : ::String, "ErrorType"

    # A message describing the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Options to filter the scope of saved objects to export during a
  # migration.
  class ExportOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of saved object types to include in the migration. Valid values
    # include `dashboard`, `visualization`, `index-pattern`, `search`, and
    # `query`.
    member types : ::Array(::String), "types"

    # A list of specific saved objects to include in the migration,
    # identified by type and ID.
    member objects : ::Array(AWS::OpenSearch::SavedObjectIdentifier), "objects"

    # Specifies whether to include all objects referenced by the exported
    # objects, recursively.
    member include_references_deep : ::Bool, "includeReferencesDeep"

    define_shape_methods
  end

  class FailoverReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the relationship's current primary.
    # The request is rejected if this domain is no longer the peer of the
    # domain you are calling.
    member peer_domain_arn : ::String, "PeerDomainArn", required: true

    # **Required.**
    # Acknowledges that writes which had not yet replicated are lost. You
    # must set this to `true`; the request is rejected otherwise.
    member allow_data_loss : ::Bool, "AllowDataLoss", required: true

    define_shape_methods
  end

  class FailoverReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain being promoted.
    member domain_arn : ::String, "DomainArn"

    # The state of the replication relationship. This is `FAILING_OVER`
    # while the promotion is in progress.
    member status : (AWS::OpenSearch::ReplicationStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ReplicationStatus

    define_shape_methods
  end

  # A filter used to limit results when describing inbound or outbound
  # cross-cluster connections. You can specify multiple values per filter. A
  # cross-cluster connection must match at least one of the specified values
  # for it to be returned from an operation.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the filter.
    member name : ::String, "Name"

    # One or more values for the filter.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch application to retrieve.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the OpenSearch application.
    member id : ::String, "id"

    member arn : ::String, "arn"

    # The name of the OpenSearch application.
    member name : ::String, "name"

    # The endpoint URL of the OpenSearch application.
    member endpoint : ::String, "endpoint"

    # The current status of the OpenSearch application. Possible values:
    # `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and `DELETED`.
    member status : (AWS::OpenSearch::ApplicationStatus | ::String), "status", converter: AWS::OpenSearch::Converters::ApplicationStatus

    # The IAM Identity Center settings configured for the OpenSearch
    # application.
    member iam_identity_center_options : AWS::OpenSearch::IamIdentityCenterOptions, "iamIdentityCenterOptions"

    # The data sources associated with the OpenSearch application.
    member data_sources : ::Array(AWS::OpenSearch::DataSource), "dataSources"

    # The configuration settings of the OpenSearch application.
    member app_configs : ::Array(AWS::OpenSearch::AppConfig), "appConfigs"

    # The timestamp when the OpenSearch application was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of the last update to the OpenSearch application.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the KMS key used to encrypt the
    # application's data at rest.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  # Container for the parameters to the `GetCapability` operation.
  class GetCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch UI application.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The name of the capability to retrieve information about.
    member capability_name : ::String, "capabilityName", ignore_serialize: true, required: true, http: {location: :label, wire: "capabilityName"}

    define_shape_methods
  end

  # The result of a `GetCapability` request. Contains details about the
  # capability.
  class GetCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the capability.
    member capability_name : ::String, "capabilityName"

    # The unique identifier of the OpenSearch UI application.
    member application_id : ::String, "applicationId"

    # The current status of the capability. Possible values: `creating`,
    # `create_failed`, `active`, `updating`, `update_failed`, `deleting`,
    # `delete_failed`.
    member status : (AWS::OpenSearch::CapabilityStatus | ::String), "status", converter: AWS::OpenSearch::Converters::CapabilityStatus

    # The configuration settings for the capability, including
    # capability-specific settings such as AI configuration.
    member capability_config : AWS::OpenSearch::CapabilityExtendedResponseConfig::Type, "capabilityConfig", converter: AWS::OpenSearch::CapabilityExtendedResponseConfig

    # A list of failures associated with the capability, if any. Each
    # failure includes a reason and details about what went wrong.
    member failures : ::Array(AWS::OpenSearch::CapabilityFailure), "failures"

    define_shape_methods
  end

  # Container for the request parameters to `GetCompatibleVersions`
  # operation.
  class GetCompatibleVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of an existing domain. Provide this parameter to limit the
    # results to a single domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    define_shape_methods
  end

  # Container for the response returned by the `GetCompatibleVersions`
  # operation.
  class GetCompatibleVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of OpenSearch or Elasticsearch versions and the versions you can
    # upgrade them to.
    member compatible_versions : ::Array(AWS::OpenSearch::CompatibleVersionsMap), "CompatibleVersions"

    define_shape_methods
  end

  # Container for the parameters to the `GetDataSource` operation.
  class GetDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the data source to get information about.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    define_shape_methods
  end

  # The result of a `GetDataSource` operation.
  class GetDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of data source.
    member data_source_type : AWS::OpenSearch::DataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DataSourceType

    # The name of the data source.
    member name : ::String, "Name"

    # A description of the data source.
    member description : ::String, "Description"

    # The status of the data source.
    member status : (AWS::OpenSearch::DataSourceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::DataSourceStatus

    define_shape_methods
  end

  class GetDefaultApplicationSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetDefaultApplicationSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_arn : ::String, "applicationArn"

    define_shape_methods
  end

  class GetDirectQueryDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, user-defined label that identifies the data source within
    # your OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSourceName"}

    define_shape_methods
  end

  class GetDirectQueryDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique, user-defined label to identify the data source within your
    # OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName"

    # The supported Amazon Web Services service that is used as the source
    # for direct queries in OpenSearch Service.
    member data_source_type : AWS::OpenSearch::DirectQueryDataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DirectQueryDataSourceType

    # A description that provides additional context and details about the
    # data source.
    member description : ::String, "Description"

    # A list of Amazon Resource Names (ARNs) for the OpenSearch collections
    # that are associated with the direct query data source.
    member open_search_arns : ::Array(::String), "OpenSearchArns"

    # The IAM access policy document that defines the permissions for
    # accessing the direct query data source. Returns the current policy
    # configuration in JSON format, or null if no custom policy is
    # configured.
    member data_source_access_policy : ::String, "DataSourceAccessPolicy"

    # The unique, system-generated identifier that represents the data
    # source.
    member data_source_arn : ::String, "DataSourceArn"

    define_shape_methods
  end

  # Container for the parameters to the `GetDomainMaintenanceStatus`
  # operation.
  class GetDomainMaintenanceStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The request ID of the maintenance action.
    member maintenance_id : ::String, "MaintenanceId", ignore_serialize: true, required: true, http: {location: :query, wire: "maintenanceId"}

    define_shape_methods
  end

  # The result of a `GetDomainMaintenanceStatus` request that information
  # about the requested action.
  class GetDomainMaintenanceStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the maintenance action.
    member status : (AWS::OpenSearch::MaintenanceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::MaintenanceStatus

    # The status message of the maintenance action.
    member status_message : ::String, "StatusMessage"

    # The node ID of the maintenance action.
    member node_id : ::String, "NodeId"

    # The action name.
    member action : (AWS::OpenSearch::MaintenanceType | ::String), "Action", converter: AWS::OpenSearch::Converters::MaintenanceType

    # The time at which the action was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the action was updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the index to retrieve information about.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    define_shape_methods
  end

  class GetIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The JSON schema of the index including mappings, settings, and
    # semantic enrichment configuration.
    member index_schema : ::AWS::Document, "IndexSchema", required: true

    define_shape_methods
  end

  class GetIngestionJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that the ingestion job belongs to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the ingestion job to retrieve.
    member ingestion_job_id : ::String, "IngestionJobId", ignore_serialize: true, required: true, http: {location: :label, wire: "IngestionJobId"}

    define_shape_methods
  end

  class GetIngestionJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested ingestion job.
    member ingestion_job_detail : AWS::OpenSearch::IngestionJobDetail, "IngestionJobDetail"

    define_shape_methods
  end

  class GetIngestionStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that the ingestion stream belongs to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the ingestion stream to retrieve.
    member ingestion_stream_id : ::String, "IngestionStreamId", ignore_serialize: true, required: true, http: {location: :label, wire: "IngestionStreamId"}

    define_shape_methods
  end

  class GetIngestionStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the requested ingestion stream.
    member ingestion_stream_detail : AWS::OpenSearch::IngestionStreamDetail, "IngestionStreamDetail"

    define_shape_methods
  end

  class GetMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the migration job to retrieve.
    member migration_id : ::String, "migrationId", ignore_serialize: true, required: true, http: {location: :label, wire: "migrationId"}

    define_shape_methods
  end

  class GetMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the migration job.
    member migration_id : ::String, "migrationId"

    # The current status of the migration job. Valid values are `PENDING`,
    # `IN_PROGRESS`, `SUCCEEDED`, and `FAILED`.
    member status : ::String, "status"

    # The unique identifier of the OpenSearch application associated with
    # the migration.
    member application_id : ::String, "applicationId"

    # The source configuration for the migration, including the data source
    # ARN.
    member source : AWS::OpenSearch::MigrationSource, "source"

    # The number of saved objects exported from the source data source.
    member exported_count : ::Int32, "exportedCount", default: 0

    # The number of saved objects successfully imported into the target
    # workspace.
    member imported_count : ::Int32, "importedCount", default: 0

    # Error details if the migration failed or completed with errors.
    member error : AWS::OpenSearch::MigrationError, "error"

    # The date and time when the migration job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the migration job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Container for the request parameters to the `GetPackageVersionHistory`
  # operation.
  class GetPackageVersionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the package.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `GetPackageVersionHistory` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `GetPackageVersionHistory` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response returned by `GetPackageVersionHistory` operation.
  class GetPackageVersionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the package.
    member package_id : ::String, "PackageID"

    # A list of package versions, along with their creation time and commit
    # message.
    member package_version_history_list : ::Array(AWS::OpenSearch::PackageVersionHistory), "PackageVersionHistoryList"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the request parameters to the `GetUpgradeHistory`
  # operation.
  class GetUpgradeHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an existing domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `GetUpgradeHistory` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `GetUpgradeHistory` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the response returned by the `GetUpgradeHistory`
  # operation.
  class GetUpgradeHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects corresponding to each upgrade or upgrade eligibility
    # check performed on a domain.
    member upgrade_histories : ::Array(AWS::OpenSearch::UpgradeHistory), "UpgradeHistories"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the request parameters to the `GetUpgradeStatus`
  # operation.
  class GetUpgradeStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain of the domain to get upgrade status information for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Container for the response returned by the `GetUpgradeStatus` operation.
  class GetUpgradeStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One of three steps that an upgrade or upgrade eligibility check goes
    # through.
    member upgrade_step : (AWS::OpenSearch::UpgradeStep | ::String), "UpgradeStep", converter: AWS::OpenSearch::Converters::UpgradeStep

    # The status of the current step that an upgrade is on.
    member step_status : (AWS::OpenSearch::UpgradeStatus | ::String), "StepStatus", converter: AWS::OpenSearch::Converters::UpgradeStatus

    # A string that describes the update.
    member upgrade_name : ::String, "UpgradeName"

    define_shape_methods
  end

  # Input parameters for configuring IAM identity federation settings.
  class IAMFederationOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether IAM identity federation is enabled for the
    # OpenSearch domain.
    member enabled : ::Bool, "Enabled"

    # The key in the SAML assertion that contains the user's subject
    # identifier.
    member subject_key : ::String, "SubjectKey"

    # The key in the SAML assertion that contains the user's role
    # information.
    member roles_key : ::String, "RolesKey"

    define_shape_methods
  end

  # Output parameters showing the current IAM identity federation
  # configuration.
  class IAMFederationOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether IAM identity federation is currently enabled for the
    # domain.
    member enabled : ::Bool, "Enabled"

    # The configured key in the SAML assertion for the user's subject
    # identifier.
    member subject_key : ::String, "SubjectKey"

    # The configured key in the SAML assertion for the user's role
    # information.
    member roles_key : ::String, "RolesKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IPAddressType, IPAddressType,
    {Ipv4, "ipv4", ""},
    {Dualstack, "dualstack", ""},
  )

  # The IP address type status for the domain.
  class IPAddressTypeStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IP address options for the domain.
    member options : (AWS::OpenSearch::IPAddressType | ::String), "Options", converter: AWS::OpenSearch::Converters::IPAddressType, required: true

    # **Required.**
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Configuration settings for IAM Identity Center in an OpenSearch
  # application.
  class IamIdentityCenterOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether IAM Identity Center is enabled for the OpenSearch
    # application.
    member enabled : ::Bool, "enabled"

    member iam_identity_center_instance_arn : ::String, "iamIdentityCenterInstanceArn"

    # The Amazon Resource Name (ARN) of the IAM role assigned to the IAM
    # Identity Center application for the OpenSearch application.
    member iam_role_for_identity_center_application_arn : ::String, "iamRoleForIdentityCenterApplicationArn"

    member iam_identity_center_application_arn : ::String, "iamIdentityCenterApplicationArn"

    define_shape_methods
  end

  # Configuration settings for enabling and managing IAM Identity Center.
  class IamIdentityCenterOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether IAM Identity Center is enabled or disabled.
    member enabled : ::Bool, "enabled"

    member iam_identity_center_instance_arn : ::String, "iamIdentityCenterInstanceArn"

    # The ARN of the IAM role associated with the IAM Identity Center
    # application.
    member iam_role_for_identity_center_application_arn : ::String, "iamRoleForIdentityCenterApplicationArn"

    define_shape_methods
  end

  # Settings container for integrating IAM Identity Center with OpenSearch
  # UI applications, which enables enabling secure user authentication and
  # access control across multiple data sources. This setup supports single
  # sign-on (SSO) through IAM Identity Center, allowing centralized user
  # management.
  class IdentityCenterOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether IAM Identity Center is enabled for the application.
    member enabled_api_access : ::Bool, "EnabledAPIAccess"

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceARN"

    # The Region of the IAM Identity Center instance.
    member identity_center_instance_region : ::String, "IdentityCenterInstanceRegion"

    # Specifies the attribute that contains the subject identifier (such as
    # username, user ID, or email) in IAM Identity Center.
    member subject_key : (AWS::OpenSearch::SubjectKeyIdCOption | ::String), "SubjectKey", converter: AWS::OpenSearch::Converters::SubjectKeyIdCOption

    # Specifies the attribute that contains the backend role identifier
    # (such as group name or group ID) in IAM Identity Center.
    member roles_key : (AWS::OpenSearch::RolesKeyIdCOption | ::String), "RolesKey", converter: AWS::OpenSearch::Converters::RolesKeyIdCOption

    # The ARN of the IAM Identity Center application that integrates with
    # Amazon OpenSearch Service.
    member identity_center_application_arn : ::String, "IdentityCenterApplicationARN"

    # The identifier of the IAM Identity Store.
    member identity_store_id : ::String, "IdentityStoreId"

    define_shape_methods
  end

  # Configuration settings for enabling and managing IAM Identity Center.
  class IdentityCenterOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether IAM Identity Center is enabled for API access in
    # Amazon OpenSearch Service.
    member enabled_api_access : ::Bool, "EnabledAPIAccess"

    # The ARN of the IAM Identity Center instance used to create an
    # OpenSearch UI application that uses IAM Identity Center for
    # authentication.
    member identity_center_instance_arn : ::String, "IdentityCenterInstanceARN"

    # The Region of the IAM Identity Center instance.
    member identity_center_instance_region : ::String, "IdentityCenterInstanceRegion"

    # Specifies the attribute that contains the subject identifier (such as
    # username, user ID, or email) in IAM Identity Center.
    member subject_key : (AWS::OpenSearch::SubjectKeyIdCOption | ::String), "SubjectKey", converter: AWS::OpenSearch::Converters::SubjectKeyIdCOption

    # Specifies the attribute that contains the backend role identifier
    # (such as group name or group ID) in IAM Identity Center.
    member roles_key : (AWS::OpenSearch::RolesKeyIdCOption | ::String), "RolesKey", converter: AWS::OpenSearch::Converters::RolesKeyIdCOption

    define_shape_methods
  end

  # The status of IAM Identity Center configuration settings for a domain.
  class IdentityCenterOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configuration settings for IAM Identity Center integration.
    member options : AWS::OpenSearch::IdentityCenterOptions, "Options", required: true

    # **Required.**
    # The status of IAM Identity Center configuration settings for a domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Describes an inbound cross-cluster connection for Amazon OpenSearch
  # Service. For more information, see [Cross-cluster search for Amazon
  # OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/cross-cluster-search.html).
  class InboundConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the source (local) domain.
    member local_domain_info : AWS::OpenSearch::DomainInformationContainer, "LocalDomainInfo"

    # Information about the destination (remote) domain.
    member remote_domain_info : AWS::OpenSearch::DomainInformationContainer, "RemoteDomainInfo"

    # The unique identifier of the connection.
    member connection_id : ::String, "ConnectionId"

    # The current status of the connection.
    member connection_status : AWS::OpenSearch::InboundConnectionStatus, "ConnectionStatus"

    # The connection mode.
    member connection_mode : (AWS::OpenSearch::ConnectionMode | ::String), "ConnectionMode", converter: AWS::OpenSearch::Converters::ConnectionMode

    define_shape_methods
  end

  # The status of an inbound cross-cluster connection for OpenSearch
  # Service.
  class InboundConnectionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the connection. Can be one of the following:
    #
    # - **PENDING_ACCEPTANCE** - Inbound connection is not yet accepted by
    #   the remote domain owner.
    # - **APPROVED**: Inbound connection is pending acceptance by the remote
    #   domain owner.
    # - **PROVISIONING**: Inbound connection is being provisioned.
    # - **ACTIVE**: Inbound connection is active and ready to use.
    # - **REJECTING**: Inbound connection rejection is in process.
    # - **REJECTED**: Inbound connection is rejected.
    # - **DELETING**: Inbound connection deletion is in progress.
    # - **DELETED**: Inbound connection is deleted and can no longer be
    #   used.
    member status_code : (AWS::OpenSearch::InboundConnectionStatusCode | ::String), "StatusCode", converter: AWS::OpenSearch::Converters::InboundConnectionStatusCode

    # Information about the connection.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InboundConnectionStatusCode, InboundConnectionStatusCode,
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {Approved, "APPROVED", ""},
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Rejecting, "REJECTING", ""},
    {Rejected, "REJECTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IndexStatus, IndexStatus,
    {Created, "CREATED", ""},
    {Updated, "UPDATED", ""},
    {Deleted, "DELETED", ""},
  )

  # Specifies whether an ingestion stream scans the objects that already
  # exist in an Amazon S3 bucket before it begins processing Amazon S3 event
  # notifications.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IngestionInitialScan, IngestionInitialScan,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An issue that affects an ingestion job or ingestion stream. An issue is
  # either a reason that the ingestion reached a terminal failure state or
  # an active alert about an operational problem.
  class IngestionIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The code that identifies the issue.
    member code : (AWS::OpenSearch::IngestionIssueCode | ::String), "Code", converter: AWS::OpenSearch::Converters::IngestionIssueCode

    # A description of the issue.
    member message : ::String, "Message"

    define_shape_methods
  end

  # The code that identifies an ingestion issue.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IngestionIssueCode, IngestionIssueCode,
    {SourceAccessDenied, "SOURCE_ACCESS_DENIED", ""},
    {SourceResourceNotFound, "SOURCE_RESOURCE_NOT_FOUND", ""},
    {DestinationAccessDenied, "DESTINATION_ACCESS_DENIED", ""},
    {DestinationResourceNotFound, "DESTINATION_RESOURCE_NOT_FOUND", ""},
    {InternalServerError, "INTERNAL_SERVER_ERROR", ""},
  )

  # Details about an ingestion job.
  class IngestionJobDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion job.
    member ingestion_job_id : ::String, "IngestionJobId"

    # The Amazon Resource Name (ARN) of the ingestion job.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the domain that the ingestion job
    # belongs to.
    member domain_arn : ::String, "DomainArn"

    # The name of the domain that the ingestion job belongs to.
    member domain_name : ::String, "DomainName"

    # The name of the ingestion job.
    member ingestion_job_name : ::String, "IngestionJobName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "IndexName"

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "FailureIndexName"

    # The Amazon S3 source that the ingestion job ingests data from.
    member source : AWS::OpenSearch::IngestionJobSource, "Source"

    # The current lifecycle status of the ingestion job can be one of the
    # following values:
    #
    # - `CREATING` - The ingestion job is being created.
    # - `ACTIVE` - The ingestion job is running.
    # - `COMPLETED` - The ingestion job finished processing the source.
    # - `CANCELLING` - The ingestion job is being cancelled.
    # - `CANCELLED` - The ingestion job was cancelled.
    # - `FAILED` - The ingestion job stopped because of an error. For
    #   details, see `FailureReasons`.
    # - `CREATE_FAILED` - The ingestion job could not be created.
    # - `CANCEL_FAILED` - The ingestion job could not be cancelled.
    member status : (AWS::OpenSearch::IngestionJobStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionJobStatus

    # The date and time when the ingestion job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion job was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current processing state of the ingestion job can be one of the
    # following values:
    #
    # - `STARTING` - The ingestion job is preparing to process the source.
    # - `SCANNING` - The ingestion job is listing objects in the Amazon S3
    #   source.
    # - `INGESTION_IN_PROGRESS` - The ingestion job is indexing documents.
    # - `INGESTION_COMPLETE` - The ingestion job finished indexing all
    #   discovered objects.
    # - `STOPPED` - Processing stopped, for example because the job was
    #   cancelled.
    # - `FAILED` - Processing stopped because of an error.
    member state : (AWS::OpenSearch::IngestionState | ::String), "State", converter: AWS::OpenSearch::Converters::IngestionState

    # Processing statistics for the ingestion job, such as the number of
    # Amazon S3 objects discovered, ingested, and failed.
    member statistics : AWS::OpenSearch::IngestionStatistics, "Statistics"

    # The reasons that the ingestion job reached a terminal failure state,
    # if applicable.
    member failure_reasons : ::Array(AWS::OpenSearch::IngestionIssue), "FailureReasons"

    # Active alerts about operational issues that currently affect the
    # ingestion job. Alerts are cleared when the issue is resolved.
    member active_alerts : ::Array(AWS::OpenSearch::IngestionIssue), "ActiveAlerts"

    define_shape_methods
  end

  # The Amazon S3 source configuration for an ingestion job.
  class IngestionJobS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    # ingest data from.
    member bucket : ::String, "Bucket", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket.
    member bucket_owner_account_id : ::String, "BucketOwnerAccountId"

    # A key prefix that limits ingestion to objects in the Amazon S3 bucket
    # whose keys begin with the prefix.
    member key_prefix : ::String, "KeyPrefix"

    define_shape_methods
  end

  # The source that an ingestion job ingests data from.
  class IngestionJobSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 source configuration for the ingestion job.
    member s3 : AWS::OpenSearch::IngestionJobS3Source, "S3", required: true

    define_shape_methods
  end

  # The lifecycle status of an ingestion job.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IngestionJobStatus, IngestionJobStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Completed, "COMPLETED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {CancelFailed, "CANCEL_FAILED", ""},
  )

  # Summary information about an ingestion job.
  class IngestionJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion job.
    member ingestion_job_id : ::String, "IngestionJobId"

    # The Amazon Resource Name (ARN) of the ingestion job.
    member arn : ::String, "Arn"

    # The name of the ingestion job.
    member ingestion_job_name : ::String, "IngestionJobName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "IndexName"

    # The current lifecycle status of the ingestion job.
    member status : (AWS::OpenSearch::IngestionJobStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionJobStatus

    # The date and time when the ingestion job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion job was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Processing statistics for the Amazon S3 objects in an ingestion source.
  class IngestionS3Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Amazon S3 objects discovered for ingestion.
    member objects_discovered : ::Int64, "ObjectsDiscovered"

    # The number of Amazon S3 objects successfully ingested.
    member objects_ingested : ::Int64, "ObjectsIngested"

    # The number of Amazon S3 objects that failed to be ingested.
    member objects_failed : ::Int64, "ObjectsFailed"

    define_shape_methods
  end

  # The processing state of an ingestion job or ingestion stream.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IngestionState, IngestionState,
    {Starting, "STARTING", ""},
    {Scanning, "SCANNING", ""},
    {IngestionInProgress, "INGESTION_IN_PROGRESS", ""},
    {IngestionComplete, "INGESTION_COMPLETE", ""},
    {Stopped, "STOPPED", ""},
    {Failed, "FAILED", ""},
  )

  # Processing statistics for an ingestion job or ingestion stream.
  class IngestionStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Processing statistics for the Amazon S3 source.
    member s3 : AWS::OpenSearch::IngestionS3Statistics, "S3"

    define_shape_methods
  end

  # The configuration for an Amazon S3 bucket that an ingestion stream
  # ingests data from.
  class IngestionStreamBucketConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the Amazon S3 bucket to
    # ingest data from.
    member bucket : ::String, "Bucket", required: true

    # The Amazon Web Services account ID that owns the Amazon S3 bucket. If
    # omitted, the bucket is assumed to be owned by the same account as the
    # one in `SqsArn`. For cross-account buckets, you must set this value to
    # the account ID of the bucket owner.
    member bucket_owner_account_id : ::String, "BucketOwnerAccountId"

    # Specifies whether to perform a one-time scan of the objects that
    # already exist in the bucket before the stream begins processing Amazon
    # S3 event notifications. If `DISABLED`, only new objects are ingested.
    member initial_scan : (AWS::OpenSearch::IngestionInitialScan | ::String), "InitialScan", converter: AWS::OpenSearch::Converters::IngestionInitialScan

    define_shape_methods
  end

  # Details about an ingestion stream.
  class IngestionStreamDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion stream.
    member ingestion_stream_id : ::String, "IngestionStreamId"

    # The Amazon Resource Name (ARN) of the ingestion stream.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the domain that the ingestion stream
    # belongs to.
    member domain_arn : ::String, "DomainArn"

    # The name of the domain that the ingestion stream belongs to.
    member domain_name : ::String, "DomainName"

    # The name of the ingestion stream.
    member ingestion_stream_name : ::String, "IngestionStreamName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "IndexName"

    # The name of the index where documents that fail to be ingested are
    # recorded.
    member failure_index_name : ::String, "FailureIndexName"

    # The Amazon S3 source that the ingestion stream ingests data from.
    member source : AWS::OpenSearch::IngestionStreamSource, "Source"

    # The Amazon Resource Name (ARN) of the IAM role that OpenSearch Service
    # assumes to read data from the source.
    member role_arn : ::String, "RoleArn"

    # The current lifecycle status of the ingestion stream can be one of the
    # following values:
    #
    # - `CREATING` - The ingestion stream is being created.
    # - `ACTIVE` - The ingestion stream is running.
    # - `DELETING` - The ingestion stream is being deleted.
    # - `DELETED` - The ingestion stream was deleted.
    # - `CREATE_FAILED` - The ingestion stream could not be created.
    # - `DELETE_FAILED` - The ingestion stream could not be deleted.
    member status : (AWS::OpenSearch::IngestionStreamStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionStreamStatus

    # The date and time when the ingestion stream was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion stream was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The current processing state of the ingestion stream can be one of the
    # following values:
    #
    # - `STARTING` - The ingestion stream is preparing to process the
    #   source.
    # - `SCANNING` - The ingestion stream is scanning existing objects in a
    #   bucket that has `InitialScan` enabled.
    # - `INGESTION_IN_PROGRESS` - The ingestion stream is indexing
    #   documents.
    # - `INGESTION_COMPLETE` - The ingestion stream finished indexing all
    #   objects received so far.
    # - `STOPPED` - Processing stopped, for example because the stream was
    #   deleted.
    # - `FAILED` - Processing stopped because of an error.
    member state : (AWS::OpenSearch::IngestionState | ::String), "State", converter: AWS::OpenSearch::Converters::IngestionState

    # Processing statistics for the ingestion stream, such as the number of
    # Amazon S3 objects discovered, ingested, and failed.
    member statistics : AWS::OpenSearch::IngestionStatistics, "Statistics"

    # The reasons that the ingestion stream reached a terminal failure
    # state, if applicable.
    member failure_reasons : ::Array(AWS::OpenSearch::IngestionIssue), "FailureReasons"

    # Active alerts about operational issues that currently affect the
    # ingestion stream. Alerts are cleared when the issue is resolved.
    member active_alerts : ::Array(AWS::OpenSearch::IngestionIssue), "ActiveAlerts"

    define_shape_methods
  end

  # The Amazon S3 source configuration for an ingestion stream.
  class IngestionStreamS3Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SQS queue that receives
    # Amazon S3 event notifications for the source buckets.
    member sqs_arn : ::String, "SqsArn", required: true

    # The configuration for each Amazon S3 bucket that the ingestion stream
    # ingests data from. You can specify up to 5 buckets.
    member buckets : ::Array(AWS::OpenSearch::IngestionStreamBucketConfig), "Buckets"

    define_shape_methods
  end

  # The source that an ingestion stream ingests data from.
  class IngestionStreamSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon S3 source configuration for the ingestion stream.
    member s3 : AWS::OpenSearch::IngestionStreamS3Source, "S3", required: true

    define_shape_methods
  end

  # The lifecycle status of an ingestion stream.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::IngestionStreamStatus, IngestionStreamStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary information about an ingestion stream.
  class IngestionStreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the ingestion stream.
    member ingestion_stream_id : ::String, "IngestionStreamId"

    # The Amazon Resource Name (ARN) of the ingestion stream.
    member arn : ::String, "Arn"

    # The name of the ingestion stream.
    member ingestion_stream_name : ::String, "IngestionStreamName"

    # The name of the index that documents are ingested into.
    member index_name : ::String, "IndexName"

    # The current lifecycle status of the ingestion stream.
    member status : (AWS::OpenSearch::IngestionStreamStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IngestionStreamStatus

    # The date and time when the ingestion stream was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the ingestion stream was last updated.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InitiatedBy, InitiatedBy,
    {Customer, "CUSTOMER", ""},
    {Service, "SERVICE", ""},
  )

  # Represents an insight returned by the `ListInsights` operation. An
  # insight is a notification about a domain event or recommendation that
  # helps you optimize your Amazon OpenSearch Service domain.
  class Insight
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the insight.
    member insight_id : ::String, "InsightId"

    # The display name of the insight.
    member display_name : ::String, "DisplayName"

    # The type of the insight. Possible values are `EVENT` and
    # `RECOMMENDATION`.
    member type_ : (AWS::OpenSearch::InsightType | ::String), "Type", converter: AWS::OpenSearch::Converters::InsightType

    # The priority level of the insight. Possible values are `CRITICAL`,
    # `HIGH`, `MEDIUM`, and `LOW`.
    member priority : (AWS::OpenSearch::InsightPriorityLevel | ::String), "Priority", converter: AWS::OpenSearch::Converters::InsightPriorityLevel

    # The current status of the insight. Possible values are `ACTIVE`,
    # `RESOLVED`, and `DISMISSED`.
    member status : (AWS::OpenSearch::InsightStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::InsightStatus

    # The timestamp when the insight was created, in epoch milliseconds.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the insight was last updated, in epoch
    # milliseconds.
    member update_time : ::Time, "UpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the insight is experimental.
    member is_experimental : ::Bool, "IsExperimental"

    define_shape_methods
  end

  # Specifies the entity for which to retrieve insights. An entity can be an
  # Amazon OpenSearch Service domain or an Amazon Web Services account.
  class InsightEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the entity. Possible values are `Account` and
    # `DomainName`.
    member type_ : (AWS::OpenSearch::InsightEntityType | ::String), "Type", converter: AWS::OpenSearch::Converters::InsightEntityType, required: true

    # The value of the entity. For `DomainName`, this is the domain name.
    # For `Account`, this is the Amazon Web Services account ID.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The type of entity for which to retrieve insights. Possible values are
  # `Account` and `DomainName`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightEntityType, InsightEntityType,
    {Account, "Account", ""},
    {Domain, "DomainName", ""},
  )

  # Specifies the entity for which to submit insight feedback. An entity
  # represents an Amazon OpenSearch Service domain.
  class InsightFeedbackEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the entity. Possible values are `DomainName`.
    member type_ : (AWS::OpenSearch::InsightFeedbackEntityType | ::String), "Type", converter: AWS::OpenSearch::Converters::InsightFeedbackEntityType, required: true

    # **Required.**
    # The value of the entity, such as a domain name.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The type of entity for which to submit insight feedback. Possible values
  # are `DomainName`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightFeedbackEntityType, InsightFeedbackEntityType,
    {Domain, "DomainName", ""},
  )

  # Container for the parameters to the `InsightFeedback` operation.
  class InsightFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity for which to submit insight feedback. Specifies the type
    # and value of the entity, such as a domain name.
    member entity : AWS::OpenSearch::InsightFeedbackEntity, "Entity", required: true

    # **Required.**
    # The unique identifier of the insight for which to submit feedback.
    member insight_id : ::String, "InsightId", required: true

    # **Required.**
    # The thumbs up or thumbs down feedback for the insight. Possible values
    # are `Up` and `Down`.
    member thumbs : (AWS::OpenSearch::InsightFeedbackThumbs | ::String), "Thumbs", converter: AWS::OpenSearch::Converters::InsightFeedbackThumbs, required: true

    # Optional text feedback providing additional details about the insight.
    # Maximum length is 1000 characters.
    member feedback_text : ::String, "FeedbackText"

    define_shape_methods
  end

  # The result of an `InsightFeedback` request. Contains the status of the
  # feedback submission.
  class InsightFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the feedback submission. Possible values are `SUCCESS`
    # and `ERROR`.
    member status : (AWS::OpenSearch::InsightResponseStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::InsightResponseStatus

    define_shape_methods
  end

  # The thumbs up or thumbs down feedback for an insight. Possible values
  # are `Up` and `Down`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightFeedbackThumbs, InsightFeedbackThumbs,
    {Up, "Up", ""},
    {Down, "Down", ""},
  )

  # Represents a field in the detailed view of an insight, returned by the
  # `DescribeInsightDetails` operation.
  class InsightField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the insight field.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of the insight field. Possible values are `text` and
    # `metric`.
    member type_ : (AWS::OpenSearch::InsightFieldType | ::String), "Type", converter: AWS::OpenSearch::Converters::InsightFieldType, required: true

    # **Required.**
    # The value of the insight field.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The type of an insight field. Possible values are `text` and `metric`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightFieldType, InsightFieldType,
    {Text, "text", ""},
    {Metric, "metric", ""},
  )

  # The priority level of an insight. Possible values are `CRITICAL`,
  # `HIGH`, `MEDIUM`, and `LOW`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightPriorityLevel, InsightPriorityLevel,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  # The status of an insight response. Possible values are `SUCCESS` and
  # `ERROR`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightResponseStatus, InsightResponseStatus,
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  # The sort order for listing insights. Possible values are `ASC`
  # (ascending) and `DESC` (descending).
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightSortOrder, InsightSortOrder,
    {Asc, "ASC", ""},
    {Desc, "DESC", ""},
  )

  # The status of an insight. Possible values are `ACTIVE`, `RESOLVED`, and
  # `DISMISSED`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightStatus, InsightStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
    {Dismissed, "DISMISSED", ""},
  )

  # Specifies the time range for filtering insights.
  class InsightTimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start of the time range, in epoch milliseconds.
    member from : ::Int64, "From", required: true

    # **Required.**
    # The end of the time range, in epoch milliseconds.
    member to : ::Int64, "To", required: true

    define_shape_methods
  end

  # The type of an insight. Possible values are `EVENT` and
  # `RECOMMENDATION`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::InsightType, InsightType,
    {Event, "EVENT", ""},
    {Recommendation, "RECOMMENDATION", ""},
  )

  # Limits on the number of instances that can be created in OpenSearch
  # Service for a given instance type.
  class InstanceCountLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum allowed number of instances.
    member minimum_instance_count : ::Int32, "MinimumInstanceCount", default: 0

    # The minimum allowed number of instances.
    member maximum_instance_count : ::Int32, "MaximumInstanceCount", default: 0

    define_shape_methods
  end

  # Instance-related attributes that are available for a given instance
  # type.
  class InstanceLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Limits on the number of instances that can be created for a given
    # instance type.
    member instance_count_limits : AWS::OpenSearch::InstanceCountLimits, "InstanceCountLimits"

    define_shape_methods
  end

  # Lists all instance types and available features for a given OpenSearch
  # or Elasticsearch version.
  class InstanceTypeDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance type.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # Whether encryption at rest and node-to-node encryption are supported
    # for the instance type.
    member encryption_enabled : ::Bool, "EncryptionEnabled"

    # Whether Amazon Cognito access is supported for the instance type.
    member cognito_enabled : ::Bool, "CognitoEnabled"

    # Whether logging is supported for the instance type.
    member app_logs_enabled : ::Bool, "AppLogsEnabled"

    # Whether fine-grained access control is supported for the instance
    # type.
    member advanced_security_enabled : ::Bool, "AdvancedSecurityEnabled"

    # Whether UltraWarm is supported for the instance type.
    member warm_enabled : ::Bool, "WarmEnabled"

    # Whether the instance acts as a data node, a dedicated master node, or
    # an UltraWarm node.
    member instance_role : ::Array(::String), "InstanceRole"

    # The supported Availability Zones for the instance type.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    define_shape_methods
  end

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Request processing failed because of an unknown error, exception, or
  # internal failure.
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # Request processing failed because you provided an invalid pagination
  # token.
  class InvalidPaginationTokenException < ServiceError
    json_error InvalidPaginationTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTypeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for trying to create or access a sub-resource that's either
  # invalid or not supported.
  class InvalidTypeException < ServiceError
    json_error InvalidTypeExceptionPayload, message: message, message_key: "message"
  end

  # The JWT authentication and authorization configuration for an Amazon
  # OpenSearch Service domain.
  class JWTOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable JWT authentication and authorization for a domain.
    member enabled : ::Bool, "Enabled"

    # Element of the JWT assertion to use for the user name.
    member subject_key : ::String, "SubjectKey"

    # Element of the JWT assertion to use for roles.
    member roles_key : ::String, "RolesKey"

    # The URL endpoint that hosts the JSON Web Key Set (JWKS) containing
    # public keys used to verify JWT signatures.
    member jwks_url : ::String, "JwksUrl"

    # Element of the JWT assertion used by the cluster to verify JWT
    # signatures.
    member public_key : ::String, "PublicKey"

    define_shape_methods
  end

  # Describes the JWT options configured for the domain.
  class JWTOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if JWT use is enabled.
    member enabled : ::Bool, "Enabled"

    # The key used for matching the JWT subject attribute.
    member subject_key : ::String, "SubjectKey"

    # The key used for matching the JWT roles attribute.
    member roles_key : ::String, "RolesKey"

    # The configured JWKS URL endpoint from which the cluster retrieves
    # public keys to verify JWT requests.
    member jwks_url : ::String, "JwksUrl"

    # The key used to verify the signature of incoming JWT requests.
    member public_key : ::String, "PublicKey"

    define_shape_methods
  end

  # The configuration parameters to enable access to the key store required
  # by the package.
  class KeyStoreAccessOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This indicates whether Key Store access is enabled
    member key_store_access_enabled : ::Bool, "KeyStoreAccessEnabled", required: true

    # Role ARN to access the KeyStore Key
    member key_access_role_arn : ::String, "KeyAccessRoleArn"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for trying to create more than the allowed number of
  # resources or sub-resources.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Limits for a given instance type and for each of its roles.
  class Limits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Storage-related attributes that are available for a given instance
    # type.
    member storage_types : ::Array(AWS::OpenSearch::StorageType), "StorageTypes"

    # The limits for a given instance type.
    member instance_limits : AWS::OpenSearch::InstanceLimits, "InstanceLimits"

    # List of additional limits that are specific to a given instance type
    # for each of its instance roles.
    member additional_limits : ::Array(AWS::OpenSearch::AdditionalLimit), "AdditionalLimits"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the list of OpenSearch applications by status. Possible
    # values: `CREATING`, `UPDATING`, `DELETING`, `FAILED`, `ACTIVE`, and
    # `DELETED`.
    member statuses : ::Array((AWS::OpenSearch::ApplicationStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::OpenSearch::Converters::ApplicationStatus), ignore_serialize: true, http: {location: :query, wire: "statuses", list: true}

    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summarizes OpenSearch applications, including ID, ARN, name, endpoint,
    # status, creation time, and last update time.
    member application_summaries : ::Array(AWS::OpenSearch::ApplicationSummary), "ApplicationSummaries"

    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataSourceAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier or name of the OpenSearch application to list
    # attachments for.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The pagination token from a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page. The default is 50.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDataSourceAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of data source attachment summaries for the specified
    # application.
    member attachments : ::Array(AWS::OpenSearch::DataSourceAttachmentSummary), "attachments"

    # The pagination token to use in a subsequent call to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListDataSources` operation.
  class ListDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `ListDataSources` operation.
  class ListDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of data sources associated with specified domain.
    member data_sources : ::Array(AWS::OpenSearch::DataSourceDetails), "DataSources"

    define_shape_methods
  end

  class ListDirectQueryDataSourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nexttoken"}

    define_shape_methods
  end

  class ListDirectQueryDataSourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member next_token : ::String, "NextToken"

    # A list of the direct query data sources that are returned by the
    # `ListDirectQueryDataSources` API operation.
    member direct_query_data_sources : ::Array(AWS::OpenSearch::DirectQueryDataSource), "DirectQueryDataSources"

    define_shape_methods
  end

  # Container for the parameters to the `ListDomainMaintenances` operation.
  class ListDomainMaintenancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The name of the action.
    member action : (AWS::OpenSearch::MaintenanceType | ::String), "Action", converter: AWS::OpenSearch::Converters::MaintenanceType, ignore_serialize: true, http: {location: :query, wire: "action"}

    # The status of the action.
    member status : (AWS::OpenSearch::MaintenanceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::MaintenanceStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListDomainMaintenances` operation returns a
    # `nextToken`, include the returned `nextToken` in subsequent
    # `ListDomainMaintenances` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The result of a `ListDomainMaintenances` request that contains
  # information about the requested actions.
  class ListDomainMaintenancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the submitted maintenance actions.
    member domain_maintenances : ::Array(AWS::OpenSearch::DomainMaintenanceDetails), "DomainMaintenances"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListDomainNames` operation.
  class ListDomainNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the output by domain engine type.
    member engine_type : (AWS::OpenSearch::EngineType | ::String), "EngineType", converter: AWS::OpenSearch::Converters::EngineType, ignore_serialize: true, http: {location: :query, wire: "engineType"}

    define_shape_methods
  end

  # The results of a `ListDomainNames` operation. Contains the names of all
  # domains owned by this account and their respective engine types.
  class ListDomainNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of all OpenSearch Service domains owned by the current user
    # and their respective engine types.
    member domain_names : ::Array(AWS::OpenSearch::DomainInfo), "DomainNames"

    define_shape_methods
  end

  # Container for the request parameters to the `ListDomainsForPackage`
  # operation.
  class ListDomainsForPackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the package for which to list associated
    # domains.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListDomainsForPackage` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListDomainsForPackage` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the response parameters to the `ListDomainsForPackage`
  # operation.
  class ListDomainsForPackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about all domains associated with a package.
    member domain_package_details_list : ::Array(AWS::OpenSearch::DomainPackageDetails), "DomainPackageDetailsList"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIngestionJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to list ingestion jobs for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of results to return. Valid values are 1 to 100. If
    # you don't specify a value, the default is 100. You can use `nextToken`
    # to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListIngestionJobs` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListIngestionJobs` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIngestionJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each ingestion job.
    member ingestion_job_summaries : ::Array(AWS::OpenSearch::IngestionJobSummary), "IngestionJobSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIngestionStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to list ingestion streams for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The maximum number of results to return. Valid values are 1 to 100. If
    # you don't specify a value, the default is 100. You can use `nextToken`
    # to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListIngestionStreams` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListIngestionStreams` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIngestionStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary information about each ingestion stream.
    member ingestion_stream_summaries : ::Array(AWS::OpenSearch::IngestionStreamSummary), "IngestionStreamSummaries"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Make
    # the call again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListInsights` operation.
  class ListInsightsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The entity for which to list insights. Specifies the type and value of
    # the entity, such as a domain name or Amazon Web Services account ID.
    member entity : AWS::OpenSearch::InsightEntity, "Entity", required: true

    # The time range for filtering insights, specified as epoch millisecond
    # timestamps.
    member time_range : AWS::OpenSearch::InsightTimeRange, "TimeRange"

    # The sort order for the results. Possible values are `ASC` (ascending)
    # and `DESC` (descending).
    member sort_order : (AWS::OpenSearch::InsightSortOrder | ::String), "SortOrder", converter: AWS::OpenSearch::Converters::InsightSortOrder

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `NextToken` to get the next page of results. Valid
    # values are 1 to 500.
    member max_results : ::Int32, "MaxResults"

    # If your initial `ListInsights` operation returns a `NextToken`,
    # include the returned `NextToken` in subsequent `ListInsights`
    # operations to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The result of a `ListInsights` request. Contains the list of insights
  # and a pagination token for retrieving the next page of results.
  class ListInsightsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of insights returned for the specified entity.
    member insights : ::Array(AWS::OpenSearch::Insight), "Insights"

    # When `NextToken` is returned, there are more results available. The
    # value of `NextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListInstanceTypeDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The version of OpenSearch or Elasticsearch, in the format
    # Elasticsearch_X.Y or OpenSearch_X.Y. Defaults to the latest version of
    # OpenSearch.
    member engine_version : ::String, "EngineVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "EngineVersion"}

    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListInstanceTypeDetails` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListInstanceTypeDetails` operations, which returns results in the
    # next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # An optional parameter that specifies the Availability Zones for the
    # domain.
    member retrieve_a_zs : ::Bool, "RetrieveAZs", ignore_serialize: true, http: {location: :query, wire: "retrieveAZs"}

    # An optional parameter that lists information for a given instance
    # type.
    member instance_type : ::String, "InstanceType", ignore_serialize: true, http: {location: :query, wire: "instanceType"}

    define_shape_methods
  end

  class ListInstanceTypeDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists all supported instance types and features for the given
    # OpenSearch or Elasticsearch version.
    member instance_type_details : ::Array(AWS::OpenSearch::InstanceTypeDetails), "InstanceTypeDetails"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListMigrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch application to list migrations
    # for.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :query, wire: "applicationId"}

    # Filters the results by migration status. Valid values are `PENDING`,
    # `IN_PROGRESS`, `SUCCEEDED`, and `FAILED`.
    member status : ::String, "status", ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token from a previous call to retrieve the next set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMigrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of migration job summaries for the specified application.
    member migrations : ::Array(AWS::OpenSearch::MigrationSummary), "migrations"

    # The pagination token to use in a subsequent call to retrieve the next
    # set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Container for the request parameters to the `ListPackagesForDomain`
  # operation.
  class ListPackagesForDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain for which you want to list associated packages.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListPackagesForDomain` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListPackagesForDomain` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the response parameters to the `ListPackagesForDomain`
  # operation.
  class ListPackagesForDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of all packages associated with a domain.
    member domain_package_details_list : ::Array(AWS::OpenSearch::DomainPackageDetails), "DomainPackageDetailsList"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListScheduledActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListScheduledActions` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListScheduledActions` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListScheduledActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of actions that are scheduled for the domain.
    member scheduled_actions : ::Array(AWS::OpenSearch::ScheduledAction), "ScheduledActions"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListTags` operation.
  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Amazon Resource Name (ARN) for the domain, data source, or application
    # to view tags for.
    member arn : ::String, "ARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  # The results of a `ListTags` operation.
  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of resource tags associated with the specified domain, data
    # source, or application.
    member tag_list : ::Array(AWS::OpenSearch::Tag), "TagList"

    define_shape_methods
  end

  # Container for the request parameters to the `ListVersions` operation.
  class ListVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional parameter that specifies the maximum number of results to
    # return. You can use `nextToken` to get the next page of results.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If your initial `ListVersions` operation returns a `nextToken`, you
    # can include the returned `nextToken` in subsequent `ListVersions`
    # operations, which returns results in the next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the parameters for response received from the
  # `ListVersions` operation.
  class ListVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all versions of OpenSearch and Elasticsearch that Amazon
    # OpenSearch Service supports.
    member versions : ::Array(::String), "Versions"

    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain to retrieve access
    # information for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # If your initial `ListVpcEndpointAccess` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListVpcEndpointAccess` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of [IAM
    # principals](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_elements_principal.html)
    # that can currently access the domain.
    member authorized_principal_list : ::Array(AWS::OpenSearch::AuthorizedPrincipal), "AuthorizedPrincipalList", required: true

    # **Required.**
    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  class ListVpcEndpointsForDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to list associated VPC endpoints for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # If your initial `ListEndpointsForDomain` operation returns a
    # `nextToken`, you can include the returned `nextToken` in subsequent
    # `ListEndpointsForDomain` operations, which returns results in the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVpcEndpointsForDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each endpoint associated with the domain.
    member vpc_endpoint_summary_list : ::Array(AWS::OpenSearch::VpcEndpointSummary), "VpcEndpointSummaryList", required: true

    # **Required.**
    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  class ListVpcEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If your initial `ListVpcEndpoints` operation returns a `nextToken`,
    # you can include the returned `nextToken` in subsequent
    # `ListVpcEndpoints` operations, which returns results in the next page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListVpcEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each endpoint.
    member vpc_endpoint_summary_list : ::Array(AWS::OpenSearch::VpcEndpointSummary), "VpcEndpointSummaryList", required: true

    # **Required.**
    # When `nextToken` is returned, there are more results available. The
    # value of `nextToken` is a unique pagination token for each page. Send
    # the request again using the returned token to retrieve the next page.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  # Specifies whether the Amazon OpenSearch Service domain publishes the
  # OpenSearch application and slow logs to Amazon CloudWatch. For more
  # information, see [Monitoring OpenSearch logs with Amazon CloudWatch
  # Logs](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createdomain-configure-slow-logs.html).
  #
  # **Note:**
  #
  # After you enable log publishing, you still have to enable the collection
  # of slow logs using the OpenSearch REST API.
  class LogPublishingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the CloudWatch Logs group to publish
    # logs to.
    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Whether the log should be published.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # The configured log publishing options for the domain and their current
  # status.
  class LogPublishingOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log publishing options configured for the domain.
    member options : ::Hash((AWS::OpenSearch::LogType | ::String), AWS::OpenSearch::LogPublishingOption), "Options", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::OpenSearch::LogType, AWS::JSON::IdentityConverter(AWS::OpenSearch::LogPublishingOption))

    # The status of the log publishing options for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status"

    define_shape_methods
  end

  # The type of log file. Can be one of the following:
  #
  # - **INDEX_SLOW_LOGS** - Index slow logs contain insert requests that
  #   took more time than the configured index query log threshold to
  #   execute.
  # - **SEARCH_SLOW_LOGS** - Search slow logs contain search queries that
  #   took more time than the configured search query log threshold to
  #   execute.
  # - **ES_APPLICATION_LOGS** - OpenSearch application logs contain
  #   information about errors and warnings raised during the operation of
  #   the service and can be useful for troubleshooting.
  # - **AUDIT_LOGS** - Audit logs contain records of user requests for
  #   access to the domain.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::LogType, LogType,
    {IndexSlowLogs, "INDEX_SLOW_LOGS", ""},
    {SearchSlowLogs, "SEARCH_SLOW_LOGS", ""},
    {EsApplicationLogs, "ES_APPLICATION_LOGS", ""},
    {AuditLogs, "AUDIT_LOGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::MaintenanceStatus, MaintenanceStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::MaintenanceType, MaintenanceType,
    {RebootNode, "REBOOT_NODE", ""},
    {RestartSearchProcess, "RESTART_SEARCH_PROCESS", ""},
    {RestartDashboard, "RESTART_DASHBOARD", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::MasterNodeStatus, MasterNodeStatus,
    {Available, "Available", ""},
    {UnAvailable, "UnAvailable", ""},
  )

  # Credentials for the master user for a domain.
  class MasterUserOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) for the master user. Only specify if
    # `InternalUserDatabaseEnabled` is `false`.
    member master_user_arn : ::String, "MasterUserARN"

    # User name for the master user. Only specify if
    # `InternalUserDatabaseEnabled` is `true`.
    member master_user_name : ::String, "MasterUserName"

    # Password for the master user. Only specify if
    # `InternalUserDatabaseEnabled` is `true`.
    member master_user_password : ::String, "MasterUserPassword"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " master_user_arn="
      @master_user_arn.inspect(io)
      io << ", master_user_name="
      io << "[REDACTED]"
      io << ", master_user_password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains error details for a migration that failed or completed with
  # errors.
  class MigrationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code identifying the type of failure.
    member code : ::String, "code"

    # A human-readable description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration options for a saved objects migration job.
  class MigrationOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The data source from which to export saved objects.
    member source : AWS::OpenSearch::MigrationSource, "source", required: true

    # **Required.**
    # The target workspace configuration for importing saved objects. You
    # can specify an existing workspace or request creation of a new
    # workspace.
    member workspace : AWS::OpenSearch::MigrationWorkspace, "workspace", required: true

    # Options to filter the scope of saved objects to export from the
    # source.
    member export_options : AWS::OpenSearch::ExportOptions, "exportOptions"

    # The strategy for resolving conflicts when saved objects already exist
    # in the target workspace. Valid values are `CREATE_NEW_COPIES`, which
    # creates new objects with unique IDs, and `overwrite`, which replaces
    # existing objects.
    member conflict_resolution : ::String, "conflictResolution"

    define_shape_methods
  end

  # The source configuration for a migration, specifying the data source
  # from which to export saved objects.
  class MigrationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the data source to migrate saved
    # objects from.
    member datasource_arn : ::String, "datasourceArn", required: true

    define_shape_methods
  end

  # A summary of a migration job, including its status and progress.
  class MigrationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the migration job.
    member migration_id : ::String, "migrationId"

    # The current status of the migration job.
    member status : ::String, "status"

    # The unique identifier of the OpenSearch application associated with
    # the migration.
    member application_id : ::String, "applicationId"

    # The source configuration for the migration.
    member source : AWS::OpenSearch::MigrationSource, "source"

    # The number of saved objects exported from the source data source.
    member exported_count : ::Int32, "exportedCount", default: 0

    # The number of saved objects successfully imported into the target
    # workspace.
    member imported_count : ::Int32, "importedCount", default: 0

    # Error details if the migration failed or completed with errors.
    member error : AWS::OpenSearch::MigrationError, "error"

    # The date and time when the migration job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the migration job was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The target workspace configuration for a migration. You can specify an
  # existing workspace by ID or request creation of a new workspace.
  class MigrationWorkspace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of an existing workspace to use as the migration
    # target. Specify either this parameter or `createWorkspace`.
    member workspace_id : ::String, "workspaceId"

    # Specifies whether to create a new workspace as the migration target.
    # If `true`, you must also specify `name`.
    member create_workspace : ::Bool, "createWorkspace"

    # The name of the new workspace to create. Required when
    # `createWorkspace` is `true`.
    member name : ::String, "name"

    # The type of the new workspace to create.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Information about the domain properties that are currently being
  # modified.
  class ModifyingProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the property that is currently being modified.
    member name : ::String, "Name"

    # The current value of the domain property that is being modified.
    member active_value : ::String, "ActiveValue"

    # The value that the property that is currently being modified will
    # eventually have.
    member pending_value : ::String, "PendingValue"

    # The type of value that is currently being modified. Properties can
    # have two types:
    #
    # - `PLAIN_TEXT`: Contain direct values such as "1", "True", or
    #   "c5.large.search".
    # - `STRINGIFIED_JSON`: Contain content in JSON format, such as
    #   {"Enabled":"True"}".
    member value_type : (AWS::OpenSearch::PropertyValueType | ::String), "ValueType", converter: AWS::OpenSearch::Converters::PropertyValueType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::NaturalLanguageQueryGenerationCurrentState, NaturalLanguageQueryGenerationCurrentState,
    {NotEnabled, "NOT_ENABLED", ""},
    {EnableComplete, "ENABLE_COMPLETE", ""},
    {EnableInProgress, "ENABLE_IN_PROGRESS", ""},
    {EnableFailed, "ENABLE_FAILED", ""},
    {DisableComplete, "DISABLE_COMPLETE", ""},
    {DisableInProgress, "DISABLE_IN_PROGRESS", ""},
    {DisableFailed, "DISABLE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::NaturalLanguageQueryGenerationDesiredState, NaturalLanguageQueryGenerationDesiredState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Container for parameters required to enable the natural language query
  # generation feature.
  class NaturalLanguageQueryGenerationOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The desired state of the natural language query generation feature.
    # Valid values are ENABLED and DISABLED.
    member desired_state : (AWS::OpenSearch::NaturalLanguageQueryGenerationDesiredState | ::String), "DesiredState", converter: AWS::OpenSearch::Converters::NaturalLanguageQueryGenerationDesiredState

    define_shape_methods
  end

  # Container for parameters representing the state of the natural language
  # query generation feature on the specified domain.
  class NaturalLanguageQueryGenerationOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The desired state of the natural language query generation feature.
    # Valid values are ENABLED and DISABLED.
    member desired_state : (AWS::OpenSearch::NaturalLanguageQueryGenerationDesiredState | ::String), "DesiredState", converter: AWS::OpenSearch::Converters::NaturalLanguageQueryGenerationDesiredState

    # The current state of the natural language query generation feature,
    # indicating completion, in progress, or failure.
    member current_state : (AWS::OpenSearch::NaturalLanguageQueryGenerationCurrentState | ::String), "CurrentState", converter: AWS::OpenSearch::Converters::NaturalLanguageQueryGenerationCurrentState

    define_shape_methods
  end

  # Configuration options for defining the setup of any node type within the
  # cluster.
  class NodeConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A boolean value indicating whether a specific node type is active or
    # inactive.
    member enabled : ::Bool, "Enabled"

    # The instance type of a particular node within the cluster.
    member type_ : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "Type", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # The number of nodes of a specific type within the cluster.
    member count : ::Int32, "Count"

    define_shape_methods
  end

  # Configuration settings for defining the node type within a cluster.
  class NodeOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines the type of node, such as coordinating nodes.
    member node_type : (AWS::OpenSearch::NodeOptionsNodeType | ::String), "NodeType", converter: AWS::OpenSearch::Converters::NodeOptionsNodeType

    # Configuration options for defining the setup of any node type.
    member node_config : AWS::OpenSearch::NodeConfig, "NodeConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::NodeOptionsNodeType, NodeOptionsNodeType,
    {Coordinator, "coordinator", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::NodeStatus, NodeStatus,
    {Active, "Active", ""},
    {StandBy, "StandBy", ""},
    {NotAvailable, "NotAvailable", ""},
  )

  # Enables or disables node-to-node encryption. For more information, see
  # [Node-to-node encryption for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/ntn.html).
  class NodeToNodeEncryptionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable node-to-node encryption.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Status of the node-to-node encryption options for the specified domain.
  class NodeToNodeEncryptionOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The node-to-node encryption options for the specified domain.
    member options : AWS::OpenSearch::NodeToNodeEncryptionOptions, "Options", required: true

    # **Required.**
    # The status of the node-to-node encryption options for the specified
    # domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::NodeType, NodeType,
    {Data, "Data", ""},
    {Ultrawarm, "Ultrawarm", ""},
    {Master, "Master", ""},
    {Warm, "Warm", ""},
  )

  # A custom 10-hour, low-traffic window during which OpenSearch Service can
  # perform mandatory configuration changes on the domain. These actions can
  # include scheduled service software updates and blue/green Auto-Tune
  # enhancements. OpenSearch Service will schedule these actions during the
  # window that you specify.
  #
  # If you don't specify a window start time, it defaults to 10:00 P.M.
  # local time.
  #
  # For more information, see [Defining off-peak maintenance windows for
  # Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/off-peak.html).
  class OffPeakWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A custom start time for the off-peak window, in Coordinated Universal
    # Time (UTC). The window length will always be 10 hours, so you can't
    # specify an end time. For example, if you specify 11:00 P.M. UTC as a
    # start time, the end time will automatically be set to 9:00 A.M.
    member window_start_time : AWS::OpenSearch::WindowStartTime, "WindowStartTime"

    define_shape_methods
  end

  # Options for a domain's [off-peak
  # window](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html),
  # during which OpenSearch Service can perform mandatory configuration
  # changes on the domain.
  class OffPeakWindowOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to enable an off-peak window.
    #
    # This option is only available when modifying a domain created prior to
    # February 16, 2023, not when creating a new domain. All domains created
    # after this date have the off-peak window enabled by default. You can't
    # disable the off-peak window after it's enabled for a domain.
    member enabled : ::Bool, "Enabled"

    # Off-peak window settings for the domain.
    member off_peak_window : AWS::OpenSearch::OffPeakWindow, "OffPeakWindow"

    define_shape_methods
  end

  # The status of [off-peak
  # window](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html)
  # options for a domain.
  class OffPeakWindowOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The domain's off-peak window configuration.
    member options : AWS::OpenSearch::OffPeakWindowOptions, "Options"

    # The current status of off-peak window options.
    member status : AWS::OpenSearch::OptionStatus, "Status"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::OpenSearchPartitionInstanceType, OpenSearchPartitionInstanceType,
    {M3MediumSearch, "m3.medium.search", ""},
    {M3LargeSearch, "m3.large.search", ""},
    {M3XlargeSearch, "m3.xlarge.search", ""},
    {M32xlargeSearch, "m3.2xlarge.search", ""},
    {M4LargeSearch, "m4.large.search", ""},
    {M4XlargeSearch, "m4.xlarge.search", ""},
    {M42xlargeSearch, "m4.2xlarge.search", ""},
    {M44xlargeSearch, "m4.4xlarge.search", ""},
    {M410xlargeSearch, "m4.10xlarge.search", ""},
    {M5LargeSearch, "m5.large.search", ""},
    {M5XlargeSearch, "m5.xlarge.search", ""},
    {M52xlargeSearch, "m5.2xlarge.search", ""},
    {M54xlargeSearch, "m5.4xlarge.search", ""},
    {M512xlargeSearch, "m5.12xlarge.search", ""},
    {M524xlargeSearch, "m5.24xlarge.search", ""},
    {R5LargeSearch, "r5.large.search", ""},
    {R5XlargeSearch, "r5.xlarge.search", ""},
    {R52xlargeSearch, "r5.2xlarge.search", ""},
    {R54xlargeSearch, "r5.4xlarge.search", ""},
    {R512xlargeSearch, "r5.12xlarge.search", ""},
    {R524xlargeSearch, "r5.24xlarge.search", ""},
    {C5LargeSearch, "c5.large.search", ""},
    {C5XlargeSearch, "c5.xlarge.search", ""},
    {C52xlargeSearch, "c5.2xlarge.search", ""},
    {C54xlargeSearch, "c5.4xlarge.search", ""},
    {C59xlargeSearch, "c5.9xlarge.search", ""},
    {C518xlargeSearch, "c5.18xlarge.search", ""},
    {T3NanoSearch, "t3.nano.search", ""},
    {T3MicroSearch, "t3.micro.search", ""},
    {T3SmallSearch, "t3.small.search", ""},
    {T3MediumSearch, "t3.medium.search", ""},
    {T3LargeSearch, "t3.large.search", ""},
    {T3XlargeSearch, "t3.xlarge.search", ""},
    {T32xlargeSearch, "t3.2xlarge.search", ""},
    {Or1MediumSearch, "or1.medium.search", ""},
    {Or1LargeSearch, "or1.large.search", ""},
    {Or1XlargeSearch, "or1.xlarge.search", ""},
    {Or12xlargeSearch, "or1.2xlarge.search", ""},
    {Or14xlargeSearch, "or1.4xlarge.search", ""},
    {Or18xlargeSearch, "or1.8xlarge.search", ""},
    {Or112xlargeSearch, "or1.12xlarge.search", ""},
    {Or116xlargeSearch, "or1.16xlarge.search", ""},
    {Ultrawarm1MediumSearch, "ultrawarm1.medium.search", ""},
    {Ultrawarm1LargeSearch, "ultrawarm1.large.search", ""},
    {Ultrawarm1XlargeSearch, "ultrawarm1.xlarge.search", ""},
    {T2MicroSearch, "t2.micro.search", ""},
    {T2SmallSearch, "t2.small.search", ""},
    {T2MediumSearch, "t2.medium.search", ""},
    {R3LargeSearch, "r3.large.search", ""},
    {R3XlargeSearch, "r3.xlarge.search", ""},
    {R32xlargeSearch, "r3.2xlarge.search", ""},
    {R34xlargeSearch, "r3.4xlarge.search", ""},
    {R38xlargeSearch, "r3.8xlarge.search", ""},
    {I2XlargeSearch, "i2.xlarge.search", ""},
    {I22xlargeSearch, "i2.2xlarge.search", ""},
    {D2XlargeSearch, "d2.xlarge.search", ""},
    {D22xlargeSearch, "d2.2xlarge.search", ""},
    {D24xlargeSearch, "d2.4xlarge.search", ""},
    {D28xlargeSearch, "d2.8xlarge.search", ""},
    {C4LargeSearch, "c4.large.search", ""},
    {C4XlargeSearch, "c4.xlarge.search", ""},
    {C42xlargeSearch, "c4.2xlarge.search", ""},
    {C44xlargeSearch, "c4.4xlarge.search", ""},
    {C48xlargeSearch, "c4.8xlarge.search", ""},
    {R4LargeSearch, "r4.large.search", ""},
    {R4XlargeSearch, "r4.xlarge.search", ""},
    {R42xlargeSearch, "r4.2xlarge.search", ""},
    {R44xlargeSearch, "r4.4xlarge.search", ""},
    {R48xlargeSearch, "r4.8xlarge.search", ""},
    {R416xlargeSearch, "r4.16xlarge.search", ""},
    {I3LargeSearch, "i3.large.search", ""},
    {I3XlargeSearch, "i3.xlarge.search", ""},
    {I32xlargeSearch, "i3.2xlarge.search", ""},
    {I34xlargeSearch, "i3.4xlarge.search", ""},
    {I38xlargeSearch, "i3.8xlarge.search", ""},
    {I316xlargeSearch, "i3.16xlarge.search", ""},
    {R6gLargeSearch, "r6g.large.search", ""},
    {R6gXlargeSearch, "r6g.xlarge.search", ""},
    {R6g2xlargeSearch, "r6g.2xlarge.search", ""},
    {R6g4xlargeSearch, "r6g.4xlarge.search", ""},
    {R6g8xlargeSearch, "r6g.8xlarge.search", ""},
    {R6g12xlargeSearch, "r6g.12xlarge.search", ""},
    {M6gLargeSearch, "m6g.large.search", ""},
    {M6gXlargeSearch, "m6g.xlarge.search", ""},
    {M6g2xlargeSearch, "m6g.2xlarge.search", ""},
    {M6g4xlargeSearch, "m6g.4xlarge.search", ""},
    {M6g8xlargeSearch, "m6g.8xlarge.search", ""},
    {M6g12xlargeSearch, "m6g.12xlarge.search", ""},
    {C6gLargeSearch, "c6g.large.search", ""},
    {C6gXlargeSearch, "c6g.xlarge.search", ""},
    {C6g2xlargeSearch, "c6g.2xlarge.search", ""},
    {C6g4xlargeSearch, "c6g.4xlarge.search", ""},
    {C6g8xlargeSearch, "c6g.8xlarge.search", ""},
    {C6g12xlargeSearch, "c6g.12xlarge.search", ""},
    {R6gdLargeSearch, "r6gd.large.search", ""},
    {R6gdXlargeSearch, "r6gd.xlarge.search", ""},
    {R6gd2xlargeSearch, "r6gd.2xlarge.search", ""},
    {R6gd4xlargeSearch, "r6gd.4xlarge.search", ""},
    {R6gd8xlargeSearch, "r6gd.8xlarge.search", ""},
    {R6gd12xlargeSearch, "r6gd.12xlarge.search", ""},
    {R6gd16xlargeSearch, "r6gd.16xlarge.search", ""},
    {T4gSmallSearch, "t4g.small.search", ""},
    {T4gMediumSearch, "t4g.medium.search", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::OpenSearchWarmPartitionInstanceType, OpenSearchWarmPartitionInstanceType,
    {Ultrawarm1MediumSearch, "ultrawarm1.medium.search", ""},
    {Ultrawarm1LargeSearch, "ultrawarm1.large.search", ""},
    {Ultrawarm1XlargeSearch, "ultrawarm1.xlarge.search", ""},
  )

  # The state of a requested domain configuration change. Can be one of the
  # following:
  #
  # - **Processing** - The requested change is still in progress.
  # - **Active** - The requested change is processed and deployed to the
  #   domain.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::OptionState, OptionState,
    {RequiresIndexDocuments, "RequiresIndexDocuments", ""},
    {Processing, "Processing", ""},
    {Active, "Active", ""},
  )

  # Provides the current status of an entity.
  class OptionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The timestamp when the entity was created.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of the last time the entity was updated.
    member update_date : ::Time, "UpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The state of the entity.
    member state : (AWS::OpenSearch::OptionState | ::String), "State", converter: AWS::OpenSearch::Converters::OptionState, required: true

    # The latest version of the entity.
    member update_version : ::Int32, "UpdateVersion", default: 0

    # Indicates whether the entity is being deleted.
    member pending_deletion : ::Bool, "PendingDeletion"

    define_shape_methods
  end

  # Specifies details about an outbound cross-cluster connection.
  class OutboundConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the source (local) domain.
    member local_domain_info : AWS::OpenSearch::DomainInformationContainer, "LocalDomainInfo"

    # Information about the destination (remote) domain.
    member remote_domain_info : AWS::OpenSearch::DomainInformationContainer, "RemoteDomainInfo"

    # Unique identifier of the connection.
    member connection_id : ::String, "ConnectionId"

    # Name of the connection.
    member connection_alias : ::String, "ConnectionAlias"

    # Status of the connection.
    member connection_status : AWS::OpenSearch::OutboundConnectionStatus, "ConnectionStatus"

    # The connection mode.
    member connection_mode : (AWS::OpenSearch::ConnectionMode | ::String), "ConnectionMode", converter: AWS::OpenSearch::Converters::ConnectionMode

    # Properties for the outbound connection.
    member connection_properties : AWS::OpenSearch::ConnectionProperties, "ConnectionProperties"

    define_shape_methods
  end

  # The status of an outbound cross-cluster connection.
  class OutboundConnectionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code for the outbound connection. Can be one of the
    # following:
    #
    # - **VALIDATING** - The outbound connection request is being validated.
    # - **VALIDATION_FAILED** - Validation failed for the connection
    #   request.
    # - **PENDING_ACCEPTANCE**: Outbound connection request is validated and
    #   is not yet accepted by the remote domain owner.
    # - **APPROVED** - Outbound connection has been approved by the remote
    #   domain owner for getting provisioned.
    # - **PROVISIONING** - Outbound connection request is in process.
    # - **ACTIVE** - Outbound connection is active and ready to use.
    # - **REJECTING** - Outbound connection rejection by remote domain owner
    #   is in progress.
    # - **REJECTED** - Outbound connection request is rejected by remote
    #   domain owner.
    # - **DELETING** - Outbound connection deletion is in progress.
    # - **DELETED** - Outbound connection is deleted and can no longer be
    #   used.
    member status_code : (AWS::OpenSearch::OutboundConnectionStatusCode | ::String), "StatusCode", converter: AWS::OpenSearch::Converters::OutboundConnectionStatusCode

    # Verbose information for the outbound connection.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::OutboundConnectionStatusCode, OutboundConnectionStatusCode,
    {Validating, "VALIDATING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {Approved, "APPROVED", ""},
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Rejecting, "REJECTING", ""},
    {Rejected, "REJECTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # The overall status value of the domain configuration change.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::OverallChangeStatus, OverallChangeStatus,
    {Pending, "PENDING", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # The configuration for associating a package with a domain.
  class PackageAssociationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration parameters to enable accessing the key store
    # required by the package.
    member key_store_access_option : AWS::OpenSearch::KeyStoreAccessOption, "KeyStoreAccessOption"

    define_shape_methods
  end

  # The configuration parameters for a package.
  class PackageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The license requirements for the package.
    member license_requirement : (AWS::OpenSearch::RequirementLevel | ::String), "LicenseRequirement", converter: AWS::OpenSearch::Converters::RequirementLevel, required: true

    # **Required.**
    # The configuration requirements for the package.
    member configuration_requirement : (AWS::OpenSearch::RequirementLevel | ::String), "ConfigurationRequirement", converter: AWS::OpenSearch::Converters::RequirementLevel, required: true

    # The relative file path for the license associated with the package.
    member license_filepath : ::String, "LicenseFilepath"

    # This indicates whether a B/G deployment is required for updating the
    # configuration that the plugin is prerequisite for.
    member requires_restart_for_configuration_update : ::Bool, "RequiresRestartForConfigurationUpdate"

    define_shape_methods
  end

  # Basic information about a package.
  class PackageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the package.
    member package_id : ::String, "PackageID"

    # The user-specified name of the package.
    member package_name : ::String, "PackageName"

    # The type of package.
    member package_type : (AWS::OpenSearch::PackageType | ::String), "PackageType", converter: AWS::OpenSearch::Converters::PackageType

    # User-specified description of the package.
    member package_description : ::String, "PackageDescription"

    # The current status of the package. The available options are
    # `AVAILABLE`, `COPYING`, `COPY_FAILED`, `VALIDATNG`,
    # `VALIDATION_FAILED`, `DELETING`, and `DELETE_FAILED`.
    member package_status : (AWS::OpenSearch::PackageStatus | ::String), "PackageStatus", converter: AWS::OpenSearch::Converters::PackageStatus

    # The timestamp when the package was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Date and time when the package was last updated.
    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The package version.
    member available_package_version : ::String, "AvailablePackageVersion"

    # Additional information if the package is in an error state. Null
    # otherwise.
    member error_details : AWS::OpenSearch::ErrorDetails, "ErrorDetails"

    # Version of OpenSearch or Elasticsearch, in the format
    # Elasticsearch_X.Y or OpenSearch_X.Y. Defaults to the latest version of
    # OpenSearch.
    member engine_version : ::String, "EngineVersion"

    # If the package is a `ZIP-PLUGIN` package, additional information about
    # plugin properties.
    member available_plugin_properties : AWS::OpenSearch::PluginProperties, "AvailablePluginProperties"

    # This represents the available configuration parameters for the
    # package.
    member available_package_configuration : AWS::OpenSearch::PackageConfiguration, "AvailablePackageConfiguration"

    # A list of users who are allowed to view and associate the package.
    # This field is only visible to the owner of a package.
    member allow_listed_user_list : ::Array(::String), "AllowListedUserList"

    # The owner of the package who is allowed to create and update a package
    # and add users to the package scope.
    member package_owner : ::String, "PackageOwner"

    # Package Vending Options for a package.
    member package_vending_options : AWS::OpenSearch::PackageVendingOptions, "PackageVendingOptions"

    # Encryption options for a package.
    member package_encryption_options : AWS::OpenSearch::PackageEncryptionOptions, "PackageEncryptionOptions"

    define_shape_methods
  end

  # Details of a package that is associated with a domain.
  class PackageDetailsForAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package that you want to associate with a domain.
    member package_id : ::String, "PackageID", required: true

    # List of package IDs that must be linked to the domain before or
    # simultaneously with the package association.
    member prerequisite_package_id_list : ::Array(::String), "PrerequisitePackageIDList"

    # The configuration parameters for associating the package with a
    # domain.
    member association_configuration : AWS::OpenSearch::PackageAssociationConfiguration, "AssociationConfiguration"

    define_shape_methods
  end

  # Encryption options for a package.
  class PackageEncryptionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether encryption is enabled for the package.
    member encryption_enabled : ::Bool, "EncryptionEnabled", required: true

    # KMS key ID for encrypting the package.
    member kms_key_identifier : ::String, "KmsKeyIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PackageScopeOperationEnum, PackageScopeOperationEnum,
    {Add, "ADD", ""},
    {Override, "OVERRIDE", ""},
    {Remove, "REMOVE", ""},
  )

  # The Amazon S3 location to import the package from.
  class PackageSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Amazon S3 bucket containing the package.
    member s3_bucket_name : ::String, "S3BucketName"

    # Key (file name) of the package.
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PackageStatus, PackageStatus,
    {Copying, "COPYING", ""},
    {CopyFailed, "COPY_FAILED", ""},
    {Validating, "VALIDATING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PackageType, PackageType,
    {TxtDictionary, "TXT-DICTIONARY", ""},
    {ZipPlugin, "ZIP-PLUGIN", ""},
    {PackageLicense, "PACKAGE-LICENSE", ""},
    {PackageConfig, "PACKAGE-CONFIG", ""},
  )

  # Configuration options for determining whether a package can be made
  # available for use by other users.
  class PackageVendingOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Indicates whether the package vending feature is enabled, allowing the
    # package to be used by other users.
    member vending_enabled : ::Bool, "VendingEnabled", required: true

    define_shape_methods
  end

  # Details about a package version.
  class PackageVersionHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The package version.
    member package_version : ::String, "PackageVersion"

    # A message associated with the package version when it was uploaded.
    member commit_message : ::String, "CommitMessage"

    # The date and time when the package was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Additional information about plugin properties if the package is a
    # `ZIP-PLUGIN` package.
    member plugin_properties : AWS::OpenSearch::PluginProperties, "PluginProperties"

    # The configuration details for a specific version of a package.
    member package_configuration : AWS::OpenSearch::PackageConfiguration, "PackageConfiguration"

    define_shape_methods
  end

  # The state of the automated snapshot pause. Valid values are `Active`,
  # `Completed`, `Scheduled`, and `Disabled`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PauseState, PauseState,
    {Active, "Active", ""},
    {Completed, "Completed", ""},
    {Scheduled, "Scheduled", ""},
    {Disabled, "Disabled", ""},
  )

  # Basic information about the plugin.
  class PluginProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the plugin.
    member name : ::String, "Name"

    # The description of the plugin.
    member description : ::String, "Description"

    # The version of the plugin.
    member version : ::String, "Version"

    # The name of the class to load.
    member class_name : ::String, "ClassName"

    # The uncompressed size of the plugin.
    member uncompressed_size_in_bytes : ::Int64, "UncompressedSizeInBytes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PrincipalType, PrincipalType,
    {AwsAccount, "AWS_ACCOUNT", ""},
    {AwsService, "AWS_SERVICE", ""},
  )

  # Configuration details for a Prometheus data source that can be used for
  # direct queries.
  class PrometheusDirectQueryDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the IAM role that grants OpenSearch Service
    # permission to access the specified data source.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The unique identifier of the Amazon Managed Prometheus Workspace that
    # is associated with the specified data source.
    member workspace_arn : ::String, "WorkspaceArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::PropertyValueType, PropertyValueType,
    {PlainText, "PLAIN_TEXT", ""},
    {StringifiedJson, "STRINGIFIED_JSON", ""},
  )

  # Container for request parameters to the
  # `PurchaseReservedInstanceOffering` operation.
  class PurchaseReservedInstanceOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Reserved Instance offering to purchase.
    member reserved_instance_offering_id : ::String, "ReservedInstanceOfferingId", required: true

    # **Required.**
    # A customer-specified identifier to track this reservation.
    member reservation_name : ::String, "ReservationName", required: true

    # The number of OpenSearch instances to reserve.
    member instance_count : ::Int32, "InstanceCount"

    define_shape_methods
  end

  # Represents the output of a `PurchaseReservedInstanceOffering` operation.
  class PurchaseReservedInstanceOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the Reserved Instance offering that was purchased.
    member reserved_instance_id : ::String, "ReservedInstanceId"

    # The customer-specified identifier used to track this reservation.
    member reservation_name : ::String, "ReservationName"

    define_shape_methods
  end

  class PutDefaultApplicationSettingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_arn : ::String, "applicationArn", required: true

    # **Required.**
    # Set to true to set the specified ARN as the default application. Set
    # to false to clear the default application.
    member set_as_default : ::Bool, "setAsDefault", required: true

    define_shape_methods
  end

  class PutDefaultApplicationSettingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member application_arn : ::String, "applicationArn"

    define_shape_methods
  end

  # Contains the specific price and frequency of a recurring charges for an
  # OpenSearch Reserved Instance, or for a Reserved Instance offering.
  class RecurringCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The monetary amount of the recurring charge.
    member recurring_charge_amount : ::Float64, "RecurringChargeAmount", converter: AWS::JSON::Float64Converter

    # The frequency of the recurring charge.
    member recurring_charge_frequency : ::String, "RecurringChargeFrequency"

    define_shape_methods
  end

  # Container for the parameters to the `RegisterCapability` operation.
  class RegisterCapabilityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch UI application to register the
    # capability for.
    member application_id : ::String, "applicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "applicationId"}

    # **Required.**
    # The name of the capability to register. Must be between 3 and 30
    # characters and contain only alphanumeric characters and hyphens. This
    # identifies the type of capability being enabled for the application.
    # For registering AI Assistant capability, use `ai-capability`
    member capability_name : ::String, "capabilityName", required: true

    # **Required.**
    # The configuration settings for the capability being registered. This
    # includes capability-specific settings such as AI configuration.
    member capability_config : AWS::OpenSearch::CapabilityBaseRequestConfig::Type, "capabilityConfig", converter: AWS::OpenSearch::CapabilityBaseRequestConfig, required: true

    define_shape_methods
  end

  # The result of a `RegisterCapability` request. Contains details about the
  # registered capability.
  class RegisterCapabilityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the registered capability.
    member capability_name : ::String, "capabilityName"

    # The unique identifier of the OpenSearch UI application.
    member application_id : ::String, "applicationId"

    # The current status of the capability. Possible values: `creating`,
    # `create_failed`, `active`, `updating`, `update_failed`, `deleting`,
    # `delete_failed`.
    member status : (AWS::OpenSearch::CapabilityStatus | ::String), "status", converter: AWS::OpenSearch::Converters::CapabilityStatus

    # The configuration settings for the registered capability.
    member capability_config : AWS::OpenSearch::CapabilityBaseResponseConfig::Type, "capabilityConfig", converter: AWS::OpenSearch::CapabilityBaseResponseConfig

    define_shape_methods
  end

  # Container for the request parameters to the `RejectInboundConnection`
  # operation.
  class RejectInboundConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the inbound connection to reject.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  # Represents the output of a `RejectInboundConnection` operation.
  class RejectInboundConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the rejected inbound connection.
    member connection : AWS::OpenSearch::InboundConnection, "Connection"

    define_shape_methods
  end

  class RemoveReplicationPeerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the peer to stop replicating with.
    # Both domains are named so that the request identifies exactly one
    # replication relationship.
    member peer_domain_arn : ::String, "PeerDomainArn", required: true

    define_shape_methods
  end

  class RemoveReplicationPeerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain that is no longer
    # replicating.
    member domain_arn : ::String, "DomainArn"

    # The state of the replication relationship. This is `PENDING_REMOVAL`
    # while replication is being stopped.
    member status : (AWS::OpenSearch::ReplicationStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ReplicationStatus

    define_shape_methods
  end

  # Container for the request parameters to the `RemoveTags` operation.
  class RemoveTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain, data source, or
    # application from which you want to delete the specified tags.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # The list of tag keys to remove from the domain, data source, or
    # application.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # A domain that another domain replicates with, and the state of that
  # relationship.
  class ReplicationPeer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the peer domain.
    member peer_domain_arn : ::String, "PeerDomainArn"

    # The peer's role in the relationship, either `PRIMARY` or `SECONDARY`.
    member peer_role : (AWS::OpenSearch::ReplicationRole | ::String), "PeerRole", converter: AWS::OpenSearch::Converters::ReplicationRole

    # The state of the relationship:
    #
    # - `PENDING_SETUP` - replication is being established.
    # - `ACTIVE` - replication is running.
    # - `SWITCHING_OVER` - a planned promotion is in progress.
    # - `FAILING_OVER` - an unplanned promotion is in progress.
    # - `PENDING_REMOVAL` - replication is being stopped.
    # - `DETACHED` - the relationship has ended.
    # - `EJECTED` - a failover promoted the other domain. The former primary
    #   keeps the data it had when it was ejected and stays read-only until
    #   you remove the peer, or discard that data and pair again.
    # - `FAILED` - setup or teardown could not complete. You can still
    #   remove the relationship.
    #
    # A relationship that is removed successfully no longer appears in
    # `Peers`.
    member status : (AWS::OpenSearch::ReplicationStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ReplicationStatus

    # An explanation of why the relationship is in its current state, when
    # more detail is available.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ReplicationRole, ReplicationRole,
    {Primary, "PRIMARY", ""},
    {Secondary, "SECONDARY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ReplicationStatus, ReplicationStatus,
    {PendingSetup, "PENDING_SETUP", ""},
    {Active, "ACTIVE", ""},
    {SwitchingOver, "SWITCHING_OVER", ""},
    {FailingOver, "FAILING_OVER", ""},
    {PendingRemoval, "PENDING_REMOVAL", ""},
    {Detached, "DETACHED", ""},
    {Ejected, "EJECTED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::RequirementLevel, RequirementLevel,
    {Required, "REQUIRED", ""},
    {Optional, "OPTIONAL", ""},
    {None, "NONE", ""},
  )

  # Details of an OpenSearch Reserved Instance.
  class ReservedInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-specified identifier to track this reservation.
    member reservation_name : ::String, "ReservationName"

    # The unique identifier for the reservation.
    member reserved_instance_id : ::String, "ReservedInstanceId"

    # The unique identifier of the billing subscription.
    member billing_subscription_id : ::Int64, "BillingSubscriptionId"

    # The unique identifier of the Reserved Instance offering.
    member reserved_instance_offering_id : ::String, "ReservedInstanceOfferingId"

    # The OpenSearch instance type offered by theReserved Instance offering.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # The date and time when the reservation was purchased.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The duration, in seconds, for which the OpenSearch instance is
    # reserved.
    member duration : ::Int32, "Duration", default: 0

    # The upfront fixed charge you will paid to purchase the specific
    # Reserved Instance offering.
    member fixed_price : ::Float64, "FixedPrice", converter: AWS::JSON::Float64Converter

    # The hourly rate at which you're charged for the domain using this
    # Reserved Instance.
    member usage_price : ::Float64, "UsagePrice", converter: AWS::JSON::Float64Converter

    # The currency code for the offering.
    member currency_code : ::String, "CurrencyCode"

    # The number of OpenSearch instances that have been reserved.
    member instance_count : ::Int32, "InstanceCount", default: 0

    # The state of the Reserved Instance.
    member state : ::String, "State"

    # The payment option as defined in the Reserved Instance offering.
    member payment_option : (AWS::OpenSearch::ReservedInstancePaymentOption | ::String), "PaymentOption", converter: AWS::OpenSearch::Converters::ReservedInstancePaymentOption

    # The recurring charge to your account, regardless of whether you create
    # any domains using the Reserved Instance offering.
    member recurring_charges : ::Array(AWS::OpenSearch::RecurringCharge), "RecurringCharges"

    define_shape_methods
  end

  # Details of an OpenSearch Reserved Instance offering.
  class ReservedInstanceOffering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the Reserved Instance offering.
    member reserved_instance_offering_id : ::String, "ReservedInstanceOfferingId"

    # The OpenSearch instance type offered by the Reserved Instance
    # offering.
    member instance_type : (AWS::OpenSearch::OpenSearchPartitionInstanceType | ::String), "InstanceType", converter: AWS::OpenSearch::Converters::OpenSearchPartitionInstanceType

    # The duration, in seconds, for which the offering will reserve the
    # OpenSearch instance.
    member duration : ::Int32, "Duration", default: 0

    # The upfront fixed charge you will pay to purchase the specific
    # Reserved Instance offering.
    member fixed_price : ::Float64, "FixedPrice", converter: AWS::JSON::Float64Converter

    # The hourly rate at which you're charged for the domain using this
    # Reserved Instance.
    member usage_price : ::Float64, "UsagePrice", converter: AWS::JSON::Float64Converter

    # The currency code for the Reserved Instance offering.
    member currency_code : ::String, "CurrencyCode"

    # Payment option for the Reserved Instance offering
    member payment_option : (AWS::OpenSearch::ReservedInstancePaymentOption | ::String), "PaymentOption", converter: AWS::OpenSearch::Converters::ReservedInstancePaymentOption

    # The recurring charge to your account, regardless of whether you
    # creates any domains using the offering.
    member recurring_charges : ::Array(AWS::OpenSearch::RecurringCharge), "RecurringCharges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ReservedInstancePaymentOption, ReservedInstancePaymentOption,
    {AllUpfront, "ALL_UPFRONT", ""},
    {PartialUpfront, "PARTIAL_UPFRONT", ""},
    {NoUpfront, "NO_UPFRONT", ""},
  )

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for creating a resource that already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for accessing or deleting a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The action that ends the retention period. `RollbackToPrimaryCluster`
  # moves the domain back to the primary cluster. `DeletePrimaryCluster`
  # deletes the primary cluster.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::RetentionAction, RetentionAction,
    {RollbackToPrimaryCluster, "RollbackToPrimaryCluster", ""},
    {DeletePrimaryCluster, "DeletePrimaryCluster", ""},
  )

  # Controls how long the cluster that you cut over from is kept after cutover
  # completes. Specify exactly one of `RetentionInHours` or `RetentionAction`.
  module RetentionOptions
    module Readers
      define_variant_readers(
        {as_retention_in_hours, Variants::RetentionInHours, ::Int32},
        {as_retention_action, Variants::RetentionAction, (AWS::OpenSearch::RetentionAction | ::String)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The number of hours to keep the cluster that you cut over from. The
      # retention period starts when cutover completes. The minimum is 1 hour.
      # In an `UpdateClone` response after cutover completes, this value is
      # the number of hours remaining in the retention period, rounded up.
      class RetentionInHours
        getter value : ::Int32

        def initialize(@value : ::Int32)
        end

        include Readers
        override_variant_reader(as_retention_in_hours, ::Int32)

        def self.new(pull : ::JSON::PullParser)
          new(::Int32.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Ends the retention period now. Valid only after cutover completes.
      class RetentionAction
        getter value : (AWS::OpenSearch::RetentionAction | ::String)

        def initialize(@value : (AWS::OpenSearch::RetentionAction | ::String))
        end

        include Readers
        override_variant_reader(as_retention_action, (AWS::OpenSearch::RetentionAction | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::OpenSearch::Converters::RetentionAction.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::OpenSearch::Converters::RetentionAction.to_json(value, json)
        end
      end
    end

    alias Type = Variants::RetentionInHours | Variants::RetentionAction | Unknown

    define_variant_factories(
      {retention_in_hours, RetentionInHours, ::Int32},
      {retention_action, RetentionAction, (AWS::OpenSearch::RetentionAction | ::String)},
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
                 when "RetentionInHours" then Variants::RetentionInHours.new(pull)
                 when "RetentionAction"  then Variants::RetentionAction.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RetentionOptions",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RetentionOptions",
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
              in Variants::RetentionInHours then "RetentionInHours"
              in Variants::RetentionAction  then "RetentionAction"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("OpenSearch::RetentionOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::OpenSearch::RetentionOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::OpenSearch::RetentionOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::OpenSearch::RetentionOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::OpenSearch::RetentionOptions.to_json(__v, json) } }
        end
      end
    end
  end

  class RevokeVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The account ID to revoke access from.
    member account : ::String, "Account"

    # The service SP to revoke access from.
    member service : (AWS::OpenSearch::AWSServicePrincipal | ::String), "Service", converter: AWS::OpenSearch::Converters::AWSServicePrincipal

    # The options for the service, including the supported Regions for the
    # endpoint access.
    member service_options : AWS::OpenSearch::ServiceOptions, "ServiceOptions"

    define_shape_methods
  end

  class RevokeVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::RolesKeyIdCOption, RolesKeyIdCOption,
    {GroupName, "GroupName", ""},
    {GroupId, "GroupId", ""},
  )

  # The rollback state while disabling Auto-Tune for the domain.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::RollbackOnDisable, RollbackOnDisable,
    {NoRollback, "NO_ROLLBACK", ""},
    {DefaultRollback, "DEFAULT_ROLLBACK", ""},
  )

  # Details about the rollback options for a service software update.
  class RollbackServiceSoftwareOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current service software version on the domain.
    member current_version : ::String, "CurrentVersion"

    # The service software version that the domain will roll back to.
    member new_version : ::String, "NewVersion"

    # Whether a service software rollback is available for the domain.
    member rollback_available : ::Bool, "RollbackAvailable"

    # A description of the rollback status.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Container for the request parameters to the
  # `RollbackServiceSoftwareUpdate` operation.
  class RollbackServiceSoftwareUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to roll back the service software update on.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # Contains details about the rolled-back service software update.
  class RollbackServiceSoftwareUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rollback options for the service software update.
    member rollback_service_software_options : AWS::OpenSearch::RollbackServiceSoftwareOptions, "RollbackServiceSoftwareOptions"

    define_shape_methods
  end

  # Information about the Amazon S3 Glue Data Catalog.
  class S3GlueDataCatalog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # >The Amazon Resource Name (ARN) for the S3 Glue Data Catalog.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Encryption settings for the tables in a service-managed Amazon S3 Tables
  # catalog.
  class S3TablesEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to encrypt the tables with the AWS KMS key specified in
    # `KmsKeyArn`.
    member enabled : ::Bool, "Enabled"

    # The ARN of the AWS KMS key to encrypt the tables with. Takes the form
    # `arn:aws:kms:region:account-id:key/key-id`.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Options for enabling S3 vectors engine features on the specified domain.
  class S3VectorsEngine
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables S3 vectors engine features.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # The SAML identity povider information.
  class SAMLIdp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata of the SAML application, in XML format.
    member metadata_content : ::String, "MetadataContent", required: true

    # **Required.**
    # The unique entity ID of the application in the SAML identity provider.
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  # The SAML authentication configuration for an Amazon OpenSearch Service
  # domain.
  class SAMLOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable SAML authentication for a domain.
    member enabled : ::Bool, "Enabled"

    # The SAML Identity Provider's information.
    member idp : AWS::OpenSearch::SAMLIdp, "Idp"

    # The SAML master user name, which is stored in the domain's internal
    # user database.
    member master_user_name : ::String, "MasterUserName"

    # The backend role that the SAML master user is mapped to.
    member master_backend_role : ::String, "MasterBackendRole"

    # Element of the SAML assertion to use for the user name. Default is
    # `NameID`.
    member subject_key : ::String, "SubjectKey"

    # Element of the SAML assertion to use for backend roles. Default is
    # `roles`.
    member roles_key : ::String, "RolesKey"

    # The duration, in minutes, after which a user session becomes inactive.
    # Acceptable values are between 1 and 1440, and the default value is 60.
    member session_timeout_minutes : ::Int32, "SessionTimeoutMinutes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " enabled="
      @enabled.inspect(io)
      io << ", idp="
      @idp.inspect(io)
      io << ", master_user_name="
      io << "[REDACTED]"
      io << ", master_backend_role="
      @master_backend_role.inspect(io)
      io << ", subject_key="
      @subject_key.inspect(io)
      io << ", roles_key="
      @roles_key.inspect(io)
      io << ", session_timeout_minutes="
      @session_timeout_minutes.inspect(io)
      io << ">"
    end
  end

  # Describes the SAML application configured for the domain.
  class SAMLOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if SAML is enabled.
    member enabled : ::Bool, "Enabled"

    # Describes the SAML identity provider's information.
    member idp : AWS::OpenSearch::SAMLIdp, "Idp"

    # The key used for matching the SAML subject attribute.
    member subject_key : ::String, "SubjectKey"

    # The key used for matching the SAML roles attribute.
    member roles_key : ::String, "RolesKey"

    # The duration, in minutes, after which a user session becomes inactive.
    member session_timeout_minutes : ::Int32, "SessionTimeoutMinutes"

    define_shape_methods
  end

  # Identifies a specific saved object by its type and unique identifier.
  class SavedObjectIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the saved object, such as `dashboard`, `visualization`,
    # `index-pattern`, `search`, or `query`.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The unique identifier of the saved object.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ScheduleAt, ScheduleAt,
    {Now, "NOW", ""},
    {Timestamp, "TIMESTAMP", ""},
    {OffPeakWindow, "OFF_PEAK_WINDOW", ""},
  )

  # Information about a scheduled configuration change for an OpenSearch
  # Service domain. This actions can be a [service software
  # update](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html)
  # or a [blue/green Auto-Tune
  # enhancement](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html#auto-tune-types).
  class ScheduledAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the scheduled action.
    member id : ::String, "Id", required: true

    # **Required.**
    # The type of action that will be taken on the domain.
    member type_ : (AWS::OpenSearch::ActionType | ::String), "Type", converter: AWS::OpenSearch::Converters::ActionType, required: true

    # **Required.**
    # The severity of the action.
    member severity : (AWS::OpenSearch::ActionSeverity | ::String), "Severity", converter: AWS::OpenSearch::Converters::ActionSeverity, required: true

    # **Required.**
    # The time when the change is scheduled to happen.
    member scheduled_time : ::Int64, "ScheduledTime", required: true

    # A description of the action to be taken.
    member description : ::String, "Description"

    # Whether the action was scheduled manually (`CUSTOMER`, or by
    # OpenSearch Service automatically (`SYSTEM`).
    member scheduled_by : (AWS::OpenSearch::ScheduledBy | ::String), "ScheduledBy", converter: AWS::OpenSearch::Converters::ScheduledBy

    # The current status of the scheduled action.
    member status : (AWS::OpenSearch::ActionStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ActionStatus

    # Whether the action is required or optional.
    member mandatory : ::Bool, "Mandatory"

    # Whether or not the scheduled action is cancellable.
    member cancellable : ::Bool, "Cancellable"

    define_shape_methods
  end

  # The Auto-Tune action type.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ScheduledAutoTuneActionType, ScheduledAutoTuneActionType,
    {JvmHeapSizeTuning, "JVM_HEAP_SIZE_TUNING", ""},
    {JvmYoungGenTuning, "JVM_YOUNG_GEN_TUNING", ""},
  )

  # Specifies details about a scheduled Auto-Tune action. For more
  # information, see [Auto-Tune for Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/auto-tune.html).
  class ScheduledAutoTuneDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time when the Auto-Tune action is scheduled for the
    # domain.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    # The type of Auto-Tune action.
    member action_type : (AWS::OpenSearch::ScheduledAutoTuneActionType | ::String), "ActionType", converter: AWS::OpenSearch::Converters::ScheduledAutoTuneActionType

    # A description of the Auto-Tune action.
    member action : ::String, "Action"

    # The severity of the Auto-Tune action. Valid values are `LOW`,
    # `MEDIUM`, and `HIGH`.
    member severity : (AWS::OpenSearch::ScheduledAutoTuneSeverityType | ::String), "Severity", converter: AWS::OpenSearch::Converters::ScheduledAutoTuneSeverityType

    define_shape_methods
  end

  # The Auto-Tune action severity.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ScheduledAutoTuneSeverityType, ScheduledAutoTuneSeverityType,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ScheduledBy, ScheduledBy,
    {Customer, "CUSTOMER", ""},
    {System, "SYSTEM", ""},
  )

  # Configuration details for a Security Lake data source that can be used
  # for direct queries.
  class SecurityLakeDirectQueryDataSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the IAM role that grants OpenSearch Service
    # permission to access the specified data source.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Configuration for serverless vector acceleration, which provides
  # [GPU-accelerated](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/gpu-acceleration-vector-index.html)
  # vector search capabilities for improved performance on vector workloads.
  class ServerlessVectorAcceleration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether serverless vector acceleration is enabled for the
    # domain.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Configuration for an Amazon S3 Tables catalog that OpenSearch Service
  # creates and manages for the domain.
  class ServiceManagedS3TablesCatalog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Encryption settings for the tables in the catalog.
    member encryption_configuration : AWS::OpenSearch::S3TablesEncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # Options for the service, such as the supported Regions.
  class ServiceOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The list of supported Regions for the service.
    member supported_regions : ::Array(::String), "SupportedRegions"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for when a request would cause a service quota to be
  # exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The current status of the service software for an Amazon OpenSearch
  # Service domain. For more information, see [Service software updates in
  # Amazon OpenSearch
  # Service](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/service-software.html).
  class ServiceSoftwareOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current service software version present on the domain.
    member current_version : ::String, "CurrentVersion"

    # The new service software version, if one is available.
    member new_version : ::String, "NewVersion"

    # True if you're able to update your service software version. False if
    # you can't update your service software version.
    member update_available : ::Bool, "UpdateAvailable"

    # True if you're able to cancel your service software version update.
    # False if you can't cancel your service software update.
    member cancellable : ::Bool, "Cancellable"

    # The status of your service software update.
    member update_status : (AWS::OpenSearch::DeploymentStatus | ::String), "UpdateStatus", converter: AWS::OpenSearch::Converters::DeploymentStatus

    # A description of the service software update status.
    member description : ::String, "Description"

    # The timestamp, in Epoch time, until which you can manually request a
    # service software update. After this date, we automatically update your
    # service software.
    member automated_update_date : ::Time, "AutomatedUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # True if a service software is never automatically updated. False if a
    # service software is automatically updated after the automated update
    # date.
    member optional_deployment : ::Bool, "OptionalDeployment"

    define_shape_methods
  end

  # The status of `SkipUnavailable` setting for the outbound connection.
  #
  # - **ENABLED** - The `SkipUnavailable` setting is enabled for the
  #   connection.
  # - **DISABLED** - The `SkipUnavailable` setting is disabled for the
  #   connection.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::SkipUnavailableStatus, SkipUnavailableStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct SlotNotAvailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Alternate time slots during which OpenSearch Service has available
    # capacity to schedule a domain action.
    member slot_suggestions : ::Array(::Int64), "SlotSuggestions"

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for attempting to schedule a domain action during an
  # unavailable time slot.
  class SlotNotAvailableException < ServiceError
    json_error SlotNotAvailableExceptionPayload, message: message, message_key: "message"
  end

  # The time, in UTC format, when OpenSearch Service takes a daily automated
  # snapshot of the specified domain. Default is `0` hours.
  class SnapshotOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time, in UTC format, when OpenSearch Service takes a daily
    # automated snapshot of the specified domain. Default is `0` hours.
    member automated_snapshot_start_hour : ::Int32, "AutomatedSnapshotStartHour"

    define_shape_methods
  end

  # Container for information about a daily automated snapshot for an
  # OpenSearch Service domain.
  class SnapshotOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The daily snapshot options specified for the domain.
    member options : AWS::OpenSearch::SnapshotOptions, "Options", required: true

    # **Required.**
    # The status of a daily automated snapshot.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Options for configuring service software updates for a domain.
  class SoftwareUpdateOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether automatic service software updates are enabled for the domain.
    member auto_software_update_enabled : ::Bool, "AutoSoftwareUpdateEnabled"

    # Whether the domain should use the latest service software version
    # during a blue/green deployment. If enabled, the domain will
    # automatically use the latest available service software when a
    # blue/green deployment is triggered.
    member use_latest_service_software_for_blue_green : ::Bool, "UseLatestServiceSoftwareForBlueGreen"

    define_shape_methods
  end

  # The status of the service software options for a domain.
  class SoftwareUpdateOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service software update options for a domain.
    member options : AWS::OpenSearch::SoftwareUpdateOptions, "Options"

    # The status of service software update options, including creation date
    # and last updated date.
    member status : AWS::OpenSearch::OptionStatus, "Status"

    define_shape_methods
  end

  # Container for the parameters to the `StartDomainMaintenance` operation.
  class StartDomainMaintenanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the action.
    member action : (AWS::OpenSearch::MaintenanceType | ::String), "Action", converter: AWS::OpenSearch::Converters::MaintenanceType, required: true

    # The ID of the data node.
    member node_id : ::String, "NodeId"

    define_shape_methods
  end

  # The result of a `StartDomainMaintenance` request that information about
  # the requested action.
  class StartDomainMaintenanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID of requested action.
    member maintenance_id : ::String, "MaintenanceId"

    define_shape_methods
  end

  class StartMigrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the OpenSearch application to migrate saved
    # objects into.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The configuration options for the migration, including the source data
    # source, target workspace, export filters, and conflict resolution
    # strategy.
    member migration_options : AWS::OpenSearch::MigrationOptions, "migrationOptions", required: true

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, Amazon OpenSearch Service ignores the request but does not
    # return an error.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  class StartMigrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the migration job.
    member migration_id : ::String, "migrationId"

    # The initial status of the migration job. The status is `PENDING` when
    # a migration is first created.
    member status : ::String, "status"

    define_shape_methods
  end

  # Container for the request parameters to the `StartServiceSoftwareUpdate`
  # operation.
  class StartServiceSoftwareUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that you want to update to the latest service
    # software.
    member domain_name : ::String, "DomainName", required: true

    # When to start the service software update.
    #
    # - `NOW` - Immediately schedules the update to happen in the current
    #   hour if there's capacity available.
    # - `TIMESTAMP` - Lets you specify a custom date and time to apply the
    #   update. If you specify this value, you must also provide a value for
    #   `DesiredStartTime`.
    # - `OFF_PEAK_WINDOW` - Marks the update to be picked up during an
    #   upcoming off-peak window. There's no guarantee that the update will
    #   happen during the next immediate window. Depending on capacity, it
    #   might happen in subsequent days.
    #
    # Default: `NOW` if you don't specify a value for `DesiredStartTime`,
    # and `TIMESTAMP` if you do.
    member schedule_at : (AWS::OpenSearch::ScheduleAt | ::String), "ScheduleAt", converter: AWS::OpenSearch::Converters::ScheduleAt

    # The Epoch timestamp when you want the service software update to
    # start. You only need to specify this parameter if you set `ScheduleAt`
    # to `TIMESTAMP`.
    member desired_start_time : ::Int64, "DesiredStartTime"

    define_shape_methods
  end

  # Represents the output of a `StartServiceSoftwareUpdate` operation.
  # Contains the status of the update.
  class StartServiceSoftwareUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the OpenSearch Service software update.
    member service_software_options : AWS::OpenSearch::ServiceSoftwareOptions, "ServiceSoftwareOptions"

    define_shape_methods
  end

  # A list of storage types for an Amazon OpenSearch Service domain that are
  # available for a given intance type.
  class StorageType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the storage type.
    member storage_type_name : ::String, "StorageTypeName"

    # The storage sub-type, such as `gp3` or `io1`.
    member storage_sub_type_name : ::String, "StorageSubTypeName"

    # Limits that are applicable for the given storage type.
    member storage_type_limits : ::Array(AWS::OpenSearch::StorageTypeLimit), "StorageTypeLimits"

    define_shape_methods
  end

  # Limits that are applicable for the given Amazon OpenSearch Service
  # storage type.
  class StorageTypeLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of storage limits that are applicable for the given storage type.
    # If `StorageType` is `ebs`, the following options are available:
    #
    # - **MinimumVolumeSize** - Minimum volume size that is available for
    #   the given storage type. Can be empty if not applicable.
    # - **MaximumVolumeSize** - Maximum volume size that is available for
    #   the given storage type. Can be empty if not applicable.
    # - **MaximumIops** - Maximum amount of IOPS that is available for the
    #   given the storage type. Can be empty if not applicable.
    # - **MinimumIops** - Minimum amount of IOPS that is available for the
    #   given the storage type. Can be empty if not applicable.
    # - **MaximumThroughput** - Maximum amount of throughput that is
    #   available for the given the storage type. Can be empty if not
    #   applicable.
    # - **MinimumThroughput** - Minimum amount of throughput that is
    #   available for the given the storage type. Can be empty if not
    #   applicable.
    member limit_name : ::String, "LimitName"

    # The limit values.
    member limit_values : ::Array(::String), "LimitValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::SubjectKeyIdCOption, SubjectKeyIdCOption,
    {UserName, "UserName", ""},
    {UserId, "UserId", ""},
    {Email, "Email", ""},
  )

  class SwitchoverReplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The Amazon Resource Name (ARN) of the relationship's current primary.
    # The request is rejected if this domain is no longer the peer of the
    # domain you are calling.
    member peer_domain_arn : ::String, "PeerDomainArn", required: true

    define_shape_methods
  end

  class SwitchoverReplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the domain being promoted.
    member domain_arn : ::String, "DomainArn"

    # The state of the replication relationship. This is `SWITCHING_OVER`
    # while the promotion is in progress.
    member status : (AWS::OpenSearch::ReplicationStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::ReplicationStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::TLSSecurityPolicy, TLSSecurityPolicy,
    {PolicyMinTls10201907, "Policy-Min-TLS-1-0-2019-07", ""},
    {PolicyMinTls12201907, "Policy-Min-TLS-1-2-2019-07", ""},
    {PolicyMinTls12Pfs202310, "Policy-Min-TLS-1-2-PFS-2023-10", ""},
    {PolicyMinTls12Rfc9151Fips202408, "Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08", ""},
    {PolicyMinTls12FipsPq202610, "Policy-Min-TLS-1-2-FIPS-PQ-2026-10", ""},
  )

  # A tag (key-value pair) for an Amazon OpenSearch Service resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key. Tag keys must be unique for the domain to which they are
    # attached.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value assigned to the corresponding tag key. Tag values can be
    # null and don't have to be unique in a tag set. For example, you can
    # have a key value pair in a tag set of `project : Trinity` and
    # `cost-center : Trinity`
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling. Reduce the frequency
  # of your requests and try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # The unit of a maintenance schedule duration. Valid value is `HOUR`.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::TimeUnit, TimeUnit,
    {Hours, "HOURS", ""},
  )

  # The split of search traffic between the primary and cloned clusters.
  class TrafficPercents
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The percentage of search traffic sent to the primary cluster.
    member primary_read_traffic_percent : ::Int32, "PrimaryReadTrafficPercent", default: 0, required: true

    # **Required.**
    # The percentage of search traffic sent to the cloned cluster.
    member clone_read_traffic_percent : ::Int32, "CloneReadTrafficPercent", default: 0, required: true

    define_shape_methods
  end

  # The traffic split and status for a cloned blue/green upgrade.
  class TrafficSplitOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The traffic split currently in effect.
    member current : AWS::OpenSearch::TrafficPercents, "Current", required: true

    # **Required.**
    # The requested traffic split.
    member target : AWS::OpenSearch::TrafficPercents, "Target", required: true

    # **Required.**
    # The status of the traffic shift.
    member status : (AWS::OpenSearch::TrafficSplitStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::TrafficSplitStatus, required: true

    define_shape_methods
  end

  # The traffic shift to perform for a cloned blue/green upgrade.
  class TrafficSplitRequestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The traffic shifting strategy. The only valid value is
    # `ShiftReadTrafficPercent`.
    member strategy : (AWS::OpenSearch::TrafficStrategy | ::String), "Strategy", converter: AWS::OpenSearch::Converters::TrafficStrategy, required: true

    # **Required.**
    # The percentage of search traffic, from 0 to 100, to send to the cloned
    # cluster. The rest goes to the primary cluster.
    member clone_read_traffic_percent : ::Int32, "CloneReadTrafficPercent", default: 0, required: true

    define_shape_methods
  end

  # The status of a traffic shift.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::TrafficSplitStatus, TrafficSplitStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # The strategy used to shift traffic between the primary and cloned
  # clusters.
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::TrafficStrategy, TrafficStrategy,
    {ShiftReadTrafficPercent, "ShiftReadTrafficPercent", ""},
  )

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the OpenSearch application to be updated.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :label, wire: "id"}

    # The data sources to associate with the OpenSearch application.
    member data_sources : ::Array(AWS::OpenSearch::DataSource), "dataSources"

    # The configuration settings to modify for the OpenSearch application.
    member app_configs : ::Array(AWS::OpenSearch::AppConfig), "appConfigs"

    # Configuration settings for integrating IAM Identity Center with the
    # OpenSearch application.
    member iam_identity_center_options : AWS::OpenSearch::IamIdentityCenterOptionsInput, "iamIdentityCenterOptions"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the updated OpenSearch application.
    member id : ::String, "id"

    # The name of the updated OpenSearch application.
    member name : ::String, "name"

    member arn : ::String, "arn"

    # The data sources associated with the updated OpenSearch application.
    member data_sources : ::Array(AWS::OpenSearch::DataSource), "dataSources"

    # The IAM Identity Center configuration for the updated OpenSearch
    # application.
    member iam_identity_center_options : AWS::OpenSearch::IamIdentityCenterOptions, "iamIdentityCenterOptions"

    # The configuration settings for the updated OpenSearch application.
    member app_configs : ::Array(AWS::OpenSearch::AppConfig), "appConfigs"

    # The timestamp when the OpenSearch application was originally created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the OpenSearch application was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Container for the request parameters to the `UpdateClone` operation.
  class UpdateCloneRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that has a cloned blue/green upgrade in
    # progress.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Shifts a percentage of search traffic from the primary cluster to the
    # cloned cluster.
    member traffic_split_options : AWS::OpenSearch::TrafficSplitRequestOptions, "TrafficSplitOptions"

    # Cuts the domain over to the cloned cluster or back to the primary
    # cluster.
    member cutover_options : AWS::OpenSearch::CutoverRequestOptions, "CutoverOptions"

    # Changes the retention period, or ends it after cutover completes.
    member retention_options : AWS::OpenSearch::RetentionOptions::Type, "RetentionOptions", converter: AWS::OpenSearch::RetentionOptions

    define_shape_methods
  end

  # Container for the response returned by the `UpdateClone` operation.
  class UpdateCloneResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The unique identifier of the configuration change. Use it with
    # `DescribeDomainChangeProgress` to track the change.
    member change_id : ::String, "ChangeId", required: true

    # The requested cutover target and the status of the cutover.
    member cutover_options : AWS::OpenSearch::CutoverOptions, "CutoverOptions"

    # The current and requested traffic split, and the status of the traffic
    # shift.
    member traffic_split_options : AWS::OpenSearch::TrafficSplitOptions, "TrafficSplitOptions"

    # The retention settings for the upgrade.
    member retention_options : AWS::OpenSearch::RetentionOptions::Type, "RetentionOptions", converter: AWS::OpenSearch::RetentionOptions

    define_shape_methods
  end

  # Container for the parameters to the `UpdateDataSource` operation.
  class UpdateDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the data source to modify.
    member name : ::String, "Name", ignore_serialize: true, required: true, http: {location: :label, wire: "Name"}

    # **Required.**
    # The type of data source.
    member data_source_type : AWS::OpenSearch::DataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DataSourceType, required: true

    # A new description of the data source.
    member description : ::String, "Description"

    # The status of the data source update.
    member status : (AWS::OpenSearch::DataSourceStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::DataSourceStatus

    define_shape_methods
  end

  # The result of an `UpdateDataSource` operation.
  class UpdateDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message associated with the updated data source.
    member message : ::String, "Message"

    define_shape_methods
  end

  class UpdateDirectQueryDataSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique, user-defined label to identify the data source within your
    # OpenSearch Service environment.
    member data_source_name : ::String, "DataSourceName", ignore_serialize: true, required: true, http: {location: :label, wire: "DataSourceName"}

    # **Required.**
    # The supported Amazon Web Services service that you want to use as the
    # source for direct queries in OpenSearch Service.
    member data_source_type : AWS::OpenSearch::DirectQueryDataSourceType::Type, "DataSourceType", converter: AWS::OpenSearch::DirectQueryDataSourceType, required: true

    # An optional text field for providing additional context and details
    # about the data source.
    member description : ::String, "Description"

    # An optional list of Amazon Resource Names (ARNs) for the OpenSearch
    # collections that are associated with the direct query data source.
    # This field is required for CloudWatchLogs and SecurityLake datasource
    # types.
    member open_search_arns : ::Array(::String), "OpenSearchArns"

    # An optional IAM access policy document that defines the updated
    # permissions for accessing the direct query data source. The policy
    # document must be in valid JSON format and follow IAM policy syntax. If
    # not specified, the existing access policy if present remains
    # unchanged.
    member data_source_access_policy : ::String, "DataSourceAccessPolicy"

    define_shape_methods
  end

  class UpdateDirectQueryDataSourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique, system-generated identifier that represents the data
    # source.
    member data_source_arn : ::String, "DataSourceArn"

    define_shape_methods
  end

  # Container for the request parameters to the `UpdateDomain` operation.
  class UpdateDomainConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that you're updating.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Changes that you want to make to the cluster configuration, such as
    # the instance type and number of EC2 instances.
    member cluster_config : AWS::OpenSearch::ClusterConfig, "ClusterConfig"

    # The type and size of the EBS volume to attach to instances in the
    # domain.
    member ebs_options : AWS::OpenSearch::EBSOptions, "EBSOptions"

    # Option to set the time, in UTC format, for the daily automated
    # snapshot. Default value is `0` hours.
    member snapshot_options : AWS::OpenSearch::SnapshotOptions, "SnapshotOptions"

    # Options to specify the subnets and security groups for a VPC endpoint.
    # For more information, see [Launching your Amazon OpenSearch Service
    # domains using a
    # VPC](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html).
    member vpc_options : AWS::OpenSearch::VPCOptions, "VPCOptions"

    # Key-value pairs to configure Amazon Cognito authentication for
    # OpenSearch Dashboards.
    member cognito_options : AWS::OpenSearch::CognitoOptions, "CognitoOptions"

    # Key-value pairs to specify advanced configuration options. The
    # following key-value pairs are supported:
    #
    # - `"rest.action.multi.allow_explicit_index": "true" | "false"` - Note
    #   the use of a string rather than a boolean. Specifies whether
    #   explicit references to indexes are allowed inside the body of HTTP
    #   requests. If you want to configure access policies for domain
    #   sub-resources, such as specific indexes and domain APIs, you must
    #   disable this property. Default is true.
    # - `"indices.fielddata.cache.size": "80"` - Note the use of a string
    #   rather than a boolean. Specifies the percentage of heap space
    #   allocated to field data. Default is unbounded.
    # - `"indices.query.bool.max_clause_count": "1024"` - Note the use of a
    #   string rather than a boolean. Specifies the maximum number of
    #   clauses allowed in a Lucene boolean query. Default is 1,024. Queries
    #   with more than the permitted number of clauses result in a
    #   `TooManyClauses` error.
    #
    # For more information, see [Advanced cluster
    # parameters](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/createupdatedomains.html#createdomain-configure-advanced-options).
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Identity and Access Management (IAM) access policy as a JSON-formatted
    # string.
    member access_policies : ::String, "AccessPolicies"

    # Specify either dual stack or IPv4 as your IP address type. Dual stack
    # allows you to share domain resources across IPv4 and IPv6 address
    # types, and is the recommended option. If your IP address type is
    # currently set to dual stack, you can't change it.
    member ip_address_type : (AWS::OpenSearch::IPAddressType | ::String), "IPAddressType", converter: AWS::OpenSearch::Converters::IPAddressType

    # Options to publish OpenSearch logs to Amazon CloudWatch Logs.
    member log_publishing_options : ::Hash((AWS::OpenSearch::LogType | ::String), AWS::OpenSearch::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::OpenSearch::LogType, AWS::JSON::IdentityConverter(AWS::OpenSearch::LogPublishingOption))

    # Options for publishing the domain's data to a data catalog, such as a
    # service-managed Amazon S3 Tables catalog.
    member catalog_options : AWS::OpenSearch::CatalogOptions, "CatalogOptions"

    # Encryption at rest options for the domain.
    member encryption_at_rest_options : AWS::OpenSearch::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Additional options for the domain endpoint, such as whether to require
    # HTTPS for all traffic.
    member domain_endpoint_options : AWS::OpenSearch::DomainEndpointOptions, "DomainEndpointOptions"

    # Node-to-node encryption options for the domain.
    member node_to_node_encryption_options : AWS::OpenSearch::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Options for fine-grained access control.
    member advanced_security_options : AWS::OpenSearch::AdvancedSecurityOptionsInput, "AdvancedSecurityOptions"

    member identity_center_options : AWS::OpenSearch::IdentityCenterOptionsInput, "IdentityCenterOptions"

    # Options for Auto-Tune.
    member auto_tune_options : AWS::OpenSearch::AutoTuneOptions, "AutoTuneOptions"

    # This flag, when set to True, specifies whether the `UpdateDomain`
    # request should return the results of a dry run analysis without
    # actually applying the change. A dry run determines what type of
    # deployment the update will cause.
    member dry_run : ::Bool, "DryRun"

    # The type of dry run to perform.
    #
    # - `Basic` only returns the type of deployment (blue/green or dynamic)
    #   that the update will cause.
    # - `Verbose` runs an additional check to validate the changes you're
    #   making. For more information, see [Validating a domain
    #   update](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#validation-check).
    member dry_run_mode : (AWS::OpenSearch::DryRunMode | ::String), "DryRunMode", converter: AWS::OpenSearch::Converters::DryRunMode

    # Off-peak window options for the domain.
    member off_peak_window_options : AWS::OpenSearch::OffPeakWindowOptions, "OffPeakWindowOptions"

    # Service software update options for the domain.
    member software_update_options : AWS::OpenSearch::SoftwareUpdateOptions, "SoftwareUpdateOptions"

    # Options for all machine learning features for the specified domain.
    member aiml_options : AWS::OpenSearch::AIMLOptionsInput, "AIMLOptions"

    # Specifies the deployment strategy options for the domain.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOptions, "DeploymentStrategyOptions"

    # Specifies the automated snapshot pause options for the domain.
    #
    # **Important:**
    #
    # Suspending snapshots reduces data protection. You cannot restore your
    # domain to points in time when snapshots are suspended. Use this
    # feature only for short-term operational needs such as migrations or
    # maintenance windows.
    #
    # Maximum suspension duration: 3 days.
    member automated_snapshot_pause_options : AWS::OpenSearch::AutomatedSnapshotPauseRequestOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain. For valid values, see
    # `DomainUseCase`.
    member use_case : (AWS::OpenSearch::DomainUseCase | ::String), "UseCase", converter: AWS::OpenSearch::Converters::DomainUseCase

    # The engine mode for the domain. The engine mode can't be changed after
    # the domain is created. For valid values, see `EngineMode`.
    member engine_mode : (AWS::OpenSearch::EngineMode | ::String), "EngineMode", converter: AWS::OpenSearch::Converters::EngineMode

    # A list of advisory warning codes to accept for this configuration
    # change. By default, any advisory warning blocks the change. Include
    # the code of each warning you want to accept so the change can proceed.
    # You can find warning codes in the `ValidationFailures` list returned
    # by `DescribeDomainChangeProgress` and `DescribeDryRunProgress`.
    # Critical validation failures cannot be accepted and always block the
    # change. If you omit this parameter or pass an empty list, all warnings
    # block the change. For more information, see [Validating a domain
    # update](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/managedomains-configuration-changes#validation-check).
    member accepted_warnings : ::Array(::String), "AcceptedWarnings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", cluster_config="
      @cluster_config.inspect(io)
      io << ", ebs_options="
      @ebs_options.inspect(io)
      io << ", snapshot_options="
      @snapshot_options.inspect(io)
      io << ", vpc_options="
      @vpc_options.inspect(io)
      io << ", cognito_options="
      @cognito_options.inspect(io)
      io << ", advanced_options="
      @advanced_options.inspect(io)
      io << ", access_policies="
      @access_policies.inspect(io)
      io << ", ip_address_type="
      @ip_address_type.inspect(io)
      io << ", log_publishing_options="
      @log_publishing_options.inspect(io)
      io << ", catalog_options="
      @catalog_options.inspect(io)
      io << ", encryption_at_rest_options="
      @encryption_at_rest_options.inspect(io)
      io << ", domain_endpoint_options="
      @domain_endpoint_options.inspect(io)
      io << ", node_to_node_encryption_options="
      @node_to_node_encryption_options.inspect(io)
      io << ", advanced_security_options="
      io << "[REDACTED]"
      io << ", identity_center_options="
      @identity_center_options.inspect(io)
      io << ", auto_tune_options="
      @auto_tune_options.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
      io << ", dry_run_mode="
      @dry_run_mode.inspect(io)
      io << ", off_peak_window_options="
      @off_peak_window_options.inspect(io)
      io << ", software_update_options="
      @software_update_options.inspect(io)
      io << ", aiml_options="
      @aiml_options.inspect(io)
      io << ", deployment_strategy_options="
      @deployment_strategy_options.inspect(io)
      io << ", automated_snapshot_pause_options="
      @automated_snapshot_pause_options.inspect(io)
      io << ", use_case="
      @use_case.inspect(io)
      io << ", engine_mode="
      @engine_mode.inspect(io)
      io << ", accepted_warnings="
      @accepted_warnings.inspect(io)
      io << ">"
    end
  end

  # The results of an `UpdateDomain` request. Contains the status of the
  # domain being updated.
  class UpdateDomainConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the updated domain.
    member domain_config : AWS::OpenSearch::DomainConfig, "DomainConfig", required: true

    # Results of the dry run performed in the update domain request.
    member dry_run_results : AWS::OpenSearch::DryRunResults, "DryRunResults"

    # The status of the dry run being performed on the domain, if any.
    member dry_run_progress_status : AWS::OpenSearch::DryRunProgressStatus, "DryRunProgressStatus"

    define_shape_methods
  end

  class UpdateIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The name of the index to update.
    member index_name : ::String, "IndexName", ignore_serialize: true, required: true, http: {location: :label, wire: "IndexName"}

    # **Required.**
    # The updated JSON schema for the index including any changes to
    # mappings, settings, and semantic enrichment configuration.
    member index_schema : ::AWS::Document, "IndexSchema", required: true

    define_shape_methods
  end

  class UpdateIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the index update operation.
    member status : (AWS::OpenSearch::IndexStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::IndexStatus, required: true

    define_shape_methods
  end

  # Container for request parameters to the `UpdatePackage` operation.
  class UpdatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the package.
    member package_id : ::String, "PackageID", required: true

    # **Required.**
    # Amazon S3 bucket and key for the package.
    member package_source : AWS::OpenSearch::PackageSource, "PackageSource", required: true

    # A new description of the package.
    member package_description : ::String, "PackageDescription"

    # Commit message for the updated file, which is shown as part of
    # `GetPackageVersionHistoryResponse`.
    member commit_message : ::String, "CommitMessage"

    # The updated configuration details for a package.
    member package_configuration : AWS::OpenSearch::PackageConfiguration, "PackageConfiguration"

    # Encryption options for a package.
    member package_encryption_options : AWS::OpenSearch::PackageEncryptionOptions, "PackageEncryptionOptions"

    define_shape_methods
  end

  # Container for the response returned by the `UpdatePackage` operation.
  class UpdatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a package.
    member package_details : AWS::OpenSearch::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  class UpdatePackageScopeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ID of the package whose scope is being updated.
    member package_id : ::String, "PackageID", required: true

    # **Required.**
    # The operation to perform on the package scope (e.g.,
    # add/remove/override users).
    member operation : (AWS::OpenSearch::PackageScopeOperationEnum | ::String), "Operation", converter: AWS::OpenSearch::Converters::PackageScopeOperationEnum, required: true

    # **Required.**
    # List of users to be added or removed from the package scope.
    member package_user_list : ::Array(::String), "PackageUserList", required: true

    define_shape_methods
  end

  class UpdatePackageScopeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the package whose scope was updated.
    member package_id : ::String, "PackageID"

    # The operation that was performed on the package scope.
    member operation : (AWS::OpenSearch::PackageScopeOperationEnum | ::String), "Operation", converter: AWS::OpenSearch::Converters::PackageScopeOperationEnum

    # List of users who have access to the package after the scope update.
    member package_user_list : ::Array(::String), "PackageUserList"

    define_shape_methods
  end

  class UpdateScheduledActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain to reschedule an action for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The unique identifier of the action to reschedule. To retrieve this
    # ID, send a
    # [ListScheduledActions](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_ListScheduledActions.html)
    # request.
    member action_id : ::String, "ActionID", required: true

    # **Required.**
    # The type of action to reschedule. Can be one of
    # `SERVICE_SOFTWARE_UPDATE`, `JVM_HEAP_SIZE_TUNING`, or
    # `JVM_YOUNG_GEN_TUNING`. To retrieve this value, send a
    # [ListScheduledActions](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_ListScheduledActions.html)
    # request.
    member action_type : (AWS::OpenSearch::ActionType | ::String), "ActionType", converter: AWS::OpenSearch::Converters::ActionType, required: true

    # **Required.**
    # When to schedule the action.
    #
    # - `NOW` - Immediately schedules the update to happen in the current
    #   hour if there's capacity available.
    # - `TIMESTAMP` - Lets you specify a custom date and time to apply the
    #   update. If you specify this value, you must also provide a value for
    #   `DesiredStartTime`.
    # - `OFF_PEAK_WINDOW` - Marks the action to be picked up during an
    #   upcoming off-peak window. There's no guarantee that the change will
    #   be implemented during the next immediate window. Depending on
    #   capacity, it might happen in subsequent days.
    member schedule_at : (AWS::OpenSearch::ScheduleAt | ::String), "ScheduleAt", converter: AWS::OpenSearch::Converters::ScheduleAt, required: true

    # The time to implement the change, in Coordinated Universal Time (UTC).
    # Only specify this parameter if you set `ScheduleAt` to `TIMESTAMP`.
    member desired_start_time : ::Int64, "DesiredStartTime"

    define_shape_methods
  end

  class UpdateScheduledActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the rescheduled action.
    member scheduled_action : AWS::OpenSearch::ScheduledAction, "ScheduledAction"

    define_shape_methods
  end

  class UpdateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId", required: true

    # **Required.**
    # The security groups and/or subnets to add, remove, or modify.
    member vpc_options : AWS::OpenSearch::VPCOptions, "VpcOptions", required: true

    define_shape_methods
  end

  class UpdateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint to be updated.
    member vpc_endpoint : AWS::OpenSearch::VpcEndpoint, "VpcEndpoint", required: true

    define_shape_methods
  end

  # Container for the request parameters to the `UpgradeDomain` operation.
  class UpgradeDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the OpenSearch Service domain that you want to upgrade.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # OpenSearch or Elasticsearch version to which you want to upgrade, in
    # the format Opensearch_X.Y or Elasticsearch_X.Y.
    member target_version : ::String, "TargetVersion", required: true

    # When true, indicates that an upgrade eligibility check needs to be
    # performed. Does not actually perform the upgrade.
    member perform_check_only : ::Bool, "PerformCheckOnly"

    # Only supports the `override_main_response_version` parameter and not
    # other advanced options. You can only include this option when
    # upgrading to an OpenSearch version. Specifies whether the domain
    # reports its version as 7.10 so that it continues to work with
    # Elasticsearch OSS clients and plugins.
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Overrides the deployment strategy for this upgrade. To run a cloned
    # blue/green upgrade, set `DeploymentStrategy` to `ClonedBlueGreen`.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOverrideOptions, "DeploymentStrategyOptions"

    define_shape_methods
  end

  # Container for the response returned by `UpgradeDomain` operation.
  class UpgradeDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the domain upgrade.
    member upgrade_id : ::String, "UpgradeId"

    # The name of the domain that was upgraded.
    member domain_name : ::String, "DomainName"

    # OpenSearch or Elasticsearch version that the domain was upgraded to.
    member target_version : ::String, "TargetVersion"

    # When true, indicates that an upgrade eligibility check was performed.
    member perform_check_only : ::Bool, "PerformCheckOnly"

    # The advanced options configuration for the domain.
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # The deployment strategy override used for the upgrade.
    member deployment_strategy_options : AWS::OpenSearch::DeploymentStrategyOverrideOptions, "DeploymentStrategyOptions"

    # Container for information about a configuration change happening on a
    # domain.
    member change_progress_details : AWS::OpenSearch::ChangeProgressDetails, "ChangeProgressDetails"

    define_shape_methods
  end

  # History of the last 10 upgrades and upgrade eligibility checks for an
  # Amazon OpenSearch Service domain.
  class UpgradeHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that describes the upgrade.
    member upgrade_name : ::String, "UpgradeName"

    # UTC timestamp at which the upgrade API call was made, in the format
    # `yyyy-MM-ddTHH:mm:ssZ`.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the upgrade. The status can take one of the
    # following values:
    #
    # - In Progress
    # - Succeeded
    # - Succeeded with Issues
    # - Failed
    member upgrade_status : (AWS::OpenSearch::UpgradeStatus | ::String), "UpgradeStatus", converter: AWS::OpenSearch::Converters::UpgradeStatus

    # A list of each step performed as part of a specific upgrade or upgrade
    # eligibility check.
    member steps_list : ::Array(AWS::OpenSearch::UpgradeStepItem), "StepsList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::UpgradeStatus, UpgradeStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {SucceededWithIssues, "SUCCEEDED_WITH_ISSUES", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::UpgradeStep, UpgradeStep,
    {PreUpgradeCheck, "PRE_UPGRADE_CHECK", ""},
    {Snapshot, "SNAPSHOT", ""},
    {Upgrade, "UPGRADE", ""},
  )

  # Represents a single step of an upgrade or upgrade eligibility check
  # workflow.
  class UpgradeStepItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One of three steps that an upgrade or upgrade eligibility check goes
    # through:
    #
    # - PreUpgradeCheck
    # - Snapshot
    # - Upgrade
    member upgrade_step : (AWS::OpenSearch::UpgradeStep | ::String), "UpgradeStep", converter: AWS::OpenSearch::Converters::UpgradeStep

    # The current status of the upgrade. The status can take one of the
    # following values:
    #
    # - In Progress
    # - Succeeded
    # - Succeeded with Issues
    # - Failed
    member upgrade_step_status : (AWS::OpenSearch::UpgradeStatus | ::String), "UpgradeStepStatus", converter: AWS::OpenSearch::Converters::UpgradeStatus

    # A list of strings containing detailed information about the errors
    # encountered in a particular step.
    member issues : ::Array(::String), "Issues"

    # The floating point value representing the progress percentage of a
    # particular step.
    member progress_percent : ::Float64, "ProgressPercent", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The status of the use case for the domain.
  class UseCaseStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The use case configured for the domain.
    member options : (AWS::OpenSearch::DomainUseCase | ::String), "Options", converter: AWS::OpenSearch::Converters::DomainUseCase, required: true

    # **Required.**
    # The current status of the use case for the domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Information about the subnets and security groups for an Amazon
  # OpenSearch Service domain provisioned within a virtual private cloud
  # (VPC). For more information, see [Launching your Amazon OpenSearch
  # Service domains using a
  # VPC](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html).
  # This information only exists if the domain was created with
  # `VPCOptions`.
  class VPCDerivedInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for your VPC. Amazon VPC generates this value when you create a
    # VPC.
    member vpc_id : ::String, "VPCId"

    # A list of subnet IDs associated with the VPC endpoints for the domain.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The list of Availability Zones associated with the VPC subnets.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # The list of security group IDs associated with the VPC endpoints for
    # the domain.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Indicates whether egress traffic from the domain is routed through the
    # customer VPC. When `true`, outbound traffic flows through the VPC.
    # When `false`, outbound traffic goes through the public internet.
    member egress_enabled : ::Bool, "EgressEnabled"

    define_shape_methods
  end

  # Status of the VPC options for a specified domain.
  class VPCDerivedInfoStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The VPC options for the specified domain.
    member options : AWS::OpenSearch::VPCDerivedInfo, "Options", required: true

    # **Required.**
    # The status of the VPC options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Options to specify the subnets and security groups for an Amazon
  # OpenSearch Service VPC endpoint. For more information, see [Launching
  # your Amazon OpenSearch Service domains using a
  # VPC](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/vpc.html).
  class VPCOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of subnet IDs associated with the VPC endpoints for the domain.
    # If your domain uses multiple Availability Zones, you need to provide
    # two subnet IDs, one per zone. Otherwise, provide only one.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The list of security group IDs associated with the VPC endpoints for
    # the domain. If you do not provide a security group ID, OpenSearch
    # Service uses the default security group for the VPC.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # Controls whether egress traffic from the domain is routed through the
    # customer VPC. When `true`, outbound traffic flows through the VPC.
    # When `false`, outbound traffic goes through the public internet.
    member egress_enabled : ::Bool, "EgressEnabled"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for accessing or deleting a resource that doesn't exist.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # A validation failure that occurred as the result of a pre-update
  # validation check (verbose dry run) on a domain.
  class ValidationFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code of the failure.
    member code : ::String, "Code"

    # A message corresponding to the failure.
    member message : ::String, "Message"

    # The severity of the validation failure.
    member severity : (AWS::OpenSearch::ValidationFailureSeverity | ::String), "Severity", converter: AWS::OpenSearch::Converters::ValidationFailureSeverity

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ValidationFailureSeverity, ValidationFailureSeverity,
    {Critical, "Critical", ""},
    {Warning, "Warning", ""},
  )

  # The status of the the OpenSearch or Elasticsearch version options for
  # the specified Amazon OpenSearch Service domain.
  class VersionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OpenSearch or Elasticsearch version for the specified domain.
    member options : ::String, "Options", required: true

    # **Required.**
    # The status of the version options for the specified domain.
    member status : AWS::OpenSearch::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The type of EBS volume that a domain uses. For more information, see
  # [Configuring EBS-based
  # storage](https://docs.aws.amazon.com/opensearch-service/latest/developerguide/opensearch-createupdatedomains.html#opensearch-createdomain-configure-ebs).
  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::VolumeType, VolumeType,
    {Standard, "standard", ""},
    {Gp2, "gp2", ""},
    {Io1, "io1", ""},
    {Gp3, "gp3", ""},
  )

  # The connection endpoint for connecting to an Amazon OpenSearch Service
  # domain through a proxy.
  class VpcEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The creator of the endpoint.
    member vpc_endpoint_owner : ::String, "VpcEndpointOwner"

    # The Amazon Resource Name (ARN) of the domain associated with the
    # endpoint.
    member domain_arn : ::String, "DomainArn"

    # Options to specify the subnets and security groups for an Amazon
    # OpenSearch Service VPC endpoint.
    member vpc_options : AWS::OpenSearch::VPCDerivedInfo, "VpcOptions"

    # The current status of the endpoint.
    member status : (AWS::OpenSearch::VpcEndpointStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::VpcEndpointStatus

    # The connection endpoint ID for connecting to the domain.
    member endpoint : ::String, "Endpoint"

    define_shape_methods
  end

  # Error information when attempting to describe an Amazon OpenSearch
  # Service-managed VPC endpoint.
  class VpcEndpointError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The code associated with the error.
    member error_code : (AWS::OpenSearch::VpcEndpointErrorCode | ::String), "ErrorCode", converter: AWS::OpenSearch::Converters::VpcEndpointErrorCode

    # A message describing the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::VpcEndpointErrorCode, VpcEndpointErrorCode,
    {EndpointNotFound, "ENDPOINT_NOT_FOUND", ""},
    {ServerError, "SERVER_ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::VpcEndpointStatus, VpcEndpointStatus,
    {Creating, "CREATING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary information for an Amazon OpenSearch Service-managed VPC
  # endpoint.
  class VpcEndpointSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the endpoint.
    member vpc_endpoint_id : ::String, "VpcEndpointId"

    # The creator of the endpoint.
    member vpc_endpoint_owner : ::String, "VpcEndpointOwner"

    # The Amazon Resource Name (ARN) of the domain associated with the
    # endpoint.
    member domain_arn : ::String, "DomainArn"

    # The current status of the endpoint.
    member status : (AWS::OpenSearch::VpcEndpointStatus | ::String), "Status", converter: AWS::OpenSearch::Converters::VpcEndpointStatus

    define_shape_methods
  end

  # The desired start time for an [off-peak maintenance
  # window](https://docs.aws.amazon.com/opensearch-service/latest/APIReference/API_OffPeakWindow.html).
  class WindowStartTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start hour of the window in Coordinated Universal Time (UTC),
    # using 24-hour time. For example, `17` refers to 5:00 P.M. UTC.
    member hours : ::Int64, "Hours", default: 0_i64, required: true

    # **Required.**
    # The start minute of the window, in UTC.
    member minutes : ::Int64, "Minutes", default: 0_i64, required: true

    define_shape_methods
  end

  # Configuration for creating a new workspace when attaching a data source
  # to an OpenSearch application. The workspace is created after the data
  # source is successfully attached.
  class WorkspaceConfigurationInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workspace to create. Must be between 1 and 40
    # characters and can contain alphanumeric characters, parentheses,
    # brackets, hyphens, underscores, and spaces.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of workspace to create, which determines the use-case
    # features enabled for the workspace. Valid values are `OBSERVABILITY`,
    # `SECURITY_ANALYTICS`, and `SEARCH`.
    member workspace_type : ::String, "workspaceType", required: true

    define_shape_methods
  end

  # The zone awareness configuration for an Amazon OpenSearch Service
  # domain.
  class ZoneAwarenessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If you enabled multiple Availability Zones, this value is the number
    # of zones that you want the domain to use. Valid values are `2` and
    # `3`. If your domain is provisioned within a VPC, this value be equal
    # to number of subnets.
    member availability_zone_count : ::Int32, "AvailabilityZoneCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::OpenSearch::ZoneStatus, ZoneStatus,
    {Active, "Active", ""},
    {StandBy, "StandBy", ""},
    {NotAvailable, "NotAvailable", ""},
  )
end
