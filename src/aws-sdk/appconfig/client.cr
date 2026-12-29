require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AppConfig
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("appconfig", config, sdk_id: "AppConfig")
    end

    # Creates an application. In AppConfig, an application is simply an
    # organizational construct like a folder. This organizational construct
    # has a relationship with some unit of executable code. For example, you
    # could create an application called MyMobileApp to organize and manage
    # configuration data for a mobile application installed by your users.
    rest_operation create_application, "CreateApplication", ::AWS::AppConfig::CreateApplicationRequest, ::AWS::AppConfig::Application, "POST", "/applications",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ServiceQuotaExceededException]

    # Creates a configuration profile, which is information that enables
    # AppConfig to access the configuration source. Valid configuration
    # sources include the following:
    #
    # - Configuration data in YAML, JSON, and other formats stored in the
    #   AppConfig hosted configuration store
    # - Configuration data stored as objects in an Amazon Simple Storage
    #   Service (Amazon S3) bucket
    # - Pipelines stored in CodePipeline
    # - Secrets stored in Secrets Manager
    # - Standard and secure string parameters stored in Amazon Web Services
    #   Systems Manager Parameter Store
    # - Configuration data in SSM documents stored in the Systems Manager
    #   document store
    #
    # A configuration profile includes the following information:
    #
    # - The URI location of the configuration data.
    # - The Identity and Access Management (IAM) role that provides access
    #   to the configuration data.
    # - A validator for the configuration data. Available validators include
    #   either a JSON Schema or an Amazon Web Services Lambda function.
    #
    # For more information, see [Create a Configuration and a Configuration
    # Profile](http://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-creating-configuration-and-profile.html)
    # in the *AppConfig User Guide*.
    rest_operation create_configuration_profile, "CreateConfigurationProfile", ::AWS::AppConfig::CreateConfigurationProfileRequest, ::AWS::AppConfig::ConfigurationProfile, "POST", "/applications/{ApplicationId}/configurationprofiles", path_shape: "CreateConfigurationProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true}

    # Creates a deployment strategy that defines important criteria for
    # rolling out your configuration to the designated targets. A deployment
    # strategy includes the overall duration required, a percentage of
    # targets to receive the deployment during each interval, an algorithm
    # that defines how percentage grows, and bake time.
    rest_operation create_deployment_strategy, "CreateDeploymentStrategy", ::AWS::AppConfig::CreateDeploymentStrategyRequest, ::AWS::AppConfig::DeploymentStrategy, "POST", "/deploymentstrategies",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ServiceQuotaExceededException]

    # Creates an environment. For each application, you define one or more
    # environments. An environment is a deployment group of AppConfig
    # targets, such as applications in a `Beta` or `Production` environment.
    # You can also define environments for application subcomponents such as
    # the `Web`, `Mobile` and `Back-end` components for your application.
    # You can configure Amazon CloudWatch alarms for each environment. The
    # system monitors alarms during a configuration deployment. If an alarm
    # is triggered, the system rolls back the configuration.
    rest_operation create_environment, "CreateEnvironment", ::AWS::AppConfig::CreateEnvironmentRequest, ::AWS::AppConfig::Environment, "POST", "/applications/{ApplicationId}/environments", path_shape: "CreateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Creates an experiment definition in AppConfig. An experiment
    # definition describes the purpose, scope, and operational configuration
    # of an experiment, including the target audience, feature flag, and
    # treatment configurations.
    rest_operation create_experiment_definition, "CreateExperimentDefinition", ::AWS::AppConfig::CreateExperimentDefinitionRequest, ::AWS::AppConfig::ExperimentDefinition, "POST", "/applications/{ApplicationIdentifier}/experimentdefinitions", path_shape: "CreateExperimentDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Creates an AppConfig extension. An extension augments your ability to
    # inject logic or behavior at different points during the AppConfig
    # workflow of creating or deploying a configuration.
    #
    # You can create your own extensions or use the Amazon Web Services
    # authored extensions provided by AppConfig. For an AppConfig extension
    # that uses Lambda, you must create a Lambda function to perform any
    # computation and processing defined in the extension. If you plan to
    # create custom versions of the Amazon Web Services authored
    # notification extensions, you only need to specify an Amazon Resource
    # Name (ARN) in the `Uri` field for the new extension version.
    #
    # - For a custom EventBridge notification extension, enter the ARN of
    #   the EventBridge default events in the `Uri` field.
    # - For a custom Amazon SNS notification extension, enter the ARN of an
    #   Amazon SNS topic in the `Uri` field.
    # - For a custom Amazon SQS notification extension, enter the ARN of an
    #   Amazon SQS message queue in the `Uri` field.
    #
    # For more information about extensions, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation create_extension, "CreateExtension", ::AWS::AppConfig::CreateExtensionRequest, ::AWS::AppConfig::Extension, "POST", "/extensions",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ServiceQuotaExceededException]

    # When you create an extension or configure an Amazon Web Services
    # authored extension, you associate the extension with an AppConfig
    # application, environment, or configuration profile. For example, you
    # can choose to run the `AppConfig deployment events to Amazon SNS`
    # Amazon Web Services authored extension and receive notifications on an
    # Amazon SNS topic anytime a configuration deployment is started for a
    # specific application. Defining which extension to associate with an
    # AppConfig resource is called an *extension association*. An extension
    # association is a specified relationship between an extension and an
    # AppConfig resource, such as an application or a configuration profile.
    # For more information about extensions and associations, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation create_extension_association, "CreateExtensionAssociation", ::AWS::AppConfig::CreateExtensionAssociationRequest, ::AWS::AppConfig::ExtensionAssociation, "POST", "/extensionassociations",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException]

    # Creates a new configuration in the AppConfig hosted configuration
    # store. If you're creating a feature flag, we recommend you familiarize
    # yourself with the JSON schema for feature flag data. For more
    # information, see [Type reference for
    # AWS.AppConfig.FeatureFlags](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-type-reference-feature-flags.html)
    # in the *AppConfig User Guide*.
    rest_operation create_hosted_configuration_version, "CreateHostedConfigurationVersion", ::AWS::AppConfig::CreateHostedConfigurationVersionRequest, ::AWS::AppConfig::HostedConfigurationVersion, "POST", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}/hostedconfigurationversions", path_shape: "CreateHostedConfigurationVersionRequest", decode: :response,
      body: input.content, content_type: "application/octet-stream",
      errors: [BadRequestException, ConflictException, InternalServerException, PayloadTooLargeException, ResourceNotFoundException, ServiceQuotaExceededException],
      traits: {response_contains_sensitive: true}

    # Deletes an application.
    rest_operation delete_application, "DeleteApplication", ::AWS::AppConfig::DeleteApplicationRequest, nil, "DELETE", "/applications/{ApplicationId}", return_type: Nil, path_shape: "DeleteApplicationRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Deletes a configuration profile.
    #
    # To prevent users from unintentionally deleting actively-used
    # configuration profiles, enable [deletion
    # protection](https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html).
    rest_operation delete_configuration_profile, "DeleteConfigurationProfile", ::AWS::AppConfig::DeleteConfigurationProfileRequest, nil, "DELETE", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}", return_type: Nil, path_shape: "DeleteConfigurationProfileRequest",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Deletes a deployment strategy.
    rest_operation delete_deployment_strategy, "DeleteDeploymentStrategy", ::AWS::AppConfig::DeleteDeploymentStrategyRequest, nil, "DELETE", "/deployementstrategies/{DeploymentStrategyId}", return_type: Nil, path_shape: "DeleteDeploymentStrategyRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Deletes an environment.
    #
    # To prevent users from unintentionally deleting actively-used
    # environments, enable [deletion
    # protection](https://docs.aws.amazon.com/appconfig/latest/userguide/deletion-protection.html).
    rest_operation delete_environment, "DeleteEnvironment", ::AWS::AppConfig::DeleteEnvironmentRequest, nil, "DELETE", "/applications/{ApplicationId}/environments/{EnvironmentId}", return_type: Nil, path_shape: "DeleteEnvironmentRequest",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Deletes an experiment definition. You can archive the definition to
    # hide it from the active list while preserving it for future reference,
    # or permanently delete it along with all associated run history.
    rest_operation delete_experiment_definition, "DeleteExperimentDefinition", ::AWS::AppConfig::DeleteExperimentDefinitionRequest, nil, "DELETE", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}", return_type: Nil, path_shape: "DeleteExperimentDefinitionRequest",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Deletes an AppConfig extension. You must delete all associations to an
    # extension before you delete the extension.
    rest_operation delete_extension, "DeleteExtension", ::AWS::AppConfig::DeleteExtensionRequest, nil, "DELETE", "/extensions/{ExtensionIdentifier}", return_type: Nil, path_shape: "DeleteExtensionRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Deletes an extension association. This action doesn't delete
    # extensions defined in the association.
    rest_operation delete_extension_association, "DeleteExtensionAssociation", ::AWS::AppConfig::DeleteExtensionAssociationRequest, nil, "DELETE", "/extensionassociations/{ExtensionAssociationId}", return_type: Nil, path_shape: "DeleteExtensionAssociationRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Deletes a version of a configuration from the AppConfig hosted
    # configuration store.
    rest_operation delete_hosted_configuration_version, "DeleteHostedConfigurationVersion", ::AWS::AppConfig::DeleteHostedConfigurationVersionRequest, nil, "DELETE", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}/hostedconfigurationversions/{VersionNumber}", return_type: Nil, path_shape: "DeleteHostedConfigurationVersionRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Returns information about the status of the `DeletionProtection`
    # parameter.
    rest_operation get_account_settings, "GetAccountSettings", nil, ::AWS::AppConfig::AccountSettings, "GET", "/settings",
      errors: [BadRequestException, InternalServerException]

    # Retrieves information about an application.
    rest_operation get_application, "GetApplication", ::AWS::AppConfig::GetApplicationRequest, ::AWS::AppConfig::Application, "GET", "/applications/{ApplicationId}", path_shape: "GetApplicationRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # **Deprecated.** This API has been deprecated in favor of the
    # GetLatestConfiguration API used in conjunction with
    # StartConfigurationSession.
    #
    # (Deprecated) Retrieves the latest deployed configuration.
    #
    # **Important:**
    #
    # Note the following important information.
    #
    # - This API action is deprecated. Calls to receive configuration data
    #   should use the
    #   [StartConfigurationSession](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_StartConfigurationSession.html)
    #   and
    #   [GetLatestConfiguration](https://docs.aws.amazon.com/appconfig/2019-10-09/APIReference/API_appconfigdata_GetLatestConfiguration.html)
    #   APIs instead.
    # - GetConfiguration is a priced call. For more information, see
    #   [Pricing](https://aws.amazon.com/systems-manager/pricing/).
    @[Deprecated("This API has been deprecated in favor of the GetLatestConfiguration API used in conjunction with StartConfigurationSession.")]
    rest_operation get_configuration, "GetConfiguration", ::AWS::AppConfig::GetConfigurationRequest, ::AWS::AppConfig::Configuration, "GET", "/applications/{Application}/environments/{Environment}/configurations/{Configuration}", path_shape: "GetConfigurationRequest", decode: :response,
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a configuration profile.
    rest_operation get_configuration_profile, "GetConfigurationProfile", ::AWS::AppConfig::GetConfigurationProfileRequest, ::AWS::AppConfig::ConfigurationProfile, "GET", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}", path_shape: "GetConfigurationProfileRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Retrieves information about a configuration deployment.
    rest_operation get_deployment, "GetDeployment", ::AWS::AppConfig::GetDeploymentRequest, ::AWS::AppConfig::Deployment, "GET", "/applications/{ApplicationId}/environments/{EnvironmentId}/deployments/{DeploymentNumber}", path_shape: "GetDeploymentRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves information about a deployment strategy. A deployment
    # strategy defines important criteria for rolling out your configuration
    # to the designated targets. A deployment strategy includes the overall
    # duration required, a percentage of targets to receive the deployment
    # during each interval, an algorithm that defines how percentage grows,
    # and bake time.
    rest_operation get_deployment_strategy, "GetDeploymentStrategy", ::AWS::AppConfig::GetDeploymentStrategyRequest, ::AWS::AppConfig::DeploymentStrategy, "GET", "/deploymentstrategies/{DeploymentStrategyId}", path_shape: "GetDeploymentStrategyRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves information about an environment. An environment is a
    # deployment group of AppConfig applications, such as applications in a
    # `Production` environment or in an `EU_Region` environment. Each
    # configuration deployment targets an environment. You can enable one or
    # more Amazon CloudWatch alarms for an environment. If an alarm is
    # triggered during a deployment, AppConfig roles back the configuration.
    rest_operation get_environment, "GetEnvironment", ::AWS::AppConfig::GetEnvironmentRequest, ::AWS::AppConfig::Environment, "GET", "/applications/{ApplicationId}/environments/{EnvironmentId}", path_shape: "GetEnvironmentRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves information about an experiment definition.
    rest_operation get_experiment_definition, "GetExperimentDefinition", ::AWS::AppConfig::GetExperimentDefinitionRequest, ::AWS::AppConfig::ExperimentDefinition, "GET", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}", path_shape: "GetExperimentDefinitionRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves information about an experiment run, including its status,
    # start time, and exposure settings.
    rest_operation get_experiment_run, "GetExperimentRun", ::AWS::AppConfig::GetExperimentRunRequest, ::AWS::AppConfig::ExperimentRun, "GET", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns/{Run}", path_shape: "GetExperimentRunRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Returns information about an AppConfig extension.
    rest_operation get_extension, "GetExtension", ::AWS::AppConfig::GetExtensionRequest, ::AWS::AppConfig::Extension, "GET", "/extensions/{ExtensionIdentifier}", path_shape: "GetExtensionRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Returns information about an AppConfig extension association. For more
    # information about extensions and associations, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation get_extension_association, "GetExtensionAssociation", ::AWS::AppConfig::GetExtensionAssociationRequest, ::AWS::AppConfig::ExtensionAssociation, "GET", "/extensionassociations/{ExtensionAssociationId}", path_shape: "GetExtensionAssociationRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves information about a specific configuration version.
    rest_operation get_hosted_configuration_version, "GetHostedConfigurationVersion", ::AWS::AppConfig::GetHostedConfigurationVersionRequest, ::AWS::AppConfig::HostedConfigurationVersion, "GET", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}/hostedconfigurationversions/{VersionNumber}", path_shape: "GetHostedConfigurationVersionRequest", decode: :response,
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Lists all applications in your Amazon Web Services account.
    rest_operation list_applications, "ListApplications", ::AWS::AppConfig::ListApplicationsRequest, ::AWS::AppConfig::Applications, "GET", "/applications",
      errors: [BadRequestException, InternalServerException]

    # Lists the configuration profiles for an application.
    rest_operation list_configuration_profiles, "ListConfigurationProfiles", ::AWS::AppConfig::ListConfigurationProfilesRequest, ::AWS::AppConfig::ConfigurationProfiles, "GET", "/applications/{ApplicationId}/configurationprofiles", path_shape: "ListConfigurationProfilesRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists the deployments for an environment in descending deployment
    # number order.
    rest_operation list_deployments, "ListDeployments", ::AWS::AppConfig::ListDeploymentsRequest, ::AWS::AppConfig::Deployments, "GET", "/applications/{ApplicationId}/environments/{EnvironmentId}/deployments", path_shape: "ListDeploymentsRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists deployment strategies.
    rest_operation list_deployment_strategies, "ListDeploymentStrategies", ::AWS::AppConfig::ListDeploymentStrategiesRequest, ::AWS::AppConfig::DeploymentStrategies, "GET", "/deploymentstrategies",
      errors: [BadRequestException, InternalServerException]

    # Lists the environments for an application.
    rest_operation list_environments, "ListEnvironments", ::AWS::AppConfig::ListEnvironmentsRequest, ::AWS::AppConfig::Environments, "GET", "/applications/{ApplicationId}/environments", path_shape: "ListEnvironmentsRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists the experiment definitions for an account. You can filter
    # results by application, configuration profile, environment, or status.
    rest_operation list_experiment_definitions, "ListExperimentDefinitions", ::AWS::AppConfig::ListExperimentDefinitionsRequest, ::AWS::AppConfig::ExperimentDefinitions, "GET", "/experimentdefinitions",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists the events for a specified experiment run. Events provide a
    # timeline of actions and state changes that occurred during the run.
    rest_operation list_experiment_run_events, "ListExperimentRunEvents", ::AWS::AppConfig::ListExperimentRunEventsRequest, ::AWS::AppConfig::ExperimentRunEvents, "GET", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns/{Run}/events", path_shape: "ListExperimentRunEventsRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists the experiment runs for a specified experiment definition. You
    # can filter by status.
    rest_operation list_experiment_runs, "ListExperimentRuns", ::AWS::AppConfig::ListExperimentRunsRequest, ::AWS::AppConfig::ExperimentRuns, "GET", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns", path_shape: "ListExperimentRunsRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Lists all AppConfig extension associations in the account. For more
    # information about extensions and associations, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation list_extension_associations, "ListExtensionAssociations", ::AWS::AppConfig::ListExtensionAssociationsRequest, ::AWS::AppConfig::ExtensionAssociations, "GET", "/extensionassociations",
      errors: [BadRequestException, InternalServerException]

    # Lists all custom and Amazon Web Services authored AppConfig extensions
    # in the account. For more information about extensions, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation list_extensions, "ListExtensions", ::AWS::AppConfig::ListExtensionsRequest, ::AWS::AppConfig::Extensions, "GET", "/extensions",
      errors: [BadRequestException, InternalServerException]

    # Lists configurations stored in the AppConfig hosted configuration
    # store by version.
    rest_operation list_hosted_configuration_versions, "ListHostedConfigurationVersions", ::AWS::AppConfig::ListHostedConfigurationVersionsRequest, ::AWS::AppConfig::HostedConfigurationVersions, "GET", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}/hostedconfigurationversions", path_shape: "ListHostedConfigurationVersionsRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Retrieves the list of key-value tags assigned to the resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AppConfig::ListTagsForResourceRequest, ::AWS::AppConfig::ResourceTags, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Starts a deployment.
    #
    # **Note:**
    #
    # AppConfig Agent supports deploying feature flag or free-form
    # configuration data to specific segments or individual users during a
    # gradual rollout. Entity-based gradual deployments ensure that once a
    # user or segment receives a configuration version, they continue to
    # receive that same version throughout the deployment period, regardless
    # of which compute resource serves their requests. For more information,
    # see [Using AppConfig Agent for user-based or entity-based gradual
    # deployments](https://docs.aws.amazon.com/appconfig/latest/userguide/appconfig-agent-how-to-use.html#appconfig-entity-based-gradual-deployments)
    rest_operation start_deployment, "StartDeployment", ::AWS::AppConfig::StartDeploymentRequest, ::AWS::AppConfig::Deployment, "POST", "/applications/{ApplicationId}/environments/{EnvironmentId}/deployments", path_shape: "StartDeploymentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Starts an experiment run for the specified experiment definition. An
    # experiment run delivers treatments to the target audience and collects
    # metrics. You can start multiple experiment runs from the same
    # experiment definition.
    #
    # **Note:**
    #
    # Billing for this experiment begins when you call this operation and
    # continues until the experiment is stopped. For pricing details, see
    # [AppConfig pricing](https://aws.amazon.com/systems-manager/pricing/).
    rest_operation start_experiment_run, "StartExperimentRun", ::AWS::AppConfig::StartExperimentRunRequest, ::AWS::AppConfig::ExperimentRun, "POST", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns", path_shape: "StartExperimentRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Stops a deployment. This API action works only on deployments that
    # have a status of `DEPLOYING`, unless an `AllowRevert` parameter is
    # supplied. If the `AllowRevert` parameter is supplied, the status of an
    # in-progress deployment will be `ROLLED_BACK`. The status of a
    # completed deployment will be `REVERTED`. AppConfig only allows a
    # revert within 72 hours of deployment completion.
    rest_operation stop_deployment, "StopDeployment", ::AWS::AppConfig::StopDeploymentRequest, ::AWS::AppConfig::Deployment, "DELETE", "/applications/{ApplicationId}/environments/{EnvironmentId}/deployments/{DeploymentNumber}", path_shape: "StopDeploymentRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Stops a running experiment. Stopping an experiment run ends audience
    # exposure and returns users to the currently deployed feature flag
    # configuration.
    rest_operation stop_experiment_run, "StopExperimentRun", ::AWS::AppConfig::StopExperimentRunRequest, ::AWS::AppConfig::ExperimentRun, "PATCH", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns/{Run}/stop", path_shape: "StopExperimentRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Assigns metadata to an AppConfig resource. Tags help organize and
    # categorize your AppConfig resources. Each tag consists of a key and an
    # optional value, both of which you define. You can specify a maximum of
    # 50 tags for a resource.
    rest_operation tag_resource, "TagResource", ::AWS::AppConfig::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Deletes a tag key and value from an AppConfig resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AppConfig::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Updates the value of the `DeletionProtection` parameter.
    rest_operation update_account_settings, "UpdateAccountSettings", ::AWS::AppConfig::UpdateAccountSettingsRequest, ::AWS::AppConfig::AccountSettings, "PATCH", "/settings",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException]

    # Updates an application.
    rest_operation update_application, "UpdateApplication", ::AWS::AppConfig::UpdateApplicationRequest, ::AWS::AppConfig::Application, "PATCH", "/applications/{ApplicationId}", path_shape: "UpdateApplicationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Updates a configuration profile.
    rest_operation update_configuration_profile, "UpdateConfigurationProfile", ::AWS::AppConfig::UpdateConfigurationProfileRequest, ::AWS::AppConfig::ConfigurationProfile, "PATCH", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}", path_shape: "UpdateConfigurationProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException],
      traits: {response_contains_sensitive: true}

    # Updates a deployment strategy.
    rest_operation update_deployment_strategy, "UpdateDeploymentStrategy", ::AWS::AppConfig::UpdateDeploymentStrategyRequest, ::AWS::AppConfig::DeploymentStrategy, "PATCH", "/deploymentstrategies/{DeploymentStrategyId}", path_shape: "UpdateDeploymentStrategyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Updates an environment.
    rest_operation update_environment, "UpdateEnvironment", ::AWS::AppConfig::UpdateEnvironmentRequest, ::AWS::AppConfig::Environment, "PATCH", "/applications/{ApplicationId}/environments/{EnvironmentId}", path_shape: "UpdateEnvironmentRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Updates an experiment definition. You can update treatments, the
    # control, audience rules, and other properties. You cannot update an
    # experiment definition while an experiment run is active.
    rest_operation update_experiment_definition, "UpdateExperimentDefinition", ::AWS::AppConfig::UpdateExperimentDefinitionRequest, ::AWS::AppConfig::ExperimentDefinition, "PATCH", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}", path_shape: "UpdateExperimentDefinitionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Updates a running experiment. Use this operation to increase audience
    # exposure, modify treatment assignment overrides, or update the
    # description of an active experiment run. Audience exposure can only be
    # increased, not decreased.
    rest_operation update_experiment_run, "UpdateExperimentRun", ::AWS::AppConfig::UpdateExperimentRunRequest, ::AWS::AppConfig::ExperimentRun, "PATCH", "/applications/{ApplicationIdentifier}/experimentdefinitions/{ExperimentDefinitionIdentifier}/experimentruns/{Run}/update", path_shape: "UpdateExperimentRunRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Updates an AppConfig extension. For more information about extensions,
    # see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation update_extension, "UpdateExtension", ::AWS::AppConfig::UpdateExtensionRequest, ::AWS::AppConfig::Extension, "PATCH", "/extensions/{ExtensionIdentifier}", path_shape: "UpdateExtensionRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, InternalServerException, ResourceNotFoundException]

    # Updates an association. For more information about extensions and
    # associations, see [Extending
    # workflows](https://docs.aws.amazon.com/appconfig/latest/userguide/working-with-appconfig-extensions.html)
    # in the *AppConfig User Guide*.
    rest_operation update_extension_association, "UpdateExtensionAssociation", ::AWS::AppConfig::UpdateExtensionAssociationRequest, ::AWS::AppConfig::ExtensionAssociation, "PATCH", "/extensionassociations/{ExtensionAssociationId}", path_shape: "UpdateExtensionAssociationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    # Uses the validators in a configuration profile to validate a
    # configuration.
    rest_operation validate_configuration, "ValidateConfiguration", ::AWS::AppConfig::ValidateConfigurationRequest, nil, "POST", "/applications/{ApplicationId}/configurationprofiles/{ConfigurationProfileId}/validators", return_type: Nil, path_shape: "ValidateConfigurationRequest",
      errors: [BadRequestException, InternalServerException, ResourceNotFoundException]

    def list_applications_pages(input : ListApplicationsRequest) : ::Iterator(Applications)
      Paginators::ListApplications.new(self, input)
    end

    define_kwargs_overload(:list_applications_pages, ListApplicationsRequest, ::Iterator(Applications))

    def list_applications_each_item(input : ListApplicationsRequest) : ::Iterator(Application)
      list_applications_pages(input).flat_map do |page|
        page.items || ::Array(Application?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_applications_each_item, ListApplicationsRequest, ::Iterator(Application))

    def list_configuration_profiles_pages(input : ListConfigurationProfilesRequest) : ::Iterator(ConfigurationProfiles)
      Paginators::ListConfigurationProfiles.new(self, input)
    end

    define_kwargs_overload(:list_configuration_profiles_pages, ListConfigurationProfilesRequest, ::Iterator(ConfigurationProfiles))

    def list_configuration_profiles_each_item(input : ListConfigurationProfilesRequest) : ::Iterator(ConfigurationProfileSummary)
      list_configuration_profiles_pages(input).flat_map do |page|
        page.items || ::Array(ConfigurationProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_configuration_profiles_each_item, ListConfigurationProfilesRequest, ::Iterator(ConfigurationProfileSummary))

    def list_deployments_pages(input : ListDeploymentsRequest) : ::Iterator(Deployments)
      Paginators::ListDeployments.new(self, input)
    end

    define_kwargs_overload(:list_deployments_pages, ListDeploymentsRequest, ::Iterator(Deployments))

    def list_deployments_each_item(input : ListDeploymentsRequest) : ::Iterator(DeploymentSummary)
      list_deployments_pages(input).flat_map do |page|
        page.items || ::Array(DeploymentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployments_each_item, ListDeploymentsRequest, ::Iterator(DeploymentSummary))

    def list_deployment_strategies_pages(input : ListDeploymentStrategiesRequest) : ::Iterator(DeploymentStrategies)
      Paginators::ListDeploymentStrategies.new(self, input)
    end

    define_kwargs_overload(:list_deployment_strategies_pages, ListDeploymentStrategiesRequest, ::Iterator(DeploymentStrategies))

    def list_deployment_strategies_each_item(input : ListDeploymentStrategiesRequest) : ::Iterator(DeploymentStrategy)
      list_deployment_strategies_pages(input).flat_map do |page|
        page.items || ::Array(DeploymentStrategy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_deployment_strategies_each_item, ListDeploymentStrategiesRequest, ::Iterator(DeploymentStrategy))

    def list_environments_pages(input : ListEnvironmentsRequest) : ::Iterator(Environments)
      Paginators::ListEnvironments.new(self, input)
    end

    define_kwargs_overload(:list_environments_pages, ListEnvironmentsRequest, ::Iterator(Environments))

    def list_environments_each_item(input : ListEnvironmentsRequest) : ::Iterator(Environment)
      list_environments_pages(input).flat_map do |page|
        page.items || ::Array(Environment?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_environments_each_item, ListEnvironmentsRequest, ::Iterator(Environment))

    def list_experiment_definitions_pages(input : ListExperimentDefinitionsRequest) : ::Iterator(ExperimentDefinitions)
      Paginators::ListExperimentDefinitions.new(self, input)
    end

    define_kwargs_overload(:list_experiment_definitions_pages, ListExperimentDefinitionsRequest, ::Iterator(ExperimentDefinitions))

    def list_experiment_definitions_each_item(input : ListExperimentDefinitionsRequest) : ::Iterator(ExperimentDefinitionSummary)
      list_experiment_definitions_pages(input).flat_map do |page|
        page.items || ::Array(ExperimentDefinitionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_definitions_each_item, ListExperimentDefinitionsRequest, ::Iterator(ExperimentDefinitionSummary))

    def list_experiment_run_events_pages(input : ListExperimentRunEventsRequest) : ::Iterator(ExperimentRunEvents)
      Paginators::ListExperimentRunEvents.new(self, input)
    end

    define_kwargs_overload(:list_experiment_run_events_pages, ListExperimentRunEventsRequest, ::Iterator(ExperimentRunEvents))

    def list_experiment_run_events_each_item(input : ListExperimentRunEventsRequest) : ::Iterator(ExperimentRunEvent)
      list_experiment_run_events_pages(input).flat_map do |page|
        page.items || ::Array(ExperimentRunEvent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_run_events_each_item, ListExperimentRunEventsRequest, ::Iterator(ExperimentRunEvent))

    def list_experiment_runs_pages(input : ListExperimentRunsRequest) : ::Iterator(ExperimentRuns)
      Paginators::ListExperimentRuns.new(self, input)
    end

    define_kwargs_overload(:list_experiment_runs_pages, ListExperimentRunsRequest, ::Iterator(ExperimentRuns))

    def list_experiment_runs_each_item(input : ListExperimentRunsRequest) : ::Iterator(ExperimentRunSummary)
      list_experiment_runs_pages(input).flat_map do |page|
        page.items || ::Array(ExperimentRunSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_experiment_runs_each_item, ListExperimentRunsRequest, ::Iterator(ExperimentRunSummary))

    def list_extension_associations_pages(input : ListExtensionAssociationsRequest) : ::Iterator(ExtensionAssociations)
      Paginators::ListExtensionAssociations.new(self, input)
    end

    define_kwargs_overload(:list_extension_associations_pages, ListExtensionAssociationsRequest, ::Iterator(ExtensionAssociations))

    def list_extension_associations_each_item(input : ListExtensionAssociationsRequest) : ::Iterator(ExtensionAssociationSummary)
      list_extension_associations_pages(input).flat_map do |page|
        page.items || ::Array(ExtensionAssociationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extension_associations_each_item, ListExtensionAssociationsRequest, ::Iterator(ExtensionAssociationSummary))

    def list_extensions_pages(input : ListExtensionsRequest) : ::Iterator(Extensions)
      Paginators::ListExtensions.new(self, input)
    end

    define_kwargs_overload(:list_extensions_pages, ListExtensionsRequest, ::Iterator(Extensions))

    def list_extensions_each_item(input : ListExtensionsRequest) : ::Iterator(ExtensionSummary)
      list_extensions_pages(input).flat_map do |page|
        page.items || ::Array(ExtensionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_extensions_each_item, ListExtensionsRequest, ::Iterator(ExtensionSummary))

    def list_hosted_configuration_versions_pages(input : ListHostedConfigurationVersionsRequest) : ::Iterator(HostedConfigurationVersions)
      Paginators::ListHostedConfigurationVersions.new(self, input)
    end

    define_kwargs_overload(:list_hosted_configuration_versions_pages, ListHostedConfigurationVersionsRequest, ::Iterator(HostedConfigurationVersions))

    def list_hosted_configuration_versions_each_item(input : ListHostedConfigurationVersionsRequest) : ::Iterator(HostedConfigurationVersionSummary)
      list_hosted_configuration_versions_pages(input).flat_map do |page|
        page.items || ::Array(HostedConfigurationVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_hosted_configuration_versions_each_item, ListHostedConfigurationVersionsRequest, ::Iterator(HostedConfigurationVersionSummary))

    def wait_until_deployment_complete(input : GetDeploymentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : Deployment
      AWS::Waiters.poll(
        waiter_name: "DeploymentComplete",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : Deployment? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_deployment(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "COMPLETE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ROLLED_BACK" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "REVERTED" }))))
          __matched_state = "failure"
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
      end.as(Deployment)
    end

    define_kwargs_overload_for_waiter(:wait_until_deployment_complete, GetDeploymentRequest, Deployment)

    def wait_until_environment_ready_for_deployment(input : GetEnvironmentRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : Environment
      AWS::Waiters.poll(
        waiter_name: "EnvironmentReadyForDeployment",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 30.seconds,
        max_delay: 120.seconds,
      ) do
        __output : Environment? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_environment(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "ReadyForDeployment" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "RolledBack" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "Reverted" }))))
          __matched_state = "failure"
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
      end.as(Environment)
    end

    define_kwargs_overload_for_waiter(:wait_until_environment_ready_for_deployment, GetEnvironmentRequest, Environment)
    OPERATIONS = {
      {name: :create_application, input: CreateApplicationRequest, output: Application, kind: :request},
      {name: :create_configuration_profile, input: CreateConfigurationProfileRequest, output: ConfigurationProfile, kind: :request},
      {name: :create_deployment_strategy, input: CreateDeploymentStrategyRequest, output: DeploymentStrategy, kind: :request},
      {name: :create_environment, input: CreateEnvironmentRequest, output: Environment, kind: :request},
      {name: :create_experiment_definition, input: CreateExperimentDefinitionRequest, output: ExperimentDefinition, kind: :request},
      {name: :create_extension, input: CreateExtensionRequest, output: Extension, kind: :request},
      {name: :create_extension_association, input: CreateExtensionAssociationRequest, output: ExtensionAssociation, kind: :request},
      {name: :create_hosted_configuration_version, input: CreateHostedConfigurationVersionRequest, output: HostedConfigurationVersion, kind: :request},
      {name: :delete_application, input: DeleteApplicationRequest, output: Nil, kind: :request},
      {name: :delete_configuration_profile, input: DeleteConfigurationProfileRequest, output: Nil, kind: :request},
      {name: :delete_deployment_strategy, input: DeleteDeploymentStrategyRequest, output: Nil, kind: :request},
      {name: :delete_environment, input: DeleteEnvironmentRequest, output: Nil, kind: :request},
      {name: :delete_experiment_definition, input: DeleteExperimentDefinitionRequest, output: Nil, kind: :request},
      {name: :delete_extension, input: DeleteExtensionRequest, output: Nil, kind: :request},
      {name: :delete_extension_association, input: DeleteExtensionAssociationRequest, output: Nil, kind: :request},
      {name: :delete_hosted_configuration_version, input: DeleteHostedConfigurationVersionRequest, output: Nil, kind: :request},
      {name: :get_account_settings, input: ::Nil, output: AccountSettings, kind: :unit_input},
      {name: :get_application, input: GetApplicationRequest, output: Application, kind: :request},
      {name: :get_configuration, input: GetConfigurationRequest, output: Configuration, kind: :request},
      {name: :get_configuration_profile, input: GetConfigurationProfileRequest, output: ConfigurationProfile, kind: :request},
      {name: :get_deployment, input: GetDeploymentRequest, output: Deployment, kind: :request},
      {name: :get_deployment_strategy, input: GetDeploymentStrategyRequest, output: DeploymentStrategy, kind: :request},
      {name: :get_environment, input: GetEnvironmentRequest, output: Environment, kind: :request},
      {name: :get_experiment_definition, input: GetExperimentDefinitionRequest, output: ExperimentDefinition, kind: :request},
      {name: :get_experiment_run, input: GetExperimentRunRequest, output: ExperimentRun, kind: :request},
      {name: :get_extension, input: GetExtensionRequest, output: Extension, kind: :request},
      {name: :get_extension_association, input: GetExtensionAssociationRequest, output: ExtensionAssociation, kind: :request},
      {name: :get_hosted_configuration_version, input: GetHostedConfigurationVersionRequest, output: HostedConfigurationVersion, kind: :request},
      {name: :list_applications, input: ListApplicationsRequest, output: Applications, kind: :request},
      {name: :list_configuration_profiles, input: ListConfigurationProfilesRequest, output: ConfigurationProfiles, kind: :request},
      {name: :list_deployments, input: ListDeploymentsRequest, output: Deployments, kind: :request},
      {name: :list_deployment_strategies, input: ListDeploymentStrategiesRequest, output: DeploymentStrategies, kind: :request},
      {name: :list_environments, input: ListEnvironmentsRequest, output: Environments, kind: :request},
      {name: :list_experiment_definitions, input: ListExperimentDefinitionsRequest, output: ExperimentDefinitions, kind: :request},
      {name: :list_experiment_run_events, input: ListExperimentRunEventsRequest, output: ExperimentRunEvents, kind: :request},
      {name: :list_experiment_runs, input: ListExperimentRunsRequest, output: ExperimentRuns, kind: :request},
      {name: :list_extension_associations, input: ListExtensionAssociationsRequest, output: ExtensionAssociations, kind: :request},
      {name: :list_extensions, input: ListExtensionsRequest, output: Extensions, kind: :request},
      {name: :list_hosted_configuration_versions, input: ListHostedConfigurationVersionsRequest, output: HostedConfigurationVersions, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ResourceTags, kind: :request},
      {name: :start_deployment, input: StartDeploymentRequest, output: Deployment, kind: :request},
      {name: :start_experiment_run, input: StartExperimentRunRequest, output: ExperimentRun, kind: :request},
      {name: :stop_deployment, input: StopDeploymentRequest, output: Deployment, kind: :request},
      {name: :stop_experiment_run, input: StopExperimentRunRequest, output: ExperimentRun, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: AccountSettings, kind: :request},
      {name: :update_application, input: UpdateApplicationRequest, output: Application, kind: :request},
      {name: :update_configuration_profile, input: UpdateConfigurationProfileRequest, output: ConfigurationProfile, kind: :request},
      {name: :update_deployment_strategy, input: UpdateDeploymentStrategyRequest, output: DeploymentStrategy, kind: :request},
      {name: :update_environment, input: UpdateEnvironmentRequest, output: Environment, kind: :request},
      {name: :update_experiment_definition, input: UpdateExperimentDefinitionRequest, output: ExperimentDefinition, kind: :request},
      {name: :update_experiment_run, input: UpdateExperimentRunRequest, output: ExperimentRun, kind: :request},
      {name: :update_extension, input: UpdateExtensionRequest, output: Extension, kind: :request},
      {name: :update_extension_association, input: UpdateExtensionAssociationRequest, output: ExtensionAssociation, kind: :request},
      {name: :validate_configuration, input: ValidateConfigurationRequest, output: Nil, kind: :request},
    }
  end
end
