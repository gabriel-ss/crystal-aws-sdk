require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::ElasticBeanstalk
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("elasticbeanstalk", "2010-12-01", config, sdk_id: "Elastic Beanstalk")
    end

    # Cancels in-progress environment configuration update or application
    # version deployment.
    query_operation abort_environment_update, "AbortEnvironmentUpdate", ::AWS::ElasticBeanstalk::AbortEnvironmentUpdateMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException]

    # Applies a scheduled managed action immediately. A managed action can
    # be applied only if its status is `Scheduled`. Get the status and
    # action ID of a managed action with DescribeEnvironmentManagedActions.
    query_operation apply_environment_managed_action, "ApplyEnvironmentManagedAction", ::AWS::ElasticBeanstalk::ApplyEnvironmentManagedActionRequest, ::AWS::ElasticBeanstalk::ApplyEnvironmentManagedActionResponse,
      errors: [ElasticBeanstalkServiceException, ManagedActionInvalidStateException]

    # **Important:**
    #
    # The operations role feature of Elastic Beanstalk is in beta release
    # and is subject to change.
    #
    # Add or change the operations role used by an environment. After this
    # call is made, Elastic Beanstalk uses the associated operations role
    # for permissions to downstream services during subsequent calls acting
    # on this environment.
    query_operation associate_environment_operations_role, "AssociateEnvironmentOperationsRole", ::AWS::ElasticBeanstalk::AssociateEnvironmentOperationsRoleMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException]

    # Checks if the specified CNAME is available.
    query_operation check_dns_availability, "CheckDNSAvailability", ::AWS::ElasticBeanstalk::CheckDNSAvailabilityMessage, ::AWS::ElasticBeanstalk::CheckDNSAvailabilityResultMessage

    # Create or update a group of environments that each run a separate
    # component of a single application. Takes a list of version labels that
    # specify application source bundles for each of the environments to
    # create or update. The name of each environment and other required
    # information must be included in the source bundles in an environment
    # manifest named `env.yaml`. See [Compose
    # Environments](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/environment-mgmt-compose.html)
    # for details.
    query_operation compose_environments, "ComposeEnvironments", ::AWS::ElasticBeanstalk::ComposeEnvironmentsMessage, ::AWS::ElasticBeanstalk::EnvironmentDescriptionsMessage,
      errors: [InsufficientPrivilegesException, TooManyEnvironmentsException]

    # Creates an application that has one configuration template named
    # `default` and no application versions.
    query_operation create_application, "CreateApplication", ::AWS::ElasticBeanstalk::CreateApplicationMessage, ::AWS::ElasticBeanstalk::ApplicationDescriptionMessage,
      errors: [TooManyApplicationsException]

    # Creates an application version for the specified application. You can
    # create an application version from a source bundle in Amazon S3, a
    # commit in CodeCommit, or the output of an CodeBuild build as follows:
    #
    # Specify a commit in an CodeCommit repository with
    # `SourceBuildInformation`.
    #
    # Specify a build in an CodeBuild with `SourceBuildInformation` and
    # `BuildConfiguration`.
    #
    # Specify a source bundle in Amazon S3 with `SourceBundle`
    #
    # Omit both `SourceBuildInformation` and `SourceBundle` to use the
    # default sample application.
    #
    # **Note:**
    #
    # After you create an application version with a specified Amazon S3
    # bucket and key location, you can't change that Amazon S3 location. If
    # you change the Amazon S3 location, you receive an exception when you
    # attempt to launch an environment from the application version.
    query_operation create_application_version, "CreateApplicationVersion", ::AWS::ElasticBeanstalk::CreateApplicationVersionMessage, ::AWS::ElasticBeanstalk::ApplicationVersionDescriptionMessage,
      errors: [CodeBuildNotInServiceRegionException, InsufficientPrivilegesException, S3LocationNotInServiceRegionException, TooManyApplicationsException, TooManyApplicationVersionsException]

    # Creates an Elastic Beanstalk configuration template, associated with a
    # specific Elastic Beanstalk application. You define application
    # configuration settings in a configuration template. You can then use
    # the configuration template to deploy different versions of the
    # application with the same configuration settings.
    #
    # Templates aren't associated with any environment. The
    # `EnvironmentName` response element is always `null`.
    #
    # Related Topics
    #
    # - DescribeConfigurationOptions
    # - DescribeConfigurationSettings
    # - ListAvailableSolutionStacks
    query_operation create_configuration_template, "CreateConfigurationTemplate", ::AWS::ElasticBeanstalk::CreateConfigurationTemplateMessage, ::AWS::ElasticBeanstalk::ConfigurationSettingsDescription,
      errors: [InsufficientPrivilegesException, TooManyBucketsException, TooManyConfigurationTemplatesException]

    # Launches an Elastic Beanstalk environment for the specified
    # application using the specified configuration.
    query_operation create_environment, "CreateEnvironment", ::AWS::ElasticBeanstalk::CreateEnvironmentMessage, ::AWS::ElasticBeanstalk::EnvironmentDescription,
      errors: [InsufficientPrivilegesException, TooManyEnvironmentsException]

    # Create a new version of your custom platform.
    query_operation create_platform_version, "CreatePlatformVersion", ::AWS::ElasticBeanstalk::CreatePlatformVersionRequest, ::AWS::ElasticBeanstalk::CreatePlatformVersionResponse,
      errors: [ElasticBeanstalkServiceException, InsufficientPrivilegesException, TooManyPlatformsException]

    # Creates a bucket in Amazon S3 to store application versions, logs, and
    # other files used by Elastic Beanstalk environments. The Elastic
    # Beanstalk console and EB CLI call this API the first time you create
    # an environment in a region. If the storage location already exists,
    # `CreateStorageLocation` still returns the bucket name but does not
    # create a new bucket.
    query_operation create_storage_location, "CreateStorageLocation", nil, ::AWS::ElasticBeanstalk::CreateStorageLocationResultMessage,
      errors: [InsufficientPrivilegesException, S3SubscriptionRequiredException, TooManyBucketsException]

    # Deletes the specified application along with all associated versions
    # and configurations. The application versions will not be deleted from
    # your Amazon S3 bucket.
    #
    # **Note:**
    #
    # You cannot delete an application that has a running environment.
    query_operation delete_application, "DeleteApplication", ::AWS::ElasticBeanstalk::DeleteApplicationMessage, nil, return_type: Nil,
      errors: [{OperationInProgressException, "OperationInProgressFailure", "OperationInProgressException"}]

    # Deletes the specified version from the specified application.
    #
    # **Note:**
    #
    # You cannot delete an application version that is associated with a
    # running environment.
    query_operation delete_application_version, "DeleteApplicationVersion", ::AWS::ElasticBeanstalk::DeleteApplicationVersionMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException, {OperationInProgressException, "OperationInProgressFailure", "OperationInProgressException"}, S3LocationNotInServiceRegionException, {SourceBundleDeletionException, "SourceBundleDeletionFailure", "SourceBundleDeletionException"}]

    # Deletes the specified configuration template.
    #
    # **Note:**
    #
    # When you launch an environment using a configuration template, the
    # environment gets a copy of the template. You can delete or modify the
    # environment's copy of the template without affecting the running
    # environment.
    query_operation delete_configuration_template, "DeleteConfigurationTemplate", ::AWS::ElasticBeanstalk::DeleteConfigurationTemplateMessage, nil, return_type: Nil,
      errors: [{OperationInProgressException, "OperationInProgressFailure", "OperationInProgressException"}]

    # Deletes the draft configuration associated with the running
    # environment.
    #
    # Updating a running environment with any configuration changes creates
    # a draft configuration set. You can get the draft configuration using
    # DescribeConfigurationSettings while the update is in progress or if
    # the update fails. The `DeploymentStatus` for the draft configuration
    # indicates whether the deployment is in process or has failed. The
    # draft configuration remains in existence until it is deleted with this
    # action.
    query_operation delete_environment_configuration, "DeleteEnvironmentConfiguration", ::AWS::ElasticBeanstalk::DeleteEnvironmentConfigurationMessage, nil, return_type: Nil

    # Deletes the specified version of a custom platform.
    query_operation delete_platform_version, "DeletePlatformVersion", ::AWS::ElasticBeanstalk::DeletePlatformVersionRequest, ::AWS::ElasticBeanstalk::DeletePlatformVersionResponse,
      errors: [ElasticBeanstalkServiceException, InsufficientPrivilegesException, {OperationInProgressException, "OperationInProgressFailure", "OperationInProgressException"}, PlatformVersionStillReferencedException]

    # Returns attributes related to Elastic Beanstalk that are associated
    # with the calling Amazon Web Services account.
    #
    # The result currently has one set of attributes—resource quotas.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_account_attributes, "DescribeAccountAttributes", nil, ::AWS::ElasticBeanstalk::DescribeAccountAttributesResponse,
      errors: [InsufficientPrivilegesException]

    # Returns the descriptions of existing applications.
    #
    # This action only returns information about applications that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access two of three
    # applications. When the user calls the *DescribeApplications* action,
    # the response will only include the two applications that the user has
    # permission to access instead of all three applications. If the user
    # doesn’t have access to any of the applications an empty result is
    # returned.
    #
    # **Note:**
    #
    # The *AWSElasticBeanstalkReadOnly* managed policy allows operators to
    # view information about resources related to Elastic Beanstalk
    # environments. For more information, see [Managing Elastic Beanstalk
    # user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_applications, "DescribeApplications", ::AWS::ElasticBeanstalk::DescribeApplicationsMessage, ::AWS::ElasticBeanstalk::ApplicationDescriptionsMessage

    # Retrieve a list of application versions.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_application_versions, "DescribeApplicationVersions", ::AWS::ElasticBeanstalk::DescribeApplicationVersionsMessage, ::AWS::ElasticBeanstalk::ApplicationVersionDescriptionsMessage

    # Describes the configuration options that are used in a particular
    # configuration template or environment, or that a specified solution
    # stack defines. The description includes the values the options, their
    # default values, and an indication of the required action on a running
    # environment if an option value is changed.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_configuration_options, "DescribeConfigurationOptions", ::AWS::ElasticBeanstalk::DescribeConfigurationOptionsMessage, ::AWS::ElasticBeanstalk::ConfigurationOptionsDescription,
      errors: [TooManyBucketsException]

    # Returns a description of the settings for the specified configuration
    # set, that is, either a configuration template or the configuration set
    # associated with a running environment.
    #
    # When describing the settings for the configuration set associated with
    # a running environment, it is possible to receive two sets of setting
    # descriptions. One is the deployed configuration set, and the other is
    # a draft configuration of an environment that is either in the process
    # of deployment or that failed to deploy.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    #
    # Related Topics
    #
    # - DeleteEnvironmentConfiguration
    query_operation describe_configuration_settings, "DescribeConfigurationSettings", ::AWS::ElasticBeanstalk::DescribeConfigurationSettingsMessage, ::AWS::ElasticBeanstalk::ConfigurationSettingsDescriptions,
      errors: [TooManyBucketsException]

    # Returns information about the overall health of the specified
    # environment. The **DescribeEnvironmentHealth** operation is only
    # available with Elastic Beanstalk Enhanced Health.
    #
    # This action only returns information about environments that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access one of three
    # environments. When the user calls this action, the response will only
    # include the one environment that the user has permission to access
    # instead of all three environments. If the user doesn’t have access
    # to any of the environments an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk environments. For more information, see
    # [Managing Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_environment_health, "DescribeEnvironmentHealth", ::AWS::ElasticBeanstalk::DescribeEnvironmentHealthRequest, ::AWS::ElasticBeanstalk::DescribeEnvironmentHealthResponse,
      errors: [ElasticBeanstalkServiceException, InvalidRequestException]

    # Lists an environment's completed and failed managed actions.
    query_operation describe_environment_managed_action_history, "DescribeEnvironmentManagedActionHistory", ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryRequest, ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionHistoryResponse,
      errors: [ElasticBeanstalkServiceException]

    # Lists an environment's upcoming and in-progress managed actions.
    #
    # This action only returns information about environments that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access one of three
    # environments. When the user calls this action, the response will only
    # include the one environment that the user has permission to access
    # instead of all three environments. If the user doesn’t have access
    # to any of the environments an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk environments. For more information, see
    # [Managing Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_environment_managed_actions, "DescribeEnvironmentManagedActions", ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionsRequest, ::AWS::ElasticBeanstalk::DescribeEnvironmentManagedActionsResponse,
      errors: [ElasticBeanstalkServiceException]

    # Returns Amazon Web Services resources for this environment.
    query_operation describe_environment_resources, "DescribeEnvironmentResources", ::AWS::ElasticBeanstalk::DescribeEnvironmentResourcesMessage, ::AWS::ElasticBeanstalk::EnvironmentResourceDescriptionsMessage,
      errors: [InsufficientPrivilegesException]

    # Returns descriptions for existing environments.
    #
    # This action only returns information about environments that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access one of three
    # environments. When the user calls the *DescribeEnvironments* action,
    # the response will only include the one environment that the user has
    # permission to access instead of all three environments. If the user
    # doesn’t have access to any of the environments an empty result is
    # returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk environments. For more information, see
    # [Managing Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_environments, "DescribeEnvironments", ::AWS::ElasticBeanstalk::DescribeEnvironmentsMessage, ::AWS::ElasticBeanstalk::EnvironmentDescriptionsMessage

    # Returns list of event descriptions matching criteria up to the last 6
    # weeks.
    #
    # This action returns the most recent 1,000 events from the specified
    # `NextToken`.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_events, "DescribeEvents", ::AWS::ElasticBeanstalk::DescribeEventsMessage, ::AWS::ElasticBeanstalk::EventDescriptionsMessage

    # Retrieves detailed information about the health of instances in your
    # Elastic Beanstalk environments. This operation requires [enhanced
    # health
    # reporting](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/health-enhanced.html).
    #
    # This action only returns information about environments that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access one of three
    # environments. When the user calls this action, the response will only
    # include the one environment that the user has permission to access
    # instead of all three environments. If the user doesn’t have access
    # to any of the environments an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk environments. For more information, see
    # [Managing Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_instances_health, "DescribeInstancesHealth", ::AWS::ElasticBeanstalk::DescribeInstancesHealthRequest, ::AWS::ElasticBeanstalk::DescribeInstancesHealthResponse,
      errors: [ElasticBeanstalkServiceException, InvalidRequestException]

    # Describes a platform version. Provides full details. Compare to
    # ListPlatformVersions, which provides summary information about a list
    # of platform versions.
    #
    # For definitions of platform version and other platform-related terms,
    # see [Elastic Beanstalk Platforms
    # Glossary](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/platforms-glossary.html).
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation describe_platform_version, "DescribePlatformVersion", ::AWS::ElasticBeanstalk::DescribePlatformVersionRequest, ::AWS::ElasticBeanstalk::DescribePlatformVersionResponse,
      errors: [ElasticBeanstalkServiceException, InsufficientPrivilegesException]

    # **Important:**
    #
    # The operations role feature of Elastic Beanstalk is in beta release
    # and is subject to change.
    #
    # Disassociate the operations role from an environment. After this call
    # is made, Elastic Beanstalk uses the caller's permissions for
    # permissions to downstream services during subsequent calls acting on
    # this environment.
    query_operation disassociate_environment_operations_role, "DisassociateEnvironmentOperationsRole", ::AWS::ElasticBeanstalk::DisassociateEnvironmentOperationsRoleMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException]

    # Returns a list of the available solution stack names, with the public
    # version first and then in reverse chronological order.
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation list_available_solution_stacks, "ListAvailableSolutionStacks", nil, ::AWS::ElasticBeanstalk::ListAvailableSolutionStacksResultMessage

    # Lists the platform branches available for your account in an Amazon
    # Web Services Region. Provides summary information about each platform
    # branch.
    #
    # For definitions of platform branch and other platform-related terms,
    # see [Elastic Beanstalk Platforms
    # Glossary](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/platforms-glossary.html).
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation list_platform_branches, "ListPlatformBranches", ::AWS::ElasticBeanstalk::ListPlatformBranchesRequest, ::AWS::ElasticBeanstalk::ListPlatformBranchesResponse

    # Lists the platform versions available for your account in an Amazon
    # Web Services Region. Provides summary information about each platform
    # version. Compare to DescribePlatformVersion, which provides full
    # details about a single platform version.
    #
    # This action only returns information about platform versions that the
    # calling principle has IAM permissions to access. For example, consider
    # a case where a user only has permission to access one of ten platform
    # versions. When the user calls the *ListPlatformVersions* action, the
    # response will only include the one platform version that the user has
    # permission to access instead of all ten platform versions. If the user
    # doesn’t have access to any of the platform versions an empty result
    # is returned.
    #
    # **Note:**
    #
    # The *AWSElasticBeanstalkReadOnly* managed policy allows operators to
    # view information about resources related to Elastic Beanstalk
    # environments. For more information, see [Managing Elastic Beanstalk
    # user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    #
    # For definitions of platform version and other platform-related terms,
    # see [Elastic Beanstalk Platforms
    # Glossary](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/platforms-glossary.html).
    query_operation list_platform_versions, "ListPlatformVersions", ::AWS::ElasticBeanstalk::ListPlatformVersionsRequest, ::AWS::ElasticBeanstalk::ListPlatformVersionsResponse,
      errors: [ElasticBeanstalkServiceException, InsufficientPrivilegesException]

    # Return the tags applied to an Elastic Beanstalk resource. The response
    # contains a list of tag key-value pairs.
    #
    # Elastic Beanstalk supports tagging of all of its resources. For
    # details about resource tagging, see [Tagging Application
    # Resources](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/applications-tagging-resources.html).
    #
    # This action only returns information about resources that the calling
    # principle has IAM permissions to access. For example, consider a case
    # where a user only has permission to access one of three resources.
    # When the user calls the this action, the response will only include
    # the one resource that the user has permission to access instead of all
    # three resources. If the user doesn’t have access to any of the
    # resources an empty result is returned.
    #
    # **Note:**
    #
    # The
    # [AWSElasticBeanstalkReadOnly](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AWSElasticBeanstalkReadOnly.html)
    # managed policy allows operators to view information about resources
    # related to Elastic Beanstalk. For more information, see [Managing
    # Elastic Beanstalk user
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html)
    # in the *Elastic Beanstalk Developer Guide*. For detailed instructions
    # to attach a policy to a user or group, see the section [Controlling
    # access with managed
    # policies](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#iam-userpolicies-managed)
    # in the same topic.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ElasticBeanstalk::ListTagsForResourceMessage, ::AWS::ElasticBeanstalk::ResourceTagsDescriptionMessage,
      errors: [InsufficientPrivilegesException, ResourceNotFoundException, ResourceTypeNotSupportedException]

    # Deletes and recreates all of the Amazon Web Services resources (for
    # example: the Auto Scaling group, load balancer, etc.) for a specified
    # environment and forces a restart.
    query_operation rebuild_environment, "RebuildEnvironment", ::AWS::ElasticBeanstalk::RebuildEnvironmentMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException]

    # Initiates a request to compile the specified type of information of
    # the deployed environment.
    #
    # Setting the `InfoType` to `tail` compiles the last lines from the
    # application server log files of every Amazon EC2 instance in your
    # environment.
    #
    # Setting the `InfoType` to `bundle` compresses the application server
    # log files for every Amazon EC2 instance into a `.zip` file. Legacy and
    # .NET containers do not support bundle logs.
    #
    # Setting the `InfoType` to `analyze` collects recent events, instance
    # health, and logs from your environment and sends them to Amazon
    # Bedrock in your account to generate diagnostic insights and
    # recommended next steps.
    #
    # Use RetrieveEnvironmentInfo to obtain the set of logs.
    #
    # Related Topics
    #
    # - RetrieveEnvironmentInfo
    query_operation request_environment_info, "RequestEnvironmentInfo", ::AWS::ElasticBeanstalk::RequestEnvironmentInfoMessage, nil, return_type: Nil

    # Causes the environment to restart the application container server
    # running on each Amazon EC2 instance.
    query_operation restart_app_server, "RestartAppServer", ::AWS::ElasticBeanstalk::RestartAppServerMessage, nil, return_type: Nil

    # Retrieves the compiled information from a RequestEnvironmentInfo
    # request.
    #
    # Related Topics
    #
    # - RequestEnvironmentInfo
    query_operation retrieve_environment_info, "RetrieveEnvironmentInfo", ::AWS::ElasticBeanstalk::RetrieveEnvironmentInfoMessage, ::AWS::ElasticBeanstalk::RetrieveEnvironmentInfoResultMessage

    # Swaps the CNAMEs of two environments.
    query_operation swap_environment_cnam_es, "SwapEnvironmentCNAMEs", ::AWS::ElasticBeanstalk::SwapEnvironmentCNAMEsMessage, nil, return_type: Nil

    # Terminates the specified environment.
    query_operation terminate_environment, "TerminateEnvironment", ::AWS::ElasticBeanstalk::TerminateEnvironmentMessage, ::AWS::ElasticBeanstalk::EnvironmentDescription,
      errors: [InsufficientPrivilegesException]

    # Updates the specified application to have the specified properties.
    #
    # **Note:**
    #
    # If a property (for example, `description`) is not provided, the value
    # remains unchanged. To clear these properties, specify an empty string.
    query_operation update_application, "UpdateApplication", ::AWS::ElasticBeanstalk::UpdateApplicationMessage, ::AWS::ElasticBeanstalk::ApplicationDescriptionMessage

    # Modifies lifecycle settings for an application.
    query_operation update_application_resource_lifecycle, "UpdateApplicationResourceLifecycle", ::AWS::ElasticBeanstalk::UpdateApplicationResourceLifecycleMessage, ::AWS::ElasticBeanstalk::ApplicationResourceLifecycleDescriptionMessage,
      errors: [InsufficientPrivilegesException]

    # Updates the specified application version to have the specified
    # properties.
    #
    # **Note:**
    #
    # If a property (for example, `description`) is not provided, the value
    # remains unchanged. To clear properties, specify an empty string.
    query_operation update_application_version, "UpdateApplicationVersion", ::AWS::ElasticBeanstalk::UpdateApplicationVersionMessage, ::AWS::ElasticBeanstalk::ApplicationVersionDescriptionMessage

    # Updates the specified configuration template to have the specified
    # properties or configuration option values.
    #
    # **Note:**
    #
    # If a property (for example, `ApplicationName`) is not provided, its
    # value remains unchanged. To clear such properties, specify an empty
    # string.
    #
    # Related Topics
    #
    # - DescribeConfigurationOptions
    query_operation update_configuration_template, "UpdateConfigurationTemplate", ::AWS::ElasticBeanstalk::UpdateConfigurationTemplateMessage, ::AWS::ElasticBeanstalk::ConfigurationSettingsDescription,
      errors: [InsufficientPrivilegesException, TooManyBucketsException]

    # Updates the environment description, deploys a new application
    # version, updates the configuration settings to an entirely new
    # configuration template, or updates select configuration option values
    # in the running environment.
    #
    # Attempting to update both the release and configuration is not allowed
    # and Elastic Beanstalk returns an `InvalidParameterCombination` error.
    #
    # When updating the configuration settings to a new template or
    # individual settings, a draft configuration is created and
    # DescribeConfigurationSettings for this environment returns two setting
    # descriptions with different `DeploymentStatus` values.
    query_operation update_environment, "UpdateEnvironment", ::AWS::ElasticBeanstalk::UpdateEnvironmentMessage, ::AWS::ElasticBeanstalk::EnvironmentDescription,
      errors: [InsufficientPrivilegesException, TooManyBucketsException]

    # Update the list of tags applied to an Elastic Beanstalk resource. Two
    # lists can be passed: `TagsToAdd` for tags to add or update, and
    # `TagsToRemove`.
    #
    # Elastic Beanstalk supports tagging of all of its resources. For
    # details about resource tagging, see [Tagging Application
    # Resources](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/applications-tagging-resources.html).
    #
    # If you create a custom policy to control permission to this operation,
    # specify one of the following two virtual actions (or both) instead of
    # the API operation name:
    #
    # elasticbeanstalk:AddTags
    #
    # Controls permission to call `UpdateTagsForResource` and pass a list of
    # tags to add in the `TagsToAdd` parameter.
    #
    # elasticbeanstalk:RemoveTags
    #
    # Controls permission to call `UpdateTagsForResource` and pass a list of
    # tag keys to remove in the `TagsToRemove` parameter.
    #
    # For details about creating a custom user policy, see [Creating a
    # Custom User
    # Policy](https://docs.aws.amazon.com/elasticbeanstalk/latest/dg/AWSHowTo.iam.managed-policies.html#AWSHowTo.iam.policies).
    query_operation update_tags_for_resource, "UpdateTagsForResource", ::AWS::ElasticBeanstalk::UpdateTagsForResourceMessage, nil, return_type: Nil,
      errors: [InsufficientPrivilegesException, {OperationInProgressException, "OperationInProgressFailure", "OperationInProgressException"}, ResourceNotFoundException, ResourceTypeNotSupportedException, TooManyTagsException]

    # Takes a set of configuration settings and either a configuration
    # template or environment, and determines whether those values are
    # valid.
    #
    # This action returns a list of messages indicating any errors or
    # warnings associated with the selection of option values.
    query_operation validate_configuration_settings, "ValidateConfigurationSettings", ::AWS::ElasticBeanstalk::ValidateConfigurationSettingsMessage, ::AWS::ElasticBeanstalk::ConfigurationSettingsValidationMessages,
      errors: [InsufficientPrivilegesException, TooManyBucketsException]

    def describe_environment_managed_action_history_pages(input : DescribeEnvironmentManagedActionHistoryRequest) : ::Iterator(DescribeEnvironmentManagedActionHistoryResponse)
      Paginators::DescribeEnvironmentManagedActionHistory.new(self, input)
    end

    define_kwargs_overload(:describe_environment_managed_action_history_pages, DescribeEnvironmentManagedActionHistoryRequest, ::Iterator(DescribeEnvironmentManagedActionHistoryResponse))

    def describe_environment_managed_action_history_each_item(input : DescribeEnvironmentManagedActionHistoryRequest) : ::Iterator(ManagedActionHistoryItem)
      describe_environment_managed_action_history_pages(input).flat_map do |page|
        page.managed_action_history_items || ::Array(ManagedActionHistoryItem?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_environment_managed_action_history_each_item, DescribeEnvironmentManagedActionHistoryRequest, ::Iterator(ManagedActionHistoryItem))

    def describe_events_pages(input : DescribeEventsMessage) : ::Iterator(EventDescriptionsMessage)
      Paginators::DescribeEvents.new(self, input)
    end

    define_kwargs_overload(:describe_events_pages, DescribeEventsMessage, ::Iterator(EventDescriptionsMessage))

    def describe_events_each_item(input : DescribeEventsMessage) : ::Iterator(EventDescription)
      describe_events_pages(input).flat_map do |page|
        page.events || ::Array(EventDescription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_events_each_item, DescribeEventsMessage, ::Iterator(EventDescription))

    def list_platform_branches_pages(input : ListPlatformBranchesRequest) : ::Iterator(ListPlatformBranchesResponse)
      Paginators::ListPlatformBranches.new(self, input)
    end

    define_kwargs_overload(:list_platform_branches_pages, ListPlatformBranchesRequest, ::Iterator(ListPlatformBranchesResponse))

    def list_platform_branches_each_item(input : ListPlatformBranchesRequest) : ::Iterator(PlatformBranchSummary)
      list_platform_branches_pages(input).flat_map do |page|
        page.platform_branch_summary_list || ::Array(PlatformBranchSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_platform_branches_each_item, ListPlatformBranchesRequest, ::Iterator(PlatformBranchSummary))

    def list_platform_versions_pages(input : ListPlatformVersionsRequest) : ::Iterator(ListPlatformVersionsResponse)
      Paginators::ListPlatformVersions.new(self, input)
    end

    define_kwargs_overload(:list_platform_versions_pages, ListPlatformVersionsRequest, ::Iterator(ListPlatformVersionsResponse))

    def list_platform_versions_each_item(input : ListPlatformVersionsRequest) : ::Iterator(PlatformSummary)
      list_platform_versions_pages(input).flat_map do |page|
        page.platform_summary_list || ::Array(PlatformSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_platform_versions_each_item, ListPlatformVersionsRequest, ::Iterator(PlatformSummary))

    def wait_until_environment_exists(input : DescribeEnvironmentsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : EnvironmentDescriptionsMessage
      AWS::Waiters.poll(
        waiter_name: "EnvironmentExists",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : EnvironmentDescriptionsMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_environments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Ready" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Launching" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(EnvironmentDescriptionsMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_exists, DescribeEnvironmentsMessage, EnvironmentDescriptionsMessage)

    def wait_until_environment_terminated(input : DescribeEnvironmentsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : EnvironmentDescriptionsMessage
      AWS::Waiters.poll(
        waiter_name: "EnvironmentTerminated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : EnvironmentDescriptionsMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_environments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Terminated" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Terminating" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(EnvironmentDescriptionsMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_terminated, DescribeEnvironmentsMessage, EnvironmentDescriptionsMessage)

    def wait_until_environment_updated(input : DescribeEnvironmentsMessage, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : EnvironmentDescriptionsMessage
      AWS::Waiters.poll(
        waiter_name: "EnvironmentUpdated",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 20.seconds,
        max_delay: 120.seconds,
      ) do
        __output : EnvironmentDescriptionsMessage? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = describe_environments(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Ready" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.environments).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "Updating" }))))
          __matched_state = "retry"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(EnvironmentDescriptionsMessage)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_updated, DescribeEnvironmentsMessage, EnvironmentDescriptionsMessage)
    OPERATIONS = {
      {name: :abort_environment_update, input: AbortEnvironmentUpdateMessage, output: Nil, kind: :request},
      {name: :apply_environment_managed_action, input: ApplyEnvironmentManagedActionRequest, output: ApplyEnvironmentManagedActionResponse, kind: :request},
      {name: :associate_environment_operations_role, input: AssociateEnvironmentOperationsRoleMessage, output: Nil, kind: :request},
      {name: :check_dns_availability, input: CheckDNSAvailabilityMessage, output: CheckDNSAvailabilityResultMessage, kind: :request},
      {name: :compose_environments, input: ComposeEnvironmentsMessage, output: EnvironmentDescriptionsMessage, kind: :request},
      {name: :create_application, input: CreateApplicationMessage, output: ApplicationDescriptionMessage, kind: :request},
      {name: :create_application_version, input: CreateApplicationVersionMessage, output: ApplicationVersionDescriptionMessage, kind: :request},
      {name: :create_configuration_template, input: CreateConfigurationTemplateMessage, output: ConfigurationSettingsDescription, kind: :request},
      {name: :create_environment, input: CreateEnvironmentMessage, output: EnvironmentDescription, kind: :request},
      {name: :create_platform_version, input: CreatePlatformVersionRequest, output: CreatePlatformVersionResponse, kind: :request},
      {name: :create_storage_location, input: ::Nil, output: CreateStorageLocationResultMessage, kind: :unit_input},
      {name: :delete_application, input: DeleteApplicationMessage, output: Nil, kind: :request},
      {name: :delete_application_version, input: DeleteApplicationVersionMessage, output: Nil, kind: :request},
      {name: :delete_configuration_template, input: DeleteConfigurationTemplateMessage, output: Nil, kind: :request},
      {name: :delete_environment_configuration, input: DeleteEnvironmentConfigurationMessage, output: Nil, kind: :request},
      {name: :delete_platform_version, input: DeletePlatformVersionRequest, output: DeletePlatformVersionResponse, kind: :request},
      {name: :describe_account_attributes, input: ::Nil, output: DescribeAccountAttributesResponse, kind: :unit_input},
      {name: :describe_applications, input: DescribeApplicationsMessage, output: ApplicationDescriptionsMessage, kind: :request},
      {name: :describe_application_versions, input: DescribeApplicationVersionsMessage, output: ApplicationVersionDescriptionsMessage, kind: :request},
      {name: :describe_configuration_options, input: DescribeConfigurationOptionsMessage, output: ConfigurationOptionsDescription, kind: :request},
      {name: :describe_configuration_settings, input: DescribeConfigurationSettingsMessage, output: ConfigurationSettingsDescriptions, kind: :request},
      {name: :describe_environment_health, input: DescribeEnvironmentHealthRequest, output: DescribeEnvironmentHealthResponse, kind: :request},
      {name: :describe_environment_managed_action_history, input: DescribeEnvironmentManagedActionHistoryRequest, output: DescribeEnvironmentManagedActionHistoryResponse, kind: :request},
      {name: :describe_environment_managed_actions, input: DescribeEnvironmentManagedActionsRequest, output: DescribeEnvironmentManagedActionsResponse, kind: :request},
      {name: :describe_environment_resources, input: DescribeEnvironmentResourcesMessage, output: EnvironmentResourceDescriptionsMessage, kind: :request},
      {name: :describe_environments, input: DescribeEnvironmentsMessage, output: EnvironmentDescriptionsMessage, kind: :request},
      {name: :describe_events, input: DescribeEventsMessage, output: EventDescriptionsMessage, kind: :request},
      {name: :describe_instances_health, input: DescribeInstancesHealthRequest, output: DescribeInstancesHealthResponse, kind: :request},
      {name: :describe_platform_version, input: DescribePlatformVersionRequest, output: DescribePlatformVersionResponse, kind: :request},
      {name: :disassociate_environment_operations_role, input: DisassociateEnvironmentOperationsRoleMessage, output: Nil, kind: :request},
      {name: :list_available_solution_stacks, input: ::Nil, output: ListAvailableSolutionStacksResultMessage, kind: :unit_input},
      {name: :list_platform_branches, input: ListPlatformBranchesRequest, output: ListPlatformBranchesResponse, kind: :request},
      {name: :list_platform_versions, input: ListPlatformVersionsRequest, output: ListPlatformVersionsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceMessage, output: ResourceTagsDescriptionMessage, kind: :request},
      {name: :rebuild_environment, input: RebuildEnvironmentMessage, output: Nil, kind: :request},
      {name: :request_environment_info, input: RequestEnvironmentInfoMessage, output: Nil, kind: :request},
      {name: :restart_app_server, input: RestartAppServerMessage, output: Nil, kind: :request},
      {name: :retrieve_environment_info, input: RetrieveEnvironmentInfoMessage, output: RetrieveEnvironmentInfoResultMessage, kind: :request},
      {name: :swap_environment_cnam_es, input: SwapEnvironmentCNAMEsMessage, output: Nil, kind: :request},
      {name: :terminate_environment, input: TerminateEnvironmentMessage, output: EnvironmentDescription, kind: :request},
      {name: :update_application, input: UpdateApplicationMessage, output: ApplicationDescriptionMessage, kind: :request},
      {name: :update_application_resource_lifecycle, input: UpdateApplicationResourceLifecycleMessage, output: ApplicationResourceLifecycleDescriptionMessage, kind: :request},
      {name: :update_application_version, input: UpdateApplicationVersionMessage, output: ApplicationVersionDescriptionMessage, kind: :request},
      {name: :update_configuration_template, input: UpdateConfigurationTemplateMessage, output: ConfigurationSettingsDescription, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentMessage, output: EnvironmentDescription, kind: :request},
      {name: :update_tags_for_resource, input: UpdateTagsForResourceMessage, output: Nil, kind: :request},
      {name: :validate_configuration_settings, input: ValidateConfigurationSettingsMessage, output: ConfigurationSettingsValidationMessages, kind: :request},
    }
  end
end
