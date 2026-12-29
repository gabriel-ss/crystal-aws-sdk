require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Proton
  class AcceptEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class AcceptEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment account connection data that's returned by Proton.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # There *isn't* sufficient access for performing this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Proton settings that are used for multiple services in the Amazon Web
  # Services account.
  class AccountSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the service role you want to use for
    # provisioning pipelines. Assumed by Proton for Amazon Web
    # Services-managed provisioning, and by customer-owned automation for
    # self-managed provisioning.
    member pipeline_service_role_arn : ::String, "pipelineServiceRoleArn"

    # The linked repository for pipeline provisioning. Required if you have
    # environments configured for self-managed provisioning with services
    # that include pipelines. A linked repository is a repository that has
    # been registered with Proton. For more information, see
    # CreateRepository.
    member pipeline_provisioning_repository : AWS::Proton::RepositoryBranch, "pipelineProvisioningRepository"

    # The Amazon Resource Name (ARN) of the service role that Proton uses
    # for provisioning pipelines. Proton assumes this role for
    # CodeBuild-based provisioning.
    member pipeline_codebuild_role_arn : ::String, "pipelineCodebuildRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::BlockerStatus, BlockerStatus,
    {Active, "ACTIVE", ""},
    {Resolved, "RESOLVED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Proton::BlockerType, BlockerType,
    {Automated, "AUTOMATED", ""},
  )

  class CancelComponentDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component with the deployment to cancel.
    member component_name : ::String, "componentName", required: true

    define_shape_methods
  end

  class CancelComponentDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the component with the deployment that is being
    # canceled.
    member component : AWS::Proton::Component, "component", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelEnvironmentDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment with the deployment to cancel.
    member environment_name : ::String, "environmentName", required: true

    define_shape_methods
  end

  class CancelEnvironmentDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment summary data that's returned by Proton.
    member environment : AWS::Proton::Environment, "environment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelServiceInstanceDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance with the deployment to cancel.
    member service_instance_name : ::String, "serviceInstanceName", required: true

    # **Required.**
    # The name of the service with the service instance deployment to
    # cancel.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class CancelServiceInstanceDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service instance summary data that's returned by Proton.
    member service_instance : AWS::Proton::ServiceInstance, "serviceInstance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_instance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CancelServicePipelineDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service with the service pipeline deployment to
    # cancel.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class CancelServicePipelineDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service pipeline detail data that's returned by Proton.
    member pipeline : AWS::Proton::ServicePipeline, "pipeline", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Compatible environment template data.
  class CompatibleEnvironmentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The compatible environment template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the compatible environment template.
    member major_version : ::String, "majorVersion", required: true

    define_shape_methods
  end

  # Compatible environment template data.
  class CompatibleEnvironmentTemplateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The compatible environment template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the compatible environment template.
    member major_version : ::String, "majorVersion", required: true

    define_shape_methods
  end

  # Detailed data of an Proton component resource.
  #
  # For more information about components, see [Proton
  # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
  # in the *Proton User Guide*.
  class Component
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the component.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the Proton environment that this component is associated
    # with.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The time when the component was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the component was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The component deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # A description of the component.
    member description : ::String, "description"

    # The name of the service that `serviceInstanceName` is associated with.
    # Provided when a component is attached to a service instance.
    member service_name : ::String, "serviceName"

    # The name of the service instance that this component is attached to.
    # Provided when a component is attached to a service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The time when a deployment of the component was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the component was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter

    # The message associated with the component deployment status.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The service spec that the component uses to access service inputs.
    # Provided when a component is attached to a service instance.
    member service_spec : ::String, "serviceSpec"

    # The last token the client requested.
    member last_client_request_token : ::String, "lastClientRequestToken"

    # The ID of the last attempted deployment of this component.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this component.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", service_spec="
      io << "[REDACTED]"
      io << ", last_client_request_token="
      @last_client_request_token.inspect(io)
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ComponentDeploymentUpdateType, ComponentDeploymentUpdateType,
    {None, "NONE", ""},
    {CurrentVersion, "CURRENT_VERSION", ""},
  )

  # The detailed data about the current state of the component.
  class ComponentState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service that `serviceInstanceName` is associated with.
    # Provided when a component is attached to a service instance.
    member service_name : ::String, "serviceName"

    # The name of the service instance that this component is attached to.
    # Provided when a component is attached to a service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The service spec that the component uses to access service inputs.
    # Provided when a component is attached to a service instance.
    member service_spec : ::String, "serviceSpec"

    # The template file used.
    member template_file : ::String, "templateFile"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", service_spec="
      io << "[REDACTED]"
      io << ", template_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary data of an Proton component resource.
  #
  # For more information about components, see [Proton
  # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
  # in the *Proton User Guide*.
  class ComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the component.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the Proton environment that this component is associated
    # with.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The time when the component was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the component was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The component deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # The name of the service that `serviceInstanceName` is associated with.
    # Provided when a component is attached to a service instance.
    member service_name : ::String, "serviceName"

    # The name of the service instance that this component is attached to.
    # Provided when a component is attached to a service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The time when a deployment of the component was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time when the component was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter

    # The message associated with the component deployment status.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The ID of the last attempted deployment of this component.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this component.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request *couldn't* be made due to a conflicting operation or
  # resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Summary counts of each Proton resource type.
  class CountsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of components in the Amazon Web Services account.
    #
    # The semantics of the `components` field are different from the
    # semantics of results for other infrastructure-provisioning resources.
    # That's because at this time components don't have associated
    # templates, therefore they don't have the concept of staleness. The
    # `components` object will only contain `total` and `failed` members.
    member components : AWS::Proton::ResourceCountsSummary, "components"

    # The staleness counts for Proton environments in the Amazon Web
    # Services account. The `environments` object will only contain `total`
    # members.
    member environments : AWS::Proton::ResourceCountsSummary, "environments"

    # The total number of environment templates in the Amazon Web Services
    # account. The `environmentTemplates` object will only contain `total`
    # members.
    member environment_templates : AWS::Proton::ResourceCountsSummary, "environmentTemplates"

    # The staleness counts for Proton service instances in the Amazon Web
    # Services account.
    member service_instances : AWS::Proton::ResourceCountsSummary, "serviceInstances"

    # The staleness counts for Proton services in the Amazon Web Services
    # account.
    member services : AWS::Proton::ResourceCountsSummary, "services"

    # The total number of service templates in the Amazon Web Services
    # account. The `serviceTemplates` object will only contain `total`
    # members.
    member service_templates : AWS::Proton::ResourceCountsSummary, "serviceTemplates"

    # The staleness counts for Proton pipelines in the Amazon Web Services
    # account.
    member pipelines : AWS::Proton::ResourceCountsSummary, "pipelines"

    define_shape_methods
  end

  class CreateComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The customer-provided name of the component.
    member name : ::String, "name", required: true

    # **Required.**
    # A path to the Infrastructure as Code (IaC) file describing
    # infrastructure that a custom component provisions.
    #
    # **Note:**
    #
    # Components support a single IaC file, even if you use Terraform as
    # your template language.
    member template_file : ::String, "templateFile", required: true

    # **Required.**
    # A path to a manifest file that lists the Infrastructure as Code (IaC)
    # file, template language, and rendering engine for infrastructure that
    # a custom component provisions.
    member manifest : ::String, "manifest", required: true

    # An optional customer-provided description of the component.
    member description : ::String, "description"

    # The name of the service that `serviceInstanceName` is associated with.
    # If you don't specify this, the component isn't attached to any service
    # instance. Specify both `serviceInstanceName` and `serviceName` or
    # neither of them.
    member service_name : ::String, "serviceName"

    # The name of the service instance that you want to attach this
    # component to. If you don't specify this, the component isn't attached
    # to any service instance. Specify both `serviceInstanceName` and
    # `serviceName` or neither of them.
    member service_instance_name : ::String, "serviceInstanceName"

    # The name of the Proton environment that you want to associate this
    # component with. You must specify this when you don't specify
    # `serviceInstanceName` and `serviceName`.
    member environment_name : ::String, "environmentName"

    # The service spec that you want the component to use to access service
    # inputs. Set this only when you attach the component to a service
    # instance.
    member service_spec : ::String, "serviceSpec"

    # An optional list of metadata items that you can associate with the
    # Proton component. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    # The client token for the created component.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", template_file="
      io << "[REDACTED]"
      io << ", manifest="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", service_spec="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the created component.
    member component : AWS::Proton::Component, "component", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the management account that accepts or rejects the
    # environment account connection. You create and manage the Proton
    # environment in this account. If the management account accepts the
    # environment account connection, Proton can use the associated IAM role
    # to provision environment infrastructure resources in the associated
    # environment account.
    member management_account_id : ::String, "managementAccountId", required: true

    # **Required.**
    # The name of the Proton environment that's created in the associated
    # management account.
    member environment_name : ::String, "environmentName", required: true

    # When included, if two identical requests are made with the same client
    # token, Proton returns the environment account connection that the
    # first request created.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the IAM service role that's created
    # in the environment account. Proton uses this role to provision
    # infrastructure resources in the associated environment account.
    member role_arn : ::String, "roleArn"

    # An optional list of metadata items that you can associate with the
    # Proton environment account connection. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in the associated
    # environment account. It determines the scope of infrastructure that a
    # component can provision in the account.
    #
    # You must specify `componentRoleArn` to allow directly defined
    # components to be associated with any environments running in this
    # account.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of an IAM service role in the
    # environment account. Proton uses this role to provision infrastructure
    # resources using CodeBuild-based provisioning in the associated
    # environment account.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment account connection detail data that's returned by
    # Proton.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection", required: true

    define_shape_methods
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the environment template. For more information, see
    # [Environment
    # Templates](https://docs.aws.amazon.com/proton/latest/userguide/ag-templates.html)
    # in the *Proton User Guide*.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the environment template.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # A YAML formatted string that provides inputs as defined in the
    # environment template bundle schema file. For more information, see
    # [Environments](https://docs.aws.amazon.com/proton/latest/userguide/ag-environments.html)
    # in the *Proton User Guide*.
    member spec : ::String, "spec", required: true

    # The minor version of the environment template.
    member template_minor_version : ::String, "templateMinorVersion"

    # A description of the environment that's being created and deployed.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the Proton service role that allows
    # Proton to make calls to other services on your behalf.
    #
    # To use Amazon Web Services-managed provisioning for the environment,
    # specify either the `environmentAccountConnectionId` or
    # `protonServiceRoleArn` parameter and omit the `provisioningRepository`
    # parameter.
    member proton_service_role_arn : ::String, "protonServiceRoleArn"

    # The ID of the environment account connection that you provide if
    # you're provisioning your environment infrastructure resources to an
    # environment account. For more information, see [Environment account
    # connections](https://docs.aws.amazon.com/proton/latest/userguide/ag-env-account-connections.html)
    # in the *Proton User guide*.
    #
    # To use Amazon Web Services-managed provisioning for the environment,
    # specify either the `environmentAccountConnectionId` or
    # `protonServiceRoleArn` parameter and omit the `provisioningRepository`
    # parameter.
    member environment_account_connection_id : ::String, "environmentAccountConnectionId"

    # An optional list of metadata items that you can associate with the
    # Proton environment. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    # The linked repository that you use to host your rendered
    # infrastructure templates for self-managed provisioning. A linked
    # repository is a repository that has been registered with Proton. For
    # more information, see CreateRepository.
    #
    # To use self-managed provisioning for the environment, specify this
    # parameter and omit the `environmentAccountConnectionId` and
    # `protonServiceRoleArn` parameters.
    member provisioning_repository : AWS::Proton::RepositoryBranchInput, "provisioningRepository"

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in this
    # environment. It determines the scope of infrastructure that a
    # component can provision.
    #
    # You must specify `componentRoleArn` to allow directly defined
    # components to be associated with this environment.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role that allows
    # Proton to provision infrastructure using CodeBuild-based provisioning
    # on your behalf.
    #
    # To use CodeBuild-based provisioning for the environment or for any
    # service instance running in the environment, specify either the
    # `environmentAccountConnectionId` or `codebuildRoleArn` parameter.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", proton_service_role_arn="
      @proton_service_role_arn.inspect(io)
      io << ", environment_account_connection_id="
      @environment_account_connection_id.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", provisioning_repository="
      @provisioning_repository.inspect(io)
      io << ", component_role_arn="
      @component_role_arn.inspect(io)
      io << ", codebuild_role_arn="
      @codebuild_role_arn.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment detail data that's returned by Proton.
    member environment : AWS::Proton::Environment, "environment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEnvironmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member name : ::String, "name", required: true

    # The environment template name as displayed in the developer interface.
    member display_name : ::String, "displayName"

    # A description of the environment template.
    member description : ::String, "description"

    # A customer provided encryption key that Proton uses to encrypt data.
    member encryption_key : ::String, "encryptionKey"

    # When included, indicates that the environment template is for customer
    # provisioned and managed infrastructure.
    member provisioning : (AWS::Proton::Provisioning | ::String), "provisioning", converter: AWS::Proton::Converters::Provisioning

    # An optional list of metadata items that you can associate with the
    # Proton environment template. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", provisioning="
      @provisioning.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment template detail data that's returned by Proton.
    member environment_template : AWS::Proton::EnvironmentTemplate, "environmentTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateEnvironmentTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # An object that includes the template bundle S3 bucket path and name
    # for the new version of an template.
    member source : AWS::Proton::TemplateVersionSourceInput::Type, "source", converter: AWS::Proton::TemplateVersionSourceInput, required: true

    # When included, if two identical requests are made with the same client
    # token, Proton returns the environment template version that the first
    # request created.
    member client_token : ::String, "clientToken"

    # A description of the new version of an environment template.
    member description : ::String, "description"

    # To create a new minor version of the environment template, include
    # `major Version`.
    #
    # To create a new major and minor version of the environment template,
    # exclude `major Version`.
    member major_version : ::String, "majorVersion"

    # An optional list of metadata items that you can associate with the
    # Proton environment template version. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", major_version="
      @major_version.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateEnvironmentTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment template detail data that's returned by Proton.
    member environment_template_version : AWS::Proton::EnvironmentTemplateVersion, "environmentTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name (for example, `myrepos/myrepo`).
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your AWS CodeStar connection that
    # connects Proton to your repository provider account. For more
    # information, see [Setting up for
    # Proton](https://docs.aws.amazon.com/proton/latest/userguide/setting-up-for-service.html)
    # in the *Proton User Guide*.
    member connection_arn : ::String, "connectionArn", required: true

    # The ARN of your customer Amazon Web Services Key Management Service
    # (Amazon Web Services KMS) key.
    member encryption_key : ::String, "encryptionKey"

    # An optional list of metadata items that you can associate with the
    # Proton repository. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    define_shape_methods
  end

  class CreateRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository link's detail data that's returned by Proton.
    member repository : AWS::Proton::Repository, "repository", required: true

    define_shape_methods
  end

  class CreateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service name.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the service template that's used to create the service.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the service template that was used to create the
    # service.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # A link to a spec file that provides inputs as defined in the service
    # template bundle schema file. The spec file is in YAML format.
    # *Don’t* include pipeline inputs in the spec if your service template
    # *doesn’t* include a service pipeline. For more information, see
    # [Create a
    # service](https://docs.aws.amazon.com/proton/latest/userguide/ag-create-svc.html)
    # in the *Proton User Guide*.
    member spec : ::String, "spec", required: true

    # A description of the Proton service.
    member description : ::String, "description"

    # The minor version of the service template that was used to create the
    # service.
    member template_minor_version : ::String, "templateMinorVersion"

    # The Amazon Resource Name (ARN) of the repository connection. For more
    # information, see [Setting up an AWS CodeStar
    # connection](https://docs.aws.amazon.com/proton/latest/userguide/setting-up-for-service.html#setting-up-vcontrol)
    # in the *Proton User Guide*. *Don't* include this parameter if your
    # service template *doesn't* include a service pipeline.
    member repository_connection_arn : ::String, "repositoryConnectionArn"

    # The ID of the code repository. *Don't* include this parameter if your
    # service template *doesn't* include a service pipeline.
    member repository_id : ::String, "repositoryId"

    # The name of the code repository branch that holds the code that's
    # deployed in Proton. *Don't* include this parameter if your service
    # template *doesn't* include a service pipeline.
    member branch_name : ::String, "branchName"

    # An optional list of metadata items that you can associate with the
    # Proton service. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", repository_connection_arn="
      @repository_connection_arn.inspect(io)
      io << ", repository_id="
      @repository_id.inspect(io)
      io << ", branch_name="
      @branch_name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateServiceInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance to create.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the service the service instance is added to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The spec for the service instance you want to create.
    member spec : ::String, "spec", required: true

    # To create a new major and minor version of the service template,
    # *exclude* `major Version`.
    member template_major_version : ::String, "templateMajorVersion"

    # To create a new minor version of the service template, include a
    # `major Version`.
    member template_minor_version : ::String, "templateMinorVersion"

    # An optional list of metadata items that you can associate with the
    # Proton service instance. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    # The client token of the service instance to create.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateServiceInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the service instance being created.
    member service_instance : AWS::Proton::ServiceInstance, "serviceInstance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_instance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service detail data that's returned by Proton.
    member service : AWS::Proton::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateServiceSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service the Proton Ops file is for.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The provider type for your repository.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository branch for your Proton Ops file.
    member branch : ::String, "branch", required: true

    # **Required.**
    # The path to the Proton Ops file.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  class CreateServiceSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the Proton Ops file.
    member service_sync_config : AWS::Proton::ServiceSyncConfig, "serviceSyncConfig"

    define_shape_methods
  end

  class CreateServiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member name : ::String, "name", required: true

    # The name of the service template as displayed in the developer
    # interface.
    member display_name : ::String, "displayName"

    # A description of the service template.
    member description : ::String, "description"

    # A customer provided encryption key that's used to encrypt data.
    member encryption_key : ::String, "encryptionKey"

    # By default, Proton provides a service pipeline for your service. When
    # this parameter is included, it indicates that an Proton service
    # pipeline *isn't* provided for your service. After it's included, it
    # *can't* be changed. For more information, see [Template
    # bundles](https://docs.aws.amazon.com/proton/latest/userguide/ag-template-authoring.html#ag-template-bundles)
    # in the *Proton User Guide*.
    member pipeline_provisioning : (AWS::Proton::Provisioning | ::String), "pipelineProvisioning", converter: AWS::Proton::Converters::Provisioning

    # An optional list of metadata items that you can associate with the
    # Proton service template. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", pipeline_provisioning="
      @pipeline_provisioning.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateServiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service template detail data that's returned by Proton.
    member service_template : AWS::Proton::ServiceTemplate, "serviceTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateServiceTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # An object that includes the template bundle S3 bucket path and name
    # for the new version of a service template.
    member source : AWS::Proton::TemplateVersionSourceInput::Type, "source", converter: AWS::Proton::TemplateVersionSourceInput, required: true

    # **Required.**
    # An array of environment template objects that are compatible with the
    # new service template version. A service instance based on this service
    # template version can run in environments based on compatible
    # templates.
    member compatible_environment_templates : ::Array(AWS::Proton::CompatibleEnvironmentTemplateInput), "compatibleEnvironmentTemplates", required: true

    # When included, if two identical requests are made with the same client
    # token, Proton returns the service template version that the first
    # request created.
    member client_token : ::String, "clientToken"

    # A description of the new version of a service template.
    member description : ::String, "description"

    # To create a new minor version of the service template, include a
    # `major Version`.
    #
    # To create a new major and minor version of the service template,
    # *exclude* `major Version`.
    member major_version : ::String, "majorVersion"

    # An optional list of metadata items that you can associate with the
    # Proton service template version. A tag is a key-value pair.
    #
    # For more information, see [Proton resources and
    # tagging](https://docs.aws.amazon.com/proton/latest/userguide/resources.html)
    # in the *Proton User Guide*.
    member tags : ::Array(AWS::Proton::Tag), "tags"

    # An array of supported component sources. Components with supported
    # sources can be attached to service instances based on this service
    # template version.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member supported_component_sources : ::Array((AWS::Proton::ServiceTemplateSupportedComponentSourceType | ::String)), "supportedComponentSources", converter: ::JSON::ArrayConverter(AWS::Proton::Converters::ServiceTemplateSupportedComponentSourceType)

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", source="
      @source.inspect(io)
      io << ", compatible_environment_templates="
      @compatible_environment_templates.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", major_version="
      @major_version.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", supported_component_sources="
      @supported_component_sources.inspect(io)
      io << ">"
    end
  end

  class CreateServiceTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service template version summary of detail data that's returned by
    # Proton.
    member service_template_version : AWS::Proton::ServiceTemplateVersion, "serviceTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateTemplateSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your registered template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The type of the registered template.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    # **Required.**
    # The provider type for your repository.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name (for example, `myrepos/myrepo`).
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository branch for your template.
    member branch : ::String, "branch", required: true

    # A repository subdirectory path to your template bundle directory. When
    # included, Proton limits the template bundle search to this repository
    # directory.
    member subdirectory : ::String, "subdirectory"

    define_shape_methods
  end

  class CreateTemplateSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template sync configuration detail data that's returned by Proton.
    member template_sync_config : AWS::Proton::TemplateSyncConfig, "templateSyncConfig"

    define_shape_methods
  end

  class DeleteComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the component being deleted.
    member component : AWS::Proton::Component, "component"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment to delete.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the deployment being deleted.
    member deployment : AWS::Proton::Deployment, "deployment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deployment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection to delete.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class DeleteEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the environment account connection being deleted.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection"

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the environment being deleted.
    member environment : AWS::Proton::Environment, "environment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteEnvironmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteEnvironmentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the environment template being deleted.
    member environment_template : AWS::Proton::EnvironmentTemplate, "environmentTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteEnvironmentTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The environment template major version to delete.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The environment template minor version to delete.
    member minor_version : ::String, "minorVersion", required: true

    define_shape_methods
  end

  class DeleteEnvironmentTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the environment template version being deleted.
    member environment_template_version : AWS::Proton::EnvironmentTemplateVersion, "environmentTemplateVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The deleted repository link's detail data that's returned by Proton.
    member repository : AWS::Proton::Repository, "repository"

    define_shape_methods
  end

  class DeleteServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the service being deleted.
    member service : AWS::Proton::Service, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteServiceSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to delete the service sync
    # configuration for.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class DeleteServiceSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data for the service sync config.
    member service_sync_config : AWS::Proton::ServiceSyncConfig, "serviceSyncConfig"

    define_shape_methods
  end

  class DeleteServiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template to delete.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class DeleteServiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the service template being deleted.
    member service_template : AWS::Proton::ServiceTemplate, "serviceTemplate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteServiceTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The service template major version to delete.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The service template minor version to delete.
    member minor_version : ::String, "minorVersion", required: true

    define_shape_methods
  end

  class DeleteServiceTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the service template version being deleted.
    member service_template_version : AWS::Proton::ServiceTemplateVersion, "serviceTemplateVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteTemplateSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The template type.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    define_shape_methods
  end

  class DeleteTemplateSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template sync configuration detail data that's returned by Proton.
    member template_sync_config : AWS::Proton::TemplateSyncConfig, "templateSyncConfig"

    define_shape_methods
  end

  # The detailed information about a deployment.
  class Deployment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the target of the deployment.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The date and time the depoyment target was created.
    member target_resource_created_at : ::Time, "targetResourceCreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The resource type of the deployment target. It can be an environment,
    # service, service instance, or component.
    member target_resource_type : (AWS::Proton::DeploymentTargetResourceType | ::String), "targetResourceType", converter: AWS::Proton::Converters::DeploymentTargetResourceType, required: true

    # **Required.**
    # The name of the environment associated with this deployment.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The status of the deployment.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # **Required.**
    # The date and time the deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the deployment was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the service in this deployment.
    member service_name : ::String, "serviceName"

    # The name of the deployment's service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The name of the component associated with this deployment.
    member component_name : ::String, "componentName"

    # The deployment status message.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The date and time the deployment was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # The ID of the last attempted deployment.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    # The initial state of the target resource at the time of the
    # deployment.
    member initial_state : AWS::Proton::DeploymentState::Type, "initialState", converter: AWS::Proton::DeploymentState

    # The target state of the target resource at the time of the deployment.
    member target_state : AWS::Proton::DeploymentState::Type, "targetState", converter: AWS::Proton::DeploymentState

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", target_arn="
      @target_arn.inspect(io)
      io << ", target_resource_created_at="
      @target_resource_created_at.inspect(io)
      io << ", target_resource_type="
      @target_resource_type.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", component_name="
      @component_name.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", completed_at="
      @completed_at.inspect(io)
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ", initial_state="
      io << "[REDACTED]"
      io << ", target_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The detailed data about the current state of the deployment.
  module DeploymentState
    module Readers
      define_variant_readers(
        {as_service_instance, Variants::ServiceInstance, AWS::Proton::ServiceInstanceState},
        {as_environment, Variants::Environment, AWS::Proton::EnvironmentState},
        {as_service_pipeline, Variants::ServicePipeline, AWS::Proton::ServicePipelineState},
        {as_component, Variants::Component, AWS::Proton::ComponentState},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The state of the service instance associated with the deployment.
      class ServiceInstance
        getter value : AWS::Proton::ServiceInstanceState

        def initialize(@value : AWS::Proton::ServiceInstanceState)
        end

        include Readers
        override_variant_reader(as_service_instance, AWS::Proton::ServiceInstanceState)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Proton::ServiceInstanceState.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The state of the environment associated with the deployment.
      class Environment
        getter value : AWS::Proton::EnvironmentState

        def initialize(@value : AWS::Proton::EnvironmentState)
        end

        include Readers
        override_variant_reader(as_environment, AWS::Proton::EnvironmentState)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Proton::EnvironmentState.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The state of the service pipeline associated with the deployment.
      class ServicePipeline
        getter value : AWS::Proton::ServicePipelineState

        def initialize(@value : AWS::Proton::ServicePipelineState)
        end

        include Readers
        override_variant_reader(as_service_pipeline, AWS::Proton::ServicePipelineState)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Proton::ServicePipelineState.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The state of the component associated with the deployment.
      class Component
        getter value : AWS::Proton::ComponentState

        def initialize(@value : AWS::Proton::ComponentState)
        end

        include Readers
        override_variant_reader(as_component, AWS::Proton::ComponentState)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Proton::ComponentState.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceInstance | Variants::Environment | Variants::ServicePipeline | Variants::Component | Unknown

    define_variant_factories(
      {service_instance, ServiceInstance, AWS::Proton::ServiceInstanceState},
      {environment, Environment, AWS::Proton::EnvironmentState},
      {service_pipeline, ServicePipeline, AWS::Proton::ServicePipelineState},
      {component, Component, AWS::Proton::ComponentState},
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
                 when "serviceInstance" then Variants::ServiceInstance.new(pull)
                 when "environment"     then Variants::Environment.new(pull)
                 when "servicePipeline" then Variants::ServicePipeline.new(pull)
                 when "component"       then Variants::Component.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DeploymentState",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DeploymentState",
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
              in Variants::ServiceInstance then "serviceInstance"
              in Variants::Environment     then "environment"
              in Variants::ServicePipeline then "servicePipeline"
              in Variants::Component       then "component"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Proton::DeploymentState::Unknown"))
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
        pull.read_array { arr << ::AWS::Proton::DeploymentState.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Proton::DeploymentState.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Proton::DeploymentState.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Proton::DeploymentState.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::DeploymentStatus, DeploymentStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteComplete, "DELETE_COMPLETE", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Summary data of the deployment.
  class DeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the target of the deployment.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The date and time the target resource was created.
    member target_resource_created_at : ::Time, "targetResourceCreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The resource type of the deployment target. It can be an environment,
    # service, service instance, or component.
    member target_resource_type : (AWS::Proton::DeploymentTargetResourceType | ::String), "targetResourceType", converter: AWS::Proton::Converters::DeploymentTargetResourceType, required: true

    # **Required.**
    # The date and time the deployment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time the deployment was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the environment associated with the deployment.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The current status of the deployment.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # The date and time the deployment was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # The name of the service associated with the deployment.
    member service_name : ::String, "serviceName"

    # The name of the service instance associated with the deployment.
    member service_instance_name : ::String, "serviceInstanceName"

    # The name of the component associated with the deployment.
    member component_name : ::String, "componentName"

    # The ID of the last attempted deployment.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::DeploymentTargetResourceType, DeploymentTargetResourceType,
    {Environment, "ENVIRONMENT", ""},
    {ServicePipeline, "SERVICE_PIPELINE", ""},
    {ServiceInstance, "SERVICE_INSTANCE", ""},
    {Component, "COMPONENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Proton::DeploymentUpdateType, DeploymentUpdateType,
    {None, "NONE", ""},
    {CurrentVersion, "CURRENT_VERSION", ""},
    {MinorVersion, "MINOR_VERSION", ""},
    {MajorVersion, "MAJOR_VERSION", ""},
  )

  # Detailed data of an Proton environment resource. An Proton environment
  # is a set of resources shared across Proton services.
  class Environment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The time when the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when a deployment of the environment was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the environment template.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the environment template.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # **Required.**
    # The environment deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # The description of the environment.
    member description : ::String, "description"

    # An environment deployment status message.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The Amazon Resource Name (ARN) of the Proton service role that allows
    # Proton to make calls to other services on your behalf.
    member proton_service_role_arn : ::String, "protonServiceRoleArn"

    # The ID of the environment account connection that's used to provision
    # infrastructure resources in an environment account.
    member environment_account_connection_id : ::String, "environmentAccountConnectionId"

    # The ID of the environment account that the environment infrastructure
    # resources are provisioned in.
    member environment_account_id : ::String, "environmentAccountId"

    # The environment spec.
    member spec : ::String, "spec"

    # When included, indicates that the environment template is for customer
    # provisioned and managed infrastructure.
    member provisioning : (AWS::Proton::Provisioning | ::String), "provisioning", converter: AWS::Proton::Converters::Provisioning

    # The linked repository that you use to host your rendered
    # infrastructure templates for self-managed provisioning. A linked
    # repository is a repository that has been registered with Proton. For
    # more information, see
    # [CreateRepository](https://docs.aws.amazon.com/proton/latest/APIReference/API_CreateRepository.html).
    member provisioning_repository : AWS::Proton::RepositoryBranch, "provisioningRepository"

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in this
    # environment. It determines the scope of infrastructure that a
    # component can provision.
    #
    # The environment must have a `componentRoleArn` to allow directly
    # defined components to be associated with the environment.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role that allows
    # Proton to provision infrastructure using CodeBuild-based provisioning
    # on your behalf.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    # The ID of the last attempted deployment of this environment.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this environment.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", proton_service_role_arn="
      @proton_service_role_arn.inspect(io)
      io << ", environment_account_connection_id="
      @environment_account_connection_id.inspect(io)
      io << ", environment_account_id="
      @environment_account_id.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", provisioning="
      @provisioning.inspect(io)
      io << ", provisioning_repository="
      @provisioning_repository.inspect(io)
      io << ", component_role_arn="
      @component_role_arn.inspect(io)
      io << ", codebuild_role_arn="
      @codebuild_role_arn.inspect(io)
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  # Detailed data of an Proton environment account connection resource.
  class EnvironmentAccountConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment account connection.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the management account that's connected to the environment
    # account connection.
    member management_account_id : ::String, "managementAccountId", required: true

    # **Required.**
    # The environment account that's connected to the environment account
    # connection.
    member environment_account_id : ::String, "environmentAccountId", required: true

    # **Required.**
    # The IAM service role that's associated with the environment account
    # connection.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the environment that's associated with the environment
    # account connection.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The time when the environment account connection request was made.
    member requested_at : ::Time, "requestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment account connection was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the environment account connection.
    member status : (AWS::Proton::EnvironmentAccountConnectionStatus | ::String), "status", converter: AWS::Proton::Converters::EnvironmentAccountConnectionStatus, required: true

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in the associated
    # environment account. It determines the scope of infrastructure that a
    # component can provision in the account.
    #
    # The environment account connection must have a `componentRoleArn` to
    # allow directly defined components to be associated with any
    # environments running in the account.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of an IAM service role in the
    # environment account. Proton uses this role to provision infrastructure
    # resources using CodeBuild-based provisioning in the associated
    # environment account.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::EnvironmentAccountConnectionRequesterAccountType, EnvironmentAccountConnectionRequesterAccountType,
    {ManagementAccount, "MANAGEMENT_ACCOUNT", ""},
    {EnvironmentAccount, "ENVIRONMENT_ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Proton::EnvironmentAccountConnectionStatus, EnvironmentAccountConnectionStatus,
    {Pending, "PENDING", ""},
    {Connected, "CONNECTED", ""},
    {Rejected, "REJECTED", ""},
  )

  # Summary data of an Proton environment account connection resource.
  class EnvironmentAccountConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection.
    member id : ::String, "id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment account connection.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the management account that's connected to the environment
    # account connection.
    member management_account_id : ::String, "managementAccountId", required: true

    # **Required.**
    # The ID of the environment account that's connected to the environment
    # account connection.
    member environment_account_id : ::String, "environmentAccountId", required: true

    # **Required.**
    # The IAM service role that's associated with the environment account
    # connection.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the environment that's associated with the environment
    # account connection.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The time when the environment account connection request was made.
    member requested_at : ::Time, "requestedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment account connection was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the environment account connection.
    member status : (AWS::Proton::EnvironmentAccountConnectionStatus | ::String), "status", converter: AWS::Proton::Converters::EnvironmentAccountConnectionStatus, required: true

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in the associated
    # environment account. It determines the scope of infrastructure that a
    # component can provision in the account.
    #
    # The environment account connection must have a `componentRoleArn` to
    # allow directly defined components to be associated with any
    # environments running in the account.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    define_shape_methods
  end

  # The detailed data about the current state of the environment.
  class EnvironmentState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template that was used to create the
    # environment.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the environment template that was used to create
    # the environment.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the environment template that was used to create
    # the environment.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # The environment spec that was used to create the environment.
    member spec : ::String, "spec"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Summary data of an Proton environment resource. An Proton environment is
  # a set of resources shared across Proton services.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment.
    member name : ::String, "name", required: true

    # **Required.**
    # The time when the environment was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when a deployment of the environment was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the environment template.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the environment template.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # **Required.**
    # The environment deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # The description of the environment.
    member description : ::String, "description"

    # An environment deployment status message.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The Amazon Resource Name (ARN) of the Proton service role that allows
    # Proton to make calls to other services on your behalf.
    member proton_service_role_arn : ::String, "protonServiceRoleArn"

    # The ID of the environment account connection that the environment is
    # associated with.
    member environment_account_connection_id : ::String, "environmentAccountConnectionId"

    # The ID of the environment account that the environment infrastructure
    # resources are provisioned in.
    member environment_account_id : ::String, "environmentAccountId"

    # When included, indicates that the environment template is for customer
    # provisioned and managed infrastructure.
    member provisioning : (AWS::Proton::Provisioning | ::String), "provisioning", converter: AWS::Proton::Converters::Provisioning

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in this
    # environment. It determines the scope of infrastructure that a
    # component can provision.
    #
    # The environment must have a `componentRoleArn` to allow directly
    # defined components to be associated with the environment.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The ID of the last attempted deployment of this environment.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this environment.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", proton_service_role_arn="
      @proton_service_role_arn.inspect(io)
      io << ", environment_account_connection_id="
      @environment_account_connection_id.inspect(io)
      io << ", environment_account_id="
      @environment_account_id.inspect(io)
      io << ", provisioning="
      @provisioning.inspect(io)
      io << ", component_role_arn="
      @component_role_arn.inspect(io)
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  # The environment template data.
  class EnvironmentTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the environment template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the environment template as displayed in the developer
    # interface.
    member display_name : ::String, "displayName"

    # A description of the environment template.
    member description : ::String, "description"

    # The ID of the recommended version of the environment template.
    member recommended_version : ::String, "recommendedVersion"

    # The customer provided encryption key for the environment template.
    member encryption_key : ::String, "encryptionKey"

    # When included, indicates that the environment template is for customer
    # provisioned and managed infrastructure.
    member provisioning : (AWS::Proton::Provisioning | ::String), "provisioning", converter: AWS::Proton::Converters::Provisioning

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", recommended_version="
      @recommended_version.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", provisioning="
      @provisioning.inspect(io)
      io << ">"
    end
  end

  # A search filter for environment templates.
  class EnvironmentTemplateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Include `templateName` to filter search for a template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # Include `majorVersion` to filter search for a major version.
    member major_version : ::String, "majorVersion", required: true

    define_shape_methods
  end

  # The environment template data.
  class EnvironmentTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the environment template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the environment template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the environment template as displayed in the developer
    # interface.
    member display_name : ::String, "displayName"

    # A description of the environment template.
    member description : ::String, "description"

    # The recommended version of the environment template.
    member recommended_version : ::String, "recommendedVersion"

    # When included, indicates that the environment template is for customer
    # provisioned and managed infrastructure.
    member provisioning : (AWS::Proton::Provisioning | ::String), "provisioning", converter: AWS::Proton::Converters::Provisioning

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", recommended_version="
      @recommended_version.inspect(io)
      io << ", provisioning="
      @provisioning.inspect(io)
      io << ">"
    end
  end

  # The environment template version data.
  class EnvironmentTemplateVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the version of an environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The latest major version that's associated with the version of an
    # environment template.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The minor version of an environment template.
    member minor_version : ::String, "minorVersion", required: true

    # **Required.**
    # The status of the version of an environment template.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the version of an environment
    # template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the version of an environment template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the version of an environment template was last
    # modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The recommended minor version of the environment template.
    member recommended_minor_version : ::String, "recommendedMinorVersion"

    # The status message of the version of an environment template.
    member status_message : ::String, "statusMessage"

    # A description of the minor version of an environment template.
    member description : ::String, "description"

    # The schema of the version of an environment template.
    member schema : ::String, "schema"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", recommended_minor_version="
      @recommended_minor_version.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", schema="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A summary of the version of an environment template detail data.
  class EnvironmentTemplateVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The latest major version that's associated with the version of an
    # environment template.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The version of an environment template.
    member minor_version : ::String, "minorVersion", required: true

    # **Required.**
    # The status of the version of an environment template.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the version of an environment
    # template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the version of an environment template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the version of an environment template was last
    # modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The recommended minor version of the environment template.
    member recommended_minor_version : ::String, "recommendedMinorVersion"

    # The status message of the version of an environment template.
    member status_message : ::String, "statusMessage"

    # A description of the version of an environment template.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", recommended_minor_version="
      @recommended_minor_version.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Proton pipeline service role detail data that's returned by
    # Proton.
    member account_settings : AWS::Proton::AccountSettings, "accountSettings"

    define_shape_methods
  end

  class GetComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component that you want to get the detailed data for.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the requested component.
    member component : AWS::Proton::Component, "component"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment that you want to get the detailed data for.
    member id : ::String, "id", required: true

    # The name of a environment that you want to get the detailed data for.
    member environment_name : ::String, "environmentName"

    # The name of the service associated with the given deployment ID.
    member service_name : ::String, "serviceName"

    # The name of the service instance associated with the given deployment
    # ID. `serviceName` must be specified to identify the service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The name of a component that you want to get the detailed data for.
    member component_name : ::String, "componentName"

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the requested deployment.
    member deployment : AWS::Proton::Deployment, "deployment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deployment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection that you want to get the
    # detailed data for.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class GetEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested environment account connection.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection", required: true

    define_shape_methods
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment that you want to get the detailed data
    # for.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested environment.
    member environment : AWS::Proton::Environment, "environment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEnvironmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template that you want to get the detailed
    # data for.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetEnvironmentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested environment template.
    member environment_template : AWS::Proton::EnvironmentTemplate, "environmentTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetEnvironmentTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template a version of which you want to
    # get detailed data for.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # To get environment template major version detail data, include `major
    # Version`.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # To get environment template minor version detail data, include
    # `minorVersion`.
    member minor_version : ::String, "minorVersion", required: true

    define_shape_methods
  end

  class GetEnvironmentTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested environment template version.
    member environment_template_version : AWS::Proton::EnvironmentTemplateVersion, "environmentTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetRepositoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name, for example `myrepos/myrepo`.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetRepositoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository link's detail data that's returned by Proton.
    member repository : AWS::Proton::Repository, "repository", required: true

    define_shape_methods
  end

  class GetRepositorySyncStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository name.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository provider.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    # **Required.**
    # The repository sync type.
    member sync_type : (AWS::Proton::SyncType | ::String), "syncType", converter: AWS::Proton::Converters::SyncType, required: true

    define_shape_methods
  end

  class GetRepositorySyncStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The repository sync status detail data that's returned by Proton.
    member latest_sync : AWS::Proton::RepositorySyncAttempt, "latestSync"

    define_shape_methods
  end

  class GetResourcesSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetResourcesSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Summary counts of each Proton resource type.
    member counts : AWS::Proton::CountsSummary, "counts", required: true

    define_shape_methods
  end

  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to get the detailed data for.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetServiceInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of a service instance that you want to get the detailed data
    # for.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the service that you want the service instance input for.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class GetServiceInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested service instance.
    member service_instance : AWS::Proton::ServiceInstance, "serviceInstance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_instance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetServiceInstanceSyncStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that the service instance belongs to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the service instance that you want the sync status input
    # for.
    member service_instance_name : ::String, "serviceInstanceName", required: true

    define_shape_methods
  end

  class GetServiceInstanceSyncStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the latest sync with the service instance.
    member latest_sync : AWS::Proton::ResourceSyncAttempt, "latestSync"

    # The detailed data of the latest successful sync with the service
    # instance.
    member latest_successful_sync : AWS::Proton::ResourceSyncAttempt, "latestSuccessfulSync"

    # The service instance sync desired state that's returned by Proton
    member desired_state : AWS::Proton::Revision, "desiredState"

    define_shape_methods
  end

  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the requested service.
    member service : AWS::Proton::Service, "service"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetServiceSyncBlockerSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to get the service sync blocker
    # summary for. If given only the service name, all instances are
    # blocked.
    member service_name : ::String, "serviceName", required: true

    # The name of the service instance that you want to get the service sync
    # blocker summary for. If given bothe the instance name and the service
    # name, only the instance is blocked.
    member service_instance_name : ::String, "serviceInstanceName"

    define_shape_methods
  end

  class GetServiceSyncBlockerSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the requested service sync blocker summary.
    member service_sync_blocker_summary : AWS::Proton::ServiceSyncBlockerSummary, "serviceSyncBlockerSummary"

    define_shape_methods
  end

  class GetServiceSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to get the service sync
    # configuration for.
    member service_name : ::String, "serviceName", required: true

    define_shape_methods
  end

  class GetServiceSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the requested service sync configuration.
    member service_sync_config : AWS::Proton::ServiceSyncConfig, "serviceSyncConfig"

    define_shape_methods
  end

  class GetServiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template that you want to get detailed data
    # for.
    member name : ::String, "name", required: true

    define_shape_methods
  end

  class GetServiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested service template.
    member service_template : AWS::Proton::ServiceTemplate, "serviceTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetServiceTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template a version of which you want to get
    # detailed data for.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # To get service template major version detail data, include `major
    # Version`.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # To get service template minor version detail data, include
    # `minorVersion`.
    member minor_version : ::String, "minorVersion", required: true

    define_shape_methods
  end

  class GetServiceTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the requested service template version.
    member service_template_version : AWS::Proton::ServiceTemplateVersion, "serviceTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTemplateSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The template type.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    define_shape_methods
  end

  class GetTemplateSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template sync configuration detail data that's returned by Proton.
    member template_sync_config : AWS::Proton::TemplateSyncConfig, "templateSyncConfig"

    define_shape_methods
  end

  class GetTemplateSyncStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The template type.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    # **Required.**
    # The template major version.
    member template_version : ::String, "templateVersion", required: true

    define_shape_methods
  end

  class GetTemplateSyncStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the last sync that's returned by Proton.
    member latest_sync : AWS::Proton::ResourceSyncAttempt, "latestSync"

    # The details of the last successful sync that's returned by Proton.
    member latest_successful_sync : AWS::Proton::ResourceSyncAttempt, "latestSuccessfulSync"

    # The template sync desired state that's returned by Proton.
    member desired_state : AWS::Proton::Revision, "desiredState"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request failed to register with the service.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListComponentOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component whose outputs you want.
    member component_name : ::String, "componentName", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the list of outputs that was previously requested.
    member next_token : ::String, "nextToken"

    # The ID of the deployment whose outputs you want.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  class ListComponentOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of component Infrastructure as Code (IaC) outputs.
    member outputs : ::Array(AWS::Proton::Output), "outputs", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the list of outputs that was previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outputs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListComponentProvisionedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component whose provisioned resources you want.
    member component_name : ::String, "componentName", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the list of provisioned
    # resources that was previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentProvisionedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of provisioned resources for a component.
    member provisioned_resources : ::Array(AWS::Proton::ProvisionedResource), "provisionedResources", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the current requested
    # list of provisioned resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next component in the array
    # of components, after the list of components that was previously
    # requested.
    member next_token : ::String, "nextToken"

    # The name of an environment for result list filtering. Proton returns
    # components associated with the environment or attached to service
    # instances running in it.
    member environment_name : ::String, "environmentName"

    # The name of a service for result list filtering. Proton returns
    # components attached to service instances of the service.
    member service_name : ::String, "serviceName"

    # The name of a service instance for result list filtering. Proton
    # returns the component attached to the service instance, if any.
    member service_instance_name : ::String, "serviceInstanceName"

    # The maximum number of components to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of components with summary data.
    member components : ::Array(AWS::Proton::ComponentSummary), "components", required: true

    # A token that indicates the location of the next component in the array
    # of components, after the current requested list of components.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " components="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListDeploymentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next deployment in the
    # array of deployment, after the list of deployment that was previously
    # requested.
    member next_token : ::String, "nextToken"

    # The name of an environment for result list filtering. Proton returns
    # deployments associated with the environment.
    member environment_name : ::String, "environmentName"

    # The name of a service for result list filtering. Proton returns
    # deployments associated with service instances of the service.
    member service_name : ::String, "serviceName"

    # The name of a service instance for result list filtering. Proton
    # returns the deployments associated with the service instance.
    member service_instance_name : ::String, "serviceInstanceName"

    # The name of a component for result list filtering. Proton returns
    # deployments associated with that component.
    member component_name : ::String, "componentName"

    # The maximum number of deployments to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListDeploymentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of deployment with summary data.
    member deployments : ::Array(AWS::Proton::DeploymentSummary), "deployments", required: true

    # A token that indicates the location of the next deployment in the
    # array of deployment, after the current requested list of deployment.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentAccountConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of account making the `ListEnvironmentAccountConnections`
    # request.
    member requested_by : (AWS::Proton::EnvironmentAccountConnectionRequesterAccountType | ::String), "requestedBy", converter: AWS::Proton::Converters::EnvironmentAccountConnectionRequesterAccountType, required: true

    # The environment name that's associated with each listed environment
    # account connection.
    member environment_name : ::String, "environmentName"

    # The status details for each listed environment account connection.
    member statuses : ::Array((AWS::Proton::EnvironmentAccountConnectionStatus | ::String)), "statuses", converter: ::JSON::ArrayConverter(AWS::Proton::Converters::EnvironmentAccountConnectionStatus)

    # A token that indicates the location of the next environment account
    # connection in the array of environment account connections, after the
    # list of environment account connections that was previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of environment account connections to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEnvironmentAccountConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of environment account connections with details that's
    # returned by Proton.
    member environment_account_connections : ::Array(AWS::Proton::EnvironmentAccountConnectionSummary), "environmentAccountConnections", required: true

    # A token that indicates the location of the next environment account
    # connection in the array of environment account connections, after the
    # current requested list of environment account connections.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment name.
    member environment_name : ::String, "environmentName", required: true

    # A token that indicates the location of the next environment output in
    # the array of environment outputs, after the list of environment
    # outputs that was previously requested.
    member next_token : ::String, "nextToken"

    # The ID of the deployment whose outputs you want.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  class ListEnvironmentOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of environment outputs with detail data.
    member outputs : ::Array(AWS::Proton::Output), "outputs", required: true

    # A token that indicates the location of the next environment output in
    # the array of environment outputs, after the current requested list of
    # environment outputs.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outputs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentProvisionedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment name.
    member environment_name : ::String, "environmentName", required: true

    # A token that indicates the location of the next environment
    # provisioned resource in the array of environment provisioned
    # resources, after the list of environment provisioned resources that
    # was previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentProvisionedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of environment provisioned resources.
    member provisioned_resources : ::Array(AWS::Proton::ProvisionedResource), "provisionedResources", required: true

    # A token that indicates the location of the next environment
    # provisioned resource in the array of provisioned resources, after the
    # current requested list of environment provisioned resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnvironmentTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # A token that indicates the location of the next major or minor version
    # in the array of major or minor versions of an environment template,
    # after the list of major or minor versions that was previously
    # requested.
    member next_token : ::String, "nextToken"

    # The maximum number of major or minor versions of an environment
    # template to list.
    member max_results : ::Int32, "maxResults"

    # To view a list of minor of versions under a major version of an
    # environment template, include `major Version`.
    #
    # To view a list of major versions of an environment template, *exclude*
    # `major Version`.
    member major_version : ::String, "majorVersion"

    define_shape_methods
  end

  class ListEnvironmentTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of major or minor versions of an environment template detail
    # data.
    member template_versions : ::Array(AWS::Proton::EnvironmentTemplateVersionSummary), "templateVersions", required: true

    # A token that indicates the location of the next major or minor version
    # in the array of major or minor versions of an environment template,
    # after the list of major or minor versions that was previously
    # requested.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_versions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next environment template
    # in the array of environment templates, after the list of environment
    # templates that was previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of environment templates to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEnvironmentTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of environment templates with detail data.
    member templates : ::Array(AWS::Proton::EnvironmentTemplateSummary), "templates", required: true

    # A token that indicates the location of the next environment template
    # in the array of environment templates, after the current requested
    # list of environment templates.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " templates="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next environment in the
    # array of environments, after the list of environments that was
    # previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of environments to list.
    member max_results : ::Int32, "maxResults"

    # An array of the versions of the environment template.
    member environment_templates : ::Array(AWS::Proton::EnvironmentTemplateFilter), "environmentTemplates"

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of environment detail data summaries.
    member environments : ::Array(AWS::Proton::EnvironmentSummary), "environments", required: true

    # A token that indicates the location of the next environment in the
    # array of environments, after the current requested list of
    # environments.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environments="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next repository in the
    # array of repositories, after the list of repositories previously
    # requested.
    member next_token : ::String, "nextToken"

    # The maximum number of repositories to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of repository links.
    member repositories : ::Array(AWS::Proton::RepositorySummary), "repositories", required: true

    # A token that indicates the location of the next repository in the
    # array of repositories, after the current requested list of
    # repositories.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRepositorySyncDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository name.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository provider.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The sync type. The only supported value is `TEMPLATE_SYNC`.
    member sync_type : (AWS::Proton::SyncType | ::String), "syncType", converter: AWS::Proton::Converters::SyncType, required: true

    # A token that indicates the location of the next repository sync
    # definition in the array of repository sync definitions, after the list
    # of repository sync definitions previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRepositorySyncDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of repository sync definitions.
    member sync_definitions : ::Array(AWS::Proton::RepositorySyncDefinition), "syncDefinitions", required: true

    # A token that indicates the location of the next repository sync
    # definition in the array of repository sync definitions, after the
    # current requested list of repository sync definitions.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceInstanceOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance whose outputs you want.
    member service_instance_name : ::String, "serviceInstanceName", required: true

    # **Required.**
    # The name of the service that `serviceInstanceName` is associated to.
    member service_name : ::String, "serviceName", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the list of outputs that was previously requested.
    member next_token : ::String, "nextToken"

    # The ID of the deployment whose outputs you want.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  class ListServiceInstanceOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of service instance Infrastructure as Code (IaC) outputs.
    member outputs : ::Array(AWS::Proton::Output), "outputs", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the current requested list of outputs.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outputs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListServiceInstanceProvisionedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that `serviceInstanceName` is associated to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the service instance whose provisioned resources you want.
    member service_instance_name : ::String, "serviceInstanceName", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the list of provisioned
    # resources that was previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceInstanceProvisionedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of provisioned resources for a service instance.
    member provisioned_resources : ::Array(AWS::Proton::ProvisionedResource), "provisionedResources", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the current requested
    # list of provisioned resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # A filtering criterion to scope down the result list of the
  # ListServiceInstances action.
  class ListServiceInstancesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of a filtering criterion.
    member key : (AWS::Proton::ListServiceInstancesFilterBy | ::String), "key", converter: AWS::Proton::Converters::ListServiceInstancesFilterBy

    # A value to filter by.
    #
    # With the date/time keys (`*At{Before,After}`), the value is a valid
    # [RFC 3339](https://datatracker.ietf.org/doc/html/rfc3339.html) string
    # with no UTC offset and with an optional fractional precision (for
    # example, `1985-04-12T23:20:50.52Z`).
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ListServiceInstancesFilterBy, ListServiceInstancesFilterBy,
    {Name, "name", ""},
    {DeploymentStatus, "deploymentStatus", ""},
    {TemplateName, "templateName", ""},
    {ServiceName, "serviceName", ""},
    {DeployedTemplateVersionStatus, "deployedTemplateVersionStatus", ""},
    {EnvironmentName, "environmentName", ""},
    {LastDeploymentAttemptedAtBefore, "lastDeploymentAttemptedAtBefore", ""},
    {LastDeploymentAttemptedAtAfter, "lastDeploymentAttemptedAtAfter", ""},
    {CreatedAtBefore, "createdAtBefore", ""},
    {CreatedAtAfter, "createdAtAfter", ""},
  )

  class ListServiceInstancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the service that the service instance belongs to.
    member service_name : ::String, "serviceName"

    # A token that indicates the location of the next service in the array
    # of service instances, after the list of service instances that was
    # previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of service instances to list.
    member max_results : ::Int32, "maxResults"

    # An array of filtering criteria that scope down the result list. By
    # default, all service instances in the Amazon Web Services account are
    # returned.
    member filters : ::Array(AWS::Proton::ListServiceInstancesFilter), "filters"

    # The field that the result list is sorted by.
    #
    # When you choose to sort by `serviceName`, service instances within
    # each service are sorted by service instance name.
    #
    # Default: `serviceName`
    member sort_by : (AWS::Proton::ListServiceInstancesSortBy | ::String), "sortBy", converter: AWS::Proton::Converters::ListServiceInstancesSortBy

    # Result list sort order.
    #
    # Default: `ASCENDING`
    member sort_order : (AWS::Proton::SortOrder | ::String), "sortOrder", converter: AWS::Proton::Converters::SortOrder

    define_shape_methods
  end

  class ListServiceInstancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of service instances with summary data.
    member service_instances : ::Array(AWS::Proton::ServiceInstanceSummary), "serviceInstances", required: true

    # A token that indicates the location of the next service instance in
    # the array of service instances, after the current requested list of
    # service instances.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_instances="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ListServiceInstancesSortBy, ListServiceInstancesSortBy,
    {Name, "name", ""},
    {DeploymentStatus, "deploymentStatus", ""},
    {TemplateName, "templateName", ""},
    {ServiceName, "serviceName", ""},
    {EnvironmentName, "environmentName", ""},
    {LastDeploymentAttemptedAt, "lastDeploymentAttemptedAt", ""},
    {CreatedAt, "createdAt", ""},
  )

  class ListServicePipelineOutputsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service whose pipeline's outputs you want.
    member service_name : ::String, "serviceName", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the list of outputs that was previously requested.
    member next_token : ::String, "nextToken"

    # The ID of the deployment you want the outputs for.
    member deployment_id : ::String, "deploymentId"

    define_shape_methods
  end

  class ListServicePipelineOutputsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of service pipeline Infrastructure as Code (IaC) outputs.
    member outputs : ::Array(AWS::Proton::Output), "outputs", required: true

    # A token that indicates the location of the next output in the array of
    # outputs, after the current requested list of outputs.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " outputs="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListServicePipelineProvisionedResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service whose pipeline's provisioned resources you
    # want.
    member service_name : ::String, "serviceName", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the list of provisioned
    # resources that was previously requested.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServicePipelineProvisionedResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of provisioned resources for a service and pipeline.
    member provisioned_resources : ::Array(AWS::Proton::ProvisionedResource), "provisionedResources", required: true

    # A token that indicates the location of the next provisioned resource
    # in the array of provisioned resources, after the current requested
    # list of provisioned resources.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListServiceTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # A token that indicates the location of the next major or minor version
    # in the array of major or minor versions of a service template, after
    # the list of major or minor versions that was previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of major or minor versions of a service template to
    # list.
    member max_results : ::Int32, "maxResults"

    # To view a list of minor of versions under a major version of a service
    # template, include `major Version`.
    #
    # To view a list of major versions of a service template, *exclude*
    # `major Version`.
    member major_version : ::String, "majorVersion"

    define_shape_methods
  end

  class ListServiceTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of major or minor versions of a service template with detail
    # data.
    member template_versions : ::Array(AWS::Proton::ServiceTemplateVersionSummary), "templateVersions", required: true

    # A token that indicates the location of the next major or minor version
    # in the array of major or minor versions of a service template, after
    # the current requested list of service major or minor versions.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_versions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListServiceTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next service template in
    # the array of service templates, after the list of service templates
    # previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of service templates to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListServiceTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of service templates with detail data.
    member templates : ::Array(AWS::Proton::ServiceTemplateSummary), "templates", required: true

    # A token that indicates the location of the next service template in
    # the array of service templates, after the current requested list of
    # service templates.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " templates="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token that indicates the location of the next service in the array
    # of services, after the list of services that was previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of services to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of services with summaries of detail data.
    member services : ::Array(AWS::Proton::ServiceSummary), "services", required: true

    # A token that indicates the location of the next service in the array
    # of services, after the current requested list of services.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " services="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for the listed tags.
    member resource_arn : ::String, "resourceArn", required: true

    # A token that indicates the location of the next resource tag in the
    # array of resource tags, after the list of resource tags that was
    # previously requested.
    member next_token : ::String, "nextToken"

    # The maximum number of tags to list.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of resource tags with detail data.
    member tags : ::Array(AWS::Proton::Tag), "tags", required: true

    # A token that indicates the location of the next resource tag in the
    # array of resource tags, after the current requested list of resource
    # tags.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class NotifyResourceDeploymentStatusChangeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The provisioned resource Amazon Resource Name (ARN).
    member resource_arn : ::String, "resourceArn", required: true

    # The status of your provisioned resource.
    member status : (AWS::Proton::ResourceDeploymentStatus | ::String), "status", converter: AWS::Proton::Converters::ResourceDeploymentStatus

    # The provisioned resource state change detail data that's returned by
    # Proton.
    member outputs : ::Array(AWS::Proton::Output), "outputs"

    # The deployment ID for your provisioned resource.
    member deployment_id : ::String, "deploymentId"

    # The deployment status message for your provisioned resource.
    member status_message : ::String, "statusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", outputs="
      io << "[REDACTED]"
      io << ", deployment_id="
      @deployment_id.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class NotifyResourceDeploymentStatusChangeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An infrastructure as code defined resource output.
  class Output
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The output key.
    member key : ::String, "key"

    # The output value.
    member value_string : ::String, "valueString"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value_string="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Detail data for a provisioned resource.
  class ProvisionedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The provisioned resource name.
    member name : ::String, "name"

    # The provisioned resource identifier.
    member identifier : ::String, "identifier"

    # The resource provisioning engine. At this time, `CLOUDFORMATION` can
    # be used for Amazon Web Services-managed provisioning, and `TERRAFORM`
    # can be used for self-managed provisioning.
    #
    # For more information, see [Self-managed
    # provisioning](https://docs.aws.amazon.com/proton/latest/userguide/ag-works-prov-methods.html#ag-works-prov-methods-self)
    # in the *Proton User Guide*.
    member provisioning_engine : (AWS::Proton::ProvisionedResourceEngine | ::String), "provisioningEngine", converter: AWS::Proton::Converters::ProvisionedResourceEngine

    define_shape_methods
  end

  # List of provisioning engines
  ::AWS::Core.define_aws_enum(::AWS::Proton::ProvisionedResourceEngine, ProvisionedResourceEngine,
    {Cloudformation, "CLOUDFORMATION", ""},
    {Terraform, "TERRAFORM", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Proton::Provisioning, Provisioning,
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
  )

  class RejectEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection to reject.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class RejectEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment connection account detail data that's returned by
    # Proton.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection", required: true

    define_shape_methods
  end

  # Detailed data of a linked repository—a repository that has been
  # registered with Proton.
  class Repository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the linked repository.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of your AWS CodeStar connection that
    # connects Proton to your repository provider account.
    member connection_arn : ::String, "connectionArn", required: true

    # Your customer Amazon Web Services KMS encryption key.
    member encryption_key : ::String, "encryptionKey"

    define_shape_methods
  end

  # Detail data for a linked repository branch.
  class RepositoryBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the linked repository.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    define_shape_methods
  end

  # Detail input data for a linked repository branch.
  class RepositoryBranchInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::RepositoryProvider, RepositoryProvider,
    {Github, "GITHUB", ""},
    {GithubEnterprise, "GITHUB_ENTERPRISE", ""},
    {Bitbucket, "BITBUCKET", ""},
  )

  # Summary data of a linked repository—a repository that has been
  # registered with Proton.
  class RepositorySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the linked repository.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The repository provider.
    member provider : (AWS::Proton::RepositoryProvider | ::String), "provider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the of your connection that connects
    # Proton to your repository.
    member connection_arn : ::String, "connectionArn", required: true

    define_shape_methods
  end

  # Detail data for a repository sync attempt activated by a push to a
  # repository.
  class RepositorySyncAttempt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the sync attempt started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The sync attempt status.
    member status : (AWS::Proton::RepositorySyncStatus | ::String), "status", converter: AWS::Proton::Converters::RepositorySyncStatus, required: true

    # **Required.**
    # Detail data for sync attempt events.
    member events : ::Array(AWS::Proton::RepositorySyncEvent), "events", required: true

    define_shape_methods
  end

  # A repository sync definition.
  class RepositorySyncDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource that is synced to.
    member target : ::String, "target", required: true

    # **Required.**
    # The resource that is synced from.
    member parent : ::String, "parent", required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    # **Required.**
    # The directory in the repository.
    member directory : ::String, "directory", required: true

    define_shape_methods
  end

  # Repository sync event detail data for a sync attempt.
  class RepositorySyncEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of event.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The time that the sync event occurred.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Event detail for a repository sync attempt.
    member event : ::String, "event", required: true

    # The external ID of the sync event.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::RepositorySyncStatus, RepositorySyncStatus,
    {Initiated, "INITIATED", "A repository sync attempt has been created and will begin soon."},
    {InProgress, "IN_PROGRESS", "A repository sync attempt has started and work is being done to reconcile\nthe branch."},
    {Succeeded, "SUCCEEDED", "The repository sync attempt has completed successfully."},
    {Failed, "FAILED", "The repository sync attempt has failed."},
    {Queued, "QUEUED", "The repository sync attempt didn't execute and was queued."},
  )

  # Summary counts of each Proton resource types.
  class ResourceCountsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of resources of this type in the Amazon Web Services
    # account.
    member total : ::Int32, "total", required: true

    # The number of resources of this type in the Amazon Web Services
    # account that failed to deploy.
    member failed : ::Int32, "failed"

    # The number of resources of this type in the Amazon Web Services
    # account that are up-to-date with their template.
    member up_to_date : ::Int32, "upToDate"

    # The number of resources of this type in the Amazon Web Services
    # account that need a major template version update.
    member behind_major : ::Int32, "behindMajor"

    # The number of resources of this type in the Amazon Web Services
    # account that need a minor template version update.
    member behind_minor : ::Int32, "behindMinor"

    define_shape_methods
  end

  # The state that a PR-based deployment can be updated to.
  ::AWS::Core.define_aws_enum(::AWS::Proton::ResourceDeploymentStatus, ResourceDeploymentStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The requested resource *wasn't* found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Detail data for a resource sync attempt activated by a push to a
  # repository.
  class ResourceSyncAttempt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detail data for the initial repository commit, path and push.
    member initial_revision : AWS::Proton::Revision, "initialRevision", required: true

    # **Required.**
    # Detail data for the target revision.
    member target_revision : AWS::Proton::Revision, "targetRevision", required: true

    # **Required.**
    # The resource that is synced to.
    member target : ::String, "target", required: true

    # **Required.**
    # The time when the sync attempt started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the sync attempt.
    member status : (AWS::Proton::ResourceSyncStatus | ::String), "status", converter: AWS::Proton::Converters::ResourceSyncStatus, required: true

    # **Required.**
    # An array of events with detail data.
    member events : ::Array(AWS::Proton::ResourceSyncEvent), "events", required: true

    define_shape_methods
  end

  # Detail data for a resource sync event.
  class ResourceSyncEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of event.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The time when the event occurred.
    member time : ::Time, "time", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A resource sync event.
    member event : ::String, "event", required: true

    # The external ID for the event.
    member external_id : ::String, "externalId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ResourceSyncStatus, ResourceSyncStatus,
    {Initiated, "INITIATED", "A sync attempt has been created and will begin soon."},
    {InProgress, "IN_PROGRESS", "Syncing has started and work is being done to reconcile state."},
    {Succeeded, "SUCCEEDED", "Syncing has completed successfully."},
    {Failed, "FAILED", "Syncing has failed."},
  )

  # Revision detail data for a commit and push that activates a sync attempt
  class Revision
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repository name.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository provider.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The secure hash algorithm (SHA) hash for the revision.
    member sha : ::String, "sha", required: true

    # **Required.**
    # The repository directory changed by a commit and push that activated
    # the sync attempt.
    member directory : ::String, "directory", required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    define_shape_methods
  end

  # Template bundle S3 bucket data.
  class S3ObjectSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the S3 bucket that contains a template bundle.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The path to the S3 bucket that contains a template bundle.
    member key : ::String, "key", required: true

    define_shape_methods
  end

  # Detailed data of an Proton service resource.
  class Service
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The time when the service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the service.
    member status : (AWS::Proton::ServiceStatus | ::String), "status", converter: AWS::Proton::Converters::ServiceStatus, required: true

    # **Required.**
    # The formatted specification that defines the service.
    member spec : ::String, "spec", required: true

    # A description of the service.
    member description : ::String, "description"

    # A service status message.
    member status_message : ::String, "statusMessage"

    # The service pipeline detail data.
    member pipeline : AWS::Proton::ServicePipeline, "pipeline"

    # The Amazon Resource Name (ARN) of the repository connection. For more
    # information, see [Setting up an AWS CodeStar
    # connection](https://docs.aws.amazon.com/proton/latest/userguide/setting-up-for-service.html#setting-up-vcontrol)
    # in the *Proton User Guide*.
    member repository_connection_arn : ::String, "repositoryConnectionArn"

    # The ID of the source code repository.
    member repository_id : ::String, "repositoryId"

    # The name of the code repository branch that holds the code that's
    # deployed in Proton.
    member branch_name : ::String, "branchName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", status_message="
      io << "[REDACTED]"
      io << ", pipeline="
      io << "[REDACTED]"
      io << ", repository_connection_arn="
      @repository_connection_arn.inspect(io)
      io << ", repository_id="
      @repository_id.inspect(io)
      io << ", branch_name="
      @branch_name.inspect(io)
      io << ">"
    end
  end

  # Detailed data of an Proton service instance resource.
  class ServiceInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the service instance was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when a deployment of the service instance was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service instance was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the service that the service instance belongs to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the environment that the service instance was deployed
    # into.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The name of the service template that was used to create the service
    # instance.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the service template that was used to create the
    # service instance.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the service template that was used to create the
    # service instance.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # **Required.**
    # The service instance deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # The message associated with the service instance deployment status.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The service spec that was used to create the service instance.
    member spec : ::String, "spec"

    # The last client request token received.
    member last_client_request_token : ::String, "lastClientRequestToken"

    # The ID of the last attempted deployment of this service instance.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this service instance.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", spec="
      io << "[REDACTED]"
      io << ", last_client_request_token="
      @last_client_request_token.inspect(io)
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  # The detailed data about the current state of this service instance.
  class ServiceInstanceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service spec that was used to create the service instance.
    member spec : ::String, "spec", required: true

    # **Required.**
    # The name of the service template that was used to create the service
    # instance.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the service template that was used to create the
    # service pipeline.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the service template that was used to create the
    # service pipeline.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # The IDs for the last successful components deployed for this service
    # instance.
    member last_successful_component_deployment_ids : ::Array(::String), "lastSuccessfulComponentDeploymentIds"

    # The ID for the last successful environment deployed for this service
    # instance.
    member last_successful_environment_deployment_id : ::String, "lastSuccessfulEnvironmentDeploymentId"

    # The ID for the last successful service pipeline deployed for this
    # service instance.
    member last_successful_service_pipeline_deployment_id : ::String, "lastSuccessfulServicePipelineDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " spec="
      io << "[REDACTED]"
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", last_successful_component_deployment_ids="
      @last_successful_component_deployment_ids.inspect(io)
      io << ", last_successful_environment_deployment_id="
      @last_successful_environment_deployment_id.inspect(io)
      io << ", last_successful_service_pipeline_deployment_id="
      @last_successful_service_pipeline_deployment_id.inspect(io)
      io << ">"
    end
  end

  # Summary data of an Proton service instance resource.
  class ServiceInstanceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service instance.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the service instance was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when a deployment of the service was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the service that the service instance belongs to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the environment that the service instance was deployed
    # into.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The service instance template major version.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The service instance template minor version.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # **Required.**
    # The service instance deployment status.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # A service instance deployment status message.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The ID of the last attempted deployment of this service instance.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this service instance.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  # Detailed data of an Proton service instance pipeline resource.
  class ServicePipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the service pipeline.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the service pipeline was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when a deployment of the service pipeline was last attempted.
    member last_deployment_attempted_at : ::Time, "lastDeploymentAttemptedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service pipeline was last deployed successfully.
    member last_deployment_succeeded_at : ::Time, "lastDeploymentSucceededAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the service template that was used to create the service
    # pipeline.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the service template that was used to create the
    # service pipeline.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the service template that was used to create the
    # service pipeline.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # **Required.**
    # The deployment status of the service pipeline.
    member deployment_status : (AWS::Proton::DeploymentStatus | ::String), "deploymentStatus", converter: AWS::Proton::Converters::DeploymentStatus, required: true

    # A service pipeline deployment status message.
    member deployment_status_message : ::String, "deploymentStatusMessage"

    # The service spec that was used to create the service pipeline.
    member spec : ::String, "spec"

    # The ID of the last attempted deployment of this service pipeline.
    member last_attempted_deployment_id : ::String, "lastAttemptedDeploymentId"

    # The ID of the last successful deployment of this service pipeline.
    member last_succeeded_deployment_id : ::String, "lastSucceededDeploymentId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_deployment_attempted_at="
      @last_deployment_attempted_at.inspect(io)
      io << ", last_deployment_succeeded_at="
      @last_deployment_succeeded_at.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", deployment_status="
      @deployment_status.inspect(io)
      io << ", deployment_status_message="
      io << "[REDACTED]"
      io << ", spec="
      io << "[REDACTED]"
      io << ", last_attempted_deployment_id="
      @last_attempted_deployment_id.inspect(io)
      io << ", last_succeeded_deployment_id="
      @last_succeeded_deployment_id.inspect(io)
      io << ">"
    end
  end

  # The detailed data about the current state of the service pipeline.
  class ServicePipelineState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template that was used to create the service
    # pipeline.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The major version of the service template that was used to create the
    # service pipeline.
    member template_major_version : ::String, "templateMajorVersion", required: true

    # **Required.**
    # The minor version of the service template that was used to create the
    # service pipeline.
    member template_minor_version : ::String, "templateMinorVersion", required: true

    # The service spec that was used to create the service pipeline.
    member spec : ::String, "spec"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A quota was exceeded. For more information, see [Proton
  # Quotas](https://docs.aws.amazon.com/proton/latest/userguide/ag-limits.html)
  # in the *Proton User Guide*.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ServiceStatus, ServiceStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailedCleanupInProgress, "CREATE_FAILED_CLEANUP_IN_PROGRESS", ""},
    {CreateFailedCleanupComplete, "CREATE_FAILED_CLEANUP_COMPLETE", ""},
    {CreateFailedCleanupFailed, "CREATE_FAILED_CLEANUP_FAILED", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Active, "ACTIVE", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailedCleanupInProgress, "UPDATE_FAILED_CLEANUP_IN_PROGRESS", ""},
    {UpdateFailedCleanupComplete, "UPDATE_FAILED_CLEANUP_COMPLETE", ""},
    {UpdateFailedCleanupFailed, "UPDATE_FAILED_CLEANUP_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {UpdateCompleteCleanupFailed, "UPDATE_COMPLETE_CLEANUP_FAILED", ""},
  )

  # Summary data of an Proton service resource.
  class ServiceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The time when the service was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the service.
    member status : (AWS::Proton::ServiceStatus | ::String), "status", converter: AWS::Proton::Converters::ServiceStatus, required: true

    # A description of the service.
    member description : ::String, "description"

    # A service status message.
    member status_message : ::String, "statusMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", template_name="
      @template_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status_message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # If a service instance is manually updated, Proton wants to prevent
  # accidentally overriding a manual change.
  #
  # A blocker is created because of the manual update or deletion of a
  # service instance. The summary describes the blocker as being active or
  # resolved.
  class ServiceSyncBlockerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to get the sync blocker summary
    # for. If given a service instance name and a service name, it will
    # return the blockers only applying to the instance that is blocked.
    #
    # If given only a service name, it will return the blockers that apply
    # to all of the instances. In order to get the blockers for a single
    # instance, you will need to make two distinct calls, one to get the
    # sync blocker summary for the service and the other to get the sync
    # blocker for the service instance.
    member service_name : ::String, "serviceName", required: true

    # The name of the service instance that you want sync your service
    # configuration with.
    member service_instance_name : ::String, "serviceInstanceName"

    # The latest active blockers for the synced service.
    member latest_blockers : ::Array(AWS::Proton::SyncBlocker), "latestBlockers"

    define_shape_methods
  end

  # Detailed data of the service sync configuration.
  class ServiceSyncConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that the service instance is added to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the repository provider that holds the repository Proton
    # will sync with.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The name of the code repository that holds the service code Proton
    # will sync with.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the code repository branch that holds the service code
    # Proton will sync with.
    member branch : ::String, "branch", required: true

    # **Required.**
    # The file path to the service sync configuration file.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  # Detailed data of an Proton service template resource.
  class ServiceTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the service template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The service template name as displayed in the developer interface.
    member display_name : ::String, "displayName"

    # A description of the service template.
    member description : ::String, "description"

    # The recommended version of the service template.
    member recommended_version : ::String, "recommendedVersion"

    # The customer provided service template encryption key that's used to
    # encrypt data.
    member encryption_key : ::String, "encryptionKey"

    # If `pipelineProvisioning` is `true`, a service pipeline is included in
    # the service template. Otherwise, a service pipeline *isn't* included
    # in the service template.
    member pipeline_provisioning : (AWS::Proton::Provisioning | ::String), "pipelineProvisioning", converter: AWS::Proton::Converters::Provisioning

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", recommended_version="
      @recommended_version.inspect(io)
      io << ", encryption_key="
      @encryption_key.inspect(io)
      io << ", pipeline_provisioning="
      @pipeline_provisioning.inspect(io)
      io << ">"
    end
  end

  # Summary data of an Proton service template resource.
  class ServiceTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the service template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the service template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the service template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The service template name as displayed in the developer interface.
    member display_name : ::String, "displayName"

    # A description of the service template.
    member description : ::String, "description"

    # The recommended version of the service template.
    member recommended_version : ::String, "recommendedVersion"

    # If `pipelineProvisioning` is `true`, a service pipeline is included in
    # the service template, otherwise a service pipeline *isn't* included in
    # the service template.
    member pipeline_provisioning : (AWS::Proton::Provisioning | ::String), "pipelineProvisioning", converter: AWS::Proton::Converters::Provisioning

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", recommended_version="
      @recommended_version.inspect(io)
      io << ", pipeline_provisioning="
      @pipeline_provisioning.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::ServiceTemplateSupportedComponentSourceType, ServiceTemplateSupportedComponentSourceType,
    {DirectlyDefined, "DIRECTLY_DEFINED", ""},
  )

  # Detailed data of an Proton service template version resource.
  class ServiceTemplateVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the version of a service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The latest major version that's associated with the version of a
    # service template.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The minor version of a service template.
    member minor_version : ::String, "minorVersion", required: true

    # **Required.**
    # The service template version status.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the version of a service template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the version of a service template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the version of a service template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # An array of compatible environment template names for the major
    # version of a service template.
    member compatible_environment_templates : ::Array(AWS::Proton::CompatibleEnvironmentTemplate), "compatibleEnvironmentTemplates", required: true

    # The recommended minor version of the service template.
    member recommended_minor_version : ::String, "recommendedMinorVersion"

    # A service template version status message.
    member status_message : ::String, "statusMessage"

    # A description of the version of a service template.
    member description : ::String, "description"

    # The schema of the version of a service template.
    member schema : ::String, "schema"

    # An array of supported component sources. Components with supported
    # sources can be attached to service instances based on this service
    # template version.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member supported_component_sources : ::Array((AWS::Proton::ServiceTemplateSupportedComponentSourceType | ::String)), "supportedComponentSources", converter: ::JSON::ArrayConverter(AWS::Proton::Converters::ServiceTemplateSupportedComponentSourceType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", compatible_environment_templates="
      @compatible_environment_templates.inspect(io)
      io << ", recommended_minor_version="
      @recommended_minor_version.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", schema="
      io << "[REDACTED]"
      io << ", supported_component_sources="
      @supported_component_sources.inspect(io)
      io << ">"
    end
  end

  # Summary data of an Proton service template version resource.
  class ServiceTemplateVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The latest major version that's associated with the version of a
    # service template.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # The minor version of a service template.
    member minor_version : ::String, "minorVersion", required: true

    # **Required.**
    # The service template minor version status.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the version of a service template.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The time when the version of a service template was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the version of a service template was last modified.
    member last_modified_at : ::Time, "lastModifiedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The recommended minor version of the service template.
    member recommended_minor_version : ::String, "recommendedMinorVersion"

    # A service template minor version status message.
    member status_message : ::String, "statusMessage"

    # A description of the version of a service template.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", last_modified_at="
      @last_modified_at.inspect(io)
      io << ", recommended_minor_version="
      @recommended_minor_version.inspect(io)
      io << ", status_message="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Detailed data of the sync blocker.
  class SyncBlocker
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the sync blocker.
    member id : ::String, "id", required: true

    # **Required.**
    # The type of the sync blocker.
    member type_ : (AWS::Proton::BlockerType | ::String), "type", converter: AWS::Proton::Converters::BlockerType, required: true

    # **Required.**
    # The status of the sync blocker.
    member status : (AWS::Proton::BlockerStatus | ::String), "status", converter: AWS::Proton::Converters::BlockerStatus, required: true

    # **Required.**
    # The reason why the sync blocker was created.
    member created_reason : ::String, "createdReason", required: true

    # **Required.**
    # The time when the sync blocker was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The contexts for the sync blocker.
    member contexts : ::Array(AWS::Proton::SyncBlockerContext), "contexts"

    # The reason the sync blocker was resolved.
    member resolved_reason : ::String, "resolvedReason"

    # The time the sync blocker was resolved.
    member resolved_at : ::Time, "resolvedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Detailed data of the context of the sync blocker.
  class SyncBlockerContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key for the sync blocker context.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the sync blocker context.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::SyncType, SyncType,
    {TemplateSync, "TEMPLATE_SYNC", "Syncs environment and service templates to Proton."},
    {ServiceSync, "SERVICE_SYNC", "Syncs services and service instances to Proton."},
  )

  # A description of a resource tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the resource tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the resource tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Proton resource to apply
    # customer tags to.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of customer tags to apply to the Proton resource.
    member tags : ::Array(AWS::Proton::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The detail data for a template sync configuration.
  class TemplateSyncConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The template type.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    # **Required.**
    # The repository provider.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name (for example, `myrepos/myrepo`).
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository branch.
    member branch : ::String, "branch", required: true

    # A subdirectory path to your template bundle version.
    member subdirectory : ::String, "subdirectory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::TemplateType, TemplateType,
    {Environment, "ENVIRONMENT", ""},
    {Service, "SERVICE", ""},
  )

  # Template version source data.
  module TemplateVersionSourceInput
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::Proton::S3ObjectSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An S3 source object that includes the template bundle S3 path and name
      # for a template minor version.
      class S3
        getter value : AWS::Proton::S3ObjectSource

        def initialize(@value : AWS::Proton::S3ObjectSource)
        end

        include Readers
        override_variant_reader(as_s3, AWS::Proton::S3ObjectSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::Proton::S3ObjectSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Unknown

    define_variant_factories(
      {s3, S3, AWS::Proton::S3ObjectSource},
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
                 when "s3" then Variants::S3.new(pull)
                 else           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TemplateVersionSourceInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TemplateVersionSourceInput",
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
              in Variants::S3 then "s3"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("Proton::TemplateVersionSourceInput::Unknown"))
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
        pull.read_array { arr << ::AWS::Proton::TemplateVersionSourceInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::Proton::TemplateVersionSourceInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::Proton::TemplateVersionSourceInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::Proton::TemplateVersionSourceInput.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Proton::TemplateVersionStatus, TemplateVersionStatus,
    {RegistrationInProgress, "REGISTRATION_IN_PROGRESS", ""},
    {RegistrationFailed, "REGISTRATION_FAILED", ""},
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove customer tags
    # from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of customer tag keys that indicate the customer tags to be
    # removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccountSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the service role you want to use for
    # provisioning pipelines. Assumed by Proton for Amazon Web
    # Services-managed provisioning, and by customer-owned automation for
    # self-managed provisioning.
    #
    # To remove a previously configured ARN, specify an empty string.
    member pipeline_service_role_arn : ::String, "pipelineServiceRoleArn"

    # A linked repository for pipeline provisioning. Specify it if you have
    # environments configured for self-managed provisioning with services
    # that include pipelines. A linked repository is a repository that has
    # been registered with Proton. For more information, see
    # CreateRepository.
    #
    # To remove a previously configured repository, set
    # `deletePipelineProvisioningRepository` to `true`, and don't set
    # `pipelineProvisioningRepository`.
    member pipeline_provisioning_repository : AWS::Proton::RepositoryBranchInput, "pipelineProvisioningRepository"

    # Set to `true` to remove a configured pipeline repository from the
    # account settings. Don't set this field if you are updating the
    # configured pipeline repository.
    member delete_pipeline_provisioning_repository : ::Bool, "deletePipelineProvisioningRepository"

    # The Amazon Resource Name (ARN) of the service role you want to use for
    # provisioning pipelines. Proton assumes this role for CodeBuild-based
    # provisioning.
    member pipeline_codebuild_role_arn : ::String, "pipelineCodebuildRoleArn"

    define_shape_methods
  end

  class UpdateAccountSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Proton pipeline service role and repository data shared across the
    # Amazon Web Services account.
    member account_settings : AWS::Proton::AccountSettings, "accountSettings", required: true

    define_shape_methods
  end

  class UpdateComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the component to update.
    member name : ::String, "name", required: true

    # **Required.**
    # The deployment type. It defines the mode for updating a component, as
    # follows:
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated. You can only specify `description` in
    # this mode.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the component is deployed and updated with the new
    # `serviceSpec`, `templateSource`, and/or `type` that you provide. Only
    # requested parameters are updated.
    member deployment_type : (AWS::Proton::ComponentDeploymentUpdateType | ::String), "deploymentType", converter: AWS::Proton::Converters::ComponentDeploymentUpdateType, required: true

    # An optional customer-provided description of the component.
    member description : ::String, "description"

    # The name of the service that `serviceInstanceName` is associated with.
    # Don't specify to keep the component's current service instance
    # attachment. Specify an empty string to detach the component from the
    # service instance it's attached to. Specify non-empty values for both
    # `serviceInstanceName` and `serviceName` or for neither of them.
    member service_name : ::String, "serviceName"

    # The name of the service instance that you want to attach this
    # component to. Don't specify to keep the component's current service
    # instance attachment. Specify an empty string to detach the component
    # from the service instance it's attached to. Specify non-empty values
    # for both `serviceInstanceName` and `serviceName` or for neither of
    # them.
    member service_instance_name : ::String, "serviceInstanceName"

    # The service spec that you want the component to use to access service
    # inputs. Set this only when the component is attached to a service
    # instance.
    member service_spec : ::String, "serviceSpec"

    # A path to the Infrastructure as Code (IaC) file describing
    # infrastructure that a custom component provisions.
    #
    # **Note:**
    #
    # Components support a single IaC file, even if you use Terraform as
    # your template language.
    member template_file : ::String, "templateFile"

    # The client token for the updated component.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", service_name="
      @service_name.inspect(io)
      io << ", service_instance_name="
      @service_instance_name.inspect(io)
      io << ", service_spec="
      io << "[REDACTED]"
      io << ", template_file="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The detailed data of the updated component.
    member component : AWS::Proton::Component, "component", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " component="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentAccountConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the environment account connection to update.
    member id : ::String, "id", required: true

    # The Amazon Resource Name (ARN) of the IAM service role that's
    # associated with the environment account connection to update.
    member role_arn : ::String, "roleArn"

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in the associated
    # environment account. It determines the scope of infrastructure that a
    # component can provision in the account.
    #
    # The environment account connection must have a `componentRoleArn` to
    # allow directly defined components to be associated with any
    # environments running in the account.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of an IAM service role in the
    # environment account. Proton uses this role to provision infrastructure
    # resources using CodeBuild-based provisioning in the associated
    # environment account.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    define_shape_methods
  end

  class UpdateEnvironmentAccountConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment account connection detail data that's returned by
    # Proton.
    member environment_account_connection : AWS::Proton::EnvironmentAccountConnection, "environmentAccountConnection", required: true

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment to update.
    member name : ::String, "name", required: true

    # **Required.**
    # There are four modes for updating an environment. The `deploymentType`
    # field defines the mode.
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the environment is deployed and updated with the new
    # spec that you provide. Only requested parameters are updated.
    # *Don’t* include major or minor version parameters when you use this
    # `deployment-type`.
    #
    # `MINOR_VERSION`
    #
    # In this mode, the environment is deployed and updated with the
    # published, recommended (latest) minor version of the current major
    # version in use, by default. You can also specify a different minor
    # version of the current major version in use.
    #
    # `MAJOR_VERSION`
    #
    # In this mode, the environment is deployed and updated with the
    # published, recommended (latest) major and minor version of the current
    # template, by default. You can also specify a different major version
    # that is higher than the major version in use and a minor version
    # (optional).
    member deployment_type : (AWS::Proton::DeploymentUpdateType | ::String), "deploymentType", converter: AWS::Proton::Converters::DeploymentUpdateType, required: true

    # A description of the environment update.
    member description : ::String, "description"

    # The formatted specification that defines the update.
    member spec : ::String, "spec"

    # The major version of the environment to update.
    member template_major_version : ::String, "templateMajorVersion"

    # The minor version of the environment to update.
    member template_minor_version : ::String, "templateMinorVersion"

    # The Amazon Resource Name (ARN) of the Proton service role that allows
    # Proton to make API calls to other services your behalf.
    member proton_service_role_arn : ::String, "protonServiceRoleArn"

    # The ID of the environment account connection.
    #
    # You can only update to a new environment account connection if it was
    # created in the same environment account that the current environment
    # account connection was created in and is associated with the current
    # environment.
    member environment_account_connection_id : ::String, "environmentAccountConnectionId"

    # The linked repository that you use to host your rendered
    # infrastructure templates for self-managed provisioning. A linked
    # repository is a repository that has been registered with Proton. For
    # more information, see CreateRepository.
    member provisioning_repository : AWS::Proton::RepositoryBranchInput, "provisioningRepository"

    # The Amazon Resource Name (ARN) of the IAM service role that Proton
    # uses when provisioning directly defined components in this
    # environment. It determines the scope of infrastructure that a
    # component can provision.
    #
    # The environment must have a `componentRoleArn` to allow directly
    # defined components to be associated with the environment.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member component_role_arn : ::String, "componentRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role that allows
    # Proton to provision infrastructure using CodeBuild-based provisioning
    # on your behalf.
    member codebuild_role_arn : ::String, "codebuildRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", spec="
      io << "[REDACTED]"
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", proton_service_role_arn="
      @proton_service_role_arn.inspect(io)
      io << ", environment_account_connection_id="
      @environment_account_connection_id.inspect(io)
      io << ", provisioning_repository="
      @provisioning_repository.inspect(io)
      io << ", component_role_arn="
      @component_role_arn.inspect(io)
      io << ", codebuild_role_arn="
      @codebuild_role_arn.inspect(io)
      io << ">"
    end
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment detail data that's returned by Proton.
    member environment : AWS::Proton::Environment, "environment", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template to update.
    member name : ::String, "name", required: true

    # The name of the environment template to update as displayed in the
    # developer interface.
    member display_name : ::String, "displayName"

    # A description of the environment template update.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment template detail data that's returned by Proton.
    member environment_template : AWS::Proton::EnvironmentTemplate, "environmentTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateEnvironmentTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # To update a major version of an environment template, include `major
    # Version`.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # To update a minor version of an environment template, include
    # `minorVersion`.
    member minor_version : ::String, "minorVersion", required: true

    # A description of environment template version to update.
    member description : ::String, "description"

    # The status of the environment template minor version to update.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  class UpdateEnvironmentTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment template version detail data that's returned by
    # Proton.
    member environment_template_version : AWS::Proton::EnvironmentTemplateVersion, "environmentTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service to edit.
    member name : ::String, "name", required: true

    # The edited service description.
    member description : ::String, "description"

    # Lists the service instances to add and the existing service instances
    # to remain. Omit the existing service instances to delete from the
    # list. *Don't* include edits to the existing service instances or
    # pipeline. For more information, see [Edit a
    # service](https://docs.aws.amazon.com/proton/latest/userguide/ag-svc-update.html)
    # in the *Proton User Guide*.
    member spec : ::String, "spec"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", spec="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceInstanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service instance to update.
    member name : ::String, "name", required: true

    # **Required.**
    # The name of the service that the service instance belongs to.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The deployment type. It defines the mode for updating a service
    # instance, as follows:
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the service instance is deployed and updated with the
    # new spec that you provide. Only requested parameters are updated.
    # *Don’t* include major or minor version parameters when you use this
    # deployment type.
    #
    # `MINOR_VERSION`
    #
    # In this mode, the service instance is deployed and updated with the
    # published, recommended (latest) minor version of the current major
    # version in use, by default. You can also specify a different minor
    # version of the current major version in use.
    #
    # `MAJOR_VERSION`
    #
    # In this mode, the service instance is deployed and updated with the
    # published, recommended (latest) major and minor version of the current
    # template, by default. You can specify a different major version that's
    # higher than the major version in use and a minor version.
    member deployment_type : (AWS::Proton::DeploymentUpdateType | ::String), "deploymentType", converter: AWS::Proton::Converters::DeploymentUpdateType, required: true

    # The formatted specification that defines the service instance update.
    member spec : ::String, "spec"

    # The major version of the service template to update.
    member template_major_version : ::String, "templateMajorVersion"

    # The minor version of the service template to update.
    member template_minor_version : ::String, "templateMinorVersion"

    # The client token of the service instance to update.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", service_name="
      @service_name.inspect(io)
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateServiceInstanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service instance summary data that's returned by Proton.
    member service_instance : AWS::Proton::ServiceInstance, "serviceInstance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_instance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service detail data that's returned by Proton.
    member service : AWS::Proton::Service, "service", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServicePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service to that the pipeline is associated with.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The spec for the service pipeline to update.
    member spec : ::String, "spec", required: true

    # **Required.**
    # The deployment type.
    #
    # There are four modes for updating a service pipeline. The
    # `deploymentType` field defines the mode.
    #
    # `NONE`
    #
    # In this mode, a deployment *doesn't* occur. Only the requested
    # metadata parameters are updated.
    #
    # `CURRENT_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # new spec that you provide. Only requested parameters are updated.
    # *Don’t* include major or minor version parameters when you use this
    # `deployment-type`.
    #
    # `MINOR_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # published, recommended (latest) minor version of the current major
    # version in use, by default. You can specify a different minor version
    # of the current major version in use.
    #
    # `MAJOR_VERSION`
    #
    # In this mode, the service pipeline is deployed and updated with the
    # published, recommended (latest) major and minor version of the current
    # template, by default. You can specify a different major version that's
    # higher than the major version in use and a minor version.
    member deployment_type : (AWS::Proton::DeploymentUpdateType | ::String), "deploymentType", converter: AWS::Proton::Converters::DeploymentUpdateType, required: true

    # The major version of the service template that was used to create the
    # service that the pipeline is associated with.
    member template_major_version : ::String, "templateMajorVersion"

    # The minor version of the service template that was used to create the
    # service that the pipeline is associated with.
    member template_minor_version : ::String, "templateMinorVersion"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_name="
      @service_name.inspect(io)
      io << ", spec="
      io << "[REDACTED]"
      io << ", deployment_type="
      @deployment_type.inspect(io)
      io << ", template_major_version="
      @template_major_version.inspect(io)
      io << ", template_minor_version="
      @template_minor_version.inspect(io)
      io << ">"
    end
  end

  class UpdateServicePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pipeline details that are returned by Proton.
    member pipeline : AWS::Proton::ServicePipeline, "pipeline", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pipeline="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceSyncBlockerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the service sync blocker.
    member id : ::String, "id", required: true

    # **Required.**
    # The reason the service sync blocker was resolved.
    member resolved_reason : ::String, "resolvedReason", required: true

    define_shape_methods
  end

  class UpdateServiceSyncBlockerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service that you want to update the service sync
    # blocker for.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The detailed data on the service sync blocker that was updated.
    member service_sync_blocker : AWS::Proton::SyncBlocker, "serviceSyncBlocker", required: true

    # The name of the service instance that you want to update the service
    # sync blocker for.
    member service_instance_name : ::String, "serviceInstanceName"

    define_shape_methods
  end

  class UpdateServiceSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service the Proton Ops file is for.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The name of the repository provider where the Proton Ops file is
    # found.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The name of the repository where the Proton Ops file is found.
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The name of the code repository branch where the Proton Ops file is
    # found.
    member branch : ::String, "branch", required: true

    # **Required.**
    # The path to the Proton Ops file.
    member file_path : ::String, "filePath", required: true

    define_shape_methods
  end

  class UpdateServiceSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The detailed data of the Proton Ops file.
    member service_sync_config : AWS::Proton::ServiceSyncConfig, "serviceSyncConfig"

    define_shape_methods
  end

  class UpdateServiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template to update.
    member name : ::String, "name", required: true

    # The name of the service template to update that's displayed in the
    # developer interface.
    member display_name : ::String, "displayName"

    # A description of the service template update.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service template detail data that's returned by Proton.
    member service_template : AWS::Proton::ServiceTemplate, "serviceTemplate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateServiceTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the service template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # To update a major version of a service template, include `major
    # Version`.
    member major_version : ::String, "majorVersion", required: true

    # **Required.**
    # To update a minor version of a service template, include
    # `minorVersion`.
    member minor_version : ::String, "minorVersion", required: true

    # A description of a service template version to update.
    member description : ::String, "description"

    # The status of the service template minor version to update.
    member status : (AWS::Proton::TemplateVersionStatus | ::String), "status", converter: AWS::Proton::Converters::TemplateVersionStatus

    # An array of environment template objects that are compatible with this
    # service template version. A service instance based on this service
    # template version can run in environments based on compatible
    # templates.
    member compatible_environment_templates : ::Array(AWS::Proton::CompatibleEnvironmentTemplateInput), "compatibleEnvironmentTemplates"

    # An array of supported component sources. Components with supported
    # sources can be attached to service instances based on this service
    # template version.
    #
    # **Note:**
    #
    # A change to `supportedComponentSources` doesn't impact existing
    # component attachments to instances based on this template version. A
    # change only affects later associations.
    #
    # For more information about components, see [Proton
    # components](https://docs.aws.amazon.com/proton/latest/userguide/ag-components.html)
    # in the *Proton User Guide*.
    member supported_component_sources : ::Array((AWS::Proton::ServiceTemplateSupportedComponentSourceType | ::String)), "supportedComponentSources", converter: ::JSON::ArrayConverter(AWS::Proton::Converters::ServiceTemplateSupportedComponentSourceType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " template_name="
      @template_name.inspect(io)
      io << ", major_version="
      @major_version.inspect(io)
      io << ", minor_version="
      @minor_version.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", compatible_environment_templates="
      @compatible_environment_templates.inspect(io)
      io << ", supported_component_sources="
      @supported_component_sources.inspect(io)
      io << ">"
    end
  end

  class UpdateServiceTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service template version detail data that's returned by Proton.
    member service_template_version : AWS::Proton::ServiceTemplateVersion, "serviceTemplateVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_template_version="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateTemplateSyncConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The synced template name.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The synced template type.
    member template_type : (AWS::Proton::TemplateType | ::String), "templateType", converter: AWS::Proton::Converters::TemplateType, required: true

    # **Required.**
    # The repository provider.
    member repository_provider : (AWS::Proton::RepositoryProvider | ::String), "repositoryProvider", converter: AWS::Proton::Converters::RepositoryProvider, required: true

    # **Required.**
    # The repository name (for example, `myrepos/myrepo`).
    member repository_name : ::String, "repositoryName", required: true

    # **Required.**
    # The repository branch for your template.
    member branch : ::String, "branch", required: true

    # A subdirectory path to your template bundle version. When included,
    # limits the template bundle search to this repository directory.
    member subdirectory : ::String, "subdirectory"

    define_shape_methods
  end

  class UpdateTemplateSyncConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The template sync configuration detail data that's returned by Proton.
    member template_sync_config : AWS::Proton::TemplateSyncConfig, "templateSyncConfig"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input is invalid or an out-of-range value was supplied for the input
  # parameter.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
