require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ElasticsearchService
  # Container for the parameters to the
  # `AcceptInboundCrossClusterSearchConnection` operation.
  class AcceptInboundCrossClusterSearchConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the inbound connection that you want to accept.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CrossClusterSearchConnectionId"}

    define_shape_methods
  end

  # The result of a `AcceptInboundCrossClusterSearchConnection` operation.
  # Contains details of accepted inbound connection.
  class AcceptInboundCrossClusterSearchConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `InboundCrossClusterSearchConnection` of accepted
    # inbound connection.
    member cross_cluster_search_connection : AWS::ElasticsearchService::InboundCrossClusterSearchConnection, "CrossClusterSearchConnection"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occurred because user does not have permissions to access the
  # resource. Returns HTTP status code 403.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The configured access rules for the domain's document and search
  # endpoints, and the current status of those rules.
  class AccessPoliciesStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access policy configured for the Elasticsearch domain. Access
    # policies may be resource-based, IP-based, or IAM-based. See
    # [Configuring Access
    # Policies](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-access-policies)for
    # more information.
    member options : ::String, "Options", required: true

    # **Required.**
    # The status of the access policy for the Elasticsearch domain. See
    # `OptionStatus` for the status information that's included.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for the parameters to the `AddTags` operation. Specify the
  # tags that you want to attach to the Elasticsearch domain.
  class AddTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the `ARN` for which you want to add the tags.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # List of `Tag` that need to be added for the Elasticsearch domain.
    member tag_list : ::Array(AWS::ElasticsearchService::Tag), "TagList", required: true

    define_shape_methods
  end

  # List of limits that are specific to a given InstanceType and for each of
  # it's `InstanceRole` .
  class AdditionalLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of Additional Limit is specific to a given InstanceType and for
    # each of it's `InstanceRole` etc.
    #
    # Attributes and their details:
    #
    # - MaximumNumberOfDataNodesSupported
    # - MaximumNumberOfDataNodesWithoutMasterNode
    member limit_name : ::String, "LimitName"

    # Value for given `AdditionalLimit$LimitName` .
    member limit_values : ::Array(::String), "LimitValues"

    define_shape_methods
  end

  # Status of the advanced options for the specified Elasticsearch domain.
  # Currently, the following advanced options are available:
  #
  # - Option to allow references to indices in an HTTP request body. Must be
  #   `false` when configuring access to individual sub-resources. By
  #   default, the value is `true`. See [Configuration Advanced
  #   Options](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options)
  #   for more information.
  # - Option to specify the percentage of heap space that is allocated to
  #   field data. By default, this setting is unbounded.
  #
  # For more information, see [Configuring Advanced
  # Options](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options).
  class AdvancedOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the status of advanced options for the specified
    # Elasticsearch domain.
    member options : ::Hash(::String, ::String), "Options", required: true

    # **Required.**
    # Specifies the status of `OptionStatus` for advanced options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Specifies the advanced security configuration: whether advanced security
  # is enabled, whether the internal database option is enabled.
  class AdvancedSecurityOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if advanced security is enabled.
    member enabled : ::Bool, "Enabled"

    # True if the internal user database is enabled.
    member internal_user_database_enabled : ::Bool, "InternalUserDatabaseEnabled"

    # Describes the SAML application configured for a domain.
    member saml_options : AWS::ElasticsearchService::SAMLOptionsOutput, "SAMLOptions"

    # Specifies the Anonymous Auth Disable Date when Anonymous Auth is
    # enabled.
    member anonymous_auth_disable_date : ::Time, "AnonymousAuthDisableDate", converter: AWS::JSON::EpochSecondsConverter

    # True if Anonymous auth is enabled. Anonymous auth can be enabled only
    # when AdvancedSecurity is enabled on existing domains.
    member anonymous_auth_enabled : ::Bool, "AnonymousAuthEnabled"

    define_shape_methods
  end

  # Specifies the advanced security configuration: whether advanced security
  # is enabled, whether the internal database option is enabled, master
  # username and password (if internal database is enabled), and master user
  # ARN (if IAM is enabled).
  class AdvancedSecurityOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True if advanced security is enabled.
    member enabled : ::Bool, "Enabled"

    # True if the internal user database is enabled.
    member internal_user_database_enabled : ::Bool, "InternalUserDatabaseEnabled"

    # Credentials for the master user: username and password, ARN, or both.
    member master_user_options : AWS::ElasticsearchService::MasterUserOptions, "MasterUserOptions"

    # Specifies the SAML application configuration for the domain.
    member saml_options : AWS::ElasticsearchService::SAMLOptionsInput, "SAMLOptions"

    # True if Anonymous auth is enabled. Anonymous auth can be enabled only
    # when AdvancedSecurity is enabled on existing domains.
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
      io << ", anonymous_auth_enabled="
      @anonymous_auth_enabled.inspect(io)
      io << ">"
    end
  end

  # Specifies the status of advanced security options for the specified
  # Elasticsearch domain.
  class AdvancedSecurityOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies advanced security options for the specified Elasticsearch
    # domain.
    member options : AWS::ElasticsearchService::AdvancedSecurityOptions, "Options", required: true

    # **Required.**
    # Status of the advanced security options for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for request parameters to `AssociatePackage` operation.
  class AssociatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package that you want to associate with a domain.
    # Use `DescribePackages` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # **Required.**
    # Name of the domain that you want to associate the package with.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Container for response returned by `AssociatePackage` operation.
  class AssociatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `DomainPackageDetails`
    member domain_package_details : AWS::ElasticsearchService::DomainPackageDetails, "DomainPackageDetails"

    define_shape_methods
  end

  # Container for request parameters to the `AuthorizeVpcEndpointAccess`
  # operation. Specifies the account to be permitted to manage VPC endpoints
  # against the domain.
  class AuthorizeVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain to provide access to.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The account ID to grant access to.
    member account : ::String, "Account", required: true

    define_shape_methods
  end

  # Container for response parameters to the `AuthorizeVpcEndpointAccess`
  # operation. Contains the account ID and the type of the account being
  # authorized to access the VPC endpoint.
  class AuthorizeVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the account or service that was provided access to
    # the domain.
    member authorized_principal : AWS::ElasticsearchService::AuthorizedPrincipal, "AuthorizedPrincipal", required: true

    define_shape_methods
  end

  # Information about an account or service that has access to an Amazon
  # OpenSearch Service domain through the use of an interface VPC endpoint.
  class AuthorizedPrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of principal.
    member principal_type : (AWS::ElasticsearchService::PrincipalType | ::String), "PrincipalType", converter: AWS::ElasticsearchService::Converters::PrincipalType

    # The IAM principal that is allowed access to the domain.
    member principal : ::String, "Principal"

    define_shape_methods
  end

  # Specifies Auto-Tune type and Auto-Tune action details.
  class AutoTune
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies Auto-Tune type. Valid value is SCHEDULED_ACTION.
    member auto_tune_type : (AWS::ElasticsearchService::AutoTuneType | ::String), "AutoTuneType", converter: AWS::ElasticsearchService::Converters::AutoTuneType

    # Specifies details of the Auto-Tune action. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member auto_tune_details : AWS::ElasticsearchService::AutoTuneDetails, "AutoTuneDetails"

    define_shape_methods
  end

  # Specifies the Auto-Tune desired state. Valid values are ENABLED,
  # DISABLED.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::AutoTuneDesiredState, AutoTuneDesiredState,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Specifies details of the Auto-Tune action. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  class AutoTuneDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member scheduled_auto_tune_details : AWS::ElasticsearchService::ScheduledAutoTuneDetails, "ScheduledAutoTuneDetails"

    define_shape_methods
  end

  # Specifies Auto-Tune maitenance schedule. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  class AutoTuneMaintenanceSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies timestamp at which Auto-Tune maintenance schedule start.
    member start_at : ::Time, "StartAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies maintenance schedule duration: duration value and duration
    # unit. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member duration : AWS::ElasticsearchService::Duration, "Duration"

    # Specifies cron expression for a recurring maintenance schedule. See
    # the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member cron_expression_for_recurrence : ::String, "CronExpressionForRecurrence"

    define_shape_methods
  end

  # Specifies the Auto-Tune options: the Auto-Tune desired state for the
  # domain, rollback state when disabling Auto-Tune options and list of
  # maintenance schedules.
  class AutoTuneOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the Auto-Tune desired state. Valid values are ENABLED,
    # DISABLED.
    member desired_state : (AWS::ElasticsearchService::AutoTuneDesiredState | ::String), "DesiredState", converter: AWS::ElasticsearchService::Converters::AutoTuneDesiredState

    # Specifies the rollback state while disabling Auto-Tune for the domain.
    # Valid values are NO_ROLLBACK, DEFAULT_ROLLBACK.
    member rollback_on_disable : (AWS::ElasticsearchService::RollbackOnDisable | ::String), "RollbackOnDisable", converter: AWS::ElasticsearchService::Converters::RollbackOnDisable

    # Specifies list of maitenance schedules. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member maintenance_schedules : ::Array(AWS::ElasticsearchService::AutoTuneMaintenanceSchedule), "MaintenanceSchedules"

    define_shape_methods
  end

  # Specifies the Auto-Tune options: the Auto-Tune desired state for the
  # domain and list of maintenance schedules.
  class AutoTuneOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the Auto-Tune desired state. Valid values are ENABLED,
    # DISABLED.
    member desired_state : (AWS::ElasticsearchService::AutoTuneDesiredState | ::String), "DesiredState", converter: AWS::ElasticsearchService::Converters::AutoTuneDesiredState

    # Specifies list of maitenance schedules. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member maintenance_schedules : ::Array(AWS::ElasticsearchService::AutoTuneMaintenanceSchedule), "MaintenanceSchedules"

    define_shape_methods
  end

  # Specifies the Auto-Tune options: the Auto-Tune desired state for the
  # domain and list of maintenance schedules.
  class AutoTuneOptionsOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `AutoTuneState` for the Elasticsearch domain.
    member state : (AWS::ElasticsearchService::AutoTuneState | ::String), "State", converter: AWS::ElasticsearchService::Converters::AutoTuneState

    # Specifies the error message while enabling or disabling the Auto-Tune.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Specifies the status of Auto-Tune options for the specified
  # Elasticsearch domain.
  class AutoTuneOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies Auto-Tune options for the specified Elasticsearch domain.
    member options : AWS::ElasticsearchService::AutoTuneOptions, "Options"

    # Specifies Status of the Auto-Tune options for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::AutoTuneStatus, "Status"

    define_shape_methods
  end

  # Specifies the Auto-Tune state for the Elasticsearch domain. For valid
  # states see the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html).
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::AutoTuneState, AutoTuneState,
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

  # Provides the current status of the Auto-Tune options.
  class AutoTuneStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Timestamp which tells Auto-Tune options creation date .
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp which tells Auto-Tune options last updated time.
    member update_date : ::Time, "UpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies the `AutoTuneState` for the Elasticsearch domain.
    member state : (AWS::ElasticsearchService::AutoTuneState | ::String), "State", converter: AWS::ElasticsearchService::Converters::AutoTuneState, required: true

    # Specifies the Auto-Tune options latest version.
    member update_version : ::Int32, "UpdateVersion", default: 0

    # Specifies the error message while enabling or disabling the Auto-Tune
    # options.
    member error_message : ::String, "ErrorMessage"

    # Indicates whether the Elasticsearch domain is being deleted.
    member pending_deletion : ::Bool, "PendingDeletion"

    define_shape_methods
  end

  # Specifies Auto-Tune type. Valid value is SCHEDULED_ACTION.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::AutoTuneType, AutoTuneType,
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
    member state : (AWS::ElasticsearchService::PauseState | ::String), "State", converter: AWS::ElasticsearchService::Converters::PauseState

    define_shape_methods
  end

  # The status of automated snapshot pause options for the specified
  # Elasticsearch domain.
  class AutomatedSnapshotPauseOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Automated snapshot pause options for the specified Elasticsearch
    # domain.
    member options : AWS::ElasticsearchService::AutomatedSnapshotPauseOptions, "Options", required: true

    # **Required.**
    # The current status of the automated snapshot pause options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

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

  # Container for parameters of the `CancelDomainConfigChange` operation.
  class CancelDomainConfigChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the OpenSearch Service domain configuration request to cancel.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # When set to **True**, returns the list of change IDs and properties
    # that will be cancelled without actually cancelling the change.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  # Contains the details of the cancelled domain config change.
  class CancelDomainConfigChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether or not the request was a dry run. If **True**, the changes
    # were not actually cancelled.
    member dry_run : ::Bool, "DryRun"

    # The unique identifiers of the changes that were cancelled.
    member cancelled_change_ids : ::Array(::String), "CancelledChangeIds"

    # The domain change properties that were cancelled.
    member cancelled_change_properties : ::Array(AWS::ElasticsearchService::CancelledChangeProperty), "CancelledChangeProperties"

    define_shape_methods
  end

  # Container for the parameters to the
  # `CancelElasticsearchServiceSoftwareUpdate` operation. Specifies the name
  # of the Elasticsearch domain that you wish to cancel a service software
  # update on.
  class CancelElasticsearchServiceSoftwareUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that you want to stop the latest service
    # software update on.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The result of a `CancelElasticsearchServiceSoftwareUpdate` operation.
  # Contains the status of the update.
  class CancelElasticsearchServiceSoftwareUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the Elasticsearch service software update.
    member service_software_options : AWS::ElasticsearchService::ServiceSoftwareOptions, "ServiceSoftwareOptions"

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

  # The catalog that a domain publishes to. Specify exactly one catalog type.
  module CatalogConfiguration
    module Readers
      define_variant_readers(
        {as_service_managed_s3_tables, Variants::ServiceManagedS3Tables, AWS::ElasticsearchService::ServiceManagedS3TablesCatalog},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An Amazon S3 Tables catalog that the service creates and manages for
      # the domain.
      class ServiceManagedS3Tables
        getter value : AWS::ElasticsearchService::ServiceManagedS3TablesCatalog

        def initialize(@value : AWS::ElasticsearchService::ServiceManagedS3TablesCatalog)
        end

        include Readers
        override_variant_reader(as_service_managed_s3_tables, AWS::ElasticsearchService::ServiceManagedS3TablesCatalog)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElasticsearchService::ServiceManagedS3TablesCatalog.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceManagedS3Tables | Unknown

    define_variant_factories(
      {service_managed_s3_tables, ServiceManagedS3Tables, AWS::ElasticsearchService::ServiceManagedS3TablesCatalog},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElasticsearchService::CatalogConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::ElasticsearchService::CatalogConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElasticsearchService::CatalogConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElasticsearchService::CatalogConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElasticsearchService::CatalogConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Specifies the configuration for integrating the domain with a data
  # catalog, so that the domain can publish its data as tables. The only
  # supported catalog is an Amazon S3 Tables catalog that the service
  # creates and manages for the domain.
  class CatalogOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the domain publishes data to the catalog. Accepted values true
    # or false
    member enabled : ::Bool, "Enabled", required: true

    # The catalog that the domain publishes to.
    member catalog : AWS::ElasticsearchService::CatalogConfiguration::Type, "Catalog", converter: AWS::ElasticsearchService::CatalogConfiguration

    define_shape_methods
  end

  # The configured catalog options for the domain and their current status.
  class CatalogOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The catalog options configured for the domain.
    member options : AWS::ElasticsearchService::CatalogOptions, "Options"

    # The status of the catalog options for the domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status"

    define_shape_methods
  end

  # Specifies change details of the domain configuration change.
  class ChangeProgressDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique change identifier associated with a specific domain
    # configuration change.
    member change_id : ::String, "ChangeId"

    # Contains an optional message associated with the domain configuration
    # change.
    member message : ::String, "Message"

    # The current status of the configuration change.
    member config_change_status : (AWS::ElasticsearchService::ConfigChangeStatus | ::String), "ConfigChangeStatus", converter: AWS::ElasticsearchService::Converters::ConfigChangeStatus

    # The time that the configuration change was initiated, in Universal
    # Coordinated Time (UTC).
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The last time that the configuration change was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The IAM principal who initiated the configuration change.
    member initiated_by : (AWS::ElasticsearchService::InitiatedBy | ::String), "InitiatedBy", converter: AWS::ElasticsearchService::Converters::InitiatedBy

    define_shape_methods
  end

  # A progress stage details of a specific domain configuration change.
  class ChangeProgressStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the specific progress stage.
    member name : ::String, "Name"

    # The overall status of a specific progress stage.
    member status : ::String, "Status"

    # The description of the progress stage.
    member description : ::String, "Description"

    # The last updated timestamp of the progress stage.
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

    # The overall status of the domain configuration change. This field can
    # take the following values: `PENDING`, `PROCESSING`, `COMPLETED` and
    # `FAILED`
    member status : (AWS::ElasticsearchService::OverallChangeStatus | ::String), "Status", converter: AWS::ElasticsearchService::Converters::OverallChangeStatus

    # The list of properties involved in the domain configuration change
    # that are still in pending.
    member pending_properties : ::Array(::String), "PendingProperties"

    # The list of properties involved in the domain configuration change
    # that are completed.
    member completed_properties : ::Array(::String), "CompletedProperties"

    # The total number of stages required for the configuration change.
    member total_number_of_stages : ::Int32, "TotalNumberOfStages", default: 0

    # The specific stages that the domain is going through to perform the
    # configuration change.
    member change_progress_stages : ::Array(AWS::ElasticsearchService::ChangeProgressStage), "ChangeProgressStages"

    # The current status of the configuration change.
    member config_change_status : (AWS::ElasticsearchService::ConfigChangeStatus | ::String), "ConfigChangeStatus", converter: AWS::ElasticsearchService::Converters::ConfigChangeStatus

    # The last time that the status of the configuration change was updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The IAM principal who initiated the configuration change.
    member initiated_by : (AWS::ElasticsearchService::InitiatedBy | ::String), "InitiatedBy", converter: AWS::ElasticsearchService::Converters::InitiatedBy

    # Details about a cloned blue/green upgrade, when the change is one.
    member cloned_blue_green_upgrade_details : AWS::ElasticsearchService::ClonedBlueGreenUpgradeDetails, "ClonedBlueGreenUpgradeDetails"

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
    member retention_options : AWS::ElasticsearchService::RetentionOptions::Type, "RetentionOptions", converter: AWS::ElasticsearchService::RetentionOptions

    define_shape_methods
  end

  # An action that the service takes automatically at a scheduled time
  # during a cloned blue/green upgrade.
  class ClonedBlueGreenScheduledAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The action that the service takes.
    member action : (AWS::ElasticsearchService::ClonedBlueGreenScheduledActionType | ::String), "Action", converter: AWS::ElasticsearchService::Converters::ClonedBlueGreenScheduledActionType

    # The time at which the service takes the action.
    member scheduled_time : ::Time, "ScheduledTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # `AutomaticCutoverToPrimaryCluster` cuts the domain back over to the
  # primary cluster if you haven't cut over by the scheduled time.
  # `DeletePrimaryCluster` deletes the primary cluster when the retention
  # period ends.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ClonedBlueGreenScheduledActionType, ClonedBlueGreenScheduledActionType,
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
    member traffic_split : AWS::ElasticsearchService::TrafficPercents, "TrafficSplit"

    # The action that the service takes automatically if you don't act
    # before the scheduled time.
    member scheduled_action : AWS::ElasticsearchService::ClonedBlueGreenScheduledAction, "ScheduledAction"

    # The retention period, in hours, for the cluster that you cut over
    # from.
    member retention_in_hours : ::Int32, "RetentionInHours"

    define_shape_methods
  end

  # Options to specify the Cognito user and identity pools for Kibana
  # authentication. For more information, see [Amazon Cognito Authentication
  # for
  # Kibana](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html).
  class CognitoOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the option to enable Cognito for Kibana authentication.
    member enabled : ::Bool, "Enabled"

    # Specifies the Cognito user pool ID for Kibana authentication.
    member user_pool_id : ::String, "UserPoolId"

    # Specifies the Cognito identity pool ID for Kibana authentication.
    member identity_pool_id : ::String, "IdentityPoolId"

    # Specifies the role ARN that provides Elasticsearch permissions for
    # accessing Cognito resources.
    member role_arn : ::String, "RoleArn"

    define_shape_methods
  end

  # Status of the Cognito options for the specified Elasticsearch domain.
  class CognitoOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the Cognito options for the specified Elasticsearch domain.
    member options : AWS::ElasticsearchService::CognitoOptions, "Options", required: true

    # **Required.**
    # Specifies the status of the Cognito options for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Specifies the configuration for cold storage options such as enabled
  class ColdStorageOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Enable cold storage option. Accepted values true or false
    member enabled : ::Bool, "Enabled", required: true

    define_shape_methods
  end

  # A map from an `ElasticsearchVersion` to a list of compatible
  # `ElasticsearchVersion` s to which the domain can be upgraded.
  class CompatibleVersionsMap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current version of Elasticsearch on which a domain is.
    member source_version : ::String, "SourceVersion"

    member target_versions : ::Array(::String), "TargetVersions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ConfigChangeStatus, ConfigChangeStatus,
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
  # is currently in use. Returns HTTP status code 409.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateElasticsearchDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Elasticsearch domain that you are creating. Domain
    # names are unique across the domains owned by an account within an AWS
    # region. Domain names must start with a lowercase letter and can
    # contain the following characters: a-z (lowercase), 0-9, and -
    # (hyphen).
    member domain_name : ::String, "DomainName", required: true

    # String of format X.Y to specify version for the Elasticsearch domain
    # eg. "1.5" or "2.3". For more information, see [Creating Elasticsearch
    # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomains)
    # in the *Amazon Elasticsearch Service Developer Guide*.
    member elasticsearch_version : ::String, "ElasticsearchVersion"

    # Configuration options for an Elasticsearch domain. Specifies the
    # instance type and number of instances in the domain cluster.
    member elasticsearch_cluster_config : AWS::ElasticsearchService::ElasticsearchClusterConfig, "ElasticsearchClusterConfig"

    # Options to enable, disable and specify the type and size of EBS
    # storage volumes.
    member ebs_options : AWS::ElasticsearchService::EBSOptions, "EBSOptions"

    # IAM access policy as a JSON-formatted string.
    member access_policies : ::String, "AccessPolicies"

    # Option to set time, in UTC format, of the daily automated snapshot.
    # Default value is 0 hours.
    member snapshot_options : AWS::ElasticsearchService::SnapshotOptions, "SnapshotOptions"

    # Options to specify the subnets and security groups for VPC endpoint.
    # For more information, see [Creating a
    # VPC](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-creating-vpc)
    # in *VPC Endpoints for Amazon Elasticsearch Service Domains*
    member vpc_options : AWS::ElasticsearchService::VPCOptions, "VPCOptions"

    # Options to specify the Cognito user and identity pools for Kibana
    # authentication. For more information, see [Amazon Cognito
    # Authentication for
    # Kibana](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html).
    member cognito_options : AWS::ElasticsearchService::CognitoOptions, "CognitoOptions"

    # Specifies the Encryption At Rest Options.
    member encryption_at_rest_options : AWS::ElasticsearchService::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Specifies the NodeToNodeEncryptionOptions.
    member node_to_node_encryption_options : AWS::ElasticsearchService::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Option to allow references to indices in an HTTP request body. Must be
    # `false` when configuring access to individual sub-resources. By
    # default, the value is `true`. See [Configuration Advanced
    # Options](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options)
    # for more information.
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Map of `LogType` and `LogPublishingOption`, each containing options to
    # publish a given type of Elasticsearch log.
    member log_publishing_options : ::Hash((AWS::ElasticsearchService::LogType | ::String), AWS::ElasticsearchService::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ElasticsearchService::LogType, AWS::JSON::IdentityConverter(AWS::ElasticsearchService::LogPublishingOption))

    # Options for publishing the domain's data to a data catalog, such as a
    # service-managed Amazon S3 Tables catalog.
    member catalog_options : AWS::ElasticsearchService::CatalogOptions, "CatalogOptions"

    # Options to specify configuration that will be applied to the domain
    # endpoint.
    member domain_endpoint_options : AWS::ElasticsearchService::DomainEndpointOptions, "DomainEndpointOptions"

    # Specifies advanced security options.
    member advanced_security_options : AWS::ElasticsearchService::AdvancedSecurityOptionsInput, "AdvancedSecurityOptions"

    # Specifies Auto-Tune options.
    member auto_tune_options : AWS::ElasticsearchService::AutoTuneOptionsInput, "AutoTuneOptions"

    # A list of `Tag` added during domain creation.
    member tag_list : ::Array(AWS::ElasticsearchService::Tag), "TagList"

    # Specifies the deployment strategy options.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOptions, "DeploymentStrategyOptions"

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
    member automated_snapshot_pause_options : AWS::ElasticsearchService::AutomatedSnapshotPauseRequestOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain. For valid values, see
    # `DomainUseCase`.
    member use_case : (AWS::ElasticsearchService::DomainUseCase | ::String), "UseCase", converter: AWS::ElasticsearchService::Converters::DomainUseCase

    # The engine mode for the domain. For valid values and requirements, see
    # `DomainEngineMode`.
    member engine_mode : (AWS::ElasticsearchService::DomainEngineMode | ::String), "EngineMode", converter: AWS::ElasticsearchService::Converters::DomainEngineMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", elasticsearch_version="
      @elasticsearch_version.inspect(io)
      io << ", elasticsearch_cluster_config="
      @elasticsearch_cluster_config.inspect(io)
      io << ", ebs_options="
      @ebs_options.inspect(io)
      io << ", access_policies="
      @access_policies.inspect(io)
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
      io << ", auto_tune_options="
      @auto_tune_options.inspect(io)
      io << ", tag_list="
      @tag_list.inspect(io)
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

  # The result of a `CreateElasticsearchDomain` operation. Contains the
  # status of the newly created Elasticsearch domain.
  class CreateElasticsearchDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the newly created Elasticsearch domain.
    member domain_status : AWS::ElasticsearchService::ElasticsearchDomainStatus, "DomainStatus"

    define_shape_methods
  end

  # Container for the parameters to the
  # `CreateOutboundCrossClusterSearchConnection` operation.
  class CreateOutboundCrossClusterSearchConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the `DomainInformation` for the source Elasticsearch domain.
    member source_domain_info : AWS::ElasticsearchService::DomainInformation, "SourceDomainInfo", required: true

    # **Required.**
    # Specifies the `DomainInformation` for the destination Elasticsearch
    # domain.
    member destination_domain_info : AWS::ElasticsearchService::DomainInformation, "DestinationDomainInfo", required: true

    # **Required.**
    # Specifies the connection alias that will be used by the customer for
    # this connection.
    member connection_alias : ::String, "ConnectionAlias", required: true

    define_shape_methods
  end

  # The result of a `CreateOutboundCrossClusterSearchConnection` request.
  # Contains the details of the newly created cross-cluster search
  # connection.
  class CreateOutboundCrossClusterSearchConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `DomainInformation` for the source Elasticsearch domain.
    member source_domain_info : AWS::ElasticsearchService::DomainInformation, "SourceDomainInfo"

    # Specifies the `DomainInformation` for the destination Elasticsearch
    # domain.
    member destination_domain_info : AWS::ElasticsearchService::DomainInformation, "DestinationDomainInfo"

    # Specifies the connection alias provided during the create connection
    # request.
    member connection_alias : ::String, "ConnectionAlias"

    # Specifies the `OutboundCrossClusterSearchConnectionStatus` for the
    # newly created connection.
    member connection_status : AWS::ElasticsearchService::OutboundCrossClusterSearchConnectionStatus, "ConnectionStatus"

    # Unique id for the created outbound connection, which is used for
    # subsequent operations on connection.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId"

    define_shape_methods
  end

  # Container for request parameters to `CreatePackage` operation.
  class CreatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier for the package.
    member package_name : ::String, "PackageName", required: true

    # **Required.**
    # Type of package. Currently supports only TXT-DICTIONARY.
    member package_type : (AWS::ElasticsearchService::PackageType | ::String), "PackageType", converter: AWS::ElasticsearchService::Converters::PackageType, required: true

    # Description of the package.
    member package_description : ::String, "PackageDescription"

    # **Required.**
    # The customer S3 location `PackageSource` for importing the package.
    member package_source : AWS::ElasticsearchService::PackageSource, "PackageSource", required: true

    define_shape_methods
  end

  # Container for response returned by `CreatePackage` operation.
  class CreatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the package `PackageDetails`.
    member package_details : AWS::ElasticsearchService::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  # Container for the parameters to the `CreateVpcEndpointRequest`
  # operation.
  class CreateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain to grant access to.
    member domain_arn : ::String, "DomainArn", required: true

    # **Required.**
    # Options to specify the subnets and security groups for the endpoint.
    member vpc_options : AWS::ElasticsearchService::VPCOptions, "VpcOptions", required: true

    # Unique, case-sensitive identifier to ensure idempotency of the
    # request.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  # Container for response parameters to the `CreateVpcEndpoint` operation.
  # Contains the configuration and status of the VPC Endpoint being created.
  class CreateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the newly created VPC endpoint.
    member vpc_endpoint : AWS::ElasticsearchService::VpcEndpoint, "VpcEndpoint", required: true

    define_shape_methods
  end

  # The cutover target and status for a cloned blue/green upgrade.
  class CutoverOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The cluster that the domain is cutting over to.
    member target : (AWS::ElasticsearchService::CutoverTarget | ::String), "Target", converter: AWS::ElasticsearchService::Converters::CutoverTarget, required: true

    # **Required.**
    # The status of the cutover.
    member status : (AWS::ElasticsearchService::CutoverStatus | ::String), "Status", converter: AWS::ElasticsearchService::Converters::CutoverStatus, required: true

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
    member target : (AWS::ElasticsearchService::CutoverTarget | ::String), "Target", converter: AWS::ElasticsearchService::Converters::CutoverTarget, required: true

    define_shape_methods
  end

  # The status of a cutover.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::CutoverStatus, CutoverStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # The cluster to cut over to in a cloned blue/green upgrade.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::CutoverTarget, CutoverTarget,
    {ClonedCluster, "ClonedCluster", ""},
    {PrimaryCluster, "PrimaryCluster", ""},
  )

  # Container for the parameters to the `DeleteElasticsearchDomain`
  # operation. Specifies the name of the Elasticsearch domain that you want
  # to delete.
  class DeleteElasticsearchDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Elasticsearch domain that you want to permanently
    # delete.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `DeleteElasticsearchDomain` request. Contains the status
  # of the pending deletion, or no status if the domain and all of its
  # resources have been deleted.
  class DeleteElasticsearchDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the Elasticsearch domain being deleted.
    member domain_status : AWS::ElasticsearchService::ElasticsearchDomainStatus, "DomainStatus"

    define_shape_methods
  end

  # Container for the parameters to the
  # `DeleteInboundCrossClusterSearchConnection` operation.
  class DeleteInboundCrossClusterSearchConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the inbound connection that you want to permanently delete.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CrossClusterSearchConnectionId"}

    define_shape_methods
  end

  # The result of a `DeleteInboundCrossClusterSearchConnection` operation.
  # Contains details of deleted inbound connection.
  class DeleteInboundCrossClusterSearchConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `InboundCrossClusterSearchConnection` of deleted inbound
    # connection.
    member cross_cluster_search_connection : AWS::ElasticsearchService::InboundCrossClusterSearchConnection, "CrossClusterSearchConnection"

    define_shape_methods
  end

  # Container for the parameters to the
  # `DeleteOutboundCrossClusterSearchConnection` operation.
  class DeleteOutboundCrossClusterSearchConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the outbound connection that you want to permanently delete.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CrossClusterSearchConnectionId"}

    define_shape_methods
  end

  # The result of a `DeleteOutboundCrossClusterSearchConnection` operation.
  # Contains details of deleted outbound connection.
  class DeleteOutboundCrossClusterSearchConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `OutboundCrossClusterSearchConnection` of deleted
    # outbound connection.
    member cross_cluster_search_connection : AWS::ElasticsearchService::OutboundCrossClusterSearchConnection, "CrossClusterSearchConnection"

    define_shape_methods
  end

  # Container for request parameters to `DeletePackage` operation.
  class DeletePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package that you want to delete. Use
    # `DescribePackages` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    define_shape_methods
  end

  # Container for response parameters to `DeletePackage` operation.
  class DeletePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `PackageDetails`
    member package_details : AWS::ElasticsearchService::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  # Deletes an Amazon OpenSearch Service-managed interface VPC endpoint.
  class DeleteVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the endpoint to be deleted.
    member vpc_endpoint_id : ::String, "VpcEndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "VpcEndpointId"}

    define_shape_methods
  end

  # Container for response parameters to the `DeleteVpcEndpoint` operation.
  # Contains the summarized detail of the VPC Endpoint being deleted.
  class DeleteVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the deleted endpoint, including its current status
    # (`DELETING` or `DELETE_FAILED`).
    member vpc_endpoint_summary : AWS::ElasticsearchService::VpcEndpointSummary, "VpcEndpointSummary", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DeploymentStatus, DeploymentStatus,
    {PendingUpdate, "PENDING_UPDATE", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {NotEligible, "NOT_ELIGIBLE", ""},
    {Eligible, "ELIGIBLE", ""},
  )

  # Specifies the deployment strategy for the domain. Valid values are
  # `Default` and `CapacityOptimized`.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DeploymentStrategy, DeploymentStrategy,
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
    member deployment_strategy : (AWS::ElasticsearchService::DeploymentStrategy | ::String), "DeploymentStrategy", converter: AWS::ElasticsearchService::Converters::DeploymentStrategy, required: true

    define_shape_methods
  end

  # Specifies the status of deployment strategy options for the specified
  # Elasticsearch domain.
  class DeploymentStrategyOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies deployment strategy options for the specified Elasticsearch
    # domain.
    member options : AWS::ElasticsearchService::DeploymentStrategyOptions, "Options", required: true

    # **Required.**
    # Specifies the status of the deployment strategy options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The deployment strategy override for an operation. The only valid value
  # is `ClonedBlueGreen`.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DeploymentStrategyOverride, DeploymentStrategyOverride,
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
    member deployment_strategy : (AWS::ElasticsearchService::DeploymentStrategyOverride | ::String), "DeploymentStrategy", converter: AWS::ElasticsearchService::Converters::DeploymentStrategyOverride, required: true

    # Options that apply when `DeploymentStrategy` is `ClonedBlueGreen`.
    member cloned_blue_green_options : AWS::ElasticsearchService::ClonedBlueGreenOptions, "ClonedBlueGreenOptions"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainAutoTunes` operation.
  class DescribeDomainAutoTunesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the domain name for which you want Auto-Tune action details.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Set this value to limit the number of results returned. If not
    # specified, defaults to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # NextToken is sent in case the earlier API call results contain the
    # NextToken. It is used for pagination.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # The result of `DescribeDomainAutoTunes` request. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  class DescribeDomainAutoTunesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the list of setting adjustments that Auto-Tune has made to
    # the domain. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member auto_tunes : ::Array(AWS::ElasticsearchService::AutoTune), "AutoTunes"

    # Specifies an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeDomainChangeProgress`
  # operation. Specifies the domain name and optional change specific
  # identity for which you want progress information.
  class DescribeDomainChangeProgressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain you want to get the progress information about.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The specific change ID for which you want to get progress information.
    # This is an optional parameter. If omitted, the service returns
    # information about the most recent configuration change.
    member change_id : ::String, "ChangeId", ignore_serialize: true, http: {location: :query, wire: "changeid"}

    define_shape_methods
  end

  # The result of a `DescribeDomainChangeProgress` request. Contains the
  # progress information of the requested domain change.
  class DescribeDomainChangeProgressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Progress information for the configuration change that is requested in
    # the `DescribeDomainChangeProgress` request.
    member change_progress_status : AWS::ElasticsearchService::ChangeProgressStatusDetails, "ChangeProgressStatus"

    define_shape_methods
  end

  # Container for the parameters to the `DescribeElasticsearchDomainConfig`
  # operation. Specifies the domain name for which you want configuration
  # information.
  class DescribeElasticsearchDomainConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Elasticsearch domain that you want to get information about.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `DescribeElasticsearchDomainConfig` request. Contains
  # the configuration information of the requested domain.
  class DescribeElasticsearchDomainConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration information of the domain requested in the
    # `DescribeElasticsearchDomainConfig` request.
    member domain_config : AWS::ElasticsearchService::ElasticsearchDomainConfig, "DomainConfig", required: true

    define_shape_methods
  end

  # Container for the parameters to the `DescribeElasticsearchDomain`
  # operation.
  class DescribeElasticsearchDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Elasticsearch domain for which you want information.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # The result of a `DescribeElasticsearchDomain` request. Contains the
  # status of the domain specified in the request.
  class DescribeElasticsearchDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the Elasticsearch domain.
    member domain_status : AWS::ElasticsearchService::ElasticsearchDomainStatus, "DomainStatus", required: true

    define_shape_methods
  end

  # Container for the parameters to the `DescribeElasticsearchDomains`
  # operation. By default, the API returns the status of all Elasticsearch
  # domains.
  class DescribeElasticsearchDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Elasticsearch domains for which you want information.
    member domain_names : ::Array(::String), "DomainNames", required: true

    define_shape_methods
  end

  # The result of a `DescribeElasticsearchDomains` request. Contains the
  # status of the specified domains or all domains owned by the account.
  class DescribeElasticsearchDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the domains requested in the
    # `DescribeElasticsearchDomains` request.
    member domain_status_list : ::Array(AWS::ElasticsearchService::ElasticsearchDomainStatus), "DomainStatusList", required: true

    define_shape_methods
  end

  # Container for the parameters to
  # `DescribeElasticsearchInstanceTypeLimits` operation.
  class DescribeElasticsearchInstanceTypeLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # DomainName represents the name of the Domain that we are trying to
    # modify. This should be present only if we are querying for
    # Elasticsearch `Limits` for existing domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    # **Required.**
    # The instance type for an Elasticsearch cluster for which Elasticsearch
    # `Limits` are needed.
    member instance_type : (AWS::ElasticsearchService::ESPartitionInstanceType | ::String), "InstanceType", converter: AWS::ElasticsearchService::Converters::ESPartitionInstanceType, ignore_serialize: true, required: true, http: {location: :label, wire: "InstanceType"}

    # **Required.**
    # Version of Elasticsearch for which `Limits` are needed.
    member elasticsearch_version : ::String, "ElasticsearchVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "ElasticsearchVersion"}

    define_shape_methods
  end

  # Container for the parameters received from
  # `DescribeElasticsearchInstanceTypeLimits` operation.
  class DescribeElasticsearchInstanceTypeLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member limits_by_role : ::Hash(::String, AWS::ElasticsearchService::Limits), "LimitsByRole"

    define_shape_methods
  end

  # Container for the parameters to the
  # `DescribeInboundCrossClusterSearchConnections` operation.
  class DescribeInboundCrossClusterSearchConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filters used to match properties for inbound cross-cluster
    # search connection. Available `Filter` names for this operation are:
    #
    # - cross-cluster-search-connection-id
    # - source-domain-info.domain-name
    # - source-domain-info.owner-id
    # - source-domain-info.region
    # - destination-domain-info.domain-name
    member filters : ::Array(AWS::ElasticsearchService::Filter), "Filters"

    # Set this value to limit the number of results returned. If not
    # specified, defaults to 100.
    member max_results : ::Int32, "MaxResults"

    # NextToken is sent in case the earlier API call results contain the
    # NextToken. It is used for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The result of a `DescribeInboundCrossClusterSearchConnections` request.
  # Contains the list of connections matching the filter criteria.
  class DescribeInboundCrossClusterSearchConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Consists of list of `InboundCrossClusterSearchConnection` matching the
    # specified filter criteria.
    member cross_cluster_search_connections : ::Array(AWS::ElasticsearchService::InboundCrossClusterSearchConnection), "CrossClusterSearchConnections"

    # If more results are available and NextToken is present, make the next
    # request to the same API with the received NextToken to paginate the
    # remaining results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the
  # `DescribeOutboundCrossClusterSearchConnections` operation.
  class DescribeOutboundCrossClusterSearchConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of filters used to match properties for outbound cross-cluster
    # search connection. Available `Filter` names for this operation are:
    #
    # - cross-cluster-search-connection-id
    # - destination-domain-info.domain-name
    # - destination-domain-info.owner-id
    # - destination-domain-info.region
    # - source-domain-info.domain-name
    member filters : ::Array(AWS::ElasticsearchService::Filter), "Filters"

    # Set this value to limit the number of results returned. If not
    # specified, defaults to 100.
    member max_results : ::Int32, "MaxResults"

    # NextToken is sent in case the earlier API call results contain the
    # NextToken. It is used for pagination.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The result of a `DescribeOutboundCrossClusterSearchConnections` request.
  # Contains the list of connections matching the filter criteria.
  class DescribeOutboundCrossClusterSearchConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Consists of list of `OutboundCrossClusterSearchConnection` matching
    # the specified filter criteria.
    member cross_cluster_search_connections : ::Array(AWS::ElasticsearchService::OutboundCrossClusterSearchConnection), "CrossClusterSearchConnections"

    # If more results are available and NextToken is present, make the next
    # request to the same API with the received NextToken to paginate the
    # remaining results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filter to apply in `DescribePackage` response.
  class DescribePackagesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Any field from `PackageDetails`.
    member name : (AWS::ElasticsearchService::DescribePackagesFilterName | ::String), "Name", converter: AWS::ElasticsearchService::Converters::DescribePackagesFilterName

    # A non-empty list of values for the specified field.
    member value : ::Array(::String), "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DescribePackagesFilterName, DescribePackagesFilterName,
    {Packageid, "PackageID", ""},
    {PackageName, "PackageName", ""},
    {PackageStatus, "PackageStatus", ""},
  )

  # Container for request parameters to `DescribePackage` operation.
  class DescribePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Only returns packages that match the `DescribePackagesFilterList`
    # values.
    member filters : ::Array(AWS::ElasticsearchService::DescribePackagesFilter), "Filters"

    # Limits results to a maximum number of packages.
    member max_results : ::Int32, "MaxResults"

    # Used for pagination. Only necessary if a previous API call includes a
    # non-null NextToken value. If provided, returns results for the next
    # page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for response returned by `DescribePackages` operation.
  class DescribePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of `PackageDetails` objects.
    member package_details_list : ::Array(AWS::ElasticsearchService::PackageDetails), "PackageDetailsList"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for parameters to
  # `DescribeReservedElasticsearchInstanceOfferings`
  class DescribeReservedElasticsearchInstanceOfferingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The offering identifier filter value. Use this parameter to show only
    # the available offering that matches the specified reservation
    # identifier.
    member reserved_elasticsearch_instance_offering_id : ::String, "ReservedElasticsearchInstanceOfferingId", ignore_serialize: true, http: {location: :query, wire: "offeringId"}

    # Set this value to limit the number of results returned. If not
    # specified, defaults to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # NextToken should be sent in case if earlier API call produced result
    # 		containing NextToken. It is used for pagination.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for results from
  # `DescribeReservedElasticsearchInstanceOfferings`
  class DescribeReservedElasticsearchInstanceOfferingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # List of reserved Elasticsearch instance offerings
    member reserved_elasticsearch_instance_offerings : ::Array(AWS::ElasticsearchService::ReservedElasticsearchInstanceOffering), "ReservedElasticsearchInstanceOfferings"

    define_shape_methods
  end

  # Container for parameters to `DescribeReservedElasticsearchInstances`
  class DescribeReservedElasticsearchInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The reserved instance identifier filter value. Use this parameter to
    # show only the reservation that matches the specified reserved
    # Elasticsearch instance ID.
    member reserved_elasticsearch_instance_id : ::String, "ReservedElasticsearchInstanceId", ignore_serialize: true, http: {location: :query, wire: "reservationId"}

    # Set this value to limit the number of results returned. If not
    # specified, defaults to 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # NextToken should be sent in case if earlier API call produced result
    # 		containing NextToken. It is used for pagination.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for results from `DescribeReservedElasticsearchInstances`
  class DescribeReservedElasticsearchInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken"

    # List of reserved Elasticsearch instances.
    member reserved_elasticsearch_instances : ::Array(AWS::ElasticsearchService::ReservedElasticsearchInstance), "ReservedElasticsearchInstances"

    define_shape_methods
  end

  # Container for request parameters to the `DescribeVpcEndpoints`
  # operation. Specifies the list of VPC endpoints to be described.
  class DescribeVpcEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifiers of the endpoints to get information about.
    member vpc_endpoint_ids : ::Array(::String), "VpcEndpointIds", required: true

    define_shape_methods
  end

  # Container for response parameters to the `DescribeVpcEndpoints`
  # operation. Returns a list containing configuration details and status of
  # the VPC Endpoints as well as a list containing error responses of the
  # endpoints that could not be described
  class DescribeVpcEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each requested VPC endpoint.
    member vpc_endpoints : ::Array(AWS::ElasticsearchService::VpcEndpoint), "VpcEndpoints", required: true

    # **Required.**
    # Any errors associated with the request.
    member vpc_endpoint_errors : ::Array(AWS::ElasticsearchService::VpcEndpointError), "VpcEndpointErrors", required: true

    define_shape_methods
  end

  struct DisabledOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An error occured because the client wanted to access a not supported
  # operation. Gives http status code of 409.
  class DisabledOperationException < ServiceError
    json_error DisabledOperationExceptionPayload, message: message, message_key: "message"
  end

  # Container for request parameters to `DissociatePackage` operation.
  class DissociatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Internal ID of the package that you want to associate with a domain.
    # Use `DescribePackages` to find this value.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # **Required.**
    # Name of the domain that you want to associate the package with.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Container for response returned by `DissociatePackage` operation.
  class DissociatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # `DomainPackageDetails`
    member domain_package_details : AWS::ElasticsearchService::DomainPackageDetails, "DomainPackageDetails"

    define_shape_methods
  end

  # Options to configure endpoint for the Elasticsearch domain.
  class DomainEndpointOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify if only HTTPS endpoint should be enabled for the Elasticsearch
    # domain.
    member enforce_https : ::Bool, "EnforceHTTPS"

    # Specify the TLS security policy that needs to be applied to the HTTPS
    # endpoint of Elasticsearch domain.
    #
    # It can be one of the following values:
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
    member tls_security_policy : (AWS::ElasticsearchService::TLSSecurityPolicy | ::String), "TLSSecurityPolicy", converter: AWS::ElasticsearchService::Converters::TLSSecurityPolicy

    # Specify if custom endpoint should be enabled for the Elasticsearch
    # domain.
    member custom_endpoint_enabled : ::Bool, "CustomEndpointEnabled"

    # Specify the fully qualified domain for your custom endpoint.
    member custom_endpoint : ::String, "CustomEndpoint"

    # Specify ACM certificate ARN for your custom endpoint.
    member custom_endpoint_certificate_arn : ::String, "CustomEndpointCertificateArn"

    define_shape_methods
  end

  # The configured endpoint options for the domain and their current status.
  class DomainEndpointOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Options to configure endpoint for the Elasticsearch domain.
    member options : AWS::ElasticsearchService::DomainEndpointOptions, "Options", required: true

    # **Required.**
    # The status of the endpoint options for the Elasticsearch domain. See
    # `OptionStatus` for the status information that's included.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The engine mode for the domain. Valid values are `GENERAL` (the standard
  # Elasticsearch/OpenSearch engine) and `OPTIMIZED` (the cost- and
  # performance-optimized engine for observability and log-analytics
  # workloads). If you don't specify an engine mode, `GENERAL` is used.
  # `OPTIMIZED` requires OpenSearch 3.5 or later, OpenSearch Optimized
  # instance types (OR1, OR2, OM2, or OI2) for the data tier, and encryption
  # at rest, and is available only for the `OBSERVABILITY` and `MIXED` use
  # cases. The engine mode can't be changed after the domain is created.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DomainEngineMode, DomainEngineMode,
    {General, "GENERAL", ""},
    {Optimized, "OPTIMIZED", ""},
  )

  class DomainInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `DomainName`.
    member domain_name : ::String, "DomainName"

    # Specifies the `EngineType` of the domain.
    member engine_type : (AWS::ElasticsearchService::EngineType | ::String), "EngineType", converter: AWS::ElasticsearchService::Converters::EngineType

    define_shape_methods
  end

  class DomainInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", required: true

    member owner_id : ::String, "OwnerId"

    member region : ::String, "Region"

    define_shape_methods
  end

  # Information on a package that is associated with a domain.
  class DomainPackageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Internal ID of the package.
    member package_id : ::String, "PackageID"

    # User specified name of the package.
    member package_name : ::String, "PackageName"

    # Currently supports only TXT-DICTIONARY.
    member package_type : (AWS::ElasticsearchService::PackageType | ::String), "PackageType", converter: AWS::ElasticsearchService::Converters::PackageType

    # Timestamp of the most-recent update to the association status.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # Name of the domain you've associated a package with.
    member domain_name : ::String, "DomainName"

    # State of the association. Values are
    # ASSOCIATING/ASSOCIATION_FAILED/ACTIVE/DISSOCIATING/DISSOCIATION_FAILED.
    member domain_package_status : (AWS::ElasticsearchService::DomainPackageStatus | ::String), "DomainPackageStatus", converter: AWS::ElasticsearchService::Converters::DomainPackageStatus

    member package_version : ::String, "PackageVersion"

    # The relative path on Amazon ES nodes, which can be used as
    # synonym_path when the package is synonym file.
    member reference_path : ::String, "ReferencePath"

    # Additional information if the package is in an error state. Null
    # otherwise.
    member error_details : AWS::ElasticsearchService::ErrorDetails, "ErrorDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DomainPackageStatus, DomainPackageStatus,
    {Associating, "ASSOCIATING", ""},
    {AssociationFailed, "ASSOCIATION_FAILED", ""},
    {Active, "ACTIVE", ""},
    {Dissociating, "DISSOCIATING", ""},
    {DissociationFailed, "DISSOCIATION_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DomainProcessingStatusType, DomainProcessingStatusType,
    {Creating, "Creating", ""},
    {Active, "Active", ""},
    {Modifying, "Modifying", ""},
    {Upgrading, "UpgradingEngineVersion", ""},
    {Updating, "UpdatingServiceSoftware", ""},
    {Isolated, "Isolated", ""},
    {Deleting, "Deleting", ""},
  )

  # The primary use case for the domain, which determines the default
  # configuration and the engine modes that are available. Valid values are
  # `SEARCH` (full-text search, e-commerce, content discovery, and hybrid
  # and semantic search), `VECTOR` (k-NN and semantic search, and
  # retrieval-augmented generation), `OBSERVABILITY` (logs, metrics, traces,
  # and dashboards), and `MIXED` (a combination of search and analytics). If
  # you don't specify a use case, `MIXED` is used.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::DomainUseCase, DomainUseCase,
    {Search, "SEARCH", ""},
    {Vector, "VECTOR", ""},
    {Observability, "OBSERVABILITY", ""},
    {Mixed, "MIXED", ""},
  )

  class DryRunResults
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the deployment mechanism through which the update shall be
    # applied on the domain. Possible responses are `Blue/Green` (The update
    # will require a blue/green deployment.) `DynamicUpdate` (The update can
    # be applied in-place without a Blue/Green deployment required.)
    # `Undetermined` (The domain is undergoing an update which needs to
    # complete before the deployment type can be predicted.) `None` (The
    # configuration change matches the current configuration and will not
    # result in any update.)
    member deployment_type : ::String, "DeploymentType"

    # Contains an optional message associated with the DryRunResults.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Specifies maintenance schedule duration: duration value and duration
  # unit. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  class Duration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Integer to specify the value of a maintenance schedule duration. See
    # the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member value : ::Int64, "Value"

    # Specifies the unit of a maintenance schedule duration. Valid value is
    # HOURS. See the [Developer
    # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
    # for more information.
    member unit : (AWS::ElasticsearchService::TimeUnit | ::String), "Unit", converter: AWS::ElasticsearchService::Converters::TimeUnit

    define_shape_methods
  end

  # Options to enable, disable, and specify the properties of EBS storage
  # volumes. For more information, see [Configuring EBS-based
  # Storage](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs).
  class EBSOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether EBS-based storage is enabled.
    member ebs_enabled : ::Bool, "EBSEnabled"

    # Specifies the volume type for EBS-based storage.
    member volume_type : (AWS::ElasticsearchService::VolumeType | ::String), "VolumeType", converter: AWS::ElasticsearchService::Converters::VolumeType

    # Integer to specify the size of an EBS volume.
    member volume_size : ::Int32, "VolumeSize"

    # Specifies the IOPS for Provisioned IOPS And GP3 EBS volume (SSD).
    member iops : ::Int32, "Iops"

    # Specifies the Throughput for GP3 EBS volume (SSD).
    member throughput : ::Int32, "Throughput"

    define_shape_methods
  end

  # Status of the EBS options for the specified Elasticsearch domain.
  class EBSOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the EBS options for the specified Elasticsearch domain.
    member options : AWS::ElasticsearchService::EBSOptions, "Options", required: true

    # **Required.**
    # Specifies the status of the EBS options for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ESPartitionInstanceType, ESPartitionInstanceType,
    {M3MediumElasticsearch, "m3.medium.elasticsearch", ""},
    {M3LargeElasticsearch, "m3.large.elasticsearch", ""},
    {M3XlargeElasticsearch, "m3.xlarge.elasticsearch", ""},
    {M32xlargeElasticsearch, "m3.2xlarge.elasticsearch", ""},
    {M4LargeElasticsearch, "m4.large.elasticsearch", ""},
    {M4XlargeElasticsearch, "m4.xlarge.elasticsearch", ""},
    {M42xlargeElasticsearch, "m4.2xlarge.elasticsearch", ""},
    {M44xlargeElasticsearch, "m4.4xlarge.elasticsearch", ""},
    {M410xlargeElasticsearch, "m4.10xlarge.elasticsearch", ""},
    {M5LargeElasticsearch, "m5.large.elasticsearch", ""},
    {M5XlargeElasticsearch, "m5.xlarge.elasticsearch", ""},
    {M52xlargeElasticsearch, "m5.2xlarge.elasticsearch", ""},
    {M54xlargeElasticsearch, "m5.4xlarge.elasticsearch", ""},
    {M512xlargeElasticsearch, "m5.12xlarge.elasticsearch", ""},
    {R5LargeElasticsearch, "r5.large.elasticsearch", ""},
    {R5XlargeElasticsearch, "r5.xlarge.elasticsearch", ""},
    {R52xlargeElasticsearch, "r5.2xlarge.elasticsearch", ""},
    {R54xlargeElasticsearch, "r5.4xlarge.elasticsearch", ""},
    {R512xlargeElasticsearch, "r5.12xlarge.elasticsearch", ""},
    {C5LargeElasticsearch, "c5.large.elasticsearch", ""},
    {C5XlargeElasticsearch, "c5.xlarge.elasticsearch", ""},
    {C52xlargeElasticsearch, "c5.2xlarge.elasticsearch", ""},
    {C54xlargeElasticsearch, "c5.4xlarge.elasticsearch", ""},
    {C59xlargeElasticsearch, "c5.9xlarge.elasticsearch", ""},
    {C518xlargeElasticsearch, "c5.18xlarge.elasticsearch", ""},
    {Ultrawarm1MediumElasticsearch, "ultrawarm1.medium.elasticsearch", ""},
    {Ultrawarm1LargeElasticsearch, "ultrawarm1.large.elasticsearch", ""},
    {T2MicroElasticsearch, "t2.micro.elasticsearch", ""},
    {T2SmallElasticsearch, "t2.small.elasticsearch", ""},
    {T2MediumElasticsearch, "t2.medium.elasticsearch", ""},
    {R3LargeElasticsearch, "r3.large.elasticsearch", ""},
    {R3XlargeElasticsearch, "r3.xlarge.elasticsearch", ""},
    {R32xlargeElasticsearch, "r3.2xlarge.elasticsearch", ""},
    {R34xlargeElasticsearch, "r3.4xlarge.elasticsearch", ""},
    {R38xlargeElasticsearch, "r3.8xlarge.elasticsearch", ""},
    {I2XlargeElasticsearch, "i2.xlarge.elasticsearch", ""},
    {I22xlargeElasticsearch, "i2.2xlarge.elasticsearch", ""},
    {D2XlargeElasticsearch, "d2.xlarge.elasticsearch", ""},
    {D22xlargeElasticsearch, "d2.2xlarge.elasticsearch", ""},
    {D24xlargeElasticsearch, "d2.4xlarge.elasticsearch", ""},
    {D28xlargeElasticsearch, "d2.8xlarge.elasticsearch", ""},
    {C4LargeElasticsearch, "c4.large.elasticsearch", ""},
    {C4XlargeElasticsearch, "c4.xlarge.elasticsearch", ""},
    {C42xlargeElasticsearch, "c4.2xlarge.elasticsearch", ""},
    {C44xlargeElasticsearch, "c4.4xlarge.elasticsearch", ""},
    {C48xlargeElasticsearch, "c4.8xlarge.elasticsearch", ""},
    {R4LargeElasticsearch, "r4.large.elasticsearch", ""},
    {R4XlargeElasticsearch, "r4.xlarge.elasticsearch", ""},
    {R42xlargeElasticsearch, "r4.2xlarge.elasticsearch", ""},
    {R44xlargeElasticsearch, "r4.4xlarge.elasticsearch", ""},
    {R48xlargeElasticsearch, "r4.8xlarge.elasticsearch", ""},
    {R416xlargeElasticsearch, "r4.16xlarge.elasticsearch", ""},
    {I3LargeElasticsearch, "i3.large.elasticsearch", ""},
    {I3XlargeElasticsearch, "i3.xlarge.elasticsearch", ""},
    {I32xlargeElasticsearch, "i3.2xlarge.elasticsearch", ""},
    {I34xlargeElasticsearch, "i3.4xlarge.elasticsearch", ""},
    {I38xlargeElasticsearch, "i3.8xlarge.elasticsearch", ""},
    {I316xlargeElasticsearch, "i3.16xlarge.elasticsearch", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ESWarmPartitionInstanceType, ESWarmPartitionInstanceType,
    {Ultrawarm1MediumElasticsearch, "ultrawarm1.medium.elasticsearch", ""},
    {Ultrawarm1LargeElasticsearch, "ultrawarm1.large.elasticsearch", ""},
  )

  # Specifies the configuration for the domain cluster, such as the type and
  # number of instances.
  class ElasticsearchClusterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The instance type for an Elasticsearch cluster. UltraWarm instance
    # types are not supported for data instances.
    member instance_type : (AWS::ElasticsearchService::ESPartitionInstanceType | ::String), "InstanceType", converter: AWS::ElasticsearchService::Converters::ESPartitionInstanceType

    # The number of instances in the specified domain cluster.
    member instance_count : ::Int32, "InstanceCount"

    # A boolean value to indicate whether a dedicated master node is
    # enabled. See [About Dedicated Master
    # Nodes](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-dedicatedmasternodes)
    # for more information.
    member dedicated_master_enabled : ::Bool, "DedicatedMasterEnabled"

    # A boolean value to indicate whether zone awareness is enabled. See
    # [About Zone
    # Awareness](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-managedomains.html#es-managedomains-zoneawareness)
    # for more information.
    member zone_awareness_enabled : ::Bool, "ZoneAwarenessEnabled"

    # Specifies the zone awareness configuration for a domain when zone
    # awareness is enabled.
    member zone_awareness_config : AWS::ElasticsearchService::ZoneAwarenessConfig, "ZoneAwarenessConfig"

    # The instance type for a dedicated master node.
    member dedicated_master_type : (AWS::ElasticsearchService::ESPartitionInstanceType | ::String), "DedicatedMasterType", converter: AWS::ElasticsearchService::Converters::ESPartitionInstanceType

    # Total number of dedicated master nodes, active and on standby, for the
    # cluster.
    member dedicated_master_count : ::Int32, "DedicatedMasterCount"

    # True to enable warm storage.
    member warm_enabled : ::Bool, "WarmEnabled"

    # The instance type for the Elasticsearch cluster's warm nodes.
    member warm_type : (AWS::ElasticsearchService::ESWarmPartitionInstanceType | ::String), "WarmType", converter: AWS::ElasticsearchService::Converters::ESWarmPartitionInstanceType

    # The number of warm nodes in the cluster.
    member warm_count : ::Int32, "WarmCount"

    # Specifies the `ColdStorageOptions` config for Elasticsearch Domain
    member cold_storage_options : AWS::ElasticsearchService::ColdStorageOptions, "ColdStorageOptions"

    define_shape_methods
  end

  # Specifies the configuration status for the specified Elasticsearch
  # domain.
  class ElasticsearchClusterConfigStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the cluster configuration for the specified Elasticsearch
    # domain.
    member options : AWS::ElasticsearchService::ElasticsearchClusterConfig, "Options", required: true

    # **Required.**
    # Specifies the status of the configuration for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The configuration of an Elasticsearch domain.
  class ElasticsearchDomainConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # String of format X.Y to specify version for the Elasticsearch domain.
    member elasticsearch_version : AWS::ElasticsearchService::ElasticsearchVersionStatus, "ElasticsearchVersion"

    # Specifies the `ElasticsearchClusterConfig` for the Elasticsearch
    # domain.
    member elasticsearch_cluster_config : AWS::ElasticsearchService::ElasticsearchClusterConfigStatus, "ElasticsearchClusterConfig"

    # Specifies the `EBSOptions` for the Elasticsearch domain.
    member ebs_options : AWS::ElasticsearchService::EBSOptionsStatus, "EBSOptions"

    # IAM access policy as a JSON-formatted string.
    member access_policies : AWS::ElasticsearchService::AccessPoliciesStatus, "AccessPolicies"

    # Specifies the `SnapshotOptions` for the Elasticsearch domain.
    member snapshot_options : AWS::ElasticsearchService::SnapshotOptionsStatus, "SnapshotOptions"

    # The `VPCOptions` for the specified domain. For more information, see
    # [VPC Endpoints for Amazon Elasticsearch Service
    # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html).
    member vpc_options : AWS::ElasticsearchService::VPCDerivedInfoStatus, "VPCOptions"

    # The `CognitoOptions` for the specified domain. For more information,
    # see [Amazon Cognito Authentication for
    # Kibana](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html).
    member cognito_options : AWS::ElasticsearchService::CognitoOptionsStatus, "CognitoOptions"

    # Specifies the `EncryptionAtRestOptions` for the Elasticsearch domain.
    member encryption_at_rest_options : AWS::ElasticsearchService::EncryptionAtRestOptionsStatus, "EncryptionAtRestOptions"

    # Specifies the `NodeToNodeEncryptionOptions` for the Elasticsearch
    # domain.
    member node_to_node_encryption_options : AWS::ElasticsearchService::NodeToNodeEncryptionOptionsStatus, "NodeToNodeEncryptionOptions"

    # Specifies the `AdvancedOptions` for the domain. See [Configuring
    # Advanced
    # Options](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options)
    # for more information.
    member advanced_options : AWS::ElasticsearchService::AdvancedOptionsStatus, "AdvancedOptions"

    # Log publishing options for the given domain.
    member log_publishing_options : AWS::ElasticsearchService::LogPublishingOptionsStatus, "LogPublishingOptions"

    # The catalog options configured for the given domain and their current
    # status.
    member catalog_options : AWS::ElasticsearchService::CatalogOptionsStatus, "CatalogOptions"

    # Specifies the `DomainEndpointOptions` for the Elasticsearch domain.
    member domain_endpoint_options : AWS::ElasticsearchService::DomainEndpointOptionsStatus, "DomainEndpointOptions"

    # Specifies `AdvancedSecurityOptions` for the domain.
    member advanced_security_options : AWS::ElasticsearchService::AdvancedSecurityOptionsStatus, "AdvancedSecurityOptions"

    # Specifies `AutoTuneOptions` for the domain.
    member auto_tune_options : AWS::ElasticsearchService::AutoTuneOptionsStatus, "AutoTuneOptions"

    # Specifies change details of the domain configuration change.
    member change_progress_details : AWS::ElasticsearchService::ChangeProgressDetails, "ChangeProgressDetails"

    # Information about the domain properties that are currently being
    # modified.
    member modifying_properties : ::Array(AWS::ElasticsearchService::ModifyingProperties), "ModifyingProperties"

    # Specifies `DeploymentStrategyOptions` for the domain.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOptionsStatus, "DeploymentStrategyOptions"

    # Specifies `AutomatedSnapshotPauseOptions` for the domain.
    member automated_snapshot_pause_options : AWS::ElasticsearchService::AutomatedSnapshotPauseOptionsStatus, "AutomatedSnapshotPauseOptions"

    # The use case configured for the domain.
    member use_case : AWS::ElasticsearchService::UseCaseStatus, "UseCase"

    # The engine mode configured for the domain.
    member engine_mode : AWS::ElasticsearchService::EngineModeStatus, "EngineMode"

    define_shape_methods
  end

  # The current status of an Elasticsearch domain.
  class ElasticsearchDomainStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the specified Elasticsearch domain.
    member domain_id : ::String, "DomainId", required: true

    # **Required.**
    # The name of an Elasticsearch domain. Domain names are unique across
    # the domains owned by an account within an AWS region. Domain names
    # start with a letter or number and can contain the following
    # characters: a-z (lowercase), 0-9, and - (hyphen).
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The Amazon resource name (ARN) of an Elasticsearch domain. See
    # [Identifiers for IAM
    # Entities](http://docs.aws.amazon.com/IAM/latest/UserGuide/index.html?Using_Identifiers.html)
    # in *Using AWS Identity and Access Management* for more information.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # The type and number of instances in the domain cluster.
    member elasticsearch_cluster_config : AWS::ElasticsearchService::ElasticsearchClusterConfig, "ElasticsearchClusterConfig", required: true

    # The domain creation status. `True` if the creation of an Elasticsearch
    # domain is complete. `False` if domain creation is still in progress.
    member created : ::Bool, "Created"

    # The domain deletion status. `True` if a delete request has been
    # received for the domain but resource cleanup is still in progress.
    # `False` if the domain has not been deleted. Once domain deletion is
    # complete, the status of the domain is no longer returned.
    member deleted : ::Bool, "Deleted"

    # The Elasticsearch domain endpoint that you use to submit index and
    # search requests.
    member endpoint : ::String, "Endpoint"

    # Map containing the Elasticsearch domain endpoints used to submit index
    # and search requests. Example `key, value`:
    # `'vpc','vpc-endpoint-h2dsd34efgyghrtguk5gt6j2foh4.us-east-1.es.amazonaws.com'`.
    member endpoints : ::Hash(::String, ::String), "Endpoints"

    # The status of the Elasticsearch domain configuration. `True` if Amazon
    # Elasticsearch Service is processing configuration changes. `False` if
    # the configuration is active.
    member processing : ::Bool, "Processing"

    # The status of an Elasticsearch domain version upgrade. `True` if
    # Amazon Elasticsearch Service is undergoing a version upgrade. `False`
    # if the configuration is active.
    member upgrade_processing : ::Bool, "UpgradeProcessing"

    member elasticsearch_version : ::String, "ElasticsearchVersion"

    # The `EBSOptions` for the specified domain. See [Configuring EBS-based
    # Storage](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs)
    # for more information.
    member ebs_options : AWS::ElasticsearchService::EBSOptions, "EBSOptions"

    # IAM access policy as a JSON-formatted string.
    member access_policies : ::String, "AccessPolicies"

    # Specifies the status of the `SnapshotOptions`
    member snapshot_options : AWS::ElasticsearchService::SnapshotOptions, "SnapshotOptions"

    # The `VPCOptions` for the specified domain. For more information, see
    # [VPC Endpoints for Amazon Elasticsearch Service
    # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html).
    member vpc_options : AWS::ElasticsearchService::VPCDerivedInfo, "VPCOptions"

    # The `CognitoOptions` for the specified domain. For more information,
    # see [Amazon Cognito Authentication for
    # Kibana](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html).
    member cognito_options : AWS::ElasticsearchService::CognitoOptions, "CognitoOptions"

    # Specifies the status of the `EncryptionAtRestOptions`.
    member encryption_at_rest_options : AWS::ElasticsearchService::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Specifies the status of the `NodeToNodeEncryptionOptions`.
    member node_to_node_encryption_options : AWS::ElasticsearchService::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Specifies the status of the `AdvancedOptions`
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # Log publishing options for the given domain.
    member log_publishing_options : ::Hash((AWS::ElasticsearchService::LogType | ::String), AWS::ElasticsearchService::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ElasticsearchService::LogType, AWS::JSON::IdentityConverter(AWS::ElasticsearchService::LogPublishingOption))

    # The catalog options for the given domain.
    member catalog_options : AWS::ElasticsearchService::CatalogOptions, "CatalogOptions"

    # The current status of the Elasticsearch domain's service software.
    member service_software_options : AWS::ElasticsearchService::ServiceSoftwareOptions, "ServiceSoftwareOptions"

    # The current status of the Elasticsearch domain's endpoint options.
    member domain_endpoint_options : AWS::ElasticsearchService::DomainEndpointOptions, "DomainEndpointOptions"

    # The current status of the Elasticsearch domain's advanced security
    # options.
    member advanced_security_options : AWS::ElasticsearchService::AdvancedSecurityOptions, "AdvancedSecurityOptions"

    # The current status of the Elasticsearch domain's Auto-Tune options.
    member auto_tune_options : AWS::ElasticsearchService::AutoTuneOptionsOutput, "AutoTuneOptions"

    # Specifies change details of the domain configuration change.
    member change_progress_details : AWS::ElasticsearchService::ChangeProgressDetails, "ChangeProgressDetails"

    # The status of any changes that are currently in progress for the
    # domain.
    member domain_processing_status : (AWS::ElasticsearchService::DomainProcessingStatusType | ::String), "DomainProcessingStatus", converter: AWS::ElasticsearchService::Converters::DomainProcessingStatusType

    # Information about the domain properties that are currently being
    # modified.
    member modifying_properties : ::Array(AWS::ElasticsearchService::ModifyingProperties), "ModifyingProperties"

    # The current status of the Elasticsearch domain's deployment strategy
    # options.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOptions, "DeploymentStrategyOptions"

    # The current status of the Elasticsearch domain's automated snapshot
    # pause options.
    member automated_snapshot_pause_options : AWS::ElasticsearchService::AutomatedSnapshotPauseOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain.
    member use_case : (AWS::ElasticsearchService::DomainUseCase | ::String), "UseCase", converter: AWS::ElasticsearchService::Converters::DomainUseCase

    # The engine mode for the domain.
    member engine_mode : (AWS::ElasticsearchService::DomainEngineMode | ::String), "EngineMode", converter: AWS::ElasticsearchService::Converters::DomainEngineMode

    define_shape_methods
  end

  # Status of the Elasticsearch version options for the specified
  # Elasticsearch domain.
  class ElasticsearchVersionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the Elasticsearch version for the specified Elasticsearch
    # domain.
    member options : ::String, "Options", required: true

    # **Required.**
    # Specifies the status of the Elasticsearch version options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Specifies the Encryption At Rest Options.
  class EncryptionAtRestOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the option to enable Encryption At Rest.
    member enabled : ::Bool, "Enabled"

    # Specifies the KMS Key ID for Encryption At Rest options.
    member kms_key_id : ::String, "KmsKeyId"

    define_shape_methods
  end

  # Status of the Encryption At Rest options for the specified Elasticsearch
  # domain.
  class EncryptionAtRestOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the Encryption At Rest options for the specified
    # Elasticsearch domain.
    member options : AWS::ElasticsearchService::EncryptionAtRestOptions, "Options", required: true

    # **Required.**
    # Specifies the status of the Encryption At Rest options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The status of the engine mode for the domain.
  class EngineModeStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The engine mode configured for the domain.
    member options : (AWS::ElasticsearchService::DomainEngineMode | ::String), "Options", converter: AWS::ElasticsearchService::Converters::DomainEngineMode, required: true

    # **Required.**
    # The current status of the engine mode for the domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::EngineType, EngineType,
    {OpenSearch, "OpenSearch", ""},
    {Elasticsearch, "Elasticsearch", ""},
  )

  class ErrorDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member error_type : ::String, "ErrorType"

    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # A filter used to limit results when describing inbound or outbound
  # cross-cluster search connections. Multiple values can be specified per
  # filter. A cross-cluster search connection must match at least one of the
  # specified values for it to be returned from an operation.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the name of the filter.
    member name : ::String, "Name"

    # Contains one or more values for the filter.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  # Container for request parameters to `GetCompatibleElasticsearchVersions`
  # operation.
  class GetCompatibleElasticsearchVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    define_shape_methods
  end

  # Container for response returned by `GetCompatibleElasticsearchVersions`
  # operation.
  class GetCompatibleElasticsearchVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map of compatible Elasticsearch versions returned as part of the
    # `GetCompatibleElasticsearchVersions` operation.
    member compatible_elasticsearch_versions : ::Array(AWS::ElasticsearchService::CompatibleVersionsMap), "CompatibleElasticsearchVersions"

    define_shape_methods
  end

  # Container for request parameters to `GetPackageVersionHistory`
  # operation.
  class GetPackageVersionHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Returns an audit history of versions of the package.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # Limits results to a maximum number of versions.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Used for pagination. Only necessary if a previous API call includes a
    # non-null NextToken value. If provided, returns results for the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response returned by `GetPackageVersionHistory` operation.
  class GetPackageVersionHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member package_id : ::String, "PackageID"

    # List of `PackageVersionHistory` objects.
    member package_version_history_list : ::Array(AWS::ElasticsearchService::PackageVersionHistory), "PackageVersionHistoryList"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for request parameters to `GetUpgradeHistory` operation.
  class GetUpgradeHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response returned by `GetUpgradeHistory` operation.
  class GetUpgradeHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `UpgradeHistory` objects corresponding to each Upgrade or
    # Upgrade Eligibility Check performed on a domain returned as part of
    # `GetUpgradeHistoryResponse` object.
    member upgrade_histories : ::Array(AWS::ElasticsearchService::UpgradeHistory), "UpgradeHistories"

    # Pagination token that needs to be supplied to the next call to get the
    # next page of results
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for request parameters to `GetUpgradeStatus` operation.
  class GetUpgradeStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  # Container for response returned by `GetUpgradeStatus` operation.
  class GetUpgradeStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents one of 3 steps that an Upgrade or Upgrade Eligibility Check
    # does through:
    #
    # - PreUpgradeCheck
    # - Snapshot
    # - Upgrade
    member upgrade_step : (AWS::ElasticsearchService::UpgradeStep | ::String), "UpgradeStep", converter: AWS::ElasticsearchService::Converters::UpgradeStep

    # One of 4 statuses that a step can go through returned as part of the
    # `GetUpgradeStatusResponse` object. The status can take one of the
    # following values:
    #
    # - In Progress
    # - Succeeded
    # - Succeeded with Issues
    # - Failed
    member step_status : (AWS::ElasticsearchService::UpgradeStatus | ::String), "StepStatus", converter: AWS::ElasticsearchService::Converters::UpgradeStatus

    # A string that describes the update briefly
    member upgrade_name : ::String, "UpgradeName"

    define_shape_methods
  end

  # Specifies details of an inbound connection.
  class InboundCrossClusterSearchConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `DomainInformation` for the source Elasticsearch domain.
    member source_domain_info : AWS::ElasticsearchService::DomainInformation, "SourceDomainInfo"

    # Specifies the `DomainInformation` for the destination Elasticsearch
    # domain.
    member destination_domain_info : AWS::ElasticsearchService::DomainInformation, "DestinationDomainInfo"

    # Specifies the connection id for the inbound cross-cluster search
    # connection.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId"

    # Specifies the `InboundCrossClusterSearchConnectionStatus` for the
    # outbound connection.
    member connection_status : AWS::ElasticsearchService::InboundCrossClusterSearchConnectionStatus, "ConnectionStatus"

    define_shape_methods
  end

  # Specifies the coonection status of an inbound cross-cluster search
  # connection.
  class InboundCrossClusterSearchConnectionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state code for inbound connection. This can be one of the
    # following:
    #
    # - PENDING_ACCEPTANCE: Inbound connection is not yet accepted by
    #   destination domain owner.
    # - APPROVED: Inbound connection is pending acceptance by destination
    #   domain owner.
    # - REJECTING: Inbound connection rejection is in process.
    # - REJECTED: Inbound connection is rejected.
    # - DELETING: Inbound connection deletion is in progress.
    # - DELETED: Inbound connection is deleted and cannot be used further.
    member status_code : (AWS::ElasticsearchService::InboundCrossClusterSearchConnectionStatusCode | ::String), "StatusCode", converter: AWS::ElasticsearchService::Converters::InboundCrossClusterSearchConnectionStatusCode

    # Specifies verbose information for the inbound connection status.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::InboundCrossClusterSearchConnectionStatusCode, InboundCrossClusterSearchConnectionStatusCode,
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {Approved, "APPROVED", ""},
    {Rejecting, "REJECTING", ""},
    {Rejected, "REJECTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::InitiatedBy, InitiatedBy,
    {Customer, "CUSTOMER", ""},
    {Service, "SERVICE", ""},
  )

  # InstanceCountLimits represents the limits on number of instances that be
  # created in Amazon Elasticsearch for given InstanceType.
  class InstanceCountLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member minimum_instance_count : ::Int32, "MinimumInstanceCount", default: 0

    member maximum_instance_count : ::Int32, "MaximumInstanceCount", default: 0

    define_shape_methods
  end

  # InstanceLimits represents the list of instance related attributes that
  # are available for given InstanceType.
  class InstanceLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member instance_count_limits : AWS::ElasticsearchService::InstanceCountLimits, "InstanceCountLimits"

    define_shape_methods
  end

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error, exception
  # or failure (the failure is internal to the service) . Gives http status
  # code of 500.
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

  # The request processing has failed because of invalid pagination token
  # provided by customer. Returns an HTTP status code of 400.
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

  # An exception for trying to create or access sub-resource that is either
  # invalid or not supported. Gives http status code of 409.
  class InvalidTypeException < ServiceError
    json_error InvalidTypeExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for trying to create more than allowed resources or
  # sub-resources. Gives http status code of 409.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Limits for given InstanceType and for each of it's role.
  #
  # Limits contains following `StorageTypes,` `InstanceLimits` and
  # `AdditionalLimits`
  class Limits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # StorageType represents the list of storage related types and
    # attributes that are available for given InstanceType.
    member storage_types : ::Array(AWS::ElasticsearchService::StorageType), "StorageTypes"

    member instance_limits : AWS::ElasticsearchService::InstanceLimits, "InstanceLimits"

    # List of additional limits that are specific to a given InstanceType
    # and for each of it's `InstanceRole` .
    member additional_limits : ::Array(AWS::ElasticsearchService::AdditionalLimit), "AdditionalLimits"

    define_shape_methods
  end

  # Container for the parameters to the `ListDomainNames` operation.
  class ListDomainNamesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Optional parameter to filter the output by domain engine type.
    # Acceptable values are 'Elasticsearch' and 'OpenSearch'.
    member engine_type : (AWS::ElasticsearchService::EngineType | ::String), "EngineType", converter: AWS::ElasticsearchService::Converters::EngineType, ignore_serialize: true, http: {location: :query, wire: "engineType"}

    define_shape_methods
  end

  # The result of a `ListDomainNames` operation. Contains the names of all
  # domains owned by this account and their respective engine types.
  class ListDomainNamesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of domain names and respective engine types.
    member domain_names : ::Array(AWS::ElasticsearchService::DomainInfo), "DomainNames"

    define_shape_methods
  end

  # Container for request parameters to `ListDomainsForPackage` operation.
  class ListDomainsForPackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The package for which to list domains.
    member package_id : ::String, "PackageID", ignore_serialize: true, required: true, http: {location: :label, wire: "PackageID"}

    # Limits results to a maximum number of domains.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Used for pagination. Only necessary if a previous API call includes a
    # non-null NextToken value. If provided, returns results for the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response parameters to `ListDomainsForPackage` operation.
  class ListDomainsForPackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of `DomainPackageDetails` objects.
    member domain_package_details_list : ::Array(AWS::ElasticsearchService::DomainPackageDetails), "DomainPackageDetailsList"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListElasticsearchInstanceTypes`
  # operation.
  class ListElasticsearchInstanceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Version of Elasticsearch for which list of supported elasticsearch
    # instance types are needed.
    member elasticsearch_version : ::String, "ElasticsearchVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "ElasticsearchVersion"}

    # DomainName represents the name of the Domain that we are trying to
    # modify. This should be present only if we are querying for list of
    # available Elasticsearch instance types when modifying existing domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, http: {location: :query, wire: "domainName"}

    # Set this value to limit the number of results returned. Value provided
    # must be greater than 30 else it wont be honored.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # NextToken should be sent in case if earlier API call produced result
    # containing NextToken. It is used for pagination.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the parameters returned by
  # `ListElasticsearchInstanceTypes` operation.
  class ListElasticsearchInstanceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of instance types supported by Amazon Elasticsearch service for
    # given `ElasticsearchVersion`
    member elasticsearch_instance_types : ::Array((AWS::ElasticsearchService::ESPartitionInstanceType | ::String)), "ElasticsearchInstanceTypes", converter: ::JSON::ArrayConverter(AWS::ElasticsearchService::Converters::ESPartitionInstanceType)

    # In case if there are more results available NextToken would be
    # present, make further request to the same API with received NextToken
    # to paginate remaining results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListElasticsearchVersions`
  # operation.
  #
  # Use `MaxResults` to control the maximum number of results to retrieve in
  # a single call.
  #
  # Use `NextToken` in response to retrieve more results. If the received
  # response does not contain a NextToken, then there are no more results to
  # retrieve.
  class ListElasticsearchVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Set this value to limit the number of results returned. Value provided
    # must be greater than 10 else it wont be honored.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for the parameters for response received from
  # `ListElasticsearchVersions` operation.
  class ListElasticsearchVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member elasticsearch_versions : ::Array(::String), "ElasticsearchVersions"

    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for request parameters to `ListPackagesForDomain` operation.
  class ListPackagesForDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain for which you want to list associated packages.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Limits results to a maximum number of packages.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Used for pagination. Only necessary if a previous API call includes a
    # non-null NextToken value. If provided, returns results for the next
    # page.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response parameters to `ListPackagesForDomain` operation.
  class ListPackagesForDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of `DomainPackageDetails` objects.
    member domain_package_details_list : ::Array(AWS::ElasticsearchService::DomainPackageDetails), "DomainPackageDetailsList"

    # Pagination token that needs to be supplied to the next call to get the
    # next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Container for the parameters to the `ListTags` operation. Specify the
  # `ARN` for the Elasticsearch domain to which the tags are attached that
  # you want to view are attached.
  class ListTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify the `ARN` for the Elasticsearch domain to which the tags are
    # attached that you want to view.
    member arn : ::String, "ARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods
  end

  # The result of a `ListTags` operation. Contains tags for all requested
  # Elasticsearch domains.
  class ListTagsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of `Tag` for the requested Elasticsearch domain.
    member tag_list : ::Array(AWS::ElasticsearchService::Tag), "TagList"

    define_shape_methods
  end

  # Retrieves information about each principal that is allowed to access a
  # given Amazon OpenSearch Service domain through the use of an interface
  # VPC endpoint
  class ListVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain to retrieve access
    # information for.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response parameters to the `ListVpcEndpointAccess`
  # operation. Returns a list of accounts id and account type authorized to
  # manage VPC endpoints.
  class ListVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of `AuthorizedPrincipal` describing the details of the
    # permissions to manage VPC endpoints against the specified domain.
    member authorized_principal_list : ::Array(AWS::ElasticsearchService::AuthorizedPrincipal), "AuthorizedPrincipalList", required: true

    # **Required.**
    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  # Container for request parameters to the `ListVpcEndpointsForDomain`
  # operation. Specifies the domain whose VPC endpoints will be listed.
  class ListVpcEndpointsForDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the ElasticSearch domain whose VPC endpoints are to be listed.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response parameters to the `ListVpcEndpointsForDomain`
  # operation. Returns a list containing summarized details of the VPC
  # endpoints.
  class ListVpcEndpointsForDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides list of `VpcEndpointSummary` summarizing details of the VPC
    # endpoints.
    member vpc_endpoint_summary_list : ::Array(AWS::ElasticsearchService::VpcEndpointSummary), "VpcEndpointSummaryList", required: true

    # **Required.**
    # Information about each endpoint associated with the domain.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  # Container for request parameters to the `ListVpcEndpoints` operation.
  class ListVpcEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Container for response parameters to the `ListVpcEndpoints` operation.
  # Returns a list containing summarized details of the VPC endpoints.
  class ListVpcEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about each endpoint.
    member vpc_endpoint_summary_list : ::Array(AWS::ElasticsearchService::VpcEndpointSummary), "VpcEndpointSummaryList", required: true

    # **Required.**
    # Provides an identifier to allow retrieval of paginated results.
    member next_token : ::String, "NextToken", required: true

    define_shape_methods
  end

  # Log Publishing option that is set for given domain.
  #
  # Attributes and their details:
  #
  # - CloudWatchLogsLogGroupArn: ARN of the Cloudwatch log group to which
  #   log needs to be published.
  # - Enabled: Whether the log publishing for given log type is enabled or
  #   not
  class LogPublishingOption
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member cloud_watch_logs_log_group_arn : ::String, "CloudWatchLogsLogGroupArn"

    # Specifies whether given log publishing option is enabled or not.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # The configured log publishing options for the domain and their current
  # status.
  class LogPublishingOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The log publishing options configured for the Elasticsearch domain.
    member options : ::Hash((AWS::ElasticsearchService::LogType | ::String), AWS::ElasticsearchService::LogPublishingOption), "Options", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ElasticsearchService::LogType, AWS::JSON::IdentityConverter(AWS::ElasticsearchService::LogPublishingOption))

    # The status of the log publishing options for the Elasticsearch domain.
    # See `OptionStatus` for the status information that's included.
    member status : AWS::ElasticsearchService::OptionStatus, "Status"

    define_shape_methods
  end

  # Type of Log File, it can be one of the following:
  #
  # - INDEX_SLOW_LOGS: Index slow logs contain insert requests that took
  #   more time than configured index query log threshold to execute.
  # - SEARCH_SLOW_LOGS: Search slow logs contain search queries that took
  #   more time than configured search query log threshold to execute.
  # - ES_APPLICATION_LOGS: Elasticsearch application logs contain
  #   information about errors and warnings raised during the operation of
  #   the service and can be useful for troubleshooting.
  # - AUDIT_LOGS: Audit logs contain records of user requests for access
  #   from the domain.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::LogType, LogType,
    {IndexSlowLogs, "INDEX_SLOW_LOGS", ""},
    {SearchSlowLogs, "SEARCH_SLOW_LOGS", ""},
    {EsApplicationLogs, "ES_APPLICATION_LOGS", ""},
    {AuditLogs, "AUDIT_LOGS", ""},
  )

  # Credentials for the master user: username and password, ARN, or both.
  class MasterUserOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ARN for the master user (if IAM is enabled).
    member master_user_arn : ::String, "MasterUserARN"

    # The master user's username, which is stored in the Amazon
    # Elasticsearch Service domain's internal database.
    member master_user_name : ::String, "MasterUserName"

    # The master user's password, which is stored in the Amazon
    # Elasticsearch Service domain's internal database.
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
    # - **PLAIN_TEXT**: Contain direct values such as "1", "True", or
    #   "c5.large.search".
    # - **STRINGIFIED_JSON**: Contain content in JSON format, such as
    #   {"Enabled":"True"}".
    member value_type : (AWS::ElasticsearchService::PropertyValueType | ::String), "ValueType", converter: AWS::ElasticsearchService::Converters::PropertyValueType

    define_shape_methods
  end

  # Specifies the node-to-node encryption options.
  class NodeToNodeEncryptionOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify true to enable node-to-node encryption.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Status of the node-to-node encryption options for the specified
  # Elasticsearch domain.
  class NodeToNodeEncryptionOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the node-to-node encryption options for the specified
    # Elasticsearch domain.
    member options : AWS::ElasticsearchService::NodeToNodeEncryptionOptions, "Options", required: true

    # **Required.**
    # Specifies the status of the node-to-node encryption options for the
    # specified Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # The state of a requested change. One of the following:
  #
  # - Processing: The request change is still in-process.
  # - Active: The request change is processed and deployed to the
  #   Elasticsearch domain.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::OptionState, OptionState,
    {RequiresIndexDocuments, "RequiresIndexDocuments", ""},
    {Processing, "Processing", ""},
    {Active, "Active", ""},
  )

  # Provides the current status of the entity.
  class OptionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Timestamp which tells the creation date for the entity.
    member creation_date : ::Time, "CreationDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp which tells the last updated time for the entity.
    member update_date : ::Time, "UpdateDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Provides the `OptionState` for the Elasticsearch domain.
    member state : (AWS::ElasticsearchService::OptionState | ::String), "State", converter: AWS::ElasticsearchService::Converters::OptionState, required: true

    # Specifies the latest version for the entity.
    member update_version : ::Int32, "UpdateVersion", default: 0

    # Indicates whether the Elasticsearch domain is being deleted.
    member pending_deletion : ::Bool, "PendingDeletion"

    define_shape_methods
  end

  # Specifies details of an outbound connection.
  class OutboundCrossClusterSearchConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `DomainInformation` for the source Elasticsearch domain.
    member source_domain_info : AWS::ElasticsearchService::DomainInformation, "SourceDomainInfo"

    # Specifies the `DomainInformation` for the destination Elasticsearch
    # domain.
    member destination_domain_info : AWS::ElasticsearchService::DomainInformation, "DestinationDomainInfo"

    # Specifies the connection id for the outbound cross-cluster search
    # connection.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId"

    # Specifies the connection alias for the outbound cross-cluster search
    # connection.
    member connection_alias : ::String, "ConnectionAlias"

    # Specifies the `OutboundCrossClusterSearchConnectionStatus` for the
    # outbound connection.
    member connection_status : AWS::ElasticsearchService::OutboundCrossClusterSearchConnectionStatus, "ConnectionStatus"

    define_shape_methods
  end

  # Specifies the connection status of an outbound cross-cluster search
  # connection.
  class OutboundCrossClusterSearchConnectionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The state code for outbound connection. This can be one of the
    # following:
    #
    # - VALIDATING: The outbound connection request is being validated.
    # - VALIDATION_FAILED: Validation failed for the connection request.
    # - PENDING_ACCEPTANCE: Outbound connection request is validated and is
    #   not yet accepted by destination domain owner.
    # - PROVISIONING: Outbound connection request is in process.
    # - ACTIVE: Outbound connection is active and ready to use.
    # - REJECTED: Outbound connection request is rejected by destination
    #   domain owner.
    # - DELETING: Outbound connection deletion is in progress.
    # - DELETED: Outbound connection is deleted and cannot be used further.
    member status_code : (AWS::ElasticsearchService::OutboundCrossClusterSearchConnectionStatusCode | ::String), "StatusCode", converter: AWS::ElasticsearchService::Converters::OutboundCrossClusterSearchConnectionStatusCode

    # Specifies verbose information for the outbound connection status.
    member message : ::String, "Message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::OutboundCrossClusterSearchConnectionStatusCode, OutboundCrossClusterSearchConnectionStatusCode,
    {PendingAcceptance, "PENDING_ACCEPTANCE", ""},
    {Validating, "VALIDATING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Rejected, "REJECTED", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
  )

  # The overall status value of the domain configuration change.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::OverallChangeStatus, OverallChangeStatus,
    {Pending, "PENDING", ""},
    {Processing, "PROCESSING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # Basic information about a package.
  class PackageDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Internal ID of the package.
    member package_id : ::String, "PackageID"

    # User specified name of the package.
    member package_name : ::String, "PackageName"

    # Currently supports only TXT-DICTIONARY.
    member package_type : (AWS::ElasticsearchService::PackageType | ::String), "PackageType", converter: AWS::ElasticsearchService::Converters::PackageType

    # User-specified description of the package.
    member package_description : ::String, "PackageDescription"

    # Current state of the package. Values are
    # COPYING/COPY_FAILED/AVAILABLE/DELETING/DELETE_FAILED
    member package_status : (AWS::ElasticsearchService::PackageStatus | ::String), "PackageStatus", converter: AWS::ElasticsearchService::Converters::PackageStatus

    # Timestamp which tells creation date of the package.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    member last_updated_at : ::Time, "LastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    member available_package_version : ::String, "AvailablePackageVersion"

    # Additional information if the package is in an error state. Null
    # otherwise.
    member error_details : AWS::ElasticsearchService::ErrorDetails, "ErrorDetails"

    define_shape_methods
  end

  # The S3 location for importing the package specified as `S3BucketName`
  # and `S3Key`
  class PackageSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Name of the bucket containing the package.
    member s3_bucket_name : ::String, "S3BucketName"

    # Key (file name) of the package.
    member s3_key : ::String, "S3Key"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::PackageStatus, PackageStatus,
    {Copying, "COPYING", ""},
    {CopyFailed, "COPY_FAILED", ""},
    {Validating, "VALIDATING", ""},
    {ValidationFailed, "VALIDATION_FAILED", ""},
    {Available, "AVAILABLE", ""},
    {Deleting, "DELETING", ""},
    {Deleted, "DELETED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::PackageType, PackageType,
    {TxtDictionary, "TXT-DICTIONARY", ""},
  )

  # Details of a package version.
  class PackageVersionHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Version of the package.
    member package_version : ::String, "PackageVersion"

    # A message associated with the version.
    member commit_message : ::String, "CommitMessage"

    # Timestamp which tells creation time of the package version.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::PauseState, PauseState,
    {Active, "Active", ""},
    {Completed, "Completed", ""},
    {Scheduled, "Scheduled", ""},
    {Disabled, "Disabled", ""},
  )

  # Specifies the type of AWS account permitted to manage VPC endpoints.:
  #
  # - AWS_ACCOUNT: Indicates that the account is owned by an AWS user.
  # - AWS_SERVICE: Indicates the the account is owned by an AWS service.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::PrincipalType, PrincipalType,
    {AwsAccount, "AWS_ACCOUNT", ""},
    {AwsService, "AWS_SERVICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::PropertyValueType, PropertyValueType,
    {PlainText, "PLAIN_TEXT", ""},
    {StringifiedJson, "STRINGIFIED_JSON", ""},
  )

  # Container for parameters to
  # `PurchaseReservedElasticsearchInstanceOffering`
  class PurchaseReservedElasticsearchInstanceOfferingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the reserved Elasticsearch instance offering to purchase.
    member reserved_elasticsearch_instance_offering_id : ::String, "ReservedElasticsearchInstanceOfferingId", required: true

    # **Required.**
    # A customer-specified identifier to track this reservation.
    member reservation_name : ::String, "ReservationName", required: true

    # The number of Elasticsearch instances to reserve.
    member instance_count : ::Int32, "InstanceCount"

    define_shape_methods
  end

  # Represents the output of a
  # `PurchaseReservedElasticsearchInstanceOffering` operation.
  class PurchaseReservedElasticsearchInstanceOfferingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details of the reserved Elasticsearch instance which was purchased.
    member reserved_elasticsearch_instance_id : ::String, "ReservedElasticsearchInstanceId"

    # The customer-specified identifier used to track this reservation.
    member reservation_name : ::String, "ReservationName"

    define_shape_methods
  end

  # Contains the specific price and frequency of a recurring charges for a
  # reserved Elasticsearch instance, or for a reserved Elasticsearch
  # instance offering.
  class RecurringCharge
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The monetary amount of the recurring charge.
    member recurring_charge_amount : ::Float64, "RecurringChargeAmount", converter: AWS::JSON::Float64Converter

    # The frequency of the recurring charge.
    member recurring_charge_frequency : ::String, "RecurringChargeFrequency"

    define_shape_methods
  end

  # Container for the parameters to the
  # `RejectInboundCrossClusterSearchConnection` operation.
  class RejectInboundCrossClusterSearchConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the inbound connection that you want to reject.
    member cross_cluster_search_connection_id : ::String, "CrossClusterSearchConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "CrossClusterSearchConnectionId"}

    define_shape_methods
  end

  # The result of a `RejectInboundCrossClusterSearchConnection` operation.
  # Contains details of rejected inbound connection.
  class RejectInboundCrossClusterSearchConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `InboundCrossClusterSearchConnection` of rejected
    # inbound connection.
    member cross_cluster_search_connection : AWS::ElasticsearchService::InboundCrossClusterSearchConnection, "CrossClusterSearchConnection"

    define_shape_methods
  end

  # Container for the parameters to the `RemoveTags` operation. Specify the
  # `ARN` for the Elasticsearch domain from which you want to remove the
  # specified `TagKey`.
  class RemoveTagsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the `ARN` for the Elasticsearch domain from which you want
    # to delete the specified tags.
    member arn : ::String, "ARN", required: true

    # **Required.**
    # Specifies the `TagKey` list which you want to remove from the
    # Elasticsearch domain.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # Details of a reserved Elasticsearch instance.
  class ReservedElasticsearchInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer-specified identifier to track this reservation.
    member reservation_name : ::String, "ReservationName"

    # The unique identifier for the reservation.
    member reserved_elasticsearch_instance_id : ::String, "ReservedElasticsearchInstanceId"

    # The offering identifier.
    member reserved_elasticsearch_instance_offering_id : ::String, "ReservedElasticsearchInstanceOfferingId"

    # The Elasticsearch instance type offered by the reserved instance
    # offering.
    member elasticsearch_instance_type : (AWS::ElasticsearchService::ESPartitionInstanceType | ::String), "ElasticsearchInstanceType", converter: AWS::ElasticsearchService::Converters::ESPartitionInstanceType

    # The time the reservation started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The duration, in seconds, for which the Elasticsearch instance is
    # reserved.
    member duration : ::Int32, "Duration", default: 0

    # The upfront fixed charge you will paid to purchase the specific
    # reserved Elasticsearch instance offering.
    member fixed_price : ::Float64, "FixedPrice", converter: AWS::JSON::Float64Converter

    # The rate you are charged for each hour for the domain that is using
    # this reserved instance.
    member usage_price : ::Float64, "UsagePrice", converter: AWS::JSON::Float64Converter

    # The currency code for the reserved Elasticsearch instance offering.
    member currency_code : ::String, "CurrencyCode"

    # The number of Elasticsearch instances that have been reserved.
    member elasticsearch_instance_count : ::Int32, "ElasticsearchInstanceCount", default: 0

    # The state of the reserved Elasticsearch instance.
    member state : ::String, "State"

    # The payment option as defined in the reserved Elasticsearch instance
    # offering.
    member payment_option : (AWS::ElasticsearchService::ReservedElasticsearchInstancePaymentOption | ::String), "PaymentOption", converter: AWS::ElasticsearchService::Converters::ReservedElasticsearchInstancePaymentOption

    # The charge to your account regardless of whether you are creating any
    # domains using the instance offering.
    member recurring_charges : ::Array(AWS::ElasticsearchService::RecurringCharge), "RecurringCharges"

    define_shape_methods
  end

  # Details of a reserved Elasticsearch instance offering.
  class ReservedElasticsearchInstanceOffering
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Elasticsearch reserved instance offering identifier.
    member reserved_elasticsearch_instance_offering_id : ::String, "ReservedElasticsearchInstanceOfferingId"

    # The Elasticsearch instance type offered by the reserved instance
    # offering.
    member elasticsearch_instance_type : (AWS::ElasticsearchService::ESPartitionInstanceType | ::String), "ElasticsearchInstanceType", converter: AWS::ElasticsearchService::Converters::ESPartitionInstanceType

    # The duration, in seconds, for which the offering will reserve the
    # Elasticsearch instance.
    member duration : ::Int32, "Duration", default: 0

    # The upfront fixed charge you will pay to purchase the specific
    # reserved Elasticsearch instance offering.
    member fixed_price : ::Float64, "FixedPrice", converter: AWS::JSON::Float64Converter

    # The rate you are charged for each hour the domain that is using the
    # offering is running.
    member usage_price : ::Float64, "UsagePrice", converter: AWS::JSON::Float64Converter

    # The currency code for the reserved Elasticsearch instance offering.
    member currency_code : ::String, "CurrencyCode"

    # Payment option for the reserved Elasticsearch instance offering
    member payment_option : (AWS::ElasticsearchService::ReservedElasticsearchInstancePaymentOption | ::String), "PaymentOption", converter: AWS::ElasticsearchService::Converters::ReservedElasticsearchInstancePaymentOption

    # The charge to your account regardless of whether you are creating any
    # domains using the instance offering.
    member recurring_charges : ::Array(AWS::ElasticsearchService::RecurringCharge), "RecurringCharges"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ReservedElasticsearchInstancePaymentOption, ReservedElasticsearchInstancePaymentOption,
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

  # An exception for creating a resource that already exists. Gives http
  # status code of 400.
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

  # An exception for accessing or deleting a resource that does not exist.
  # Gives http status code of 400.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The action that ends the retention period. `RollbackToPrimaryCluster`
  # moves the domain back to the primary cluster. `DeletePrimaryCluster`
  # deletes the primary cluster.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::RetentionAction, RetentionAction,
    {RollbackToPrimaryCluster, "RollbackToPrimaryCluster", ""},
    {DeletePrimaryCluster, "DeletePrimaryCluster", ""},
  )

  # Controls how long the cluster that you cut over from is kept after cutover
  # completes. Specify exactly one of `RetentionInHours` or `RetentionAction`.
  module RetentionOptions
    module Readers
      define_variant_readers(
        {as_retention_in_hours, Variants::RetentionInHours, ::Int32},
        {as_retention_action, Variants::RetentionAction, (AWS::ElasticsearchService::RetentionAction | ::String)},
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
        getter value : (AWS::ElasticsearchService::RetentionAction | ::String)

        def initialize(@value : (AWS::ElasticsearchService::RetentionAction | ::String))
        end

        include Readers
        override_variant_reader(as_retention_action, (AWS::ElasticsearchService::RetentionAction | ::String))

        def self.new(pull : ::JSON::PullParser)
          new(AWS::ElasticsearchService::Converters::RetentionAction.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::ElasticsearchService::Converters::RetentionAction.to_json(value, json)
        end
      end
    end

    alias Type = Variants::RetentionInHours | Variants::RetentionAction | Unknown

    define_variant_factories(
      {retention_in_hours, RetentionInHours, ::Int32},
      {retention_action, RetentionAction, (AWS::ElasticsearchService::RetentionAction | ::String)},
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
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("ElasticsearchService::RetentionOptions::Unknown"))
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
        pull.read_array { arr << ::AWS::ElasticsearchService::RetentionOptions.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::ElasticsearchService::RetentionOptions.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::ElasticsearchService::RetentionOptions.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::ElasticsearchService::RetentionOptions.to_json(__v, json) } }
        end
      end
    end
  end

  # Revokes access to an Amazon OpenSearch Service domain that was provided
  # through an interface VPC endpoint.
  class RevokeVpcEndpointAccessRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the OpenSearch Service domain.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # **Required.**
    # The account ID to revoke access from.
    member account : ::String, "Account", required: true

    define_shape_methods
  end

  # Container for response parameters to the `RevokeVpcEndpointAccess`
  # operation. The response body for this operation is empty.
  class RevokeVpcEndpointAccessResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Specifies the rollback state while disabling Auto-Tune for the domain.
  # Valid values are NO_ROLLBACK, DEFAULT_ROLLBACK.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::RollbackOnDisable, RollbackOnDisable,
    {NoRollback, "NO_ROLLBACK", ""},
    {DefaultRollback, "DEFAULT_ROLLBACK", ""},
  )

  # Specifies the encryption settings for the tables in a service-managed
  # Amazon S3 Tables catalog.
  class S3TablesEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether to encrypt the tables with the AWS KMS key specified in
    # `KmsKeyArn`. Accepted values true or false
    member enabled : ::Bool, "Enabled"

    # The ARN of the AWS KMS key to encrypt the tables with. Takes the form
    # `arn:aws:kms:region:account-id:key/key-id`.
    member kms_key_arn : ::String, "KmsKeyArn"

    define_shape_methods
  end

  # Specifies the SAML Identity Provider's information.
  class SAMLIdp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Metadata of the SAML application in xml format.
    member metadata_content : ::String, "MetadataContent", required: true

    # **Required.**
    # The unique Entity ID of the application in SAML Identity Provider.
    member entity_id : ::String, "EntityId", required: true

    define_shape_methods
  end

  # Specifies the SAML application configuration for the domain.
  class SAMLOptionsInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True if SAML is enabled.
    member enabled : ::Bool, "Enabled"

    # Specifies the SAML Identity Provider's information.
    member idp : AWS::ElasticsearchService::SAMLIdp, "Idp"

    # The SAML master username, which is stored in the Amazon Elasticsearch
    # Service domain's internal database.
    member master_user_name : ::String, "MasterUserName"

    # The backend role to which the SAML master user is mapped to.
    member master_backend_role : ::String, "MasterBackendRole"

    # The key to use for matching the SAML Subject attribute.
    member subject_key : ::String, "SubjectKey"

    # The key to use for matching the SAML Roles attribute.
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

    # Describes the SAML Identity Provider's information.
    member idp : AWS::ElasticsearchService::SAMLIdp, "Idp"

    # The key used for matching the SAML Subject attribute.
    member subject_key : ::String, "SubjectKey"

    # The key used for matching the SAML Roles attribute.
    member roles_key : ::String, "RolesKey"

    # The duration, in minutes, after which a user session becomes inactive.
    member session_timeout_minutes : ::Int32, "SessionTimeoutMinutes"

    define_shape_methods
  end

  # Specifies Auto-Tune action type. Valid values are JVM_HEAP_SIZE_TUNING
  # and JVM_YOUNG_GEN_TUNING.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ScheduledAutoTuneActionType, ScheduledAutoTuneActionType,
    {JvmHeapSizeTuning, "JVM_HEAP_SIZE_TUNING", ""},
    {JvmYoungGenTuning, "JVM_YOUNG_GEN_TUNING", ""},
  )

  # Specifies details of the scheduled Auto-Tune action. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  class ScheduledAutoTuneDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies timestamp for the Auto-Tune action scheduled for the domain.
    member date : ::Time, "Date", converter: AWS::JSON::EpochSecondsConverter

    # Specifies Auto-Tune action type. Valid values are JVM_HEAP_SIZE_TUNING
    # and JVM_YOUNG_GEN_TUNING.
    member action_type : (AWS::ElasticsearchService::ScheduledAutoTuneActionType | ::String), "ActionType", converter: AWS::ElasticsearchService::Converters::ScheduledAutoTuneActionType

    # Specifies Auto-Tune action description.
    member action : ::String, "Action"

    # Specifies Auto-Tune action severity. Valid values are LOW, MEDIUM and
    # HIGH.
    member severity : (AWS::ElasticsearchService::ScheduledAutoTuneSeverityType | ::String), "Severity", converter: AWS::ElasticsearchService::Converters::ScheduledAutoTuneSeverityType

    define_shape_methods
  end

  # Specifies Auto-Tune action severity. Valid values are LOW, MEDIUM and
  # HIGH.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::ScheduledAutoTuneSeverityType, ScheduledAutoTuneSeverityType,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  # Specifies the configuration for an Amazon S3 Tables catalog that the
  # service creates and manages for the domain.
  class ServiceManagedS3TablesCatalog
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Encryption settings for the tables in the catalog.
    member encryption_configuration : AWS::ElasticsearchService::S3TablesEncryptionConfiguration, "EncryptionConfiguration"

    define_shape_methods
  end

  # The current options of an Elasticsearch domain service software options.
  class ServiceSoftwareOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current service software version that is present on the domain.
    member current_version : ::String, "CurrentVersion"

    # The new service software version if one is available.
    member new_version : ::String, "NewVersion"

    # `True` if you are able to update you service software version. `False`
    # if you are not able to update your service software version.
    member update_available : ::Bool, "UpdateAvailable"

    # `True` if you are able to cancel your service software version update.
    # `False` if you are not able to cancel your service software version.
    member cancellable : ::Bool, "Cancellable"

    # The status of your service software update. This field can take the
    # following values: `ELIGIBLE`, `PENDING_UPDATE`, `IN_PROGRESS`,
    # `COMPLETED`, and `NOT_ELIGIBLE`.
    member update_status : (AWS::ElasticsearchService::DeploymentStatus | ::String), "UpdateStatus", converter: AWS::ElasticsearchService::Converters::DeploymentStatus

    # The description of the `UpdateStatus`.
    member description : ::String, "Description"

    # Timestamp, in Epoch time, until which you can manually request a
    # service software update. After this date, we automatically update your
    # service software.
    member automated_update_date : ::Time, "AutomatedUpdateDate", converter: AWS::JSON::EpochSecondsConverter

    # `True` if a service software is never automatically updated. `False`
    # if a service software is automatically updated after
    # `AutomatedUpdateDate`.
    member optional_deployment : ::Bool, "OptionalDeployment"

    define_shape_methods
  end

  # Specifies the time, in UTC format, when the service takes a daily
  # automated snapshot of the specified Elasticsearch domain. Default value
  # is `0` hours.
  class SnapshotOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the time, in UTC format, when the service takes a daily
    # automated snapshot of the specified Elasticsearch domain. Default
    # value is `0` hours.
    member automated_snapshot_start_hour : ::Int32, "AutomatedSnapshotStartHour"

    define_shape_methods
  end

  # Status of a daily automated snapshot.
  class SnapshotOptionsStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the daily snapshot options specified for the Elasticsearch
    # domain.
    member options : AWS::ElasticsearchService::SnapshotOptions, "Options", required: true

    # **Required.**
    # Specifies the status of a daily automated snapshot.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Container for the parameters to the
  # `StartElasticsearchServiceSoftwareUpdate` operation. Specifies the name
  # of the Elasticsearch domain that you wish to schedule a service software
  # update on.
  class StartElasticsearchServiceSoftwareUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain that you want to update to the latest service
    # software.
    member domain_name : ::String, "DomainName", required: true

    define_shape_methods
  end

  # The result of a `StartElasticsearchServiceSoftwareUpdate` operation.
  # Contains the status of the update.
  class StartElasticsearchServiceSoftwareUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the Elasticsearch service software update.
    member service_software_options : AWS::ElasticsearchService::ServiceSoftwareOptions, "ServiceSoftwareOptions"

    define_shape_methods
  end

  # StorageTypes represents the list of storage related types and their
  # attributes that are available for given InstanceType.
  class StorageType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member storage_type_name : ::String, "StorageTypeName"

    member storage_sub_type_name : ::String, "StorageSubTypeName"

    # List of limits that are applicable for given storage type.
    member storage_type_limits : ::Array(AWS::ElasticsearchService::StorageTypeLimit), "StorageTypeLimits"

    define_shape_methods
  end

  # Limits that are applicable for given storage type.
  class StorageTypeLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of storage limits that are applicable for given storage type. If
    # `StorageType` is ebs, following storage options are applicable
    #
    # - MinimumVolumeSize
    # - MaximumVolumeSize
    # - MaximumIops
    # - MinimumIops
    # - MaximumThroughput
    # - MinimumThroughput
    member limit_name : ::String, "LimitName"

    # Values for the `StorageTypeLimit$LimitName` .
    member limit_values : ::Array(::String), "LimitValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::TLSSecurityPolicy, TLSSecurityPolicy,
    {PolicyMinTls10201907, "Policy-Min-TLS-1-0-2019-07", ""},
    {PolicyMinTls12201907, "Policy-Min-TLS-1-2-2019-07", ""},
    {PolicyMinTls12Pfs202310, "Policy-Min-TLS-1-2-PFS-2023-10", ""},
    {PolicyMinTls12Rfc9151Fips202408, "Policy-Min-TLS-1-2-RFC9151-FIPS-2024-08", ""},
  )

  # Specifies a key value pair for a resource tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the `TagKey`, the name of the tag. Tag keys must be unique
    # for the Elasticsearch domain to which they are attached.
    member key : ::String, "Key", required: true

    # **Required.**
    # Specifies the `TagValue`, the value assigned to the corresponding tag
    # key. Tag values can be null and do not have to be unique in a tag set.
    # For example, you can have a key value pair in a tag set of `project :
    # Trinity` and `cost-center : Trinity`
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Specifies the unit of a maintenance schedule duration. Valid value is
  # HOUR. See the [Developer
  # Guide](https://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/auto-tune.html)
  # for more information.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::TimeUnit, TimeUnit,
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
    member current : AWS::ElasticsearchService::TrafficPercents, "Current", required: true

    # **Required.**
    # The requested traffic split.
    member target : AWS::ElasticsearchService::TrafficPercents, "Target", required: true

    # **Required.**
    # The status of the traffic shift.
    member status : (AWS::ElasticsearchService::TrafficSplitStatus | ::String), "Status", converter: AWS::ElasticsearchService::Converters::TrafficSplitStatus, required: true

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
    member strategy : (AWS::ElasticsearchService::TrafficStrategy | ::String), "Strategy", converter: AWS::ElasticsearchService::Converters::TrafficStrategy, required: true

    # **Required.**
    # The percentage of search traffic, from 0 to 100, to send to the cloned
    # cluster. The rest goes to the primary cluster.
    member clone_read_traffic_percent : ::Int32, "CloneReadTrafficPercent", default: 0, required: true

    define_shape_methods
  end

  # The status of a traffic shift.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::TrafficSplitStatus, TrafficSplitStatus,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
  )

  # The strategy used to shift traffic between the primary and cloned
  # clusters.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::TrafficStrategy, TrafficStrategy,
    {ShiftReadTrafficPercent, "ShiftReadTrafficPercent", ""},
  )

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
    member traffic_split_options : AWS::ElasticsearchService::TrafficSplitRequestOptions, "TrafficSplitOptions"

    # Cuts the domain over to the cloned cluster or back to the primary
    # cluster.
    member cutover_options : AWS::ElasticsearchService::CutoverRequestOptions, "CutoverOptions"

    # Changes the retention period, or ends it after cutover completes.
    member retention_options : AWS::ElasticsearchService::RetentionOptions::Type, "RetentionOptions", converter: AWS::ElasticsearchService::RetentionOptions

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
    member cutover_options : AWS::ElasticsearchService::CutoverOptions, "CutoverOptions"

    # The current and requested traffic split, and the status of the traffic
    # shift.
    member traffic_split_options : AWS::ElasticsearchService::TrafficSplitOptions, "TrafficSplitOptions"

    # The retention settings for the upgrade.
    member retention_options : AWS::ElasticsearchService::RetentionOptions::Type, "RetentionOptions", converter: AWS::ElasticsearchService::RetentionOptions

    define_shape_methods
  end

  # Container for the parameters to the `UpdateElasticsearchDomain`
  # operation. Specifies the type and number of instances in the domain
  # cluster.
  class UpdateElasticsearchDomainConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Elasticsearch domain that you are updating.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The type and number of instances to instantiate for the domain
    # cluster.
    member elasticsearch_cluster_config : AWS::ElasticsearchService::ElasticsearchClusterConfig, "ElasticsearchClusterConfig"

    # Specify the type and size of the EBS volume that you want to use.
    member ebs_options : AWS::ElasticsearchService::EBSOptions, "EBSOptions"

    # Option to set the time, in UTC format, for the daily automated
    # snapshot. Default value is `0` hours.
    member snapshot_options : AWS::ElasticsearchService::SnapshotOptions, "SnapshotOptions"

    # Options to specify the subnets and security groups for VPC endpoint.
    # For more information, see [Creating a
    # VPC](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html#es-creating-vpc)
    # in *VPC Endpoints for Amazon Elasticsearch Service Domains*
    member vpc_options : AWS::ElasticsearchService::VPCOptions, "VPCOptions"

    # Options to specify the Cognito user and identity pools for Kibana
    # authentication. For more information, see [Amazon Cognito
    # Authentication for
    # Kibana](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-cognito-auth.html).
    member cognito_options : AWS::ElasticsearchService::CognitoOptions, "CognitoOptions"

    # Modifies the advanced option to allow references to indices in an HTTP
    # request body. Must be `false` when configuring access to individual
    # sub-resources. By default, the value is `true`. See [Configuration
    # Advanced
    # Options](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-advanced-options)
    # for more information.
    member advanced_options : ::Hash(::String, ::String), "AdvancedOptions"

    # IAM access policy as a JSON-formatted string.
    member access_policies : ::String, "AccessPolicies"

    # Map of `LogType` and `LogPublishingOption`, each containing options to
    # publish a given type of Elasticsearch log.
    member log_publishing_options : ::Hash((AWS::ElasticsearchService::LogType | ::String), AWS::ElasticsearchService::LogPublishingOption), "LogPublishingOptions", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ElasticsearchService::LogType, AWS::JSON::IdentityConverter(AWS::ElasticsearchService::LogPublishingOption))

    # Options for publishing the domain's data to a data catalog, such as a
    # service-managed Amazon S3 Tables catalog.
    member catalog_options : AWS::ElasticsearchService::CatalogOptions, "CatalogOptions"

    # Options to specify configuration that will be applied to the domain
    # endpoint.
    member domain_endpoint_options : AWS::ElasticsearchService::DomainEndpointOptions, "DomainEndpointOptions"

    # Specifies advanced security options.
    member advanced_security_options : AWS::ElasticsearchService::AdvancedSecurityOptionsInput, "AdvancedSecurityOptions"

    # Specifies the NodeToNodeEncryptionOptions.
    member node_to_node_encryption_options : AWS::ElasticsearchService::NodeToNodeEncryptionOptions, "NodeToNodeEncryptionOptions"

    # Specifies the Encryption At Rest Options.
    member encryption_at_rest_options : AWS::ElasticsearchService::EncryptionAtRestOptions, "EncryptionAtRestOptions"

    # Specifies Auto-Tune options.
    member auto_tune_options : AWS::ElasticsearchService::AutoTuneOptions, "AutoTuneOptions"

    # This flag, when set to True, specifies whether the
    # `UpdateElasticsearchDomain` request should return the results of
    # validation checks without actually applying the change. This flag,
    # when set to True, specifies the deployment mechanism through which the
    # update shall be applied on the domain. This will not actually perform
    # the Update.
    member dry_run : ::Bool, "DryRun"

    # Specifies the deployment strategy options.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOptions, "DeploymentStrategyOptions"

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
    member automated_snapshot_pause_options : AWS::ElasticsearchService::AutomatedSnapshotPauseRequestOptions, "AutomatedSnapshotPauseOptions"

    # The primary use case for the domain. For valid values, see
    # `DomainUseCase`.
    member use_case : (AWS::ElasticsearchService::DomainUseCase | ::String), "UseCase", converter: AWS::ElasticsearchService::Converters::DomainUseCase

    # The engine mode for the domain. For valid values and requirements, see
    # `DomainEngineMode`.
    member engine_mode : (AWS::ElasticsearchService::DomainEngineMode | ::String), "EngineMode", converter: AWS::ElasticsearchService::Converters::DomainEngineMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain_name="
      @domain_name.inspect(io)
      io << ", elasticsearch_cluster_config="
      @elasticsearch_cluster_config.inspect(io)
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
      io << ", log_publishing_options="
      @log_publishing_options.inspect(io)
      io << ", catalog_options="
      @catalog_options.inspect(io)
      io << ", domain_endpoint_options="
      @domain_endpoint_options.inspect(io)
      io << ", advanced_security_options="
      io << "[REDACTED]"
      io << ", node_to_node_encryption_options="
      @node_to_node_encryption_options.inspect(io)
      io << ", encryption_at_rest_options="
      @encryption_at_rest_options.inspect(io)
      io << ", auto_tune_options="
      @auto_tune_options.inspect(io)
      io << ", dry_run="
      @dry_run.inspect(io)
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

  # The result of an `UpdateElasticsearchDomain` request. Contains the
  # status of the Elasticsearch domain being updated.
  class UpdateElasticsearchDomainConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the updated Elasticsearch domain.
    member domain_config : AWS::ElasticsearchService::ElasticsearchDomainConfig, "DomainConfig", required: true

    # Contains result of DryRun.
    member dry_run_results : AWS::ElasticsearchService::DryRunResults, "DryRunResults"

    define_shape_methods
  end

  # Container for request parameters to `UpdatePackage` operation.
  class UpdatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier for the package.
    member package_id : ::String, "PackageID", required: true

    # **Required.**
    member package_source : AWS::ElasticsearchService::PackageSource, "PackageSource", required: true

    # New description of the package.
    member package_description : ::String, "PackageDescription"

    # An info message for the new version which will be shown as part of
    # `GetPackageVersionHistoryResponse`.
    member commit_message : ::String, "CommitMessage"

    define_shape_methods
  end

  # Container for response returned by `UpdatePackage` operation.
  class UpdatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the package `PackageDetails`.
    member package_details : AWS::ElasticsearchService::PackageDetails, "PackageDetails"

    define_shape_methods
  end

  # Modifies an Amazon OpenSearch Service-managed interface VPC endpoint.
  class UpdateVpcEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique identifier of the VPC endpoint to be updated.
    member vpc_endpoint_id : ::String, "VpcEndpointId", required: true

    # **Required.**
    # The security groups and/or subnets to add, remove, or modify.
    member vpc_options : AWS::ElasticsearchService::VPCOptions, "VpcOptions", required: true

    define_shape_methods
  end

  # Contains the configuration and status of the VPC endpoint being updated.
  class UpdateVpcEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The endpoint to be updated.
    member vpc_endpoint : AWS::ElasticsearchService::VpcEndpoint, "VpcEndpoint", required: true

    define_shape_methods
  end

  # Container for request parameters to `UpgradeElasticsearchDomain`
  # operation.
  class UpgradeElasticsearchDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The version of Elasticsearch that you intend to upgrade the domain to.
    member target_version : ::String, "TargetVersion", required: true

    # This flag, when set to True, indicates that an Upgrade Eligibility
    # Check needs to be performed. This will not actually perform the
    # Upgrade.
    member perform_check_only : ::Bool, "PerformCheckOnly"

    # Overrides the deployment strategy for this upgrade. To run a cloned
    # blue/green upgrade, set `DeploymentStrategy` to `ClonedBlueGreen`.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOverrideOptions, "DeploymentStrategyOptions"

    define_shape_methods
  end

  # Container for response returned by `UpgradeElasticsearchDomain`
  # operation.
  class UpgradeElasticsearchDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member domain_name : ::String, "DomainName"

    # The version of Elasticsearch that you intend to upgrade the domain to.
    member target_version : ::String, "TargetVersion"

    # This flag, when set to True, indicates that an Upgrade Eligibility
    # Check needs to be performed. This will not actually perform the
    # Upgrade.
    member perform_check_only : ::Bool, "PerformCheckOnly"

    # The deployment strategy override used for the upgrade.
    member deployment_strategy_options : AWS::ElasticsearchService::DeploymentStrategyOverrideOptions, "DeploymentStrategyOptions"

    member change_progress_details : AWS::ElasticsearchService::ChangeProgressDetails, "ChangeProgressDetails"

    define_shape_methods
  end

  # History of the last 10 Upgrades and Upgrade Eligibility Checks.
  class UpgradeHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A string that describes the update briefly
    member upgrade_name : ::String, "UpgradeName"

    # UTC Timestamp at which the Upgrade API call was made in
    # "yyyy-MM-ddTHH:mm:ssZ" format.
    member start_timestamp : ::Time, "StartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The overall status of the update. The status can take one of the
    # following values:
    #
    # - In Progress
    # - Succeeded
    # - Succeeded with Issues
    # - Failed
    member upgrade_status : (AWS::ElasticsearchService::UpgradeStatus | ::String), "UpgradeStatus", converter: AWS::ElasticsearchService::Converters::UpgradeStatus

    # A list of `UpgradeStepItem` s representing information about each step
    # performed as pard of a specific Upgrade or Upgrade Eligibility Check.
    member steps_list : ::Array(AWS::ElasticsearchService::UpgradeStepItem), "StepsList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::UpgradeStatus, UpgradeStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {SucceededWithIssues, "SUCCEEDED_WITH_ISSUES", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::UpgradeStep, UpgradeStep,
    {PreUpgradeCheck, "PRE_UPGRADE_CHECK", ""},
    {Snapshot, "SNAPSHOT", ""},
    {Upgrade, "UPGRADE", ""},
  )

  # Represents a single step of the Upgrade or Upgrade Eligibility Check
  # workflow.
  class UpgradeStepItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Represents one of 3 steps that an Upgrade or Upgrade Eligibility Check
    # does through:
    #
    # - PreUpgradeCheck
    # - Snapshot
    # - Upgrade
    member upgrade_step : (AWS::ElasticsearchService::UpgradeStep | ::String), "UpgradeStep", converter: AWS::ElasticsearchService::Converters::UpgradeStep

    # The status of a particular step during an upgrade. The status can take
    # one of the following values:
    #
    # - In Progress
    # - Succeeded
    # - Succeeded with Issues
    # - Failed
    member upgrade_step_status : (AWS::ElasticsearchService::UpgradeStatus | ::String), "UpgradeStepStatus", converter: AWS::ElasticsearchService::Converters::UpgradeStatus

    # A list of strings containing detailed information about the errors
    # encountered in a particular step.
    member issues : ::Array(::String), "Issues"

    # The Floating point value representing progress percentage of a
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
    member options : (AWS::ElasticsearchService::DomainUseCase | ::String), "Options", converter: AWS::ElasticsearchService::Converters::DomainUseCase, required: true

    # **Required.**
    # The current status of the use case for the domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Options to specify the subnets and security groups for VPC endpoint. For
  # more information, see [VPC Endpoints for Amazon Elasticsearch Service
  # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html).
  class VPCDerivedInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The VPC Id for the Elasticsearch domain. Exists only if the domain was
    # created with VPCOptions.
    member vpc_id : ::String, "VPCId"

    # Specifies the subnets for VPC endpoint.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The availability zones for the Elasticsearch domain. Exists only if
    # the domain was created with VPCOptions.
    member availability_zones : ::Array(::String), "AvailabilityZones"

    # Specifies the security groups for VPC endpoint.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  # Status of the VPC options for the specified Elasticsearch domain.
  class VPCDerivedInfoStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the VPC options for the specified Elasticsearch domain.
    member options : AWS::ElasticsearchService::VPCDerivedInfo, "Options", required: true

    # **Required.**
    # Specifies the status of the VPC options for the specified
    # Elasticsearch domain.
    member status : AWS::ElasticsearchService::OptionStatus, "Status", required: true

    define_shape_methods
  end

  # Options to specify the subnets and security groups for VPC endpoint. For
  # more information, see [VPC Endpoints for Amazon Elasticsearch Service
  # Domains](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-vpc.html).
  class VPCOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the subnets for VPC endpoint.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # Specifies the security groups for VPC endpoint.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception for missing / invalid input fields. Gives http status code
  # of 400.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The type of EBS volume, standard, gp2, gp3 or io1. See [Configuring
  # EBS-based
  # Storage](http://docs.aws.amazon.com/elasticsearch-service/latest/developerguide/es-createupdatedomains.html#es-createdomain-configure-ebs)for
  # more information.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::VolumeType, VolumeType,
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
    member vpc_options : AWS::ElasticsearchService::VPCDerivedInfo, "VpcOptions"

    # The current status of the endpoint.
    member status : (AWS::ElasticsearchService::VpcEndpointStatus | ::String), "Status", converter: AWS::ElasticsearchService::Converters::VpcEndpointStatus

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
    member error_code : (AWS::ElasticsearchService::VpcEndpointErrorCode | ::String), "ErrorCode", converter: AWS::ElasticsearchService::Converters::VpcEndpointErrorCode

    # A message describing the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Specifies the error code of the failure encountered while describing the
  # VPC endpoint:
  #
  # - ENDPOINT_NOT_FOUND: Indicates that the requested VPC endpoint does not
  #   exist.
  # - SERVER_ERROR: Indicates the describe endpoint operation failed due to
  #   an internal server error.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::VpcEndpointErrorCode, VpcEndpointErrorCode,
    {EndpointNotFound, "ENDPOINT_NOT_FOUND", ""},
    {ServerError, "SERVER_ERROR", ""},
  )

  # Specifies the current status of the VPC endpoint:
  #
  # - CREATING: Indicates that the VPC endpoint is currently being created.
  # - CREATE_FAILED: Indicates that the VPC endpoint creation failed.
  # - ACTIVE: Indicates that the VPC endpoint is currently active.
  # - UPDATING: Indicates that the VPC endpoint is currently being updated.
  # - UPDATE_FAILED: Indicates that the VPC endpoint update failed.
  # - DELETING: Indicates that the VPC endpoint is currently being deleted.
  # - DELETE_FAILED: Indicates that the VPC endpoint deletion failed.
  ::AWS::Core.define_aws_enum(::AWS::ElasticsearchService::VpcEndpointStatus, VpcEndpointStatus,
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
    member status : (AWS::ElasticsearchService::VpcEndpointStatus | ::String), "Status", converter: AWS::ElasticsearchService::Converters::VpcEndpointStatus

    define_shape_methods
  end

  # Specifies the zone awareness configuration for the domain cluster, such
  # as the number of availability zones.
  class ZoneAwarenessConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An integer value to indicate the number of availability zones for a
    # domain when zone awareness is enabled. This should be equal to number
    # of subnets if VPC endpoints is enabled
    member availability_zone_count : ::Int32, "AvailabilityZoneCount"

    define_shape_methods
  end
end
