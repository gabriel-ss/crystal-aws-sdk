require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SsmSap
  ::AWS::Core.define_aws_enum(::AWS::SsmSap::AllocationType, AllocationType,
    {VpcSubnet, "VPC_SUBNET", ""},
    {ElasticIp, "ELASTIC_IP", ""},
    {Overlay, "OVERLAY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # An SAP application registered with AWS Systems Manager for SAP.
  class Application
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application.
    member id : ::String, "Id"

    # The type of the application.
    member type_ : (AWS::SsmSap::ApplicationType | ::String), "Type", converter: AWS::SsmSap::Converters::ApplicationType

    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn"

    # **Deprecated since 2026-12-09.** Use Id or Arn instead.
    #
    # The Amazon Resource Name (ARN) of the AWS Service Catalog AppRegistry
    # application. This member is deprecated. Use Id or Arn instead.
    member app_registry_arn : ::String, "AppRegistryArn"

    # The status of the application.
    member status : (AWS::SsmSap::ApplicationStatus | ::String), "Status", converter: AWS::SsmSap::Converters::ApplicationStatus

    # The latest discovery result for the application.
    member discovery_status : (AWS::SsmSap::ApplicationDiscoveryStatus | ::String), "DiscoveryStatus", converter: AWS::SsmSap::Converters::ApplicationDiscoveryStatus

    # The components of the application.
    member components : ::Array(::String), "Components"

    # The time at which the application was last updated.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The status message.
    member status_message : ::String, "StatusMessage"

    # The Amazon Resource Names of the associated AWS Systems Manager for
    # SAP applications.
    member associated_application_arns : ::Array(::String), "AssociatedApplicationArns"

    define_shape_methods
  end

  # The credentials of your SAP application.
  class ApplicationCredential
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the SAP HANA database.
    member database_name : ::String, "DatabaseName", required: true

    # **Required.**
    # The type of the application credentials.
    member credential_type : (AWS::SsmSap::CredentialType | ::String), "CredentialType", converter: AWS::SsmSap::Converters::CredentialType, required: true

    # **Required.**
    # The secret ID created in AWS Secrets Manager to store the credentials
    # of the SAP application.
    member secret_id : ::String, "SecretId", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database_name="
      @database_name.inspect(io)
      io << ", credential_type="
      @credential_type.inspect(io)
      io << ", secret_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ApplicationDiscoveryStatus, ApplicationDiscoveryStatus,
    {Success, "SUCCESS", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
    {RefreshFailed, "REFRESH_FAILED", ""},
    {Registering, "REGISTERING", ""},
    {Deleting, "DELETING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ApplicationStatus, ApplicationStatus,
    {Activated, "ACTIVATED", ""},
    {Starting, "STARTING", ""},
    {Stopped, "STOPPED", ""},
    {Stopping, "STOPPING", ""},
    {Failed, "FAILED", ""},
    {Registering, "REGISTERING", ""},
    {Deleting, "DELETING", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # The summary of the SAP application registered with AWS Systems Manager
  # for SAP.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application.
    member id : ::String, "Id"

    # The status of the latest discovery.
    member discovery_status : (AWS::SsmSap::ApplicationDiscoveryStatus | ::String), "DiscoveryStatus", converter: AWS::SsmSap::Converters::ApplicationDiscoveryStatus

    # The type of the application.
    member type_ : (AWS::SsmSap::ApplicationType | ::String), "Type", converter: AWS::SsmSap::Converters::ApplicationType

    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn"

    # The tags on the application.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ApplicationType, ApplicationType,
    {Hana, "HANA", ""},
    {SapAbap, "SAP_ABAP", ""},
  )

  # Describes the properties of the associated host.
  class AssociatedHost
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the host.
    member hostname : ::String, "Hostname"

    # The ID of the Amazon EC2 instance.
    member ec2_instance_id : ::String, "Ec2InstanceId"

    # The IP addresses of the associated host.
    member ip_addresses : ::Array(AWS::SsmSap::IpAddressMember), "IpAddresses"

    # The version of the operating system.
    member os_version : ::String, "OsVersion"

    define_shape_methods
  end

  # Configuration parameters for AWS Backint Agent for SAP HANA. You can
  # backup your SAP HANA database with AWS Backup or Amazon S3.
  class BackintConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # AWS service for your database backup.
    member backint_mode : (AWS::SsmSap::BackintMode | ::String), "BackintMode", converter: AWS::SsmSap::Converters::BackintMode, required: true

    # **Required.**
    member ensure_no_backup_in_process : ::Bool, "EnsureNoBackupInProcess", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::BackintMode, BackintMode,
    {AwsBackup, "AWSBackup", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ClusterStatus, ClusterStatus,
    {Online, "ONLINE", ""},
    {Standby, "STANDBY", ""},
    {Maintenance, "MAINTENANCE", ""},
    {Offline, "OFFLINE", ""},
    {None, "NONE", ""},
  )

  # The SAP component of your application.
  class Component
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The SAP System Identifier of the application component.
    member sid : ::String, "Sid"

    # The SAP system number of the application component.
    member system_number : ::String, "SystemNumber"

    # The parent component of a highly available environment. For example,
    # in a highly available SAP on AWS workload, the parent component
    # consists of the entire setup, including the child components.
    member parent_component : ::String, "ParentComponent"

    # The child components of a highly available environment. For example,
    # in a highly available SAP on AWS workload, the child component
    # consists of the primary and secondar instances.
    member child_components : ::Array(::String), "ChildComponents"

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The type of the component.
    member component_type : (AWS::SsmSap::ComponentType | ::String), "ComponentType", converter: AWS::SsmSap::Converters::ComponentType

    # The status of the component.
    #
    # - ACTIVATED - this status has been deprecated.
    # - STARTING - the component is in the process of being started.
    # - STOPPED - the component is not running.
    # - STOPPING - the component is in the process of being stopped.
    # - RUNNING - the component is running.
    # - RUNNING_WITH_ERROR - one or more child component(s) of the parent
    #   component is not running. Call
    #   [`GetComponent`](https://docs.aws.amazon.com/ssmsap/latest/APIReference/API_GetComponent.html)
    #   to review the status of each child component.
    # - UNDEFINED - AWS Systems Manager for SAP cannot provide the component
    #   status based on the discovered information. Verify your SAP
    #   application.
    member status : (AWS::SsmSap::ComponentStatus | ::String), "Status", converter: AWS::SsmSap::Converters::ComponentStatus

    # The hostname of the component.
    member sap_hostname : ::String, "SapHostname"

    # The SAP feature of the component.
    member sap_feature : ::String, "SapFeature"

    # The kernel version of the component.
    member sap_kernel_version : ::String, "SapKernelVersion"

    # The SAP HANA version of the component.
    member hdb_version : ::String, "HdbVersion"

    # Details of the SAP HANA system replication for the component.
    member resilience : AWS::SsmSap::Resilience, "Resilience"

    # The associated host of the component.
    member associated_host : AWS::SsmSap::AssociatedHost, "AssociatedHost"

    # The SAP HANA databases of the component.
    member databases : ::Array(::String), "Databases"

    # **Deprecated.** This shape is no longer used. Please use
    # AssociatedHost.
    #
    # The hosts of the component.
    member hosts : ::Array(AWS::SsmSap::Host), "Hosts"

    # **Deprecated.** This shape is no longer used. Please use
    # AssociatedHost.
    #
    # The primary host of the component.
    member primary_host : ::String, "PrimaryHost"

    # The connection specifications for the database of the component.
    member database_connection : AWS::SsmSap::DatabaseConnection, "DatabaseConnection"

    # The time at which the component was last updated.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Name (ARN) of the component.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # This is information about the component of your SAP application, such as
  # Web Dispatcher.
  class ComponentInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This string is the type of the component.
    #
    # Accepted value is `WD`.
    member component_type : (AWS::SsmSap::ComponentType | ::String), "ComponentType", converter: AWS::SsmSap::Converters::ComponentType, required: true

    # **Required.**
    # This string is the SAP System ID of the component.
    #
    # Accepted values are alphanumeric.
    member sid : ::String, "Sid", required: true

    # **Required.**
    # This is the Amazon EC2 instance on which your SAP component is
    # running.
    #
    # Accepted values are alphanumeric.
    member ec2_instance_id : ::String, "Ec2InstanceId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ComponentStatus, ComponentStatus,
    {Activated, "ACTIVATED", ""},
    {Starting, "STARTING", ""},
    {Stopped, "STOPPED", ""},
    {Stopping, "STOPPING", ""},
    {Running, "RUNNING", ""},
    {RunningWithError, "RUNNING_WITH_ERROR", ""},
    {Undefined, "UNDEFINED", ""},
  )

  # The summary of the component.
  class ComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The type of the component.
    member component_type : (AWS::SsmSap::ComponentType | ::String), "ComponentType", converter: AWS::SsmSap::Converters::ComponentType

    # The tags of the component.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the component summary.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ComponentType, ComponentType,
    {Hana, "HANA", ""},
    {HanaNode, "HANA_NODE", ""},
    {Abap, "ABAP", ""},
    {Ascs, "ASCS", ""},
    {Dialog, "DIALOG", ""},
    {Webdisp, "WEBDISP", ""},
    {Wd, "WD", ""},
    {Ers, "ERS", ""},
  )

  # Represents a configuration check definition supported by AWS Systems
  # Manager for SAP.
  class ConfigurationCheckDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the configuration check.
    member id : (AWS::SsmSap::ConfigurationCheckType | ::String), "Id", converter: AWS::SsmSap::Converters::ConfigurationCheckType

    # The name of the configuration check.
    member name : ::String, "Name"

    # A description of what the configuration check validates.
    member description : ::String, "Description"

    # The list of SSMSAP application types that this configuration check can
    # be evaluated against.
    member applicable_application_types : ::Array((AWS::SsmSap::ApplicationType | ::String)), "ApplicableApplicationTypes", converter: ::JSON::ArrayConverter(AWS::SsmSap::Converters::ApplicationType)

    define_shape_methods
  end

  # Represents a configuration check operation that has been executed
  # against an application.
  class ConfigurationCheckOperation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the configuration check operation.
    member id : ::String, "Id"

    # The ID of the application against which the configuration check was
    # performed.
    member application_id : ::String, "ApplicationId"

    # The current status of the configuration check operation.
    member status : (AWS::SsmSap::OperationStatus | ::String), "Status", converter: AWS::SsmSap::Converters::OperationStatus

    # A message providing additional details about the status of the
    # configuration check operation.
    member status_message : ::String, "StatusMessage"

    # The unique identifier of the configuration check that was performed.
    member configuration_check_id : (AWS::SsmSap::ConfigurationCheckType | ::String), "ConfigurationCheckId", converter: AWS::SsmSap::Converters::ConfigurationCheckType

    # The name of the configuration check that was performed.
    member configuration_check_name : ::String, "ConfigurationCheckName"

    # A description of the configuration check that was performed.
    member configuration_check_description : ::String, "ConfigurationCheckDescription"

    # The time at which the configuration check operation started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the configuration check operation completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # A summary of all the rule results, showing counts for each status
    # type.
    member rule_status_counts : AWS::SsmSap::RuleStatusCounts, "RuleStatusCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ConfigurationCheckOperationListingMode, ConfigurationCheckOperationListingMode,
    {AllOperations, "ALL_OPERATIONS", ""},
    {LatestPerCheck, "LATEST_PER_CHECK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ConfigurationCheckType, ConfigurationCheckType,
    {SapCheck01, "SAP_CHECK_01", ""},
    {SapCheck02, "SAP_CHECK_02", ""},
    {SapCheck03, "SAP_CHECK_03", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # A conflict has occurred.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ConnectedEntityType, ConnectedEntityType,
    {Dbms, "DBMS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::CredentialType, CredentialType,
    {Admin, "ADMIN", ""},
  )

  # The SAP HANA database of the application registered with AWS Systems
  # Manager for SAP.
  class Database
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The credentials of the database.
    member credentials : ::Array(AWS::SsmSap::ApplicationCredential), "Credentials"

    # The ID of the SAP HANA database.
    member database_id : ::String, "DatabaseId"

    # The name of the database.
    member database_name : ::String, "DatabaseName"

    # The type of the database.
    member database_type : (AWS::SsmSap::DatabaseType | ::String), "DatabaseType", converter: AWS::SsmSap::Converters::DatabaseType

    # The Amazon Resource Name (ARN) of the database.
    member arn : ::String, "Arn"

    # The status of the database.
    member status : (AWS::SsmSap::DatabaseStatus | ::String), "Status", converter: AWS::SsmSap::Converters::DatabaseStatus

    # The primary host of the database.
    member primary_host : ::String, "PrimaryHost"

    # The SQL port of the database.
    member sql_port : ::Int32, "SQLPort"

    # The time at which the database was last updated.
    member last_updated : ::Time, "LastUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Resource Names of the connected AWS Systems Manager for SAP
    # components.
    member connected_component_arns : ::Array(::String), "ConnectedComponentArns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", component_id="
      @component_id.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ", database_id="
      @database_id.inspect(io)
      io << ", database_name="
      @database_name.inspect(io)
      io << ", database_type="
      @database_type.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", primary_host="
      @primary_host.inspect(io)
      io << ", sql_port="
      @sql_port.inspect(io)
      io << ", last_updated="
      @last_updated.inspect(io)
      io << ", connected_component_arns="
      @connected_component_arns.inspect(io)
      io << ">"
    end
  end

  # The connection specifications for the database.
  class DatabaseConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The method of connection.
    member database_connection_method : (AWS::SsmSap::DatabaseConnectionMethod | ::String), "DatabaseConnectionMethod", converter: AWS::SsmSap::Converters::DatabaseConnectionMethod

    # The Amazon Resource Name of the connected SAP HANA database.
    member database_arn : ::String, "DatabaseArn"

    # The IP address for connection.
    member connection_ip : ::String, "ConnectionIp"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::DatabaseConnectionMethod, DatabaseConnectionMethod,
    {Direct, "DIRECT", ""},
    {Overlay, "OVERLAY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::DatabaseStatus, DatabaseStatus,
    {Running, "RUNNING", ""},
    {Starting, "STARTING", ""},
    {Stopped, "STOPPED", ""},
    {Warning, "WARNING", ""},
    {Unknown, "UNKNOWN", ""},
    {Error, "ERROR", ""},
    {Stopping, "STOPPING", ""},
  )

  # The summary of the database.
  class DatabaseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The ID of the database.
    member database_id : ::String, "DatabaseId"

    # The type of the database.
    member database_type : (AWS::SsmSap::DatabaseType | ::String), "DatabaseType", converter: AWS::SsmSap::Converters::DatabaseType

    # The Amazon Resource Name (ARN) of the database.
    member arn : ::String, "Arn"

    # The tags of the database.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::DatabaseType, DatabaseType,
    {System, "SYSTEM", ""},
    {Tenant, "TENANT", ""},
  )

  class DeleteResourcePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # Delete or restore the permissions on the target database.
    member action_type : (AWS::SsmSap::PermissionActionType | ::String), "ActionType", converter: AWS::SsmSap::Converters::PermissionActionType

    # The Amazon Resource Name (ARN) of the source resource.
    member source_resource_arn : ::String, "SourceResourceArn"

    define_shape_methods
  end

  class DeleteResourcePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy that removes permissions on the target database.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class DeregisterApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class DeregisterApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A specific result obtained by specifying the name, value, and operator.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter. Filter names are case-sensitive.
    member name : ::String, "Name", required: true

    # **Required.**
    # The filter values. Filter values are case-sensitive. If you specify
    # multiple values for a filter, the values are joined with an OR, and
    # the request returns all results that match any of the specified values
    member value : ::String, "Value", required: true

    # **Required.**
    # The operator for the filter.
    member operator : (AWS::SsmSap::FilterOperator | ::String), "Operator", converter: AWS::SsmSap::Converters::FilterOperator, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::FilterOperator, FilterOperator,
    {Equals, "Equals", ""},
    {GreaterThanOrEquals, "GreaterThanOrEquals", ""},
    {LessThanOrEquals, "LessThanOrEquals", ""},
  )

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The Amazon Resource Name (ARN) of the application.
    member application_arn : ::String, "ApplicationArn"

    # **Deprecated since 2026-12-09.** Use ApplicationId or ApplicationArn
    # instead.
    #
    # The Amazon Resource Name (ARN) of the AWS Service Catalog AppRegistry
    # application. This member is deprecated. Use ApplicationId or
    # ApplicationArn instead.
    member app_registry_arn : ::String, "AppRegistryArn"

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns all of the metadata of an application registered with AWS
    # Systems Manager for SAP.
    member application : AWS::SsmSap::Application, "Application"

    # The tags of a registered application.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The ID of the component.
    member component_id : ::String, "ComponentId", required: true

    define_shape_methods
  end

  class GetComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The component of an application registered with AWS Systems Manager
    # for SAP.
    member component : AWS::SsmSap::Component, "Component"

    # The tags of a component.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class GetConfigurationCheckOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the configuration check operation.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  class GetConfigurationCheckOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the details of a configuration check operation.
    member configuration_check_operation : AWS::SsmSap::ConfigurationCheckOperation, "ConfigurationCheckOperation"

    define_shape_methods
  end

  class GetDatabaseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The ID of the database.
    member database_id : ::String, "DatabaseId"

    # The Amazon Resource Name (ARN) of the database.
    member database_arn : ::String, "DatabaseArn"

    define_shape_methods
  end

  class GetDatabaseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SAP HANA database of an application registered with AWS Systems
    # Manager for SAP.
    member database : AWS::SsmSap::Database, "Database"

    # The tags of a database.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " database="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class GetOperationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the operation.
    member operation_id : ::String, "OperationId", required: true

    define_shape_methods
  end

  class GetOperationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the details of an operation.
    member operation : AWS::SsmSap::Operation, "Operation"

    define_shape_methods
  end

  class GetResourcePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    member action_type : (AWS::SsmSap::PermissionActionType | ::String), "ActionType", converter: AWS::SsmSap::Converters::PermissionActionType

    define_shape_methods
  end

  class GetResourcePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member policy : ::String, "Policy"

    define_shape_methods
  end

  # Describes the properties of the Dedicated Host.
  class Host
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Dedicated Host.
    member host_name : ::String, "HostName"

    # The IP address of the Dedicated Host.
    member host_ip : ::String, "HostIp"

    # The ID of Amazon EC2 instance.
    member ec2_instance_id : ::String, "EC2InstanceId"

    # The instance ID of the instance on the Dedicated Host.
    member instance_id : ::String, "InstanceId"

    # The role of the Dedicated Host.
    member host_role : (AWS::SsmSap::HostRole | ::String), "HostRole", converter: AWS::SsmSap::Converters::HostRole

    # The version of the operating system.
    member os_version : ::String, "OsVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::HostRole, HostRole,
    {Leader, "LEADER", ""},
    {Worker, "WORKER", ""},
    {Standby, "STANDBY", ""},
    {Unknown, "UNKNOWN", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An internal error has occurred.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # Provides information of the IP address.
  class IpAddressMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP address.
    member ip_address : ::String, "IpAddress"

    # The primary IP address.
    member primary : ::Bool, "Primary"

    # The type of allocation for the IP address.
    member allocation_type : (AWS::SsmSap::AllocationType | ::String), "AllocationType", converter: AWS::SsmSap::Converters::AllocationType

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "MaxResults"

    # The filter of name, value, and operator.
    member filters : ::Array(AWS::SsmSap::Filter), "Filters"

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The applications registered with AWS Systems Manager for SAP.
    member applications : ::Array(AWS::SsmSap::ApplicationSummary), "Applications"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    #
    # If you do not specify a value for MaxResults, the request returns 50
    # items per page by default.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of components registered with AWS System Manager for SAP.
    member components : ::Array(AWS::SsmSap::ComponentSummary), "Components"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationCheckDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationCheckDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration check types supported by AWS Systems Manager for
    # SAP.
    member configuration_checks : ::Array(AWS::SsmSap::ConfigurationCheckDefinition), "ConfigurationChecks"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationCheckOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # The mode for listing configuration check operations. Defaults to
    # "LATEST_PER_CHECK".
    #
    # - LATEST_PER_CHECK - Will list the latest configuration check
    #   operation per check type.
    # - ALL_OPERATIONS - Will list all configuration check operations
    #   performed on the application.
    member list_mode : (AWS::SsmSap::ConfigurationCheckOperationListingMode | ::String), "ListMode", converter: AWS::SsmSap::Converters::ConfigurationCheckOperationListingMode

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The filters of an operation.
    member filters : ::Array(AWS::SsmSap::Filter), "Filters"

    define_shape_methods
  end

  class ListConfigurationCheckOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration check operations performed by AWS Systems Manager
    # for SAP.
    member configuration_check_operations : ::Array(AWS::SsmSap::ConfigurationCheckOperation), "ConfigurationCheckOperations"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDatabasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the application.
    member application_id : ::String, "ApplicationId"

    # The ID of the component.
    member component_id : ::String, "ComponentId"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value. If you do not specify a value for MaxResults, the
    # request returns 50 items per page by default.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDatabasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SAP HANA databases of an application.
    member databases : ::Array(AWS::SsmSap::DatabaseSummary), "Databases"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOperationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the operation.
    member operation_id : ::String, "OperationId", required: true

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    #
    # If you do not specify a value for `MaxResults`, the request returns 50
    # items per page by default.
    member max_results : ::Int32, "MaxResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    # Optionally specify filters to narrow the returned operation event
    # items.
    #
    # Valid filter names include `status`, `resourceID`, and `resourceType`.
    # The valid operator for all three filters is `Equals`.
    member filters : ::Array(AWS::SsmSap::Filter), "Filters"

    define_shape_methods
  end

  class ListOperationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A returned list of operation events that meet the filter criteria.
    member operation_events : ::Array(AWS::SsmSap::OperationEvent), "OperationEvents"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value. If you do not specify a value for MaxResults, the
    # request returns 50 items per page by default.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    # The filters of an operation.
    member filters : ::Array(AWS::SsmSap::Filter), "Filters"

    define_shape_methods
  end

  class ListOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of operations performed by AWS Systems Manager for SAP.
    member operations : ::Array(AWS::SsmSap::Operation), "Operations"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubCheckResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the configuration check operation.
    member operation_id : ::String, "OperationId", required: true

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubCheckResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sub-check results of a configuration check operation.
    member sub_check_results : ::Array(AWS::SsmSap::SubCheckResult), "SubCheckResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubCheckRuleResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the sub check result.
    member sub_check_result_id : ::String, "SubCheckResultId", required: true

    # The maximum number of results to return with a single call. To
    # retrieve the remaining results, make another call with the returned
    # nextToken value.
    member max_results : ::Int32, "MaxResults"

    # The token for the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSubCheckRuleResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule results of a sub-check belonging to a configuration check
    # operation.
    member rule_results : ::Array(AWS::SsmSap::RuleResult), "RuleResults"

    # The token to use to retrieve the next page of results. This value is
    # null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The operations performed by AWS Systems Manager for SAP.
  class Operation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the operation.
    member id : ::String, "Id"

    # The type of the operation.
    member type_ : ::String, "Type"

    # The status of the operation.
    member status : (AWS::SsmSap::OperationStatus | ::String), "Status", converter: AWS::SsmSap::Converters::OperationStatus

    # The status message of the operation.
    member status_message : ::String, "StatusMessage"

    # The properties of the operation.
    member properties : ::Hash(::String, ::String?), "Properties"

    # The resource type of the operation.
    member resource_type : ::String, "ResourceType"

    # The resource ID of the operation.
    member resource_id : ::String, "ResourceId"

    # The Amazon Resource Name (ARN) of the operation.
    member resource_arn : ::String, "ResourceArn"

    # The start time of the operation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the operation.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the operation was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An operation event returns details for an operation, including key
  # milestones which can be used to monitor and track operations in
  # progress.
  #
  # Operation events contain:
  #
  # - Description string
  # - Resource, including its ARN and type
  # - Status
  # - StatusMessage string
  # - TimeStamp
  #
  # Operation event examples include StartApplication or StopApplication.
  class OperationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A description of the operation event. For example, "Stop the EC2
    # instance i-abcdefgh987654321".
    member description : ::String, "Description"

    # The resource involved in the operations event.
    #
    # Contains `ResourceArn` ARN and `ResourceType`.
    member resource : AWS::SsmSap::Resource, "Resource"

    # The status of the operation event. The possible statuses are:
    # `IN_PROGRESS`, `COMPLETED`, and `FAILED`.
    member status : (AWS::SsmSap::OperationEventStatus | ::String), "Status", converter: AWS::SsmSap::Converters::OperationEventStatus

    # The status message relating to a specific operation event.
    member status_message : ::String, "StatusMessage"

    # The timestamp of the specified operation event.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::OperationEventStatus, OperationEventStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::OperationMode, OperationMode,
    {Primary, "PRIMARY", ""},
    {Logreplay, "LOGREPLAY", ""},
    {DeltaDatashipping, "DELTA_DATASHIPPING", ""},
    {LogreplayReadaccess, "LOGREPLAY_READACCESS", ""},
    {None, "NONE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::OperationStatus, OperationStatus,
    {Inprogress, "INPROGRESS", ""},
    {Success, "SUCCESS", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::PermissionActionType, PermissionActionType,
    {Restore, "RESTORE", ""},
  )

  class PutResourcePermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member action_type : (AWS::SsmSap::PermissionActionType | ::String), "ActionType", converter: AWS::SsmSap::Converters::PermissionActionType, required: true

    # **Required.**
    member source_resource_arn : ::String, "SourceResourceArn", required: true

    # **Required.**
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class PutResourcePermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member policy : ::String, "Policy"

    define_shape_methods
  end

  class RegisterApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The type of the application.
    member application_type : (AWS::SsmSap::ApplicationType | ::String), "ApplicationType", converter: AWS::SsmSap::Converters::ApplicationType, required: true

    # **Required.**
    # The Amazon EC2 instances on which your SAP application is running.
    member instances : ::Array(::String), "Instances", required: true

    # The SAP instance number of the application.
    member sap_instance_number : ::String, "SapInstanceNumber"

    # The System ID of the application.
    member sid : ::String, "Sid"

    # The tags to be attached to the SAP application.
    member tags : ::Hash(::String, ::String), "Tags"

    # The credentials of the SAP application.
    member credentials : ::Array(AWS::SsmSap::ApplicationCredential), "Credentials"

    # The Amazon Resource Name of the SAP HANA database.
    member database_arn : ::String, "DatabaseArn"

    # This is an optional parameter for component details to which the SAP
    # ABAP application is attached, such as Web Dispatcher.
    #
    # This is an array of ApplicationComponent objects. You may input 0 to 5
    # items.
    member components_info : ::Array(AWS::SsmSap::ComponentInfo), "ComponentsInfo"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", application_type="
      @application_type.inspect(io)
      io << ", instances="
      @instances.inspect(io)
      io << ", sap_instance_number="
      @sap_instance_number.inspect(io)
      io << ", sid="
      @sid.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ", database_arn="
      @database_arn.inspect(io)
      io << ", components_info="
      @components_info.inspect(io)
      io << ">"
    end
  end

  class RegisterApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application registered with AWS Systems Manager for SAP.
    member application : AWS::SsmSap::Application, "Application"

    # The ID of the operation.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::ReplicationMode, ReplicationMode,
    {Primary, "PRIMARY", ""},
    {None, "NONE", ""},
    {Sync, "SYNC", ""},
    {Syncmem, "SYNCMEM", ""},
    {Async, "ASYNC", ""},
  )

  # Details of the SAP HANA system replication for the instance.
  class Resilience
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tier of the component.
    member hsr_tier : ::String, "HsrTier"

    # The replication mode of the component.
    member hsr_replication_mode : (AWS::SsmSap::ReplicationMode | ::String), "HsrReplicationMode", converter: AWS::SsmSap::Converters::ReplicationMode

    # The operation mode of the component.
    member hsr_operation_mode : (AWS::SsmSap::OperationMode | ::String), "HsrOperationMode", converter: AWS::SsmSap::Converters::OperationMode

    # The cluster status of the component.
    member cluster_status : (AWS::SsmSap::ClusterStatus | ::String), "ClusterStatus", converter: AWS::SsmSap::Converters::ClusterStatus

    # Indicates if or not enqueue replication is enabled for the ASCS
    # component.
    member enqueue_replication : ::Bool, "EnqueueReplication"

    define_shape_methods
  end

  # The resource contains a `ResourceArn` and the `ResourceType`.
  class Resource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the source resource.
    #
    # Example of `ResourceArn`:
    # "`arn:aws:ec2:us-east-1:111111111111:instance/i-abcdefgh987654321`"
    member resource_arn : ::String, "ResourceArn"

    # The resource type.
    #
    # Example of `ResourceType`: "`AWS::SystemsManagerSAP::Component`" or
    # "`AWS::EC2::Instance`".
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource is not available.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Represents the result of a single rule within a configuration check.
  class RuleResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the rule result.
    member id : ::String, "Id"

    # A description of what the rule validates.
    member description : ::String, "Description"

    # The status of the rule result.
    member status : (AWS::SsmSap::RuleResultStatus | ::String), "Status", converter: AWS::SsmSap::Converters::RuleResultStatus

    # A message providing details about the rule result.
    member message : ::String, "Message"

    # Additional metadata associated with the rule result.
    member metadata : ::Hash(::String, ::String), "Metadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SsmSap::RuleResultStatus, RuleResultStatus,
    {Passed, "PASSED", ""},
    {Failed, "FAILED", ""},
    {Warning, "WARNING", ""},
    {Info, "INFO", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # A summary of rule results, providing counts for each status type.
  class RuleStatusCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of rules that failed.
    member failed : ::Int32, "Failed"

    # The number of rules that returned warnings.
    member warning : ::Int32, "Warning"

    # The number of rules that returned informational results.
    member info : ::Int32, "Info"

    # The number of rules that passed.
    member passed : ::Int32, "Passed"

    # The number of rules with unknown status.
    member unknown : ::Int32, "Unknown"

    define_shape_methods
  end

  class StartApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class StartApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the operation.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class StartApplicationRefreshRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    define_shape_methods
  end

  class StartApplicationRefreshResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the operation.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  class StartConfigurationChecksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # The list of configuration checks to perform.
    member configuration_check_ids : ::Array((AWS::SsmSap::ConfigurationCheckType | ::String)), "ConfigurationCheckIds", converter: ::JSON::ArrayConverter(AWS::SsmSap::Converters::ConfigurationCheckType)

    define_shape_methods
  end

  class StartConfigurationChecksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration check operations that were started.
    member configuration_check_operations : ::Array(AWS::SsmSap::ConfigurationCheckOperation), "ConfigurationCheckOperations"

    define_shape_methods
  end

  class StopApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # Specify the `ConnectedEntityType`. Accepted type is `DBMS`.
    #
    # If this parameter is included, the connected DBMS (Database Management
    # System) will be stopped.
    member stop_connected_entity : (AWS::SsmSap::ConnectedEntityType | ::String), "StopConnectedEntity", converter: AWS::SsmSap::Converters::ConnectedEntityType

    # Boolean. If included and if set to `True`, the StopApplication
    # operation will shut down the associated Amazon EC2 instance in
    # addition to the application.
    member include_ec2_instance_shutdown : ::Bool, "IncludeEc2InstanceShutdown"

    define_shape_methods
  end

  class StopApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the operation.
    member operation_id : ::String, "OperationId"

    define_shape_methods
  end

  # Represents the result of a sub-check within a configuration check
  # operation.
  class SubCheckResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the sub-check result.
    member id : ::String, "Id"

    # The name of the sub-check.
    member name : ::String, "Name"

    # A description of what the sub-check validates.
    member description : ::String, "Description"

    # A list of references or documentation links related to the sub-check.
    member references : ::Array(::String), "References"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags on a resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request is not authorized.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Adds/updates or removes credentials for applications registered with
    # AWS Systems Manager for SAP.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateApplicationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the application.
    member application_id : ::String, "ApplicationId", required: true

    # The credentials to be added or updated.
    member credentials_to_add_or_update : ::Array(AWS::SsmSap::ApplicationCredential), "CredentialsToAddOrUpdate"

    # The credentials to be removed.
    member credentials_to_remove : ::Array(AWS::SsmSap::ApplicationCredential), "CredentialsToRemove"

    # Installation of AWS Backint Agent for SAP HANA.
    member backint : AWS::SsmSap::BackintConfig, "Backint"

    # The Amazon Resource Name of the SAP HANA database that replaces the
    # current SAP HANA connection with the SAP_ABAP application.
    member database_arn : ::String, "DatabaseArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " application_id="
      @application_id.inspect(io)
      io << ", credentials_to_add_or_update="
      io << "[REDACTED]"
      io << ", credentials_to_remove="
      io << "[REDACTED]"
      io << ", backint="
      @backint.inspect(io)
      io << ", database_arn="
      @database_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateApplicationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The update message.
    member message : ::String, "Message"

    # The IDs of the operations.
    member operation_ids : ::Array(::String), "OperationIds"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an AWS service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
