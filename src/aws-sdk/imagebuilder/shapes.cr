require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Imagebuilder
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have permissions to perform the requested operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Contains counts of vulnerability findings from image scans that run when
  # you create 			new Image Builder images, or build new versions of
  # existing images. The vulnerability counts are 			grouped by severity
  # level. The counts are aggregated across resources to create the 			final
  # tally for the account that owns them.
  class AccountAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the account that owns the aggregated resource findings.
    member account_id : ::String, "accountId"

    # Counts by severity level for medium severity and higher level
    # findings, plus a total 			for all of the findings.
    member severity_counts : AWS::Imagebuilder::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  # In addition to your infrastructure configuration, these settings provide
  # an extra 			layer of control over your build instances. You can also
  # specify commands to run on 			launch for all of your build instances.
  #
  # Image Builder does not automatically install the Systems Manager agent
  # on Windows instances. If your base 			image includes the Systems Manager
  # agent, then the AMI that you create will also include the 			agent. For
  # Linux instances, if the base image does not already include the Systems
  # Manager agent, 			Image Builder installs it. For Linux instances where
  # Image Builder installs the Systems Manager agent, you can 			choose
  # whether to keep it for the AMI that you create.
  class AdditionalInstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Systems Manager agent settings for your build instance. This
    # setting 			applies to Linux and macOS build instances only. Requests
    # that set it for a 			recipe with a Windows base image are rejected.
    member systems_manager_agent : AWS::Imagebuilder::SystemsManagerAgent, "systemsManagerAgent"

    # Use this property to provide commands or a command script to run when
    # you launch your 			build instance.
    #
    # The userDataOverride property replaces any commands that Image Builder
    # might have added to 			ensure that Systems Manager is installed on
    # your Linux build instance. If you override the user 			data, make sure
    # that you add commands to install Systems Manager, if it is not
    # pre-installed on 			your base image.
    #
    # **Note:**
    #
    # The user data is always base 64 encoded. For example, the following
    # commands are 				encoded as
    # 				`IyEvYmluL2Jhc2gKbWtkaXIgLXAgL3Zhci9iYi8KdG91Y2ggL3Zhcg==`:
    #
    # *#!/bin/bash*
    #
    # mkdir -p /var/bb/
    #
    # touch /var
    member user_data_override : ::String, "userDataOverride"

    define_shape_methods
  end

  # Details of an Amazon EC2 AMI.
  class Ami
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services Region of the Amazon EC2 AMI.
    member region : ::String, "region"

    # The AMI ID of the Amazon EC2 AMI.
    member image : ::String, "image"

    # The name of the Amazon EC2 AMI.
    member name : ::String, "name"

    # The description of the Amazon EC2 AMI. Minimum and maximum length are
    # in characters.
    member description : ::String, "description"

    # The state of the AMI, which includes the status and, if applicable,
    # 			the reason for that status.
    member state : AWS::Imagebuilder::ImageState, "state"

    # The account ID of the owner of the AMI.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  # Define and configure the output AMIs of the pipeline.
  class AmiDistributionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the output AMI. The name must include the 			`{{
    # imagebuilder:buildDate }}` dynamic tag so that each build 			produces
    # a uniquely named AMI. If you don't specify a name, Image Builder
    # 			names the output AMI with the image name followed by the build
    # timestamp, 			for example `my-image 2022-10-26T22-30-05.912619Z`.
    member name : ::String, "name"

    # The description to apply to the distributed AMI. Image Builder sets
    # this as the 			output AMI's description in each target Region and
    # account. If you 			don't specify a description, the AMI in the build
    # Region uses the 			image recipe's description, if the recipe has one.
    # Copies distributed 			to other Regions and accounts don't receive a
    # default 			description.
    member description : ::String, "description"

    # The Amazon Web Services account IDs to distribute the AMI to in this
    # Region. Each listed 			account receives its own copy of the output
    # AMI. If you don't specify 			accounts, Image Builder distributes the
    # AMI only to your own account.
    member target_account_ids : ::Array(::String), "targetAccountIds"

    # The tags to apply to AMIs distributed to this Region.
    member ami_tags : ::Hash(::String, ::String), "amiTags"

    # The Amazon Resource Name (ARN) that uniquely identifies the KMS key
    # used to encrypt the distributed image. 			This can be either the Key
    # ARN or the Alias ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*.
    member kms_key_id : ::String, "kmsKeyId"

    # Launch permissions can be used to configure which Amazon Web Services
    # accounts can use the AMI to 			launch instances.
    member launch_permission : AWS::Imagebuilder::LaunchPermissionConfiguration, "launchPermission"

    define_shape_methods
  end

  # Defines the rules by which an image pipeline is automatically disabled
  # when 			it fails. By default, if the schedule doesn't include an
  # auto-disable 			policy, Image Builder disables the pipeline after 5
  # consecutive failed scheduled 			builds.
  class AutoDisablePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The number of consecutive scheduled image pipeline executions that
    # must fail before Image Builder 			automatically disables the pipeline.
    member failure_count : ::Int32, "failureCount", required: true

    define_shape_methods
  end

  # Identifies the Amazon EC2 Auto Scaling group that Image Builder takes
  # the build instance from, 			and how long Image Builder waits when the
  # group has no instance available.
  class AutoScalingGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Auto Scaling group, in the same account and Amazon Web
    # Services Region as the 			infrastructure configuration. To specify a
    # group, you must have permissions to describe 			it.
    member name : ::String, "name", required: true

    # The number of seconds that Image Builder waits for an instance to
    # become available in the 			group before the build fails. If you set
    # this value to 0 or omit it, the build fails as 			soon as the group
    # has no instance available.
    member capacity_wait_timeout_seconds : ::Int32, "capacityWaitTimeoutSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::BuildType, BuildType,
    {UserInitiated, "USER_INITIATED", ""},
    {Scheduled, "SCHEDULED", ""},
    {Import, "IMPORT", ""},
    {ImportIso, "IMPORT_ISO", ""},
  )

  struct CallRateLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded the permitted request rate for the Amazon EC2 APIs
  # that Image Builder 			calls on your behalf. Retry with an increasing or
  # variable delay between 			requests.
  class CallRateLimitExceededException < ServiceError
    json_error CallRateLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class CancelImageCreationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image that you want to cancel
    # creation 			for.
    member image_build_version_arn : ::String, "imageBuildVersionArn", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelImageCreationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image whose creation this
    # request canceled.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  class CancelLifecycleExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the specific runtime instance of the image lifecycle to
    # cancel.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CancelLifecycleExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the lifecycle execution that the cancellation
    # 			request applies to. The cancellation completes asynchronously.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    define_shape_methods
  end

  struct ClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A generic client error. This error usually indicates that the request
  # 			failed a validation check, such as when a downstream service rejects
  # a 			configured value.
  class ClientException < ServiceError
    json_error ClientExceptionPayload, message: message, message_key: "message"
  end

  # A detailed view of a component.
  class Component
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the component.
    member arn : ::String, "arn"

    # The name of the component.
    member name : ::String, "name"

    # The version of the component.
    member version : ::String, "version"

    # The description of the component.
    member description : ::String, "description"

    # Describes what change has been made in this version of the component,
    # 			or what makes this version different from other versions of the
    # component.
    member change_description : ::String, "changeDescription"

    # The component type specifies whether Image Builder uses the component
    # to build the image or 			only to test it.
    member type_ : (AWS::Imagebuilder::ComponentType | ::String), "type", converter: AWS::Imagebuilder::Converters::ComponentType

    # The operating system platform of the component.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The operating system (OS) version supported by the component. If the
    # OS information is 			available, Image Builder performs a prefix match
    # against the base image OS version during image 			recipe creation.
    member supported_os_versions : ::Array(::String), "supportedOsVersions"

    # Describes the current status of the component.
    member state : AWS::Imagebuilder::ComponentState, "state"

    # Contains parameter details for each of the parameters that the
    # component document 			defined for the component.
    member parameters : ::Array(AWS::Imagebuilder::ComponentParameterDetail), "parameters"

    # The owner of the component. The value is your account ID for
    # components 			that you own, the sharing account's ID for shared
    # components, or 			`Amazon`, `ThirdParty`, or `AWSMarketplace`.
    member owner : ::String, "owner"

    # Component data contains the YAML document content for the component.
    member data : ::String, "data"

    # The KMS key identifier used to encrypt the component. This can be
    # either the Key ARN or the Alias ARN. For more information, see [Key
    # identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*.
    member kms_key_id : ::String, "kmsKeyId"

    # Indicates whether the component data is encrypted at rest. Image
    # Builder encrypts 			all component data at rest, so this value is
    # always `true`. This 			field is retained for backward compatibility.
    member encrypted : ::Bool, "encrypted"

    # The date that Image Builder created the component.
    member date_created : ::String, "dateCreated"

    # The tags that apply to the component.
    member tags : ::Hash(::String, ::String), "tags"

    # Contains the name of the publisher if this is a third-party component.
    # Otherwise, 			this property is empty.
    member publisher : ::String, "publisher"

    # Indicates whether component source is hidden from view in the console,
    # and from 			component detail results for API, CLI, or SDK operations.
    member obfuscate : ::Bool, "obfuscate", default: false

    # Contains product codes that are used for billing purposes for Amazon
    # Web Services Marketplace components.
    member product_codes : ::Array(AWS::Imagebuilder::ProductCodeListItem), "productCodes"

    define_shape_methods
  end

  # Configuration details of the component. You can specify each component
  # only 			once in a recipe, regardless of version. Components with a
  # status of 			`DEPRECATED` or `DISABLED` can't be added to new
  # 			recipes.
  class ComponentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the component. You can specify a
    # build version ARN, or a 			component version ARN whose version
    # segments can use `x` 			wildcards, for example `1.x.x`.
    member component_arn : ::String, "componentArn", required: true

    # A group of parameter settings that Image Builder uses to configure the
    # component for 			a specific recipe. You must supply a value for every
    # component parameter 			that has no default value, and you can only
    # supply parameters that the 			component defines.
    member parameters : ::Array(AWS::Imagebuilder::ComponentParameter), "parameters"

    define_shape_methods
  end

  # Contains details about the component that caused the image creation
  # process to 			fail. The details identify the first step that failed when
  # the component ran.
  class ComponentFailureContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the component build version that
    # failed.
    member component_arn : ::String, "componentArn"

    # The name of the phase in the component document where the failure
    # occurred, such 			as `build`, `validate`, or `test`.
    member phase_name : ::String, "phaseName"

    # The name of the step in the component document that failed.
    member step_name : ::String, "stepName"

    # The action that the failed step runs, for example `ExecuteBash`.
    member action : ::String, "action"

    # The error message from the step that failed. Image Builder truncates
    # messages that are 			longer than 1024 characters. The component log in
    # Amazon CloudWatch Logs contains 			the full output.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ComponentFormat, ComponentFormat,
    {Shell, "SHELL", ""},
  )

  # Contains a key/value pair that sets the named component parameter.
  class ComponentParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component parameter to set.
    member name : ::String, "name", required: true

    # **Required.**
    # Sets the value for the named component parameter.
    member value : ::Array(::String), "value", required: true

    define_shape_methods
  end

  # Defines a parameter that is used to provide configuration details for
  # the 			component.
  class ComponentParameterDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of this input parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of input this parameter provides. The currently supported
    # value is 			"string".
    member type_ : ::String, "type", required: true

    # The default value of this parameter if no input is provided.
    member default_value : ::Array(::String), "defaultValue"

    # Describes this parameter.
    member description : ::String, "description"

    define_shape_methods
  end

  # A group of fields that describe the current status of components.
  class ComponentState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the component. Components with a status of
    # 			`DEPRECATED` or `DISABLED` can't be added to new 			recipes.
    member status : (AWS::Imagebuilder::ComponentStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::ComponentStatus

    # Describes how or why the component changed state.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ComponentStatus, ComponentStatus,
    {Deprecated, "DEPRECATED", ""},
    {Disabled, "DISABLED", ""},
    {Active, "ACTIVE", ""},
  )

  # A high-level summary of a component.
  class ComponentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the component.
    member arn : ::String, "arn"

    # The name of the component.
    member name : ::String, "name"

    # The version of the component.
    member version : ::String, "version"

    # The operating system platform of the component.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The operating system (OS) version that the component supports. If the
    # OS information 			is available, Image Builder performs a prefix match
    # against the base image OS version during 			image recipe creation.
    member supported_os_versions : ::Array(::String), "supportedOsVersions"

    # Describes the current status of the component.
    member state : AWS::Imagebuilder::ComponentState, "state"

    # The component type specifies whether Image Builder uses the component
    # to build the image or 			only to test it.
    member type_ : (AWS::Imagebuilder::ComponentType | ::String), "type", converter: AWS::Imagebuilder::Converters::ComponentType

    # The owner of the component. The value is your account ID for
    # components 			that you own, the sharing account's ID for shared
    # components, or 			`Amazon`, `ThirdParty`, or `AWSMarketplace`.
    member owner : ::String, "owner"

    # The description of the component.
    member description : ::String, "description"

    # The change description for this version of the component.
    member change_description : ::String, "changeDescription"

    # The date that Image Builder created this version of the component.
    member date_created : ::String, "dateCreated"

    # The tags that apply to the component.
    member tags : ::Hash(::String, ::String), "tags"

    # Contains the name of the publisher if this is a third-party component.
    # Otherwise, 			this property is empty.
    member publisher : ::String, "publisher"

    # Indicates whether component source is hidden from view in the console,
    # and from 			component detail results for API, CLI, or SDK operations.
    member obfuscate : ::Bool, "obfuscate", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ComponentType, ComponentType,
    {Build, "BUILD", ""},
    {Test, "TEST", ""},
  )

  # The defining characteristics of a specific version of a component.
  class ComponentVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the component.
    #
    # **Note:**
    #
    # Semantic versioning is included in each object's Amazon Resource Name
    # (ARN), 	at the level that applies to that object as follows:
    #
    # - Versionless ARNs and Name ARNs do not include specific values in any
    #   of the nodes. The nodes are either left off entirely, or they are
    #   specified as wildcards, for example: x.x.x.
    # - Version ARNs have only the first three nodes: ..
    # - Build version ARNs have all four nodes, and point to a specific
    #   build for a specific version of an object.
    member arn : ::String, "arn"

    # The name of the component.
    member name : ::String, "name"

    # The semantic version of the component.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    member version : ::String, "version"

    # The description of the component.
    member description : ::String, "description"

    # The platform of the component.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The operating system (OS) version supported by the component. If OS
    # information is 			available, Image Builder performs a prefix match
    # against the base image OS version during image 			recipe creation.
    member supported_os_versions : ::Array(::String), "supportedOsVersions"

    # The type of the component denotes whether the component is used to
    # build the image or 			only to test it.
    member type_ : (AWS::Imagebuilder::ComponentType | ::String), "type", converter: AWS::Imagebuilder::Converters::ComponentType

    # The owner of the component. The value is your account ID for
    # components 			that you own, the sharing account's ID for shared
    # components, or 			`Amazon`, `ThirdParty`, or `AWSMarketplace`.
    member owner : ::String, "owner"

    # The date that the component was created.
    member date_created : ::String, "dateCreated"

    # Describes the current status of the component version.
    member status : (AWS::Imagebuilder::ComponentStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::ComponentStatus

    # Contains product codes that are used for billing purposes for Amazon
    # Web Services Marketplace components.
    member product_codes : ::Array(AWS::Imagebuilder::ProductCodeListItem), "productCodes"

    define_shape_methods
  end

  # Details of the container images that are output resources of an image
  # build 			in a given Amazon Web Services Region: the Region, and the URIs
  # of the container 			images.
  class Container
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Containers and container images are Region-specific. This is the
    # Region context for 			the container.
    member region : ::String, "region"

    # A list of URIs for containers created in the context Region.
    member image_uris : ::Array(::String), "imageUris"

    define_shape_methods
  end

  # Defines how the output container image is distributed in a specific
  # 			Amazon Web Services Region: the target repository, the image tags to
  # apply to the 			distributed image, and an optional description.
  class ContainerDistributionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination repository for the container distribution
    # configuration.
    member target_repository : AWS::Imagebuilder::TargetContainerRepository, "targetRepository", required: true

    # The description of the container distribution configuration.
    member description : ::String, "description"

    # Tags that Image Builder applies to the distributed container image in
    # the target 			repository. These are repository image tags, not
    # resource tags.
    member container_tags : ::Array(::String), "containerTags"

    define_shape_methods
  end

  # Defines how Image Builder builds and tests a container image: the base
  # image, 			components to apply, the Dockerfile template, the build and
  # test instance 			configuration, and the target repository for the output
  # image.
  class ContainerRecipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the container recipe.
    #
    # **Note:**
    #
    # Semantic versioning is included in each object's Amazon Resource Name
    # (ARN), 	at the level that applies to that object as follows:
    #
    # - Versionless ARNs and Name ARNs do not include specific values in any
    #   of the nodes. The nodes are either left off entirely, or they are
    #   specified as wildcards, for example: x.x.x.
    # - Version ARNs have only the first three nodes: ..
    # - Build version ARNs have all four nodes, and point to a specific
    #   build for a specific version of an object.
    member arn : ::String, "arn"

    # Specifies the type of container, such as Docker.
    member container_type : (AWS::Imagebuilder::ContainerType | ::String), "containerType", converter: AWS::Imagebuilder::Converters::ContainerType

    # The name of the container recipe.
    member name : ::String, "name"

    # The description of the container recipe.
    member description : ::String, "description"

    # The system platform for the container. Container recipes support only
    # the 			Linux and Windows platforms.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The owner of the container recipe.
    member owner : ::String, "owner"

    # The semantic version of the container recipe.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    member version : ::String, "version"

    # Build and test components that are included in the container recipe.
    # 			A recipe can contain a maximum of 20 build and test components
    # 			in any combination, by default. This maximum is an adjustable
    # quota. For more information, see 			[EC2 Image Builder endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/imagebuilder.html)
    # 			in the *Amazon Web Services General Reference*.
    member components : ::Array(AWS::Imagebuilder::ComponentConfiguration), "components"

    # A group of options that can be used to configure an instance for
    # building and testing 			container images.
    member instance_configuration : AWS::Imagebuilder::InstanceConfiguration, "instanceConfiguration"

    # The Dockerfile template that Image Builder uses to build the container
    # image. The 			template can include contextual variables that Image
    # Builder replaces with build 			information at build time. For the
    # contextual variables that the template 			can include, see [Create
    # 				a new version of a container
    # recipe](https://docs.aws.amazon.com/imagebuilder/latest/userguide/create-container-recipes.html)
    # in the 			*EC2 Image Builder User Guide*.
    member dockerfile_template_data : ::String, "dockerfileTemplateData"

    # The KMS key that Image Builder uses to encrypt the recipe's Dockerfile
    # template 			data at rest. This can be either the Key ARN or the Alias
    # ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*. If you don't
    # specify a key, Image Builder 			encrypts the template data with a KMS
    # key that Image Builder owns. This key 			isn't used to encrypt the
    # output container image.
    member kms_key_id : ::String, "kmsKeyId"

    # Specifies whether the recipe's Dockerfile template data is encrypted
    # at 			rest. Image Builder encrypts all Dockerfile template data at
    # rest, so this value is 			always `true`. This field is retained for
    # backward compatibility, 			and doesn't describe encryption of the
    # output container image.
    member encrypted : ::Bool, "encrypted"

    # The base image for customizations specified in the container recipe.
    # This can 			contain an Image Builder image resource ARN or a container
    # image URI, for example 			`amazonlinux:latest`.
    member parent_image : ::String, "parentImage"

    # The date when this container recipe was created.
    member date_created : ::String, "dateCreated"

    # Tags that are attached to the container recipe.
    member tags : ::Hash(::String, ::String), "tags"

    # The working directory for use during build and test workflows.
    member working_directory : ::String, "workingDirectory"

    # The destination repository for the container image.
    member target_repository : AWS::Imagebuilder::TargetContainerRepository, "targetRepository"

    define_shape_methods
  end

  # A summary of a container recipe.
  class ContainerRecipeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the container recipe.
    member arn : ::String, "arn"

    # Specifies the type of container, such as "Docker".
    member container_type : (AWS::Imagebuilder::ContainerType | ::String), "containerType", converter: AWS::Imagebuilder::Converters::ContainerType

    # The name of the container recipe.
    member name : ::String, "name"

    # The system platform for the container. Container recipes support only
    # the 			Linux and Windows platforms.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The owner of the container recipe.
    member owner : ::String, "owner"

    # The base image for the container recipe.
    member parent_image : ::String, "parentImage"

    # The date when this container recipe was created.
    member date_created : ::String, "dateCreated"

    # The base image for a container build and test instance. This can
    # contain an AMI ID 		or it can specify an Amazon Web Services Systems
    # Manager (SSM) Parameter Store Parameter, prefixed by `ssm:`,
    # 		followed by the parameter name or ARN.
    #
    # If not specified, Image Builder uses the appropriate ECS-optimized AMI
    # as a base image.
    member instance_image : ::String, "instanceImage"

    # Tags that are attached to the container recipe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ContainerRepositoryService, ContainerRepositoryService,
    {Ecr, "ECR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ContainerType, ContainerType,
    {Docker, "DOCKER", ""},
  )

  class CreateComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component. Image Builder generates the component ARN
    # from a 			normalized form of the name, so names that differ only in
    # case, spaces, or 			underscores count as the same name. If a component
    # with the same name and 			semantic version already exists in your
    # account in the same Amazon Web Services Region, 			the request creates
    # a new build version for it. If the content is also 			identical to the
    # latest build version, the request fails because the 			component
    # already exists.
    member name : ::String, "name", required: true

    # **Required.**
    # The semantic version of the component. This version follows the
    # semantic version 			syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # Describes the contents of the component.
    member description : ::String, "description"

    # The change description of the component. Describes what change has
    # been made in this 			version, or what makes this version different
    # from other versions of the 			component.
    member change_description : ::String, "changeDescription"

    # **Required.**
    # The operating system platform of the component.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform, required: true

    # The operating system (OS) version supported by the component. If the
    # OS information is 			available, a prefix match is performed against
    # the base image OS version during image 			recipe creation.
    member supported_os_versions : ::Array(::String), "supportedOsVersions"

    # Component `data` contains inline YAML document content for the
    # component. 			Alternatively, you can specify the `uri` of a YAML
    # document file stored in 			Amazon S3. However, you cannot specify both
    # properties.
    member data : ::String, "data"

    # The `uri` of a YAML component document file. This must be an S3 URL
    # 				(`s3://bucket/key`), and you must have permission to access the
    # 			S3 bucket it points to. If you use Amazon S3, you can specify
    # component content up to your 			service quota for component size,
    # which is 64 KB by default.
    #
    # Alternatively, you can specify the YAML document inline, using the
    # component 				`data` property. You cannot specify both properties.
    member uri : ::String, "uri"

    # The Amazon Resource Name (ARN) that uniquely identifies the KMS key
    # used to encrypt this component. 			This can be either the Key ARN or
    # the Alias ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*. If you don't
    # specify a key, Image Builder encrypts the 			component data with a KMS
    # key that Image Builder owns.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags that apply to the component.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the component that the request
    # created.
    member component_build_version_arn : ::String, "componentBuildVersionArn"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class CreateContainerRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of container to create.
    member container_type : (AWS::Imagebuilder::ContainerType | ::String), "containerType", converter: AWS::Imagebuilder::Converters::ContainerType, required: true

    # **Required.**
    # The name of the container recipe. The recipe name, combined with the
    # 			semantic version, must be unique to your account in each Amazon Web
    # Services Region. 			Image Builder generates the container recipe ARN
    # from a normalized form of the 			name, so names that differ only in
    # case, spaces, or underscores count as 			the same name.
    member name : ::String, "name", required: true

    # The description of the container recipe.
    member description : ::String, "description"

    # **Required.**
    # The semantic version of the container recipe. This version follows the
    # semantic 			version syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # The components included in the container recipe. You can specify each
    # 			component only one time in a recipe.
    member components : ::Array(AWS::Imagebuilder::ComponentConfiguration), "components"

    # A group of options that can be used to configure an instance for
    # building and testing 			container images.
    member instance_configuration : AWS::Imagebuilder::InstanceConfiguration, "instanceConfiguration"

    # The Dockerfile template used to build your image, as an inline data
    # blob. 			You must specify exactly one of the `dockerfileTemplateData`
    # or 			`dockerfileTemplateUri` properties. For the contextual variables
    # 			that the template can include, see [Create 				a new version of a
    # container
    # recipe](https://docs.aws.amazon.com/imagebuilder/latest/userguide/create-container-recipes.html)
    # in the 			*EC2 Image Builder User Guide*.
    member dockerfile_template_data : ::String, "dockerfileTemplateData"

    # The Amazon S3 URI for the Dockerfile template that is used to build
    # your container 			image. You must have permission to read the object.
    # Image Builder reads the object 			once, when it creates the recipe,
    # and stores its content in the recipe. 			Later changes to the S3
    # object don't affect the recipe. You must specify 			exactly one of the
    # `dockerfileTemplateData` or 			`dockerfileTemplateUri` properties.
    member dockerfile_template_uri : ::String, "dockerfileTemplateUri"

    # Specifies the operating system platform when you use a custom base
    # image. 			Container recipes support only the Linux and Windows
    # platforms.
    member platform_override : (AWS::Imagebuilder::Platform | ::String), "platformOverride", converter: AWS::Imagebuilder::Converters::Platform

    # Specifies the operating system version for the base image. Use this
    # property 			only when the base image is a container image from a
    # registry. When the base 			image is an Image Builder image, the
    # operating system version comes from the parent 			image.
    member image_os_version_override : ::String, "imageOsVersionOverride"

    # **Required.**
    # The base image for the container recipe. This can be an Image Builder
    # image resource 			ARN or a container image URI from a registry, for
    # example 			`amazonlinux:latest`.
    member parent_image : ::String, "parentImage", required: true

    # Tags that are attached to the container recipe.
    member tags : ::Hash(::String, ::String), "tags"

    # The working directory for use during build and test workflows.
    member working_directory : ::String, "workingDirectory"

    # **Required.**
    # The destination repository for the container image. The Amazon ECR
    # repository 			must already exist in the Amazon Web Services Region
    # where the build runs.
    member target_repository : AWS::Imagebuilder::TargetContainerRepository, "targetRepository", required: true

    # The Amazon Resource Name (ARN) that uniquely identifies which KMS key
    # is used to encrypt the Dockerfile 			template. This can be either the
    # Key ARN or the Alias ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*.
    member kms_key_id : ::String, "kmsKeyId"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContainerRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # Returns the Amazon Resource Name (ARN) of the container recipe that
    # the request 			created.
    member container_recipe_arn : ::String, "containerRecipeArn"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class CreateDistributionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the distribution configuration. Distribution configuration
    # 			names must be unique to your account in each Amazon Web Services
    # Region. Image Builder generates 			the distribution configuration ARN
    # from a normalized form of the name, so 			names that differ only in
    # case, spaces, or underscores count as the same 			name.
    member name : ::String, "name", required: true

    # The description of the distribution configuration.
    member description : ::String, "description"

    # **Required.**
    # The distribution settings for the configuration. Each entry defines
    # how 			output images are distributed in one target Amazon Web Services
    # Region. A Region can 			appear at most once in the list.
    member distributions : ::Array(AWS::Imagebuilder::Distribution), "distributions", required: true

    # The tags of the distribution configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDistributionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # was created by 			this request.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    define_shape_methods
  end

  class CreateImagePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the image pipeline. Pipeline names must be unique to your
    # 			account in each Amazon Web Services Region. Image Builder generates
    # the pipeline ARN from a 			normalized form of the name, so names that
    # differ only in case, spaces, or 			underscores count as the same name.
    member name : ::String, "name", required: true

    # The description of the image pipeline.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the image recipe that configures
    # 			images created by this image pipeline. You must specify either this
    # property 			or `containerRecipeArn`, but not both.
    member image_recipe_arn : ::String, "imageRecipeArn"

    # The Amazon Resource Name (ARN) of the container recipe that is used to
    # configure 			images created by this container pipeline. You must
    # specify either this 			property or `imageRecipeArn`, but not both.
    member container_recipe_arn : ::String, "containerRecipeArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that 			builds images created by this image pipeline.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", required: true

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # configures and 			distributes images created by this image pipeline.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    # Specifies the test settings that Image Builder applies to images that
    # this 			pipeline creates. If you don't provide test settings, Image
    # Builder stores a default 			configuration with image tests enabled.
    member image_tests_configuration : AWS::Imagebuilder::ImageTestsConfiguration, "imageTestsConfiguration"

    # Specifies whether to collect additional information about the image
    # being created, including the operating 			system (OS) version and
    # package list. Defaults to `true`.
    member enhanced_image_metadata_enabled : ::Bool, "enhancedImageMetadataEnabled"

    # The schedule of the image pipeline. If you don't provide a schedule,
    # the 			pipeline runs only when you call
    # 			StartImagePipelineExecution.
    member schedule : AWS::Imagebuilder::Schedule, "schedule"

    # The status of the image pipeline. If you don't specify a status, it
    # 			defaults to `ENABLED`. A disabled pipeline doesn't run on its
    # 			schedule, but you can still start builds manually.
    member status : (AWS::Imagebuilder::PipelineStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::PipelineStatus

    # The tags of the image pipeline.
    member tags : ::Hash(::String, ::String), "tags"

    # The tags that Image Builder applies to the Image Builder image
    # resource that this 			pipeline's scheduled executions create. These
    # tags don't apply to the 			output AMI. To tag output AMIs, use
    # `amiTags` in the 			pipeline's distribution configuration.
    member image_tags : ::Hash(::String, ::String), "imageTags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # The settings that determine whether and how Amazon Inspector scans the
    # images that 			this pipeline creates.
    member image_scanning_configuration : AWS::Imagebuilder::ImageScanningConfiguration, "imageScanningConfiguration"

    # The array of workflow configuration objects for builds that this
    # pipeline 			starts. If you specify workflows, they replace the default
    # workflows that 			Image Builder otherwise runs for the pipeline's
    # builds. For example, if your 			list doesn't include a test workflow,
    # the pipeline's builds 			don't run one. You must also specify
    # `executionRole` when 			you provide workflows.
    member workflows : ::Array(AWS::Imagebuilder::WorkflowConfiguration), "workflows"

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants 			Image Builder access to perform workflow actions.
    member execution_role : ::String, "executionRole"

    # Specifies the logging configuration for the image pipeline. Use this
    # 			to define custom CloudWatch Logs log groups for your pipeline
    # execution 			logs and image build logs. The service manages log groups
    # with names 			starting with `/aws/imagebuilder/` using the
    # service-linked 			role. For custom log group names outside of this
    # prefix, you must also 			provide an `executionRole`.
    member logging_configuration : AWS::Imagebuilder::PipelineLoggingConfiguration, "loggingConfiguration"

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateImagePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image pipeline that was created
    # by this 			request.
    member image_pipeline_arn : ::String, "imagePipelineArn"

    define_shape_methods
  end

  class CreateImageRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the image recipe. The recipe name, combined with the
    # semantic 			version, must be unique to your account in each Amazon Web
    # Services Region. Image Builder 			generates the image recipe ARN from
    # a normalized form of the name, so 			names that differ only in case,
    # spaces, or underscores count as the same 			name.
    member name : ::String, "name", required: true

    # The description of the image recipe.
    member description : ::String, "description"

    # **Required.**
    # The semantic version of the image recipe. This version follows the
    # semantic version 			syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # The components included in the image recipe. Components are optional.
    # A 			recipe with no components bakes the base image without additional
    # 			customization. You can 			specify each component only one time in a
    # recipe. Components with a status 			of `DEPRECATED` or `DISABLED`
    # can't be added to 			new recipes.
    member components : ::Array(AWS::Imagebuilder::ComponentConfiguration), "components"

    # **Required.**
    # The base image for customizations specified in the image recipe. You
    # can specify the 			parent image using one of the following options:
    #
    # - AMI ID
    # - Image Builder image Amazon Resource Name (ARN)
    # - Amazon Web Services Systems Manager (SSM) Parameter Store Parameter,
    #   prefixed by `ssm:`, followed by the parameter name or ARN.
    # - Amazon Web Services Marketplace product ID
    #
    # If you enter an AMI ID or an SSM parameter that contains the AMI ID,
    # you must have access 			to the AMI. The AMI must also be in the Region
    # where you're creating 			the recipe.
    member parent_image : ::String, "parentImage", required: true

    # The block device mappings that Image Builder applies to the build
    # instance and the 			output AMI. For example, you can override the size
    # of the base image's 			root volume or attach additional EBS volumes.
    member block_device_mappings : ::Array(AWS::Imagebuilder::InstanceBlockDeviceMapping), "blockDeviceMappings"

    # The tags of the image recipe.
    member tags : ::Hash(::String, ::String), "tags"

    # The working directory used during build and test workflows. If you
    # 			don't specify a working directory, Image Builder uses `/tmp` for
    # 			Linux and macOS build instances, and `C:/` for Windows build
    # 			instances.
    member working_directory : ::String, "workingDirectory"

    # The additional settings and launch scripts for your build instances.
    member additional_instance_configuration : AWS::Imagebuilder::AdditionalInstanceConfiguration, "additionalInstanceConfiguration"

    # Tags that are applied to the AMI that Image Builder creates during the
    # Build phase 			prior to image distribution.
    member ami_tags : ::Hash(::String, ::String), "amiTags"

    # The AMI watermark names to attach to the output AMI from this recipe.
    # 			AMI watermarks are lineage markers. They automatically propagate to
    # 			derivative AMIs when the source AMI is copied or distributed across
    # 			Regions or accounts.
    #
    # **Note:**
    #
    # AMI watermarks are supported only for image recipes. AMIs with
    # 				watermarks cannot be made public.
    member ami_watermarks : ::Array(::String), "amiWatermarks"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateImageRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image recipe that was created by
    # this 			request.
    member image_recipe_arn : ::String, "imageRecipeArn"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class CreateImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the image recipe that defines how
    # images are 			configured, tested, and assessed. You must specify
    # either this property or 			`containerRecipeArn`, but not both.
    member image_recipe_arn : ::String, "imageRecipeArn"

    # The Amazon Resource Name (ARN) of the container recipe that defines
    # how images are 			configured and tested. You must specify either this
    # property or 			`imageRecipeArn`, but not both.
    member container_recipe_arn : ::String, "containerRecipeArn"

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # defines and 			configures the outputs of the image build. If you don't
    # specify a 			distribution configuration, Image Builder creates the
    # output image only in the 			account and Amazon Web Services Region
    # where the build runs.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that defines the 			environment in which your image will be built and
    # tested.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", required: true

    # Settings that determine whether Image Builder runs tests on the image
    # after 			building it. Image tests are enabled by default.
    member image_tests_configuration : AWS::Imagebuilder::ImageTestsConfiguration, "imageTestsConfiguration"

    # Specifies whether to collect additional information about the image
    # being created, including the operating 			system (OS) version and
    # package list. Defaults to `true`.
    member enhanced_image_metadata_enabled : ::Bool, "enhancedImageMetadataEnabled"

    # The tags of the image.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # The settings that determine whether and how Amazon Inspector scans the
    # image 			for vulnerabilities.
    member image_scanning_configuration : AWS::Imagebuilder::ImageScanningConfiguration, "imageScanningConfiguration"

    # The array of workflow configuration objects for the build. If you
    # specify 			workflows, they replace the default workflows that Image
    # Builder otherwise runs for 			the build, and you must also provide an
    # `executionRole`.
    member workflows : ::Array(AWS::Imagebuilder::WorkflowConfiguration), "workflows"

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants 			Image Builder access to perform workflow actions. This
    # property is required if you 			specify `workflows`. If you don't
    # provide a role, Image Builder uses the 			Image Builder service-linked
    # role in your account, and creates it if it doesn't 			exist.
    member execution_role : ::String, "executionRole"

    # The CloudWatch Logs log group where Image Builder sends the image
    # build logs. If 			you specify a log group name outside of the
    # `/aws/imagebuilder/` 			namespace, you must also provide an
    # `executionRole` that has 			permission to write to that log group.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image that the request created.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class CreateInfrastructureConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the infrastructure configuration. Infrastructure
    # configuration 			names must be unique to your account in each Amazon
    # Web Services Region. Image Builder generates 			the infrastructure
    # configuration ARN from a normalized form of the name, so 			names that
    # differ only in case, spaces, or underscores count as the same 			name.
    member name : ::String, "name", required: true

    # The description of the infrastructure configuration.
    member description : ::String, "description"

    # The instance types of the infrastructure configuration. You can
    # specify one or more 			instance types to use for this build. Image
    # Builder picks one of these instance types 			based on availability. If
    # you don't specify instance types, Image Builder selects 			compatible
    # instance types automatically. If you specify a Dedicated Host,
    # 			Image Builder uses only instance types that the host supports.
    member instance_types : ::Array(::String), "instanceTypes"

    # **Required.**
    # The instance profile to associate with the instance used to customize
    # your Amazon EC2 			AMI. The instance profile must exist in your
    # account.
    member instance_profile_name : ::String, "instanceProfileName", required: true

    # The security group IDs to associate with the instance used to
    # customize your Amazon EC2 			AMI.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The subnet ID in which to place the instance used to customize your
    # Amazon EC2 			AMI. If you specify `subnetId`, you must also specify
    # one or 			more security group IDs in `securityGroupIds`. Otherwise,
    # the 			request fails.
    member subnet_id : ::String, "subnetId"

    # The logging configuration of the infrastructure configuration. When
    # you 			configure S3 logs, Image Builder writes logs from the build and
    # test process to the 			specified bucket under the key prefix.
    member logging : AWS::Imagebuilder::Logging, "logging"

    # The key pair of the infrastructure configuration. You can use this to
    # log on to and 			debug the instance used to create your image.
    member key_pair : ::String, "keyPair"

    # Specifies whether to terminate the instance on failure. Set to
    # 			false if you want Image Builder to retain the instance used to
    # configure your AMI if the build or 			test phase of your workflow
    # fails. Defaults to `true`.
    member terminate_instance_on_failure : ::Bool, "terminateInstanceOnFailure"

    # Specifies whether Image Builder terminates build and test instances
    # when image creation 			ends without a failure (success, cancellation,
    # or expiration). Defaults to 			`true`.
    member terminate_instance_on_completion : ::Bool, "terminateInstanceOnCompletion"

    # The Amazon Resource Name (ARN) of the SNS topic to which Image Builder
    # sends image build event notifications. 			Specify a standard topic.
    # Image Builder doesn't support FIFO topics. 			Image Builder validates
    # the topic when you create or update the configuration. You 			must
    # have permission to publish to the topic.
    #
    # **Note:**
    #
    # EC2 Image Builder can't send notifications to SNS topics that are
    # encrypted using keys 				from other accounts. If your SNS topic is
    # encrypted, the key must be owned by the 				same account that owns
    # your Image Builder resources.
    member sns_topic_arn : ::String, "snsTopicArn"

    # The metadata tags to assign to the Amazon EC2 instance that Image
    # Builder launches during 			the build process. Tags are formatted as
    # key value pairs. Tag keys can't 			begin with `aws:` or match one of
    # the following reserved keys: `CreatedBy`, 			`Ec2ImageBuilderArn`,
    # `Name`, or 			`Tags`.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The instance metadata service (IMDS) settings that Image Builder
    # applies to the EC2 			build and test instances it launches during
    # image creation. If you don't 			set these options, the EC2 launch
    # defaults for the instance apply. For more 			information about
    # instance metadata options, see one of the following 			links:
    #
    # - [Configure the instance metadata
    #   options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html)
    #   in the *Amazon EC2 User Guide* for Linux instances.
    # - [Configure the instance metadata
    #   options](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/configuring-instance-metadata-options.html)
    #   in the *Amazon EC2 Windows Guide* for Windows instances.
    member instance_metadata_options : AWS::Imagebuilder::InstanceMetadataOptions, "instanceMetadataOptions"

    # The metadata tags to assign to the infrastructure configuration
    # resource that Image Builder 			creates as output. Tags are formatted
    # as key value pairs.
    member tags : ::Hash(::String, ::String), "tags"

    # The instance placement settings that define where the build and test
    # 			instances that Image Builder launches during image creation run.
    # These settings 			don't affect instances that you launch from the
    # output image.
    member placement : AWS::Imagebuilder::Placement, "placement"

    # The Amazon EC2 Auto Scaling group that Image Builder takes the build
    # instance from, instead of 			launching a new instance. This applies
    # only to the build phase.
    #
    # To use this feature, the execution role for the build must have
    # permissions to 			describe the Auto Scaling group, tag the instance
    # while it's still in the group, and 			detach it from the group. For
    # more information, see [Build on an 				instance from an Auto Scaling
    # group](https://docs.aws.amazon.com/imagebuilder/latest/userguide/infra-config-parent-instance.html)
    # in the *EC2 Image Builder User 				Guide*.
    member parent_instance : AWS::Imagebuilder::ParentInstanceConfiguration, "parentInstance"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateInfrastructureConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that was created by 			this request.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn"

    define_shape_methods
  end

  class CreateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the lifecycle policy to create. Policy names must be
    # unique to 			your account in each Amazon Web Services Region. Image
    # Builder generates the policy ARN from a 			normalized form of the
    # name, so names that differ only in case, spaces, or 			underscores
    # count as the same name. You can't change the name after 			creation.
    member name : ::String, "name", required: true

    # Optional description for the lifecycle policy.
    member description : ::String, "description"

    # Indicates whether the lifecycle policy resource is enabled. If you
    # don't 			specify a status, it defaults to `ENABLED`. Only enabled
    # policies 			run on their schedule.
    member status : (AWS::Imagebuilder::LifecyclePolicyStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecyclePolicyStatus

    # **Required.**
    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants Image Builder access to run 			lifecycle actions. You must
    # have permission to pass the role, and the 			role's trust policy must
    # allow the Image Builder service principal to assume it.
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The type of Image Builder resource that the lifecycle policy applies
    # to. The resource 			type determines the allowed rule actions: policies
    # for AMI-based Image Builder images 			support `DELETE`, `DEPRECATE`,
    # and 			`DISABLE`, and policies for container-based Image Builder
    # images support 			only `DELETE`. You can't 			change the resource type
    # after creation.
    member resource_type : (AWS::Imagebuilder::LifecyclePolicyResourceType | ::String), "resourceType", converter: AWS::Imagebuilder::Converters::LifecyclePolicyResourceType, required: true

    # **Required.**
    # Configuration details for the lifecycle policy rules. A policy can
    # contain 			at most one rule per action type: one `DELETE`, one
    # 			`DEPRECATE`, and one `DISABLE`.
    member policy_details : ::Array(AWS::Imagebuilder::LifecyclePolicyDetail), "policyDetails", required: true

    # **Required.**
    # Selection criteria for the resources that the lifecycle policy applies
    # to. 			You must specify exactly one selection criteria: either recipes
    # or a tag 			map, not both.
    member resource_selection : AWS::Imagebuilder::LifecyclePolicyResourceSelection, "resourceSelection", required: true

    # Tags to apply to the lifecycle policy resource.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the lifecycle policy that the
    # request created.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn"

    define_shape_methods
  end

  class CreateWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow to create. Image Builder generates the
    # workflow ARN from a 			normalized form of the name, so names that
    # differ only in case, spaces, or 			underscores count as the same name.
    # If a workflow with the same name and 			semantic version already
    # exists in your account in the same Amazon Web Services Region, 			the
    # request creates a new build version for it. If the content is also
    # 			identical to the latest build version, the request fails because
    # the 			workflow already exists.
    member name : ::String, "name", required: true

    # **Required.**
    # The semantic version of this workflow resource. The semantic version
    # syntax 			adheres to the following rules.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # Describes the workflow.
    member description : ::String, "description"

    # Describes what change has been made in this version of the workflow,
    # or 			what makes this version different from other versions of the
    # workflow.
    member change_description : ::String, "changeDescription"

    # The UTF-8 encoded YAML document content for the workflow, up to
    # 			16,000 characters. For larger documents, store the document in
    # Amazon S3 and specify 			the `uri` property instead. You must specify
    # exactly one of the 			`data` or `uri` properties.
    member data : ::String, "data"

    # The `uri` of a YAML workflow document file stored in Amazon S3. This
    # must 			be an S3 URL (`s3://bucket/key`), and you must have permission
    # to 			access the S3 bucket it points to. A workflow document that you
    # provide from 			Amazon S3 can be up to your service quota for workflow
    # size.
    #
    # Alternatively, you can specify the YAML document inline, using the
    # workflow 			`data` property. You must specify exactly one of the
    # `data` 			or `uri` properties.
    member uri : ::String, "uri"

    # The Amazon Resource Name (ARN) that uniquely identifies the KMS key
    # used to encrypt this workflow resource. 			This can be either the Key
    # ARN or the Alias ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*. If you don't
    # specify a key, Image Builder encrypts the workflow 			document with a
    # KMS key that Image Builder owns.
    member kms_key_id : ::String, "kmsKeyId"

    # Tags that apply to the workflow resource.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # **Required.**
    # The image creation stage that this workflow applies to. Image Builder
    # validates the 			workflow document steps against the stage you
    # specify.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType, required: true

    # Validates the required permissions and request parameters without
    # performing the operation. If validation succeeds, the operation
    # returns a `DryRunOperationException` error response.
    member dry_run : ::Bool, "dryRun"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the workflow resource that the
    # request created.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  # A CVSS score for the vulnerability, as published by the vulnerability
  # 			source. Sources include the National Vulnerability Database (NVD) and
  # the 			operating system vendor's security feed. A finding can include
  # CVSS scores 			from multiple sources and CVSS versions.
  class CvssScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CVSS base score.
    member base_score : ::Float64, "baseScore", converter: AWS::JSON::Float64Converter

    # The vector string of the CVSS score.
    member scoring_vector : ::String, "scoringVector"

    # The CVSS version that generated the score.
    member version : ::String, "version"

    # The source of the CVSS score.
    member source : ::String, "source"

    define_shape_methods
  end

  # Details about an adjustment that Amazon Inspector made to the CVSS score
  # for a finding.
  class CvssScoreAdjustment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The metric that Amazon Inspector used to adjust the CVSS score.
    member metric : ::String, "metric"

    # The reason for the CVSS score adjustment.
    member reason : ::String, "reason"

    define_shape_methods
  end

  # Details about the source of the score, and the factors that determined
  # the adjustments 			to create the final score.
  class CvssScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source for the CVSS score.
    member score_source : ::String, "scoreSource"

    # The source of the CVSS data that the Amazon Inspector score for the
    # finding is based 			on, for example NVD or a vendor security feed.
    member cvss_source : ::String, "cvssSource"

    # The CVSS version that generated the score.
    member version : ::String, "version"

    # The CVSS score.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # A vector that measures the severity of the vulnerability.
    member scoring_vector : ::String, "scoringVector"

    # The adjustments that Amazon Inspector applied to the base CVSS score
    # to produce its own 			score for the finding. The list is empty when
    # Amazon Inspector made no 			adjustments.
    member adjustments : ::Array(AWS::Imagebuilder::CvssScoreAdjustment), "adjustments"

    define_shape_methods
  end

  class DeleteComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the component build version to
    # delete.
    member component_build_version_arn : ::String, "componentBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "componentBuildVersionArn"}

    define_shape_methods
  end

  class DeleteComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the component build version that
    # this request deleted.
    member component_build_version_arn : ::String, "componentBuildVersionArn"

    define_shape_methods
  end

  class DeleteContainerRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the container recipe to delete.
    member container_recipe_arn : ::String, "containerRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "containerRecipeArn"}

    define_shape_methods
  end

  class DeleteContainerRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the container recipe that was
    # deleted.
    member container_recipe_arn : ::String, "containerRecipeArn"

    define_shape_methods
  end

  class DeleteDistributionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the distribution configuration to
    # delete.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "distributionConfigurationArn"}

    define_shape_methods
  end

  class DeleteDistributionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # was 			deleted.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    define_shape_methods
  end

  class DeleteImagePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image pipeline to delete.
    member image_pipeline_arn : ::String, "imagePipelineArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imagePipelineArn"}

    define_shape_methods
  end

  class DeleteImagePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the image pipeline that was deleted.
    member image_pipeline_arn : ::String, "imagePipelineArn"

    define_shape_methods
  end

  class DeleteImageRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image recipe to delete.
    member image_recipe_arn : ::String, "imageRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageRecipeArn"}

    define_shape_methods
  end

  class DeleteImageRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the image recipe that was deleted.
    member image_recipe_arn : ::String, "imageRecipeArn"

    define_shape_methods
  end

  class DeleteImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Image Builder image resource to
    # delete.
    member image_build_version_arn : ::String, "imageBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageBuildVersionArn"}

    define_shape_methods
  end

  class DeleteImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the Image Builder image resource
    # that this request deleted.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  class DeleteInfrastructureConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration to
    # delete.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "infrastructureConfigurationArn"}

    define_shape_methods
  end

  class DeleteInfrastructureConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that was 			deleted.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn"

    define_shape_methods
  end

  class DeleteLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the lifecycle policy resource to
    # delete.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn", ignore_serialize: true, required: true, http: {location: :query, wire: "lifecyclePolicyArn"}

    define_shape_methods
  end

  class DeleteLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the lifecycle policy that was
    # deleted.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn"

    define_shape_methods
  end

  class DeleteWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow resource to delete.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowBuildVersionArn"}

    define_shape_methods
  end

  class DeleteWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow resource that this
    # request deleted.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::DiskImageFormat, DiskImageFormat,
    {Vmdk, "VMDK", ""},
    {Raw, "RAW", ""},
    {Vhd, "VHD", ""},
  )

  class DistributeImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source image to distribute. You can specify the source in any of
    # the 			following formats:
    #
    # - An AMI ID.
    # - An Amazon Web Services Systems Manager Parameter Store reference,
    #   prefixed by `ssm:`, followed by the parameter name or ARN.
    # - An Image Builder image Amazon Resource Name (ARN). An image version
    #   ARN resolves to the latest available build version.
    #
    # Whichever format you use, the source must resolve to an AMI in the
    # current 			Amazon Web Services Region.
    member source_image : ::String, "sourceImage", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the distribution configuration. The
    # configuration 			defines target Regions, accounts, and AMI settings.
    # The distribution 			configuration must be in the same Region as this
    # operation.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn", required: true

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the IAM role that Image
    # Builder assumes to distribute 			the image.
    member execution_role : ::String, "executionRole", required: true

    # The tags to apply to the new Image Builder image resource that this
    # operation 			creates. To tag the output AMIs, use `amiTags` in the
    # 			distribution configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # The logging configuration for the distribution.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DistributeImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the new Image Builder image resource
    # that this operation creates to 			track the distribution. Use this ARN
    # with GetImage to 			monitor distribution progress.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  # Defines the settings for a specific Region.
  class Distribution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target Region.
    member region : ::String, "region", required: true

    # The specific AMI settings; for example, launch permissions or AMI
    # tags.
    member ami_distribution_configuration : AWS::Imagebuilder::AmiDistributionConfiguration, "amiDistributionConfiguration"

    # Container distribution settings for encryption, licensing, and sharing
    # in a specific 			Region.
    member container_distribution_configuration : AWS::Imagebuilder::ContainerDistributionConfiguration, "containerDistributionConfiguration"

    # The License Manager Configuration to associate with the AMI in the
    # specified 			Region.
    member license_configuration_arns : ::Array(::String), "licenseConfigurationArns"

    # A group of launchTemplateConfiguration settings that apply to image
    # distribution for 			specified accounts.
    member launch_template_configurations : ::Array(AWS::Imagebuilder::LaunchTemplateConfiguration), "launchTemplateConfigurations"

    # Configure export settings to deliver disk images created from your
    # image build, 			using a file format that is compatible with your VMs
    # in that Region.
    member s3_export_configuration : AWS::Imagebuilder::S3ExportConfiguration, "s3ExportConfiguration"

    # The Windows faster-launching configurations to use for AMI
    # distribution.
    member fast_launch_configurations : ::Array(AWS::Imagebuilder::FastLaunchConfiguration), "fastLaunchConfigurations"

    # Contains settings to update Amazon Web Services Systems Manager (SSM)
    # Parameter Store Parameters with 			output AMI IDs from the build by
    # target Region.
    member ssm_parameter_configurations : ::Array(AWS::Imagebuilder::SsmParameterConfiguration), "ssmParameterConfigurations"

    define_shape_methods
  end

  # Defines how Image Builder distributes the output of an image build. You
  # can 			configure:
  #
  # - The Regions to distribute the image to.
  # - The Region-specific settings to apply, such as output AMI names,
  #   launch permissions for other Amazon Web Services accounts, and target
  #   container repositories.
  class DistributionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A property that Image Builder doesn't use. You can't set this property
    # 			when you create or update a distribution configuration, and it has
    # no 			effect on distribution behavior.
    member timeout_minutes : ::Int32, "timeoutMinutes", required: true

    # The Amazon Resource Name (ARN) of the distribution configuration.
    member arn : ::String, "arn"

    # The name of the distribution configuration.
    member name : ::String, "name"

    # The description of the distribution configuration.
    member description : ::String, "description"

    # The distribution objects that apply Region-specific settings for the
    # deployment of 			the image to targeted Regions.
    member distributions : ::Array(AWS::Imagebuilder::Distribution), "distributions"

    # The date on which this distribution configuration was created.
    member date_created : ::String, "dateCreated"

    # The date on which this distribution configuration was last updated.
    member date_updated : ::String, "dateUpdated"

    # The tags of the distribution configuration.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # A high-level overview of a distribution configuration.
  class DistributionConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the distribution configuration.
    member arn : ::String, "arn"

    # The name of the distribution configuration.
    member name : ::String, "name"

    # The description of the distribution configuration.
    member description : ::String, "description"

    # The date on which the distribution configuration was created.
    member date_created : ::String, "dateCreated"

    # The date on which the distribution configuration was updated.
    member date_updated : ::String, "dateUpdated"

    # The tags associated with the distribution configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of the Regions that the distribution configuration distributes
    # 			images to.
    member regions : ::Array(::String), "regions"

    define_shape_methods
  end

  # Contains details about a failure that occurred while Image Builder
  # distributed the image 			or applied configuration to the distributed
  # image.
  class DistributionFailureContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error message for the distribution failure.
    member error_message : ::String, "errorMessage"

    # The details about the failure for each Region where the image didn't
    # finish 			distribution or configuration.
    member region_failures : ::Array(AWS::Imagebuilder::RegionFailure), "regionFailures"

    define_shape_methods
  end

  struct DryRunOperationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The dry run operation of the resource was successful, and no resources
  # or mutations were actually performed due to the dry run flag in the
  # request.
  class DryRunOperationException < ServiceError
    json_error DryRunOperationExceptionPayload, message: message, message_key: "message"
  end

  # Amazon EBS-specific block device mapping specifications.
  class EbsInstanceBlockDeviceSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to encrypt the device.
    member encrypted : ::Bool, "encrypted"

    # Specifies whether to delete the associated device on termination.
    member delete_on_termination : ::Bool, "deleteOnTermination"

    # The IOPS value for the device. Required only when volumeType is io1 or
    # io2.
    member iops : ::Int32, "iops"

    # The Amazon Resource Name (ARN) that uniquely identifies the KMS key to
    # use when encrypting the device. 			This can be either the Key ARN or
    # the Alias ARN. For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*.
    member kms_key_id : ::String, "kmsKeyId"

    # The snapshot that defines the device contents.
    member snapshot_id : ::String, "snapshotId"

    # Overrides the volume size for the device.
    member volume_size : ::Int32, "volumeSize"

    # Overrides the volume type for the device.
    member volume_type : (AWS::Imagebuilder::EbsVolumeType | ::String), "volumeType", converter: AWS::Imagebuilder::Converters::EbsVolumeType

    # **For GP3 volumes only** – The throughput in MiB/s 			that the
    # volume supports.
    member throughput : ::Int32, "throughput"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::EbsVolumeType, EbsVolumeType,
    {Standard, "standard", ""},
    {Io1, "io1", ""},
    {Io2, "io2", ""},
    {Gp2, "gp2", ""},
    {Gp3, "gp3", ""},
    {Sc1, "sc1", ""},
    {St1, "st1", ""},
  )

  # Settings that Image Builder uses to configure the ECR repository and the
  # output container 			images that Amazon Inspector scans.
  class EcrConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the container repository where Image Builder pushes the
    # container 			image for the vulnerability scan. Provide the repository
    # name only (a 			namespace path is allowed, but not the registry
    # hostname); the repository 			must already exist in your account. If
    # you don't specify a repository 			name, Image Builder creates the
    # default repository 			`image-builder-image-scanning-repository` in
    # your account.
    member repository_name : ::String, "repositoryName"

    # Tags for Image Builder to apply to the output container image that
    # Amazon Inspector scans. Tags can 			help you identify and manage your
    # scanned images.
    member container_tags : ::Array(::String), "containerTags"

    define_shape_methods
  end

  # Defines and configures EC2 Fast Launch for output Windows AMIs.
  class FastLaunchConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to enable Windows fast launch on the output AMI
    # during 			distribution. A value of `false` means Image Builder takes
    # no 			fast-launch action for this configuration.
    member enabled : ::Bool, "enabled", default: false, required: true

    # Configuration settings for managing the number of snapshots that are
    # created from 			pre-provisioned instances for the Windows AMI when
    # Windows fast launch is enabled.
    member snapshot_configuration : AWS::Imagebuilder::FastLaunchSnapshotConfiguration, "snapshotConfiguration"

    # The maximum number of parallel instances that are launched for
    # creating 			resources.
    member max_parallel_launches : ::Int32, "maxParallelLaunches"

    # The launch template that the fast-launch enabled Windows AMI uses when
    # it launches 			Windows instances to create pre-provisioned snapshots.
    member launch_template : AWS::Imagebuilder::FastLaunchLaunchTemplateSpecification, "launchTemplate"

    # The owner account ID for the fast-launch enabled Windows AMI.
    member account_id : ::String, "accountId"

    define_shape_methods
  end

  # Identifies the launch template that the associated Windows AMI uses for
  # launching an 			instance when Windows fast launch is enabled.
  #
  # **Note:**
  #
  # You can specify either the `launchTemplateName` or the
  # 					`launchTemplateId`, but not both.
  class FastLaunchLaunchTemplateSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the launch template to use for Windows fast launch for a
    # Windows AMI.
    member launch_template_id : ::String, "launchTemplateId"

    # The name of the launch template to use for Windows fast launch for a
    # Windows AMI.
    member launch_template_name : ::String, "launchTemplateName"

    # The version of the launch template to use for Windows fast launch for
    # a Windows 			AMI.
    member launch_template_version : ::String, "launchTemplateVersion"

    define_shape_methods
  end

  # Configuration settings for creating and managing pre-provisioned
  # snapshots for a 			fast-launch enabled Windows AMI.
  class FastLaunchSnapshotConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of pre-provisioned snapshots to keep on hand for a
    # fast-launch enabled 			Windows AMI.
    member target_resource_count : ::Int32, "targetResourceCount"

    define_shape_methods
  end

  # A filter name and value pair that is used to return a more specific list
  # of results 			from a list operation. Filters can be used to match a set
  # of resources by specific 			criteria, such as tags, attributes, or IDs.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the filter. Filter names are case-sensitive.
    #
    # The `name` filter matches the name that you gave the resource 			when
    # you created it, exactly as you entered it. It doesn't match the name
    # 			segment of the resource ARN, which Image Builder converts to
    # lowercase with hyphens 			in place of spaces and underscores. For
    # example, a resource named `My Image` has 			an ARN that contains
    # `my-image` – filter on 			`My Image` to find it.
    member name : ::String, "name"

    # The filter values. Filter values are case-sensitive.
    #
    # The `name` filter can use a wildcard: `web*` matches names that
    # 			begin with `web`, and `*web*` matches names that contain 			`web`.
    # The wildcard isn't supported in other positions or in other
    # 			filters.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to perform the requested operation.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  class GetComponentPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the component whose policy you want
    # to 			retrieve.
    member component_arn : ::String, "componentArn", ignore_serialize: true, required: true, http: {location: :query, wire: "componentArn"}

    define_shape_methods
  end

  class GetComponentPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The component policy.
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the component that you want to get.
    # You can specify a build 			version ARN, or a component version ARN.
    # The version can use the 			`x` wildcard in trailing positions, for
    # example 			`1.0.x` or `1.x.x`. Version ARNs resolve to the 			latest
    # available matching component build version.
    member component_build_version_arn : ::String, "componentBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "componentBuildVersionArn"}

    define_shape_methods
  end

  class GetComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The component object specified in the request.
    member component : AWS::Imagebuilder::Component, "component"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class GetContainerRecipePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the container recipe for the policy
    # being 			requested.
    member container_recipe_arn : ::String, "containerRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "containerRecipeArn"}

    define_shape_methods
  end

  class GetContainerRecipePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The resource policy for the container recipe, as a JSON policy
    # document. If 			no policy has been applied, the response contains an
    # empty JSON object 			(`{}`).
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetContainerRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the container recipe to retrieve.
    member container_recipe_arn : ::String, "containerRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "containerRecipeArn"}

    define_shape_methods
  end

  class GetContainerRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The container recipe object that is returned.
    member container_recipe : AWS::Imagebuilder::ContainerRecipe, "containerRecipe"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class GetDistributionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the distribution configuration that
    # you want to 			retrieve.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "distributionConfigurationArn"}

    define_shape_methods
  end

  class GetDistributionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The distribution configuration object.
    member distribution_configuration : AWS::Imagebuilder::DistributionConfiguration, "distributionConfiguration"

    define_shape_methods
  end

  class GetImagePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image pipeline that you want to
    # retrieve.
    member image_pipeline_arn : ::String, "imagePipelineArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imagePipelineArn"}

    define_shape_methods
  end

  class GetImagePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The image pipeline object.
    member image_pipeline : AWS::Imagebuilder::ImagePipeline, "imagePipeline"

    define_shape_methods
  end

  class GetImagePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image whose policy you want to
    # retrieve.
    member image_arn : ::String, "imageArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageArn"}

    define_shape_methods
  end

  class GetImagePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The resource policy for the image, as a JSON policy document. If the
    # image 			has no policy applied, the response contains an empty JSON
    # object 			(`{}`).
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetImageRecipePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image recipe whose policy you
    # want to 			retrieve.
    member image_recipe_arn : ::String, "imageRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageRecipeArn"}

    define_shape_methods
  end

  class GetImageRecipePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The resource policy for the image recipe, as a JSON policy document.
    # If no 			policy has been applied, the response contains an empty JSON
    # object 			(`{}`).
    member policy : ::String, "policy"

    define_shape_methods
  end

  class GetImageRecipeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image recipe that you want to
    # retrieve. You can use the 			`x` wildcard in trailing version
    # positions to retrieve the latest 			matching version, for example
    # `x.x.x` or `1.x.x`.
    member image_recipe_arn : ::String, "imageRecipeArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageRecipeArn"}

    define_shape_methods
  end

  class GetImageRecipeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The image recipe object.
    member image_recipe : AWS::Imagebuilder::ImageRecipe, "imageRecipe"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class GetImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image that you want to get. You
    # can specify a full build 			version ARN, or a version ARN with or
    # without wildcards 			(`x.x.x`, `1.x.x`, or `1.0.x`). A version or
    # 			wildcard ARN resolves to the latest matching build version that has
    # reached 			`AVAILABLE` status. Builds that were later deprecated,
    # disabled, 			or deleted don't resolve. To get an image in any other
    # state, such as a 			failed or in-progress build, specify the full
    # build version ARN.
    member image_build_version_arn : ::String, "imageBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "imageBuildVersionArn"}

    define_shape_methods
  end

  class GetImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The image object.
    member image : AWS::Imagebuilder::Image, "image"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  # GetInfrastructureConfiguration request object.
  class GetInfrastructureConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that you want to 			retrieve.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", ignore_serialize: true, required: true, http: {location: :query, wire: "infrastructureConfigurationArn"}

    define_shape_methods
  end

  # GetInfrastructureConfiguration response object.
  class GetInfrastructureConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The infrastructure configuration object.
    member infrastructure_configuration : AWS::Imagebuilder::InfrastructureConfiguration, "infrastructureConfiguration"

    define_shape_methods
  end

  class GetLifecycleExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a runtime instance of the lifecycle policy.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId", ignore_serialize: true, required: true, http: {location: :query, wire: "lifecycleExecutionId"}

    define_shape_methods
  end

  class GetLifecycleExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Runtime details for the specified runtime instance of the lifecycle
    # policy.
    member lifecycle_execution : AWS::Imagebuilder::LifecycleExecution, "lifecycleExecution"

    define_shape_methods
  end

  class GetLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the Amazon Resource Name (ARN) of the image lifecycle policy
    # resource to get.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn", ignore_serialize: true, required: true, http: {location: :query, wire: "lifecyclePolicyArn"}

    define_shape_methods
  end

  class GetLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the lifecycle policy that the request retrieved.
    member lifecycle_policy : AWS::Imagebuilder::LifecyclePolicy, "lifecyclePolicy"

    define_shape_methods
  end

  class GetMarketplaceResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies which type of Amazon Web Services Marketplace resource Image
    # Builder retrieves.
    member resource_type : (AWS::Imagebuilder::MarketplaceResourceType | ::String), "resourceType", converter: AWS::Imagebuilder::Converters::MarketplaceResourceType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies an Amazon Web
    # Services Marketplace resource.
    member resource_arn : ::String, "resourceArn", required: true

    # The Amazon S3 location of the component artifact to retrieve, in
    # 			`s3://bucket/key` form.
    member resource_location : ::String, "resourceLocation"

    define_shape_methods
  end

  class GetMarketplaceResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the Amazon Web Services Marketplace
    # resource that was requested.
    member resource_arn : ::String, "resourceArn"

    # A time-limited presigned URL for downloading the component artifact
    # from 			Amazon S3.
    member url : ::String, "url"

    # Returns obfuscated data that contains the YAML content of the
    # component.
    member data : ::String, "data"

    define_shape_methods
  end

  class GetWorkflowExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Use the unique identifier for a runtime instance of the workflow to
    # get 			runtime details.
    member workflow_execution_id : ::String, "workflowExecutionId", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowExecutionId"}

    define_shape_methods
  end

  class GetWorkflowExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the build version for the Image
    # Builder workflow resource 			that defines the specified runtime
    # instance of the workflow.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # The unique identifier that Image Builder assigned to keep track of
    # runtime details 			when it ran the workflow.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # The Amazon Resource Name (ARN) of the image build version that owns
    # the specified runtime 			instance of the workflow.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The type of workflow that Image Builder ran for the specified runtime
    # instance of the workflow.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType

    # The current runtime status for the specified runtime instance of the
    # workflow. 			`COMPLETED`, `FAILED`, `ROLLBACK_COMPLETED`,
    # 			`CANCELLED`, and `SKIPPED` are terminal states.
    member status : (AWS::Imagebuilder::WorkflowExecutionStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::WorkflowExecutionStatus

    # The output message from the specified runtime instance of the
    # workflow, if applicable.
    member message : ::String, "message"

    # The total number of steps that the workflow document defines for this
    # runtime 			instance of the workflow. Image Builder sets this count
    # before any steps run. The sum of 			succeeded, skipped, and failed
    # steps only reaches this total if every step 			finishes in one of
    # those states.
    member total_step_count : ::Int32, "totalStepCount", default: 0

    # A runtime count for the number of steps that ran successfully in the
    # specified runtime 			instance of the workflow.
    member total_steps_succeeded : ::Int32, "totalStepsSucceeded", default: 0

    # A runtime count for the number of steps that failed in the specified
    # runtime instance 			of the workflow.
    member total_steps_failed : ::Int32, "totalStepsFailed", default: 0

    # A runtime count for the number of steps that were skipped in the
    # specified runtime 			instance of the workflow.
    member total_steps_skipped : ::Int32, "totalStepsSkipped", default: 0

    # The timestamp when the specified runtime instance of the workflow
    # started.
    member start_time : ::String, "startTime"

    # The timestamp when the specified runtime instance of the workflow
    # finished.
    member end_time : ::String, "endTime"

    # The name of the parallel group that this runtime instance of the
    # workflow 			ran in, if configured. Parallel groups apply only to test
    # workflows.
    member parallel_group : ::String, "parallelGroup"

    define_shape_methods
  end

  class GetWorkflowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow resource that you want
    # to get. You can specify a 			build version ARN, or a version ARN with
    # or without wildcards (`x`) 			in its version segments. Image Builder
    # resolves version and wildcard ARNs to the most 			recent matching
    # build version.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn", ignore_serialize: true, required: true, http: {location: :query, wire: "workflowBuildVersionArn"}

    define_shape_methods
  end

  class GetWorkflowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The workflow resource specified in the request.
    member workflow : AWS::Imagebuilder::Workflow, "workflow"

    # A set of wildcard version ARNs that always reference the latest
    # 			version of the resource. ARNs are included for the latest version
    # overall, and for the latest 			versions within the same major, minor,
    # and patch levels.
    member latest_version_references : AWS::Imagebuilder::LatestVersionReferences, "latestVersionReferences"

    define_shape_methods
  end

  class GetWorkflowStepExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the runtime instance of the workflow step
    # that you 			want to get runtime details for. To get the identifiers
    # for the steps that ran 			in a workflow, call
    # ListWorkflowStepExecutions.
    member step_execution_id : ::String, "stepExecutionId", ignore_serialize: true, required: true, http: {location: :query, wire: "stepExecutionId"}

    define_shape_methods
  end

  class GetWorkflowStepExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The unique identifier for the runtime instance of the workflow step
    # that you specified 			in the request.
    member step_execution_id : ::String, "stepExecutionId"

    # The Amazon Resource Name (ARN) of the build version for the Image
    # Builder workflow resource 			that defines this workflow step.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # The unique identifier that Image Builder assigned to keep track of
    # runtime details 			when it ran the workflow.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # The Amazon Resource Name (ARN) of the image build version that owns
    # the specified runtime 			instance of the workflow step.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The name of the specified runtime instance of the workflow step.
    member name : ::String, "name"

    # Describes the specified workflow step.
    member description : ::String, "description"

    # The name of the action that the specified step performs.
    member action : ::String, "action"

    # The current status for the specified runtime instance of the workflow
    # step.
    member status : (AWS::Imagebuilder::WorkflowStepExecutionStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::WorkflowStepExecutionStatus

    # Reports on the rollback status of the specified runtime instance of
    # the 			workflow step, if applicable. Rollback runs when the workflow
    # execution fails, 			and undoes the work that completed steps
    # performed.
    member rollback_status : (AWS::Imagebuilder::WorkflowStepExecutionRollbackStatus | ::String), "rollbackStatus", converter: AWS::Imagebuilder::Converters::WorkflowStepExecutionRollbackStatus

    # The output message from the specified runtime instance of the workflow
    # step, if applicable.
    member message : ::String, "message"

    # Input parameters that Image Builder provided for the specified runtime
    # instance of 			the workflow step, as a JSON-encoded string.
    member inputs : ::String, "inputs"

    # The output values that the specified runtime instance of the workflow
    # step 			produced, as a JSON-encoded string. For example, a step that
    # launches an 			instance outputs the instance ID. If the step failed,
    # this field contains the 			error message.
    member outputs : ::String, "outputs"

    # The timestamp when the specified runtime instance of the workflow step
    # started.
    member start_time : ::String, "startTime"

    # The timestamp when the specified runtime instance of the workflow step
    # finished.
    member end_time : ::String, "endTime"

    # The action that the workflow takes if this step fails, as configured
    # in the 			workflow document. `Abort` fails the workflow and rolls back
    # 			completed steps. `Continue` proceeds to the next step. If the
    # 			step doesn't set a value, it defaults to `Abort`.
    member on_failure : ::String, "onFailure"

    # The maximum duration in seconds for this step to complete its action.
    # If the 			workflow document doesn't set a timeout for the step, Image
    # Builder applies the 			default timeout for the step's action. This
    # field returns that value.
    member timeout_seconds : ::Int32, "timeoutSeconds"

    # The current attempt number for the specified runtime instance of the
    # workflow 			step. The first run is attempt one. The number increases
    # by one for each retry.
    member attempt_number : ::Int32, "attemptNumber"

    # The maximum number of attempts allowed for the specified runtime
    # instance of 			the workflow step, based on the retry configuration in
    # the workflow document. 			If the step doesn't configure retries, the
    # maximum is one attempt.
    member max_attempts : ::Int32, "maxAttempts"

    define_shape_methods
  end

  struct IdempotentParameterMismatchExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a client token for an operation using parameter
  # values that differ 			from a previous request that used the same client
  # token.
  class IdempotentParameterMismatchException < ServiceError
    json_error IdempotentParameterMismatchExceptionPayload, message: message, message_key: "message"
  end

  # An Image Builder image resource that keeps track of all of the settings
  # used to create, 			configure, and distribute output for that image. An
  # image that Image Builder built 			from a recipe contains exactly one
  # recipe – either a container recipe 			(`containerRecipe`), which
  # creates a container image, or an image 			recipe (`imageRecipe`), which
  # creates an AMI. Imported images 			don't contain a recipe.
  class Image
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image.
    #
    # **Note:**
    #
    # Semantic versioning is included in each object's Amazon Resource Name
    # (ARN), 	at the level that applies to that object as follows:
    #
    # - Versionless ARNs and Name ARNs do not include specific values in any
    #   of the nodes. The nodes are either left off entirely, or they are
    #   specified as wildcards, for example: x.x.x.
    # - Version ARNs have only the first three nodes: ..
    # - Build version ARNs have all four nodes, and point to a specific
    #   build for a specific version of an object.
    member arn : ::String, "arn"

    # Specifies whether this image produces an AMI or a container image.
    member type_ : (AWS::Imagebuilder::ImageType | ::String), "type", converter: AWS::Imagebuilder::Converters::ImageType

    # The name of the image.
    member name : ::String, "name"

    # The semantic version of the image.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    member version : ::String, "version"

    # The image operating system platform, such as Linux or Windows.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # Indicates whether Image Builder collects additional information about
    # the image, such as 			the operating system (OS) version and package
    # list.
    member enhanced_image_metadata_enabled : ::Bool, "enhancedImageMetadataEnabled"

    # The operating system version for instances that launch from this
    # image. For example, 			Amazon Linux 2, Ubuntu 18, or Microsoft Windows
    # Server 2019.
    member os_version : ::String, "osVersion"

    # The state of the image.
    member state : AWS::Imagebuilder::ImageState, "state"

    # For images that distribute an AMI, this is the image recipe that Image
    # Builder used to 			create the image. For container images, this is
    # empty.
    member image_recipe : AWS::Imagebuilder::ImageRecipe, "imageRecipe"

    # For container images, this is the container recipe that Image Builder
    # used to create the 			image. For images that distribute an AMI, this
    # is empty.
    member container_recipe : AWS::Imagebuilder::ContainerRecipe, "containerRecipe"

    # The name of the image pipeline that created this image. Image Builder
    # doesn't return 			this field for new images. Use `sourcePipelineArn`
    # instead.
    member source_pipeline_name : ::String, "sourcePipelineName"

    # The Amazon Resource Name (ARN) of the image pipeline that created this
    # image. This field is only 			present for images that a pipeline
    # execution created.
    member source_pipeline_arn : ::String, "sourcePipelineArn"

    # The infrastructure that Image Builder used to create this image.
    member infrastructure_configuration : AWS::Imagebuilder::InfrastructureConfiguration, "infrastructureConfiguration"

    # The distribution configuration that Image Builder used to create this
    # image.
    member distribution_configuration : AWS::Imagebuilder::DistributionConfiguration, "distributionConfiguration"

    # The image test settings that Image Builder used when it created this
    # image.
    member image_tests_configuration : AWS::Imagebuilder::ImageTestsConfiguration, "imageTestsConfiguration"

    # The date on which Image Builder created this image.
    member date_created : ::String, "dateCreated"

    # The output resources that Image Builder produces for this image.
    member output_resources : AWS::Imagebuilder::OutputResources, "outputResources"

    # The tags that apply to this image.
    member tags : ::Hash(::String, ::String), "tags"

    # Indicates the type of build that created this image. The build can be
    # initiated in the 			following ways:
    #
    # - **USER_INITIATED** – A manual pipeline build request.
    # - **SCHEDULED** – A pipeline build initiated by a cron expression in
    #   the Image Builder pipeline, or from EventBridge.
    # - **IMPORT** – A VM import created the image to use as the base
    #   image for the recipe.
    # - **IMPORT_ISO** – An ISO disk import created the image.
    member build_type : (AWS::Imagebuilder::BuildType | ::String), "buildType", converter: AWS::Imagebuilder::Converters::BuildType

    # The origin of the base image that Image Builder used to build this
    # image.
    member image_source : (AWS::Imagebuilder::ImageSource | ::String), "imageSource", converter: AWS::Imagebuilder::Converters::ImageSource

    # Contains information about the current state of scans for this image.
    member scan_state : AWS::Imagebuilder::ImageScanState, "scanState"

    # The settings that determine whether and how Amazon Inspector scans
    # this 			image.
    member image_scanning_configuration : AWS::Imagebuilder::ImageScanningConfiguration, "imageScanningConfiguration"

    # The time when deprecation occurs for an image resource. This can be a
    # past or future date.
    member deprecation_time : ::Time, "deprecationTime", converter: AWS::JSON::EpochSecondsConverter

    # Identifies the last runtime instance of the lifecycle policy to take
    # action on the image.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants 			Image Builder access to perform workflow actions.
    member execution_role : ::String, "executionRole"

    # The build, test, and distribution workflow configurations that are
    # 			associated with the image.
    member workflows : ::Array(AWS::Imagebuilder::WorkflowConfiguration), "workflows"

    # The logging configuration that's defined for the image. Image Builder
    # uses the defined settings 			to direct execution log output during
    # image creation.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    define_shape_methods
  end

  # Contains vulnerability counts for a specific image.
  class ImageAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the image for this
    # aggregation.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # Counts by severity level for medium severity and higher level
    # findings, plus a total 			for all of the findings for the specified
    # image.
    member severity_counts : AWS::Imagebuilder::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageConfigurationStep, ImageConfigurationStep,
    {AssociateLicenses, "ASSOCIATE_LICENSES", ""},
    {UpdateLaunchTemplates, "UPDATE_LAUNCH_TEMPLATES", ""},
    {PutSsmParameters, "PUT_SSM_PARAMETERS", ""},
    {UpdateFastLaunchConfigurations, "UPDATE_FAST_LAUNCH_CONFIGURATIONS", ""},
    {ExportAmi, "EXPORT_AMI", ""},
  )

  # Contains details about the failure when the image creation process
  # fails. 			Properties appear in the failure context when the related
  # information is available 			for the failure.
  class ImageFailureContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status that the image had when the failure occurred. This
    # indicates the stage 			of the image creation process where the image
    # failed, for example 			`BUILDING` or `DISTRIBUTING`.
    member image_status : (AWS::Imagebuilder::ImageStatus | ::String), "imageStatus", converter: AWS::Imagebuilder::Converters::ImageStatus

    # The unique identifier of the workflow execution that was running when
    # the image 			failed.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # The Amazon Resource Name (ARN) of the workflow build version that was
    # running when the image 			failed.
    member workflow_arn : ::String, "workflowArn"

    # The unique identifier of the workflow step execution that failed.
    member step_execution_id : ::String, "stepExecutionId"

    # The name of the workflow step that failed, as it appears in the
    # workflow 			document.
    member failed_step : ::String, "failedStep"

    # The details about the component that failed, if the failure occurred
    # while a 			component was running.
    member component_failure : AWS::Imagebuilder::ComponentFailureContext, "componentFailure"

    # The details about the distribution failure, if the failure occurred
    # while Image Builder 			distributed or configured the image.
    member distribution_failure : AWS::Imagebuilder::DistributionFailureContext, "distributionFailure"

    define_shape_methods
  end

  # The logging configuration that's defined for the image. Image Builder
  # uses the defined settings 			to direct execution log output during image
  # creation.
  class ImageLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The log group name that Image Builder uses for image creation. If not
    # specified, the log group 			name defaults to
    # `/aws/imagebuilder/image-name`.
    member log_group_name : ::String, "logGroupName"

    define_shape_methods
  end

  # A software package that's installed on an image, as detected by Amazon
  # Web Services Systems Manager 			Inventory at build time. The list
  # includes packages that shipped with the 			base image.
  class ImagePackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the package that's reported to the operating system
    # package 			manager.
    member package_name : ::String, "packageName"

    # The version of the package that's reported to the operating system
    # package 			manager.
    member package_version : ::String, "packageVersion"

    define_shape_methods
  end

  # Defines the automation configuration for building, testing, and
  # 			distributing images. A pipeline references the resources that its
  # builds 			use, such as the recipe and infrastructure configuration. It
  # also holds 			the settings that control its builds, such as the schedule
  # and custom 			workflows.
  class ImagePipeline
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image pipeline.
    member arn : ::String, "arn"

    # The name of the image pipeline.
    member name : ::String, "name"

    # The description of the image pipeline.
    member description : ::String, "description"

    # The platform of the image pipeline, inherited from the recipe that the
    # 			pipeline uses.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # Specifies whether to collect additional information about the image
    # being created, including the operating 			system (OS) version and
    # package list. Defaults to `true`.
    member enhanced_image_metadata_enabled : ::Bool, "enhancedImageMetadataEnabled"

    # The Amazon Resource Name (ARN) of the image recipe associated with
    # this image 			pipeline.
    member image_recipe_arn : ::String, "imageRecipeArn"

    # The Amazon Resource Name (ARN) of the container recipe that is used
    # for this 			pipeline.
    member container_recipe_arn : ::String, "containerRecipeArn"

    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # associated with 			this image pipeline.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn"

    # The Amazon Resource Name (ARN) of the distribution configuration
    # associated with this 			image pipeline.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    # The image tests configuration of the image pipeline.
    member image_tests_configuration : AWS::Imagebuilder::ImageTestsConfiguration, "imageTestsConfiguration"

    # The schedule of the image pipeline.
    member schedule : AWS::Imagebuilder::Schedule, "schedule"

    # The status of the image pipeline. A disabled pipeline doesn't run on
    # its 			schedule, but you can still start builds manually. Image
    # Builder can also disable a 			pipeline automatically when consecutive
    # scheduled builds fail.
    member status : (AWS::Imagebuilder::PipelineStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::PipelineStatus

    # The date on which this image pipeline was created.
    member date_created : ::String, "dateCreated"

    # The date on which this image pipeline was last updated.
    member date_updated : ::String, "dateUpdated"

    # The date on which this image pipeline was last run.
    member date_last_run : ::String, "dateLastRun"

    # The status of the last image that this pipeline built, such as
    # 			`BUILDING`, `TESTING`, `FAILED`, 			or `AVAILABLE`.
    member last_run_status : (AWS::Imagebuilder::ImageStatus | ::String), "lastRunStatus", converter: AWS::Imagebuilder::Converters::ImageStatus

    # The next date when the pipeline is scheduled to run.
    member date_next_run : ::String, "dateNextRun"

    # The tags of this image pipeline.
    member tags : ::Hash(::String, ::String), "tags"

    # The settings that determine whether and how Amazon Inspector scans the
    # images that 			the pipeline creates.
    member image_scanning_configuration : AWS::Imagebuilder::ImageScanningConfiguration, "imageScanningConfiguration"

    # The tags that Image Builder applies to the Image Builder image
    # resource that this 			pipeline's scheduled executions create. These
    # tags don't apply to the 			output AMI. Builds that you start manually
    # use the tags from the
    # 			[StartImagePipelineExecution](https://docs.aws.amazon.com/imagebuilder/latest/APIReference/API_StartImagePipelineExecution.html)
    # request instead.
    member image_tags : ::Hash(::String, ::String), "imageTags"

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants 			Image Builder access to perform workflow actions.
    member execution_role : ::String, "executionRole"

    # Contains the workflows that run for the image pipeline.
    member workflows : ::Array(AWS::Imagebuilder::WorkflowConfiguration), "workflows"

    # The CloudWatch Logs configuration for the pipeline: the log group for
    # 			image build logs and the log group for pipeline execution logs.
    member logging_configuration : AWS::Imagebuilder::PipelineLoggingConfiguration, "loggingConfiguration"

    # Image Builder tracks the number of consecutive failures for scheduled
    # pipeline 			executions and takes one of the following actions each
    # time it runs on a schedule:
    #
    # - If the pipeline execution is successful, the number of consecutive
    #   failures resets to zero.
    # - If the pipeline execution fails, Image Builder increments the number
    #   of consecutive failures. If the failure count reaches the limit
    #   defined in the AutoDisablePolicy, Image Builder disables the
    #   pipeline.
    #
    # The consecutive failure count is also reset to zero under the
    # following 			conditions:
    #
    # - The pipeline runs manually and succeeds.
    # - The pipeline configuration is updated.
    #
    # If the pipeline runs manually and fails, the count remains the same.
    # The next 			scheduled run continues to increment where it left off
    # before.
    member consecutive_failures : ::Int32, "consecutiveFailures"

    define_shape_methods
  end

  # Contains vulnerability counts for a specific image pipeline.
  class ImagePipelineAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) that identifies the image pipeline for
    # this 			aggregation.
    member image_pipeline_arn : ::String, "imagePipelineArn"

    # Counts by severity level for medium severity and higher level
    # findings, plus a total 			for all of the findings for the specified
    # image pipeline.
    member severity_counts : AWS::Imagebuilder::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  # An image recipe.
  class ImageRecipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image recipe.
    member arn : ::String, "arn"

    # The output image type. For an image recipe, this is always AMI.
    # Container 			images are built from container recipes, a separate
    # resource. This field 			isn't currently returned in responses.
    member type_ : (AWS::Imagebuilder::ImageType | ::String), "type", converter: AWS::Imagebuilder::Converters::ImageType

    # The name of the image recipe.
    member name : ::String, "name"

    # The description of the image recipe.
    member description : ::String, "description"

    # The platform of the image recipe.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The owner of the image recipe.
    member owner : ::String, "owner"

    # The version of the image recipe.
    member version : ::String, "version"

    # The components that are included in the image recipe. A recipe can
    # contain a maximum of 20 build and test components 			in any
    # combination, by default. This maximum is an adjustable quota. For more
    # information, see 			[EC2 Image Builder endpoints and
    # quotas](https://docs.aws.amazon.com/general/latest/gr/imagebuilder.html)
    # 			in the *Amazon Web Services General Reference*.
    member components : ::Array(AWS::Imagebuilder::ComponentConfiguration), "components"

    # The base image for customizations specified in the image recipe. You
    # can specify the 			parent image using one of the following options:
    #
    # - AMI ID
    # - Image Builder image Amazon Resource Name (ARN)
    # - Amazon Web Services Systems Manager (SSM) Parameter Store Parameter,
    #   prefixed by `ssm:`, followed by the parameter name or ARN.
    # - Amazon Web Services Marketplace product ID
    member parent_image : ::String, "parentImage"

    # The block device mappings to apply when creating images from this
    # recipe.
    member block_device_mappings : ::Array(AWS::Imagebuilder::InstanceBlockDeviceMapping), "blockDeviceMappings"

    # The date on which this image recipe was created.
    member date_created : ::String, "dateCreated"

    # The tags of the image recipe.
    member tags : ::Hash(::String, ::String), "tags"

    # The working directory used during build and test workflows. If you
    # 			don't specify a working directory, Image Builder uses `/tmp` for
    # 			Linux and macOS build instances, and `C:/` for Windows build
    # 			instances.
    member working_directory : ::String, "workingDirectory"

    # Before you create a new AMI, Image Builder launches temporary Amazon
    # EC2 instances to build and test 			your image configuration. Instance
    # configuration adds a layer of control over those 			instances. You can
    # define settings and add scripts to run when Image Builder launches
    # 			your build instance.
    member additional_instance_configuration : AWS::Imagebuilder::AdditionalInstanceConfiguration, "additionalInstanceConfiguration"

    # Tags that are applied to the AMI that Image Builder creates during the
    # Build phase 			prior to image distribution.
    member ami_tags : ::Hash(::String, ::String), "amiTags"

    # The AMI watermark names attached to the output AMI from this recipe.
    # 			AMI watermarks are lineage markers that automatically propagate to
    # 			derivative AMIs when the source AMI is copied or distributed.
    member ami_watermarks : ::Array(::String), "amiWatermarks"

    define_shape_methods
  end

  # A summary of an image recipe.
  class ImageRecipeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image recipe.
    member arn : ::String, "arn"

    # The name of the image recipe.
    member name : ::String, "name"

    # The platform of the image recipe.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The owner of the image recipe.
    member owner : ::String, "owner"

    # The base image of the image recipe.
    member parent_image : ::String, "parentImage"

    # The date on which this image recipe was created.
    member date_created : ::String, "dateCreated"

    # The tags of the image recipe.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains details about a vulnerability scan finding that Amazon
  # Inspector generated 			for an image.
  class ImageScanFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID that's associated with the finding.
    member aws_account_id : ::String, "awsAccountId"

    # The Amazon Resource Name (ARN) of the image build version that's
    # associated with the 			finding.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The Amazon Resource Name (ARN) of the image pipeline that's associated
    # with the 			finding.
    member image_pipeline_arn : ::String, "imagePipelineArn"

    # The type of the finding. Image Builder looks for findings of the type
    # 				`PACKAGE_VULNERABILITY` that apply to output images, and excludes
    # other 			types.
    member type_ : ::String, "type"

    # The description of the finding.
    member description : ::String, "description"

    # The title of the finding.
    member title : ::String, "title"

    # An object that contains the details about how to remediate the
    # finding.
    member remediation : AWS::Imagebuilder::Remediation, "remediation"

    # The severity of the finding. For more information, see [Severity
    # levels for Amazon Inspector
    # findings](https://docs.aws.amazon.com/inspector/latest/user/findings-understanding-severity.html)
    # in the 				*Amazon Inspector User Guide*.
    member severity : ::String, "severity"

    # The date and time when the finding was first observed.
    member first_observed_at : ::Time, "firstObservedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the finding was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The score that Amazon Inspector assigned for the finding.
    member inspector_score : ::Float64, "inspectorScore", converter: AWS::JSON::Float64Converter

    # An object that contains details of the Amazon Inspector score.
    member inspector_score_details : AWS::Imagebuilder::InspectorScoreDetails, "inspectorScoreDetails"

    # An object that contains the details of a package vulnerability
    # finding.
    member package_vulnerability_details : AWS::Imagebuilder::PackageVulnerabilityDetails, "packageVulnerabilityDetails"

    # Details about whether a fix is available for any of the packages that
    # are identified 			in the finding through a version update. Valid
    # values include:
    #
    # - `YES` – A fix is available for all of the packages identified in
    #   the finding.
    # - `NO` – No fix is available.
    # - `PARTIAL` – A fix is available for some, but not all, of the
    #   packages identified in the finding.
    member fix_available : ::String, "fixAvailable"

    define_shape_methods
  end

  # This returns exactly one type of aggregation, based on the filter that
  # Image Builder applies in 			its API action.
  class ImageScanFindingAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an object that contains severity counts based on an account
    # ID.
    member account_aggregation : AWS::Imagebuilder::AccountAggregation, "accountAggregation"

    # Returns an object that contains severity counts based on the Amazon
    # Resource Name (ARN) for a specific image.
    member image_aggregation : AWS::Imagebuilder::ImageAggregation, "imageAggregation"

    # Returns an object that contains severity counts based on an image
    # pipeline ARN.
    member image_pipeline_aggregation : AWS::Imagebuilder::ImagePipelineAggregation, "imagePipelineAggregation"

    # Returns an object that contains severity counts based on vulnerability
    # ID.
    member vulnerability_id_aggregation : AWS::Imagebuilder::VulnerabilityIdAggregation, "vulnerabilityIdAggregation"

    define_shape_methods
  end

  # A name value pair that Image Builder applies to streamline results from
  # the 			vulnerability scan findings list action.
  class ImageScanFindingsFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the image scan finding filter. Filter names are
    # case-sensitive. 			Valid filter names are:
    #
    # - `imageBuildVersionArn` – Filters findings by the image build
    #   version that was scanned.
    # - `imagePipelineArn` – Filters findings by the pipeline that created
    #   the scanned image.
    # - `vulnerabilityId` – Filters findings by vulnerability ID, for
    #   example a CVE ID.
    # - `severity` – Filters findings by severity level.
    member name : ::String, "name"

    # The filter values. Filter values are case-sensitive.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Shows the vulnerability scan status for a specific image, and the reason
  # for that 			status.
  class ImageScanState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of vulnerability scans for the image. The scan
    # starts as 			`PENDING` and moves through `SCANNING` and
    # 			`COLLECTING` to `COMPLETED`. Image Builder sets the status to
    # 			`ABANDONED` if the image reaches a terminal state before the scan
    # 			finding collection completes. A scan can also end as `FAILED` or
    # 			`TIMED_OUT`.
    member status : (AWS::Imagebuilder::ImageScanStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::ImageScanStatus

    # The reason for the scan status for the image.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageScanStatus, ImageScanStatus,
    {Pending, "PENDING", ""},
    {Scanning, "SCANNING", ""},
    {Collecting, "COLLECTING", ""},
    {Completed, "COMPLETED", ""},
    {Abandoned, "ABANDONED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Contains settings for Image Builder image resource and container image
  # scans.
  class ImageScanningConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Amazon Inspector scans for vulnerabilities when you
    # create a new 			image. You must also enable image tests. For AMI
    # output, 			`imageScanningTypes` sets whether Amazon Inspector scans
    # the test instance or 			the output AMI. For container output, Amazon
    # Inspector scans the container image that 			Image Builder pushes to
    # the Amazon ECR repository from your `ecrConfiguration` 			settings.
    #
    # To use container image scans, you must activate Amazon Inspector for
    # Amazon ECR 			scanning in the account and Amazon Web Services Region
    # where the build runs. Amazon Inspector 			activation is Regional. The
    # Image Builder 			`ListImageScanFindings` operation returns the
    # findings of these 			scans.
    member image_scanning_enabled : ::Bool, "imageScanningEnabled"

    # Contains Amazon ECR settings for vulnerability scans.
    member ecr_configuration : AWS::Imagebuilder::EcrConfiguration, "ecrConfiguration"

    # The type of vulnerability scan that Image Builder runs for AMI output
    # when 			`imageScanningEnabled` is `true`. Specify a single 			value.
    # If you omit `imageScanningTypes`, Image Builder uses
    # 			`TEST_INSTANCE_CVE`. The scan types work as follows:
    #
    # - With `TEST_INSTANCE_CVE`, Amazon Inspector scans the test instance
    #   during image tests. To use this scan, you must activate Amazon
    #   Inspector for Amazon EC2 scanning in the account and Amazon Web
    #   Services Region where the build runs. The Image Builder
    #   `ListImageScanFindings` operation returns the findings.
    # - With `ON_DEMAND_AMI_CVE`, Amazon Inspector starts an on-demand scan
    #   of the output AMI during image tests. To use this scan, you must
    #   build from an image recipe, but you do not need to activate Amazon
    #   Inspector in your account. The Amazon EC2
    #   [GetImageFindings](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_GetImageFindings.html)
    #   operation returns the findings.
    member image_scanning_types : ::Array((AWS::Imagebuilder::ImageScanningType | ::String)), "imageScanningTypes", converter: ::JSON::ArrayConverter(AWS::Imagebuilder::Converters::ImageScanningType)

    # The condition that the output AMI's scan results must meet for the
    # image 			to pass. You can set `scanResultCondition` only when
    # 			`imageScanningTypes` is `ON_DEMAND_AMI_CVE`. If you 			omit it,
    # Image Builder starts the scan but does not wait for it or use its
    # results 			to pass or fail the image.
    #
    # When you set `scanResultCondition`, the test phase waits for 			the
    # scan to finish. Then Image Builder checks the findings against the
    # condition. 			By default, Image Builder counts only findings that have
    # a fix available. To count 			every finding, set `fixAvailable` to
    # `false`. If a counted 			finding exceeds `maximumSeverityLabel`, Image
    # Builder fails the image in 			the test phase and does not distribute
    # the AMI.
    member scan_result_condition : AWS::Imagebuilder::ScanResultCondition, "scanResultCondition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageScanningType, ImageScanningType,
    {TestInstanceCve, "TEST_INSTANCE_CVE", ""},
    {OnDemandAmiCve, "ON_DEMAND_AMI_CVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageSource, ImageSource,
    {AmazonManaged, "AMAZON_MANAGED", ""},
    {AwsMarketplace, "AWS_MARKETPLACE", ""},
    {Imported, "IMPORTED", ""},
    {Custom, "CUSTOM", ""},
  )

  # Image status and the reason for that status.
  class ImageState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the image. A new image moves through build, test, and
    # 			distribution statuses during creation, and ends in the
    # 			`AVAILABLE`, `FAILED`, or `CANCELLED` 			state. The `DEPRECATED`,
    # `DISABLED`, and 			`DELETED` statuses come from later resource
    # management 			actions.
    member status : (AWS::Imagebuilder::ImageStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::ImageStatus

    # The reason for the status of the image.
    member reason : ::String, "reason"

    # The details about the failure, for images that failed to complete.
    # Image Builder only 			sets this property when the image status is
    # `FAILED`.
    member failure_context : AWS::Imagebuilder::ImageFailureContext, "failureContext"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageStatus, ImageStatus,
    {Pending, "PENDING", ""},
    {Creating, "CREATING", ""},
    {Building, "BUILDING", ""},
    {Testing, "TESTING", ""},
    {Distributing, "DISTRIBUTING", ""},
    {Integrating, "INTEGRATING", ""},
    {Available, "AVAILABLE", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
    {Deprecated, "DEPRECATED", ""},
    {Deleted, "DELETED", ""},
    {Disabled, "DISABLED", ""},
  )

  # An image summary.
  class ImageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image.
    member arn : ::String, "arn"

    # The name of the image.
    member name : ::String, "name"

    # Specifies whether this image produces an AMI or a container image.
    member type_ : (AWS::Imagebuilder::ImageType | ::String), "type", converter: AWS::Imagebuilder::Converters::ImageType

    # The version of the image.
    member version : ::String, "version"

    # The image operating system platform, such as Linux or Windows.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The operating system version of the instances that launch from this
    # image. For 			example, Amazon Linux 2, Ubuntu 18, or Microsoft Windows
    # Server 2019.
    member os_version : ::String, "osVersion"

    # The state of the image.
    member state : AWS::Imagebuilder::ImageState, "state"

    # The owner of the image.
    member owner : ::String, "owner"

    # The date on which Image Builder created this image.
    member date_created : ::String, "dateCreated"

    # The output resources that Image Builder produced when it created this
    # image.
    member output_resources : AWS::Imagebuilder::OutputResources, "outputResources"

    # The tags that apply to this image.
    member tags : ::Hash(::String, ::String), "tags"

    # Indicates the type of build that created this image. The build can be
    # initiated in the 			following ways:
    #
    # - **USER_INITIATED** – A manual pipeline build request.
    # - **SCHEDULED** – A pipeline build initiated by a cron expression in
    #   the Image Builder pipeline, or from EventBridge.
    # - **IMPORT** – A VM import created the image to use as the base
    #   image for the recipe.
    # - **IMPORT_ISO** – An ISO disk import created the image.
    member build_type : (AWS::Imagebuilder::BuildType | ::String), "buildType", converter: AWS::Imagebuilder::Converters::BuildType

    # The origin of the base image that Image Builder used to build this
    # image.
    member image_source : (AWS::Imagebuilder::ImageSource | ::String), "imageSource", converter: AWS::Imagebuilder::Converters::ImageSource

    # The time when deprecation occurs for an image resource. This can be a
    # past or future date.
    member deprecation_time : ::Time, "deprecationTime", converter: AWS::JSON::EpochSecondsConverter

    # Identifies the last runtime instance of the lifecycle policy to take
    # action on the image.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    # The logging configuration that's defined for the image.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    define_shape_methods
  end

  # Configure image tests for your pipeline build. Tests run after building
  # the image, to 			verify that the AMI or container image is valid before
  # distributing it.
  class ImageTestsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether tests run after building the image. 			When enabled,
    # tests run after the image build and before image distribution.
    # 			Defaults to `true`.
    member image_tests_enabled : ::Bool, "imageTestsEnabled"

    # The maximum time in minutes that tests are permitted to run. If you
    # don't 			specify a value, Image Builder stores and returns 720.
    #
    # **Note:**
    #
    # The timeout property is not currently active. This value is
    # 				ignored.
    member timeout_minutes : ::Int32, "timeoutMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ImageType, ImageType,
    {Ami, "AMI", ""},
    {Docker, "DOCKER", ""},
  )

  # The defining characteristics of a specific version of an Image Builder
  # image.
  class ImageVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of a specific version of an Image
    # Builder image.
    #
    # **Note:**
    #
    # Semantic versioning is included in each object's Amazon Resource Name
    # (ARN), 	at the level that applies to that object as follows:
    #
    # - Versionless ARNs and Name ARNs do not include specific values in any
    #   of the nodes. The nodes are either left off entirely, or they are
    #   specified as wildcards, for example: x.x.x.
    # - Version ARNs have only the first three nodes: ..
    # - Build version ARNs have all four nodes, and point to a specific
    #   build for a specific version of an object.
    member arn : ::String, "arn"

    # The name of this specific version of an Image Builder image.
    member name : ::String, "name"

    # Specifies whether this image produces an AMI or a container image.
    member type_ : (AWS::Imagebuilder::ImageType | ::String), "type", converter: AWS::Imagebuilder::Converters::ImageType

    # The semantic version of the image. This version follows the semantic
    # 			version syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    member version : ::String, "version"

    # The operating system platform of the image version, for example
    # "Windows" or 			"Linux".
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform

    # The operating system version of the image. For example, Amazon Linux
    # 2023 			or Microsoft Windows Server 2022.
    member os_version : ::String, "osVersion"

    # The owner of the image version.
    member owner : ::String, "owner"

    # The date on which this specific version of the Image Builder image was
    # created.
    member date_created : ::String, "dateCreated"

    # Indicates the type of build that created this image. The build can be
    # initiated in the 			following ways:
    #
    # - **USER_INITIATED** – A manual pipeline build request.
    # - **SCHEDULED** – A pipeline build initiated by a cron expression in
    #   the Image Builder pipeline, or from EventBridge.
    # - **IMPORT** – A VM import created the image to use as the base
    #   image for the recipe.
    # - **IMPORT_ISO** – An ISO disk import created the image.
    member build_type : (AWS::Imagebuilder::BuildType | ::String), "buildType", converter: AWS::Imagebuilder::Converters::BuildType

    # The origin of the base image that Image Builder used to build this
    # image.
    member image_source : (AWS::Imagebuilder::ImageSource | ::String), "imageSource", converter: AWS::Imagebuilder::Converters::ImageSource

    define_shape_methods
  end

  class ImportComponentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the component. Image Builder generates the component ARN
    # from a 			normalized form of the name, so names that differ only in
    # case, spaces, or 			underscores count as the same name. If a component
    # with the same name and 			semantic version already exists in your
    # account in the same Amazon Web Services Region, 			the request creates
    # a new build version for it. If the content is also 			identical to the
    # latest build version, the request fails because the 			component
    # already exists.
    member name : ::String, "name", required: true

    # **Required.**
    # The semantic version of the component. This version follows the
    # semantic version 			syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # The description of the component. Describes the contents of the
    # component.
    member description : ::String, "description"

    # The change description of the component. This description indicates
    # the change that 			has been made in this version, or what makes this
    # version different from other versions 			of the component.
    member change_description : ::String, "changeDescription"

    # **Required.**
    # The type of the component denotes whether the component is used to
    # build the image, or 			only to test it.
    member type_ : (AWS::Imagebuilder::ComponentType | ::String), "type", converter: AWS::Imagebuilder::Converters::ComponentType, required: true

    # **Required.**
    # The format of the resource that you want to import as a component.
    member format : (AWS::Imagebuilder::ComponentFormat | ::String), "format", converter: AWS::Imagebuilder::Converters::ComponentFormat, required: true

    # **Required.**
    # The platform of the component.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform, required: true

    # The data of the component. For the `SHELL` format, this is the
    # 			plain script content. You must specify exactly one of the `data`
    # 			or `uri` properties. For scripts that exceed the inline length
    # 			constraint, use the `uri` property.
    member data : ::String, "data"

    # The uri of the component. Must be an Amazon S3 URL and you must have
    # permission 			to access the Amazon S3 bucket. If you use Amazon S3,
    # you can specify component content up to your 			service quota. Either
    # `data` or `uri` can be used to specify the 			data within the
    # component.
    member uri : ::String, "uri"

    # The Amazon Resource Name (ARN) of the KMS key that is used to encrypt
    # this component. 			This can be either the Key ARN or the Alias ARN.
    # For more information, see [Key identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*. If you don't
    # specify a key, Image Builder encrypts the 			component data with a KMS
    # key that Image Builder owns.
    member kms_key_id : ::String, "kmsKeyId"

    # The tags of the component.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportComponentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the imported component.
    member component_build_version_arn : ::String, "componentBuildVersionArn"

    define_shape_methods
  end

  class ImportDiskImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the image resource that's created from the import. Image
    # Builder 			generates the image ARN from a normalized form of the name,
    # so names that 			differ only in case, spaces, or underscores count as
    # the same name. If an 			image with the same name and semantic version
    # already exists in your 			account in the same Amazon Web Services
    # Region, the import creates a new build version 			for it.
    member name : ::String, "name", required: true

    # **Required.**
    # The semantic version to attach to the image that's created during the
    # import 			process. This version follows the semantic version syntax.
    member semantic_version : ::String, "semanticVersion", required: true

    # The description for your disk image import.
    member description : ::String, "description"

    # **Required.**
    # The operating system platform for the imported image. Allowed values
    # include 			the following: `Windows`.
    member platform : ::String, "platform", required: true

    # **Required.**
    # The operating system version for the imported image. The only
    # supported 			value is `Microsoft Windows 11`.
    member os_version : ::String, "osVersion", required: true

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants Image Builder access 			to perform workflow actions to
    # import an image from a Microsoft ISO file. 			If you don't provide a
    # role, Image Builder uses the Image Builder service-linked role in your
    # 			account, and creates it if it doesn't exist.
    member execution_role : ::String, "executionRole"

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # resource that's used for 			launching the EC2 instance on which the
    # ISO image is built.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", required: true

    # **Required.**
    # The `uri` of the ISO disk file that's stored in Amazon S3, in
    # 			`s3://bucket/key` format. The key must end with the 			`.iso`,
    # `.ISO`, or `.Iso` extension, and the 			bucket must be owned by the
    # account that makes the request.
    member uri : ::String, "uri", required: true

    # The CloudWatch Logs log group where Image Builder sends the import
    # logs. If you 			specify a log group name outside of the
    # `/aws/imagebuilder/` 			namespace, you must also provide an
    # `executionRole` that has 			permission to write to that log group.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    # Tags that are attached to image resources created from the import.
    member tags : ::Hash(::String, ::String), "tags"

    # Configures Secure Boot and UEFI settings for the 			imported image.
    member register_image_options : AWS::Imagebuilder::RegisterImageOptions, "registerImageOptions"

    # Specifies Windows settings for ISO imports.
    member windows_configuration : AWS::Imagebuilder::WindowsConfiguration, "windowsConfiguration"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportDiskImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the Image Builder image resource
    # that this request created. The AMI 			doesn't exist yet when the
    # response returns. The import runs asynchronously, 			and the output
    # AMI appears in the image's output resources when the import
    # 			completes.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  class ImportVmImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the base image that is created by the import process.
    # Image Builder 			generates the image ARN from a normalized form of the
    # name, so names that 			differ only in case, spaces, or underscores
    # count as the same name. If an 			image with the same name and semantic
    # version already exists in your 			account in the same Amazon Web
    # Services Region, the import creates a new build version 			for it.
    member name : ::String, "name", required: true

    # **Required.**
    # The semantic version to attach to the base image that was created
    # during the import 			process. This version follows the semantic
    # version syntax.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Assignment:** For the first three nodes, you can assign any positive
    # integer value, including 	zero. The upper limit is 2^30-1, or
    # 1073741823, for each node. Image Builder automatically assigns the
    # 	build number to the fourth node.
    #
    # **Patterns:** You can use any numeric pattern that adheres to the
    # assignment requirements for 	the nodes that you can assign. For
    # example, you might choose a software version pattern, such as 1.0.0,
    # or 	a date, such as 2021.01.01.
    member semantic_version : ::String, "semanticVersion", required: true

    # The description for the base image that is created by the import
    # process.
    member description : ::String, "description"

    # **Required.**
    # The operating system platform for the imported VM.
    member platform : (AWS::Imagebuilder::Platform | ::String), "platform", converter: AWS::Imagebuilder::Converters::Platform, required: true

    # The operating system version for the imported VM.
    member os_version : ::String, "osVersion"

    # **Required.**
    # The `importTaskId` (API) or `ImportTaskId` (CLI) from the 			Amazon
    # EC2 VM import process. The import task doesn't need to be complete
    # when you 			call ImportVmImage - Image Builder monitors the task and
    # finishes creating the image 			when the task completes.
    member vm_import_task_id : ::String, "vmImportTaskId", required: true

    # The CloudWatch Logs log group where Image Builder sends the import
    # logs. For 			ImportVmImage, the log group name must be within the
    # 			`/aws/imagebuilder/` namespace.
    member logging_configuration : AWS::Imagebuilder::ImageLoggingConfiguration, "loggingConfiguration"

    # Tags that are attached to the import resources.
    member tags : ::Hash(::String, ::String), "tags"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportVmImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the Image Builder image resource
    # that this request created. Image Builder 			records the AMI from the
    # VM import task in the image's output resources 			after the task
    # completes.
    member image_arn : ::String, "imageArn"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  # Details of the infrastructure configuration.
  class InfrastructureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the infrastructure configuration.
    member arn : ::String, "arn"

    # The name of the infrastructure configuration.
    member name : ::String, "name"

    # The description of the infrastructure configuration.
    member description : ::String, "description"

    # The instance types of the infrastructure configuration.
    member instance_types : ::Array(::String), "instanceTypes"

    # The instance profile of the infrastructure configuration.
    member instance_profile_name : ::String, "instanceProfileName"

    # The security group IDs of the infrastructure configuration.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The subnet ID of the infrastructure configuration.
    member subnet_id : ::String, "subnetId"

    # The logging configuration of the infrastructure configuration. When
    # you 			configure S3 logs, Image Builder writes logs from the build and
    # test process to the 			specified bucket under the key prefix.
    member logging : AWS::Imagebuilder::Logging, "logging"

    # The Amazon EC2 key pair of the infrastructure configuration.
    member key_pair : ::String, "keyPair"

    # Indicates whether Image Builder terminates the build and test
    # instances when the image 			build fails. When `false`, Image Builder
    # retains the instance so that you 			can debug it.
    member terminate_instance_on_failure : ::Bool, "terminateInstanceOnFailure"

    # The Amazon Resource Name (ARN) of the SNS topic to which Image Builder
    # 			sends image build event notifications. Specify a standard topic.
    # Image Builder doesn't support FIFO 			topics.
    #
    # **Note:**
    #
    # EC2 Image Builder can't send notifications to SNS topics that are
    # encrypted using keys 				from other accounts. If your SNS topic is
    # encrypted, the key must be owned by the 				same account that owns
    # your Image Builder resources.
    member sns_topic_arn : ::String, "snsTopicArn"

    # The date on which the infrastructure configuration was created.
    member date_created : ::String, "dateCreated"

    # The date on which the infrastructure configuration was last updated.
    member date_updated : ::String, "dateUpdated"

    # The metadata tags assigned to the Amazon EC2 build and test instances
    # that Image Builder 			launches during image creation.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The instance metadata option settings for the infrastructure
    # configuration.
    member instance_metadata_options : AWS::Imagebuilder::InstanceMetadataOptions, "instanceMetadataOptions"

    # The tags of the infrastructure configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # The instance placement settings that define where the build and test
    # 			instances that Image Builder launches during image creation run.
    # These settings 			don't affect instances that you launch from the
    # output image.
    member placement : AWS::Imagebuilder::Placement, "placement"

    # Specifies whether Image Builder terminates build and test instances
    # when image creation 			ends without a failure.
    member terminate_instance_on_completion : ::Bool, "terminateInstanceOnCompletion"

    # The Amazon EC2 Auto Scaling group that Image Builder takes the build
    # instance from, instead of 			launching a new instance. This applies
    # only to the build phase.
    member parent_instance : AWS::Imagebuilder::ParentInstanceConfiguration, "parentInstance"

    define_shape_methods
  end

  # Contains a high-level summary of an infrastructure configuration,
  # including 			the environment settings that Image Builder uses to build
  # and test images.
  class InfrastructureConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the infrastructure configuration.
    member arn : ::String, "arn"

    # The name of the infrastructure configuration.
    member name : ::String, "name"

    # The description of the infrastructure configuration.
    member description : ::String, "description"

    # The date on which the infrastructure configuration was created.
    member date_created : ::String, "dateCreated"

    # The date on which the infrastructure configuration was last updated.
    member date_updated : ::String, "dateUpdated"

    # The metadata tags assigned to the Amazon EC2 build and test instances
    # that Image Builder 			launches during image creation.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The tags of the infrastructure configuration.
    member tags : ::Hash(::String, ::String), "tags"

    # The instance types of the infrastructure configuration.
    member instance_types : ::Array(::String), "instanceTypes"

    # The instance profile of the infrastructure configuration.
    member instance_profile_name : ::String, "instanceProfileName"

    # The instance placement settings that define where the build and test
    # 			instances that Image Builder launches during image creation run.
    # These settings 			don't affect instances that you launch from the
    # output image.
    member placement : AWS::Imagebuilder::Placement, "placement"

    define_shape_methods
  end

  # Information about the factors that influenced the score that Amazon
  # Inspector assigned for a 			finding.
  class InspectorScoreDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CVSS score that Amazon Inspector assigned to the finding after
    # applying its 			adjustments. It includes the score source, CVSS
    # version, scoring vector, 			and the adjustments applied.
    member adjusted_cvss : AWS::Imagebuilder::CvssScoreDetails, "adjustedCvss"

    define_shape_methods
  end

  # Defines block device mappings for the instance used to configure your
  # image.
  class InstanceBlockDeviceMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The device to which these mappings apply.
    member device_name : ::String, "deviceName"

    # The Amazon EBS-specific configuration for this mapping.
    member ebs : AWS::Imagebuilder::EbsInstanceBlockDeviceSpecification, "ebs"

    # The virtual device name for instance ephemeral devices.
    member virtual_name : ::String, "virtualName"

    # Specifies a mapping to remove from the base image.
    member no_device : ::String, "noDevice"

    define_shape_methods
  end

  # Defines a custom base AMI and block device mapping configurations of an
  # instance used 			for building and testing container images.
  class InstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The base image for a container build and test instance. This can
    # contain an AMI ID 			or it can specify an Amazon Web Services Systems
    # Manager (SSM) Parameter Store Parameter, prefixed by `ssm:`,
    # 			followed by the parameter name or ARN.
    #
    # If not specified, Image Builder uses the appropriate ECS-optimized AMI
    # as a base image.
    member image : ::String, "image"

    # Defines the block device mappings for the EC2 instance that Image
    # Builder launches 			to build and test your container image.
    member block_device_mappings : ::Array(AWS::Imagebuilder::InstanceBlockDeviceMapping), "blockDeviceMappings"

    define_shape_methods
  end

  # The instance metadata service (IMDS) settings that Image Builder applies
  # to the EC2 			build and test instances it launches. These settings
  # control how software 			on those instances retrieves instance metadata
  # and IAM role 			credentials.
  class InstanceMetadataOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether a signed token header is required for instance
    # metadata retrieval 			requests. The values affect the response as
    # follows:
    #
    # - **required** – When you retrieve the IAM role credentials, version
    #   2.0 credentials are returned in all cases.
    # - **optional** – You can include a signed token header in your
    #   request to retrieve instance metadata, or you can leave it out. If
    #   you include it, version 2.0 credentials are returned for the IAM
    #   role. Otherwise, version 1.0 credentials are returned.
    #
    # If you don't set a value, the EC2 launch default applies to the
    # 			build and test instances. That default depends on the base AMI and
    # any 			account-level instance metadata defaults. For more information,
    # see [Configure the instance metadata
    # options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html)
    # in the 				*Amazon EC2 User Guide* .
    member http_tokens : ::String, "httpTokens"

    # Limit the number of hops that an instance metadata request can
    # traverse to 			reach its destination. If you don't set a value, the
    # EC2 launch default 			for the instance applies. If HTTP tokens are
    # required, container image 			builds need a minimum of two hops.
    member http_put_response_hop_limit : ::Int32, "httpPutResponseHopLimit"

    define_shape_methods
  end

  struct InvalidPaginationTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have provided an invalid pagination token in your request.
  class InvalidPaginationTokenException < ServiceError
    json_error InvalidPaginationTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterCombinationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a combination of parameters that isn't valid. For
  # 			example, two mutually exclusive parameters, or a parameter without
  # its 			required companion parameter. Review the error message for
  # details.
  class InvalidParameterCombinationException < ServiceError
    json_error InvalidParameterCombinationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The specified parameter is invalid. Review the available parameters for
  # the API 			request.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The value that you provided for the specified parameter is invalid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is malformed or otherwise invalid. Verify the request and
  # try 			again.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidVersionNumberExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your version number is out of bounds or does not follow the required
  # syntax.
  class InvalidVersionNumberException < ServiceError
    json_error InvalidVersionNumberExceptionPayload, message: message, message_key: "message"
  end

  # A set of wildcard version ARNs that always reference the latest
  # 			version of the resource. ARNs are included for the latest version
  # overall, and for the latest 			versions within the same major, minor,
  # and patch levels.
  class LatestVersionReferences
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latest version Amazon Resource Name (ARN) of the Image Builder
    # resource.
    member latest_version_arn : ::String, "latestVersionArn"

    # The latest version Amazon Resource Name (ARN) with the same `major`
    # version of the Image Builder resource.
    member latest_major_version_arn : ::String, "latestMajorVersionArn"

    # The latest version Amazon Resource Name (ARN) with the same `minor`
    # version of the Image Builder resource.
    member latest_minor_version_arn : ::String, "latestMinorVersionArn"

    # The latest version Amazon Resource Name (ARN) with the same `patch`
    # version of the Image Builder resource.
    member latest_patch_version_arn : ::String, "latestPatchVersionArn"

    define_shape_methods
  end

  # Describes the configuration for a launch permission. The launch
  # permission 			modification request is sent to the [Amazon EC2
  # 				ModifyImageAttribute](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifyImageAttribute.html)
  # API on behalf of the user for each Region they have 			selected to
  # distribute the AMI. To make an AMI public, set `userGroups` 			to the
  # value `all`. See the examples for making an AMI public at 				[Amazon
  # EC2
  # 				ModifyImageAttribute](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/API_ModifyImageAttribute.html).
  class LaunchPermissionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Web Services account IDs to grant launch permission to.
    # Each listed account can 			use the distributed AMI to launch
    # instances.
    member user_ids : ::Array(::String), "userIds"

    # The name of the group that you want to grant launch permission to. The
    # only 			supported value is `all`, which makes the distributed AMI
    # 			public.
    member user_groups : ::Array(::String), "userGroups"

    # The ARN for an Amazon Web Services Organization that you want to share
    # your AMI with. For more 			information, see [What is
    # 				Organizations?](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_introduction.html).
    member organization_arns : ::Array(::String), "organizationArns"

    # The ARN for an Organizations organizational unit (OU) that you want to
    # share your AMI with. 			For more information about key concepts for
    # Organizations, see [Organizations 				terminology and
    # concepts](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started_concepts.html).
    member organizational_unit_arns : ::Array(::String), "organizationalUnitArns"

    define_shape_methods
  end

  # Identifies an Amazon EC2 launch template to use for a specific account.
  class LaunchTemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifies the Amazon EC2 launch template to use.
    member launch_template_id : ::String, "launchTemplateId", required: true

    # The account ID that this configuration applies to.
    member account_id : ::String, "accountId"

    # Specifies whether to make the new launch template version that Image
    # Builder creates 			the default version of the launch template. If you
    # don't set a value, 			Image Builder treats it as `true`.
    member set_default_version : ::Bool, "setDefaultVersion", default: false

    define_shape_methods
  end

  # Contains metadata from a runtime instance of a lifecycle policy.
  class LifecycleExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the lifecycle policy runtime instance.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    # The Amazon Resource Name (ARN) of the lifecycle policy that ran.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn"

    # A summary flag that indicates whether the lifecycle execution
    # identified any 			resources to take lifecycle actions on.
    member resources_impacted_summary : AWS::Imagebuilder::LifecycleExecutionResourcesImpactedSummary, "resourcesImpactedSummary"

    # Runtime state that reports whether the lifecycle execution is in
    # progress, 			succeeded, or failed.
    member state : AWS::Imagebuilder::LifecycleExecutionState, "state"

    # The timestamp when the lifecycle runtime instance started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when the lifecycle runtime instance completed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Contains details for a resource that the runtime instance of the
  # 			lifecycle policy identified for action.
  class LifecycleExecutionResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account that owns the impacted resource.
    member account_id : ::String, "accountId"

    # Identifies the impacted resource. The resource ID depends on the type
    # of 			resource, as follows.
    #
    # - Image Builder image resources: Amazon Resource Name (ARN)
    # - Distributed AMIs: AMI ID
    # - Container images distributed to an ECR repository: image URI or SHA
    #   Digest
    member resource_id : ::String, "resourceId"

    # The runtime state of the lifecycle action for this resource.
    member state : AWS::Imagebuilder::LifecycleExecutionResourceState, "state"

    # The action to take for the identified resource.
    member action : AWS::Imagebuilder::LifecycleExecutionResourceAction, "action"

    # The Amazon Web Services Region where the lifecycle execution resource
    # is stored.
    member region : ::String, "region"

    # A list of associated resource snapshots for the impacted resource if
    # 			it’s an AMI.
    member snapshots : ::Array(AWS::Imagebuilder::LifecycleExecutionSnapshotResource), "snapshots"

    # For an impacted container image, this identifies a list of URIs for
    # associated 			container images distributed to ECR repositories.
    member image_uris : ::Array(::String), "imageUris"

    # The starting timestamp from the lifecycle action that was applied to
    # the resource.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The ending timestamp from the lifecycle action that was applied to the
    # resource.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The lifecycle policy action that was identified for the impacted
  # resource.
  class LifecycleExecutionResourceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the lifecycle action that was identified for the resource.
    member name : (AWS::Imagebuilder::LifecycleExecutionResourceActionName | ::String), "name", converter: AWS::Imagebuilder::Converters::LifecycleExecutionResourceActionName

    # The reason why the lifecycle policy action is taken.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecycleExecutionResourceActionName, LifecycleExecutionResourceActionName,
    {Available, "AVAILABLE", ""},
    {Delete, "DELETE", ""},
    {Deprecate, "DEPRECATE", ""},
    {Disable, "DISABLE", ""},
  )

  # Contains the state of an impacted resource that the runtime instance
  # 			of the lifecycle policy identified for action.
  class LifecycleExecutionResourceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The runtime status of the lifecycle action taken for the 			impacted
    # resource.
    member status : (AWS::Imagebuilder::LifecycleExecutionResourceStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecycleExecutionResourceStatus

    # Messaging that clarifies the reason for the assigned status.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecycleExecutionResourceStatus, LifecycleExecutionResourceStatus,
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Skipped, "SKIPPED", ""},
    {Success, "SUCCESS", ""},
  )

  # Contains an indicator that shows whether the lifecycle execution
  # identified 			any resources to take lifecycle actions on.
  class LifecycleExecutionResourcesImpactedSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the lifecycle execution identified any resources to
    # take 			lifecycle actions on.
    member has_impacted_resources : ::Bool, "hasImpactedResources", default: false

    define_shape_methods
  end

  # Contains the state of an impacted snapshot resource that the runtime
  # 			instance of the lifecycle policy identified for action.
  class LifecycleExecutionSnapshotResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the impacted snapshot resource.
    member snapshot_id : ::String, "snapshotId"

    # The runtime status of the lifecycle action taken for the snapshot.
    member state : AWS::Imagebuilder::LifecycleExecutionResourceState, "state"

    define_shape_methods
  end

  # The current state of the runtime instance of the lifecycle policy.
  class LifecycleExecutionState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The runtime status of the lifecycle execution.
    member status : (AWS::Imagebuilder::LifecycleExecutionStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecycleExecutionStatus

    # The reason for the current status.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecycleExecutionStatus, LifecycleExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Cancelled, "CANCELLED", ""},
    {Cancelling, "CANCELLING", ""},
    {Failed, "FAILED", ""},
    {Success, "SUCCESS", ""},
    {Pending, "PENDING", ""},
  )

  # Defines a lifecycle policy resource: its identity, status, execution
  # role, 			resource type, rules, resource selection, timestamps, and tags.
  class LifecyclePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the lifecycle policy resource.
    member arn : ::String, "arn"

    # The name of the lifecycle policy.
    member name : ::String, "name"

    # Optional description for the lifecycle policy.
    member description : ::String, "description"

    # Indicates whether the lifecycle policy resource is enabled. Only
    # enabled 			policies run on their schedule. Disabling or deleting a
    # policy removes its 			schedule and cancels any in-flight lifecycle
    # execution.
    member status : (AWS::Imagebuilder::LifecyclePolicyStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecyclePolicyStatus

    # The name or Amazon Resource Name (ARN) of the IAM role that Image
    # Builder uses to run the lifecycle policy. 			This is a custom role
    # that you create.
    member execution_role : ::String, "executionRole"

    # The type of resources the lifecycle policy targets.
    member resource_type : (AWS::Imagebuilder::LifecyclePolicyResourceType | ::String), "resourceType", converter: AWS::Imagebuilder::Converters::LifecyclePolicyResourceType

    # The list of rules for the lifecycle policy. Each rule pairs an action
    # with a 			filter and optional exclusion rules. A policy can contain at
    # most one rule 			per action type.
    member policy_details : ::Array(AWS::Imagebuilder::LifecyclePolicyDetail), "policyDetails"

    # Resource selection criteria used to run the lifecycle policy.
    member resource_selection : AWS::Imagebuilder::LifecyclePolicyResourceSelection, "resourceSelection"

    # The timestamp when Image Builder created the lifecycle policy
    # resource.
    member date_created : ::Time, "dateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when Image Builder updated the lifecycle policy
    # resource.
    member date_updated : ::Time, "dateUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for the last time Image Builder ran the lifecycle
    # policy.
    member date_last_run : ::Time, "dateLastRun", converter: AWS::JSON::EpochSecondsConverter

    # To help manage your lifecycle policy resources, you can assign your
    # own 			metadata to each resource in the form of tags. Each tag
    # consists of a key and 			an optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Defines one lifecycle policy rule: the action to take, the filter that
  # 			determines which resources the rule applies to, and optional
  # exclusion 			rules.
  class LifecyclePolicyDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Configuration details for the policy action.
    member action : AWS::Imagebuilder::LifecyclePolicyDetailAction, "action", required: true

    # **Required.**
    # Specifies the resources that the lifecycle policy applies to.
    member filter : AWS::Imagebuilder::LifecyclePolicyDetailFilter, "filter", required: true

    # Additional rules to specify resources that should be exempt from
    # policy actions.
    member exclusion_rules : AWS::Imagebuilder::LifecyclePolicyDetailExclusionRules, "exclusionRules"

    define_shape_methods
  end

  # Contains the action configuration for a lifecycle policy rule: the
  # action to 			take, and which underlying resources the action extends to.
  class LifecyclePolicyDetailAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the lifecycle action to take. `DELETE` deletes the 			image
    # resource and, with `includeResources`, also removes 			distributed
    # AMIs, snapshots, or container images. `DEPRECATE` and 			`DISABLE` set
    # the corresponding status on the image resource and, 			if
    # `includeResources.amis` is set, on its distributed AMIs.
    member type_ : (AWS::Imagebuilder::LifecyclePolicyDetailActionType | ::String), "type", converter: AWS::Imagebuilder::Converters::LifecyclePolicyDetailActionType, required: true

    # Specifies which underlying resources the action extends to beyond the
    # Image Builder 			image resource itself: distributed AMIs, their
    # snapshots, or distributed 			container images. `DELETE` rules can
    # include all three, 			`DEPRECATE` and `DISABLE` rules can include AMIs
    # only, 			and you can only include snapshots together with AMIs.
    member include_resources : AWS::Imagebuilder::LifecyclePolicyDetailActionIncludeResources, "includeResources"

    define_shape_methods
  end

  # Specifies how the lifecycle policy should apply actions to selected
  # resources.
  class LifecyclePolicyDetailActionIncludeResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the lifecycle action should apply to distributed
    # AMIs.
    member amis : ::Bool, "amis", default: false

    # Specifies whether the lifecycle action should apply to snapshots
    # associated with distributed AMIs.
    member snapshots : ::Bool, "snapshots", default: false

    # Specifies whether the lifecycle action should apply to distributed
    # containers.
    member containers : ::Bool, "containers", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecyclePolicyDetailActionType, LifecyclePolicyDetailActionType,
    {Delete, "DELETE", ""},
    {Deprecate, "DEPRECATE", ""},
    {Disable, "DISABLE", ""},
  )

  # Specifies resources that lifecycle policy actions should not apply to.
  class LifecyclePolicyDetailExclusionRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains a list of tags that Image Builder uses to skip lifecycle
    # actions for Image Builder image 			resources that have them.
    member tag_map : ::Hash(::String, ::String), "tagMap"

    # Lists configuration values that apply to AMIs that Image Builder
    # should exclude 			from the lifecycle action.
    member amis : AWS::Imagebuilder::LifecyclePolicyDetailExclusionRulesAmis, "amis"

    define_shape_methods
  end

  # Defines criteria for AMIs that are excluded from lifecycle actions.
  class LifecyclePolicyDetailExclusionRulesAmis
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configures whether public AMIs are excluded from the lifecycle action.
    member is_public : ::Bool, "isPublic", default: false

    # Configures Amazon Web Services Regions that are excluded from the
    # lifecycle action.
    member regions : ::Array(::String), "regions"

    # The lifecycle action doesn't apply to AMIs that are shared with any of
    # 			the specified Amazon Web Services accounts.
    member shared_accounts : ::Array(::String), "sharedAccounts"

    # Configures Image Builder to exclude AMIs that were launched within the
    # specified time 			period from lifecycle actions. AMIs with no recorded
    # last-launched time 			aren't excluded by this rule.
    member last_launched : AWS::Imagebuilder::LifecyclePolicyDetailExclusionRulesAmisLastLaunched, "lastLaunched"

    # Lifecycle actions don't apply to AMIs that have any of these tags.
    # Both 			the key and the value must match.
    member tag_map : ::Hash(::String, ::String), "tagMap"

    define_shape_methods
  end

  # Defines criteria to exclude AMIs from lifecycle actions based on the
  # last 			time they were used to launch an instance.
  class LifecyclePolicyDetailExclusionRulesAmisLastLaunched
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The integer number of units for the time period. For example `6`
    # (months).
    member value : ::Int32, "value", required: true

    # **Required.**
    # Defines the unit of time that the lifecycle policy uses to calculate
    # elapsed 			time since the last launch.
    member unit : (AWS::Imagebuilder::LifecyclePolicyTimeUnit | ::String), "unit", converter: AWS::Imagebuilder::Converters::LifecyclePolicyTimeUnit, required: true

    define_shape_methods
  end

  # Defines filters that the lifecycle policy uses to determine impacted
  # resource.
  class LifecyclePolicyDetailFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Filter resources based on either `AGE` or `COUNT`. 			You can only use
    # the count filter with the `DELETE` action 			type.
    member type_ : (AWS::Imagebuilder::LifecyclePolicyDetailFilterType | ::String), "type", converter: AWS::Imagebuilder::Converters::LifecyclePolicyDetailFilterType, required: true

    # **Required.**
    # The number of units for the time period or for the count. For example,
    # a value of 			`6` might refer to six months or six AMIs.
    #
    # **Note:**
    #
    # For count-based filters, this value represents the minimum number of
    # resources 				to keep on hand. If you have fewer resources than this
    # number, the resource is 				excluded from lifecycle actions.
    member value : ::Int32, "value", required: true

    # Defines the unit of time that the lifecycle policy uses to determine
    # impacted 			resources. This is required for age-based rules.
    member unit : (AWS::Imagebuilder::LifecyclePolicyTimeUnit | ::String), "unit", converter: AWS::Imagebuilder::Converters::LifecyclePolicyTimeUnit

    # For age-based filters, this is the number of resources to keep on hand
    # after the lifecycle 			`DELETE` action is applied. Impacted resources
    # are only deleted if you have more than 			this number of resources. If
    # you have fewer resources than this number, the impacted resource 			is
    # not deleted.
    member retain_at_least : ::Int32, "retainAtLeast"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecyclePolicyDetailFilterType, LifecyclePolicyDetailFilterType,
    {Age, "AGE", ""},
    {Count, "COUNT", ""},
  )

  # Resource selection criteria for the lifecycle policy. You must provide
  # 			exactly one selection criteria: either recipes or a tag map, not
  # both.
  class LifecyclePolicyResourceSelection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of recipes that are used as selection criteria for the output
    # 			images that the lifecycle policy applies to.
    member recipes : ::Array(AWS::Imagebuilder::LifecyclePolicyResourceSelectionRecipe), "recipes"

    # A list of tags that are used as selection criteria for the Image
    # Builder image 			resources that the lifecycle policy applies to.
    member tag_map : ::Hash(::String, ::String), "tagMap"

    define_shape_methods
  end

  # Specifies an Image Builder recipe that the lifecycle policy uses for
  # resource selection.
  class LifecyclePolicyResourceSelectionRecipe
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of an Image Builder recipe that the lifecycle policy uses for
    # resource selection.
    member name : ::String, "name", required: true

    # **Required.**
    # The version of the Image Builder recipe specified by the `name` field.
    member semantic_version : ::String, "semanticVersion", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecyclePolicyResourceType, LifecyclePolicyResourceType,
    {AmiImage, "AMI_IMAGE", ""},
    {ContainerImage, "CONTAINER_IMAGE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecyclePolicyStatus, LifecyclePolicyStatus,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # Contains a summary of lifecycle policy resources.
  class LifecyclePolicySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the lifecycle policy.
    member arn : ::String, "arn"

    # The name of the lifecycle policy.
    member name : ::String, "name"

    # Optional description for the lifecycle policy.
    member description : ::String, "description"

    # The lifecycle policy resource status.
    member status : (AWS::Imagebuilder::LifecyclePolicyStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecyclePolicyStatus

    # The name or Amazon Resource Name (ARN) of the IAM role that Image
    # Builder uses to run the lifecycle policy.
    member execution_role : ::String, "executionRole"

    # The type of resources the lifecycle policy targets.
    member resource_type : (AWS::Imagebuilder::LifecyclePolicyResourceType | ::String), "resourceType", converter: AWS::Imagebuilder::Converters::LifecyclePolicyResourceType

    # The timestamp when Image Builder created the lifecycle policy
    # resource.
    member date_created : ::Time, "dateCreated", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp when Image Builder updated the lifecycle policy
    # resource.
    member date_updated : ::Time, "dateUpdated", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp for the last time Image Builder ran the lifecycle
    # policy.
    member date_last_run : ::Time, "dateLastRun", converter: AWS::JSON::EpochSecondsConverter

    # To help manage your lifecycle policy resources, you can assign your
    # own 			metadata to each resource in the form of tags. Each tag
    # consists of a key and 			an optional value, both of which you define.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::LifecyclePolicyTimeUnit, LifecyclePolicyTimeUnit,
    {Days, "DAYS", ""},
    {Weeks, "WEEKS", ""},
    {Months, "MONTHS", ""},
    {Years, "YEARS", ""},
  )

  class ListComponentBuildVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The component version ARN whose build versions you want to list. The
    # ARN 			must specify an exact version, without a build number suffix.
    # If you 			don't specify an ARN, Image Builder returns build versions
    # for the components 			that your account owns.
    #
    # If the ARN that you specify doesn't exist, Image Builder returns an
    # empty list 			rather than a `ResourceNotFoundException` error.
    member component_version_arn : ::String, "componentVersionArn"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentBuildVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of component summaries. Each summary represents one build
    # version 			of the specified component version, or of the components
    # that your account 			owns if you didn't specify an ARN. Deprecated
    # build versions aren't 			included.
    member component_summary_list : ::Array(AWS::Imagebuilder::ComponentSummary), "componentSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters results based on the type of owner for the component. By
    # default, this request 			returns a list of components that your
    # account owns. To see results for other types of 			owners, you can
    # specify components that Amazon manages, components from the 			Amazon
    # Web Services Marketplace, third party components, or components that
    # other accounts have shared 			with you.
    member owner : (AWS::Imagebuilder::Ownership | ::String), "owner", converter: AWS::Imagebuilder::Converters::Ownership

    # Use the following filters to streamline results:
    #
    # - `description`
    # - `name`
    # - `platform`
    # - `productCodes`
    # - `status`
    # - `supportedOsVersion`
    # - `type`
    # - `version`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # Specifies whether to return one entry per component name, with all
    # versions 			of each component aggregated. Defaults to `false`, which
    # returns 			one entry per component version. You can't combine this
    # option with the 			`version` filter.
    member by_name : ::Bool, "byName"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListComponentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of component semantic versions.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    member component_version_list : ::Array(AWS::Imagebuilder::ComponentVersion), "componentVersionList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContainerRecipesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Returns container recipes belonging to the specified owner, that have
    # been 			shared with you. You can omit this field to return container
    # recipes 			belonging to your account. For container recipes, the valid
    # owner values are 			`Self`, `Shared`, and `Amazon`.
    member owner : (AWS::Imagebuilder::Ownership | ::String), "owner", converter: AWS::Imagebuilder::Converters::Ownership

    # Use the following filters to streamline results:
    #
    # - `containerType`
    # - `name`
    # - `parentImage`
    # - `platform`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListContainerRecipesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of container recipes returned for the request.
    member container_recipe_summary_list : ::Array(AWS::Imagebuilder::ContainerRecipeSummary), "containerRecipeSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDistributionConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can filter on `name` to streamline results.
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDistributionConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of distributions.
    member distribution_configuration_summary_list : ::Array(AWS::Imagebuilder::DistributionConfigurationSummary), "distributionConfigurationSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageBuildVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the image version whose build
    # versions you want to retrieve. 			The ARN must specify an exact
    # version 			(`..`) - wildcards aren't allowed. 			This parameter is
    # optional. If you don't specify it, Image Builder returns build
    # 			versions for all of the images in your account.
    #
    # If the ARN that you specify doesn't exist, Image Builder returns an
    # empty list 			rather than a `ResourceNotFoundException` error.
    member image_version_arn : ::String, "imageVersionArn"

    # Use the following filters to streamline results:
    #
    # - `name`
    # - `osVersion`
    # - `platform`
    # - `type`
    # - `version`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageBuildVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of image build versions.
    member image_summary_list : ::Array(AWS::Imagebuilder::ImageSummary), "imageSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image build version whose
    # packages you want to list. The 			value must be a full build version
    # ARN.
    member image_build_version_arn : ::String, "imageBuildVersionArn", required: true

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of Image Packages returned in the response.
    member image_package_list : ::Array(AWS::Imagebuilder::ImagePackage), "imagePackageList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePipelineImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image pipeline whose images you
    # want to 			view.
    #
    # If the ARN that you specify doesn't exist, Image Builder returns an
    # empty list 			rather than a `ResourceNotFoundException` error.
    member image_pipeline_arn : ::String, "imagePipelineArn", required: true

    # Use the following filters to streamline results:
    #
    # - `name`
    # - `version`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePipelineImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of images built by this pipeline.
    member image_summary_list : ::Array(AWS::Imagebuilder::ImageSummary), "imageSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePipelinesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use the following filters to streamline results:
    #
    # - `description`
    # - `distributionConfigurationArn`
    # - `imageRecipeArn`
    # - `infrastructureConfigurationArn`
    # - `name`
    # - `status`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagePipelinesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of image pipelines.
    member image_pipeline_list : ::Array(AWS::Imagebuilder::ImagePipeline), "imagePipelineList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageRecipesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can specify the recipe owner to filter results by that owner. By
    # default, this request will 			only show image recipes owned by your
    # account. To filter by a different owner, specify one of the 			`Valid
    # Values` that are listed for this parameter.
    member owner : (AWS::Imagebuilder::Ownership | ::String), "owner", converter: AWS::Imagebuilder::Converters::Ownership

    # Use the following filters to streamline results:
    #
    # - `name`
    # - `parentImage`
    # - `platform`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageRecipesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # A list of `ImageRecipeSummary` objects that contain identifying
    # characteristics for the 			image recipe, such as the name, the Amazon
    # Resource Name (ARN), and the date created, along with other key
    # details.
    member image_recipe_summary_list : ::Array(AWS::Imagebuilder::ImageRecipeSummary), "imageRecipeSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageScanFindingAggregationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter name and value pair that determines the type of aggregation
    # 			that Image Builder returns. Use one of the following filter names:
    #
    # - `imageBuildVersionArn`
    # - `imagePipelineArn`
    # - `vulnerabilityId`
    #
    # If you don't specify a filter, Image Builder returns an aggregation
    # for your account.
    member filter : AWS::Imagebuilder::Filter, "filter"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageScanFindingAggregationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The aggregation type specifies what type of key is used to group the
    # image scan 			findings. Image Builder returns results based on the
    # request filter. If you didn't specify a 			filter in the request, the
    # type defaults to `accountId`.
    #
    # **Aggregation types**
    #
    # - accountId
    # - imageBuildVersionArn
    # - imagePipelineArn
    # - vulnerabilityId
    #
    # Each aggregation includes counts by severity level for medium severity
    # and higher 			level findings, plus a total for all of the findings for
    # each key value.
    member aggregation_type : ::String, "aggregationType"

    # An array of image scan finding aggregations that match the filter
    # criteria.
    member responses : ::Array(AWS::Imagebuilder::ImageScanFindingAggregation), "responses"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageScanFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of name value pairs that you can use to filter your results.
    # You can use the 			following filters to streamline results:
    #
    # - `imageBuildVersionArn` – Filters findings by the image build
    #   version that was scanned.
    # - `imagePipelineArn` – Filters findings by the pipeline that created
    #   the scanned image.
    # - `vulnerabilityId` – Filters findings by vulnerability ID, for
    #   example a CVE ID.
    # - `severity` – Filters findings by severity level.
    #
    # If you don't request a filter, then all findings in your account are
    # listed.
    member filters : ::Array(AWS::Imagebuilder::ImageScanFindingsFilter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImageScanFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The image scan findings for your account that meet your request filter
    # 			criteria.
    member findings : ::Array(AWS::Imagebuilder::ImageScanFinding), "findings"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListImagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the list to images owned by you, by Amazon, or shared with you
    # by other accounts. 		By default, only your account's images are
    # returned.
    member owner : (AWS::Imagebuilder::Ownership | ::String), "owner", converter: AWS::Imagebuilder::Converters::Ownership

    # Use the following filters to streamline results:
    #
    # - `name`
    # - `osVersion`
    # - `platform`
    # - `type`
    # - `version`
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # Specifies whether to return one entry per image name, with all
    # versions of 			each image aggregated. Defaults to `false`, which
    # returns one 			entry per image version. You can't combine this option
    # with the 			`version` filter.
    member by_name : ::Bool, "byName"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    # Specifies whether to include deprecated Amazon-managed images in the
    # 			results. Deprecated images that you own are always returned.
    # Defaults to 			`false`.
    member include_deprecated : ::Bool, "includeDeprecated"

    define_shape_methods
  end

  class ListImagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of image semantic versions.
    #
    # **Note:**
    #
    # The semantic version has four nodes: ../. 	You can assign values for
    # the first three, and can filter on all of them.
    #
    # **Filtering:** You can use wildcards (x) to specify the most recent
    # versions or nodes when 	selecting the base image or components for
    # your recipe. When you use a wildcard in any node, all nodes 	to the
    # right of the first wildcard must also be wildcards.
    member image_version_list : ::Array(AWS::Imagebuilder::ImageVersion), "imageVersionList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInfrastructureConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # You can filter on `name` to streamline results.
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListInfrastructureConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The list of infrastructure configurations.
    member infrastructure_configuration_summary_list : ::Array(AWS::Imagebuilder::InfrastructureConfigurationSummary), "infrastructureConfigurationSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecycleExecutionResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for a runtime instance of the lifecycle policy.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId", required: true

    # The Amazon Resource Name (ARN) of an image build version to get the
    # output resources for, 			such as AMIs or container images in Amazon
    # ECR. You can get this value from the 			`resourceId` in the top-level
    # response. If you leave this 			property empty, the response lists the
    # Image Builder resources that the lifecycle 			execution identified for
    # lifecycle actions. If the image build version that 			you specify in
    # `parentResourceId` wasn't part of this 			lifecycle execution, the
    # response contains an empty list.
    member parent_resource_id : ::String, "parentResourceId"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecycleExecutionResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the runtime instance of the lifecycle
    # policy.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    # The current state of the lifecycle runtime instance.
    member lifecycle_execution_state : AWS::Imagebuilder::LifecycleExecutionState, "lifecycleExecutionState"

    # A list of resources that were identified for lifecycle actions.
    member resources : ::Array(AWS::Imagebuilder::LifecycleExecutionResource), "resources"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecycleExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to list
    # lifecycle executions. Specify a 			lifecycle policy ARN to list its
    # executions, or an image build version ARN 			to list the executions
    # that StartResourceStateUpdate 			started for that image. Other ARN
    # types aren't valid for this 			request.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class ListLifecycleExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lifecycle runtime instances for the specified resource.
    member lifecycle_executions : ::Array(AWS::Imagebuilder::LifecycleExecution), "lifecycleExecutions"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecyclePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use the following filters to streamline results: `name`,
    # 			`resourceType`, and `status`. Filter names are 			matched exactly
    # as shown.
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListLifecyclePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of lifecycle policies in your Amazon Web Services account that
    # meet the criteria 			specified in the request.
    member lifecycle_policy_summary_list : ::Array(AWS::Imagebuilder::LifecyclePolicySummary), "lifecyclePolicySummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource whose tags you want to
    # retrieve.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the specified resource.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class ListWaitingWorkflowStepsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWaitingWorkflowStepsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of the workflow steps that are waiting for action in your
    # 			Amazon Web Services account. Each step is paused at a
    # `WaitForAction` step, and 			remains in the list until you respond
    # with 			SendWorkflowStepAction or the wait times out.
    member steps : ::Array(AWS::Imagebuilder::WorkflowStepExecution), "steps"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowBuildVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the workflow resource for which to
    # get a list of build versions. 			The version segments can contain
    # wildcards (`x`) to match multiple 			versions of the workflow. If you
    # don't specify an ARN, the response lists build 			versions for all of
    # the workflows in your account.
    member workflow_version_arn : ::String, "workflowVersionArn"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowBuildVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains metadata for the build versions of the workflow
    # 			resource specified in the request.
    member workflow_summary_list : ::Array(AWS::Imagebuilder::WorkflowSummary), "workflowSummaryList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    # **Required.**
    # List all workflow runtime instances for the specified image build
    # version 			resource ARN.
    member image_build_version_arn : ::String, "imageBuildVersionArn", required: true

    define_shape_methods
  end

  class ListWorkflowExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # An array of runtime details that represents each time a workflow ran
    # for 			the requested image build version. Image Builder retains
    # workflow execution records 			for a limited time, so this array can be
    # empty for older image build 			versions.
    member workflow_executions : ::Array(AWS::Imagebuilder::WorkflowExecutionMetadata), "workflowExecutions"

    # The resource Amazon Resource Name (ARN) of the image build version for
    # which you requested a list of 			workflow runtime details.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The failure reason for the image build version, if it's in a failed
    # state. 			This comes from the image itself, not from an individual
    # workflow, so it's 			available even when no workflow executions remain
    # for the image.
    member message : ::String, "message"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowStepExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    # **Required.**
    # The unique identifier that Image Builder assigned to keep track of
    # runtime details 			when it ran the workflow.
    member workflow_execution_id : ::String, "workflowExecutionId", required: true

    define_shape_methods
  end

  class ListWorkflowStepExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # Contains an array of runtime details that represents each step in this
    # runtime 			instance of the workflow.
    member steps : ::Array(AWS::Imagebuilder::WorkflowStepMetadata), "steps"

    # The build version Amazon Resource Name (ARN) for the Image Builder
    # workflow resource that defines the steps for 			this runtime instance
    # of the workflow.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # The unique identifier that Image Builder assigned to keep track of
    # runtime details 			when it ran the workflow.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # The image build version resource Amazon Resource Name (ARN) that's
    # associated with the specified runtime 			instance of the workflow.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The output message from the list action, if applicable.
    member message : ::String, "message"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters results based on the workflow owner. By default, this request
    # returns 			the workflows that your account owns (`Self`). Specify
    # 			`Amazon` to list the workflows that Image Builder manages. Image
    # Builder rejects 			the `Shared` and `ThirdParty` owner values for
    # 			workflows, and `AWSMarketplace` returns no results.
    member owner : (AWS::Imagebuilder::Ownership | ::String), "owner", converter: AWS::Imagebuilder::Converters::Ownership

    # Filters to narrow the list of workflows. You can filter on 			`name`,
    # `version`, `description`, and 			`type`.
    member filters : ::Array(AWS::Imagebuilder::Filter), "filters"

    # Specifies whether to return one entry per workflow name, with all
    # versions of 			each workflow aggregated. Defaults to `false`, which
    # returns one 			entry per workflow version. You can't combine this
    # option with the 			`version` filter.
    member by_name : ::Bool, "byName"

    # The maximum number of items to return in a single request. If you
    # don't specify 	a value, Image Builder returns up to 25 items. The
    # largest page size that you can request is 100 items. 	A page can
    # contain fewer items than the maximum, with a `nextToken` to continue
    # paging.
    member max_results : ::Int32, "maxResults"

    # A token to specify where to start paginating. Use the `nextToken`
    # value 	from a previously truncated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWorkflowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of workflow versions that match the request criteria.
    member workflow_version_list : ::Array(AWS::Imagebuilder::WorkflowVersion), "workflowVersionList"

    # The next token used for paginated responses. When this field isn't
    # empty, 	there are additional elements that the service hasn't included
    # in this request. Use this token 		with the next request to retrieve
    # additional objects.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Logging configuration defines where Image Builder uploads your logs.
  class Logging
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon S3 logging configuration.
    member s3_logs : AWS::Imagebuilder::S3Logs, "s3Logs"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::MarketplaceResourceType, MarketplaceResourceType,
    {ComponentData, "COMPONENT_DATA", ""},
    {ComponentArtifact, "COMPONENT_ARTIFACT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::MaximumSeverityLabel, MaximumSeverityLabel,
    {Informational, "INFORMATIONAL", ""},
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::OnWorkflowFailure, OnWorkflowFailure,
    {Continue, "CONTINUE", ""},
    {Abort, "ABORT", ""},
  )

  # The resources produced by this image.
  class OutputResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon EC2 AMIs created by this image. The list contains one entry
    # per 			AMI, including copies that distribution created in each target
    # 			Amazon Web Services Region and account.
    member amis : ::Array(AWS::Imagebuilder::Ami), "amis"

    # The container images that Image Builder created when it built this
    # image, stored in 			the output Amazon ECR repository.
    member containers : ::Array(AWS::Imagebuilder::Container), "containers"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::Ownership, Ownership,
    {Self, "Self", ""},
    {Shared, "Shared", ""},
    {Amazon, "Amazon", ""},
    {Thirdparty, "ThirdParty", ""},
    {AwsMarketplace, "AWSMarketplace", ""},
  )

  # Information about package vulnerability findings.
  class PackageVulnerabilityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique identifier for this vulnerability.
    member vulnerability_id : ::String, "vulnerabilityId", required: true

    # The packages that this vulnerability impacts.
    member vulnerable_packages : ::Array(AWS::Imagebuilder::VulnerablePackage), "vulnerablePackages"

    # The source of the vulnerability information.
    member source : ::String, "source"

    # The CVSS scores for the vulnerability in this finding, as published
    # 			by the vulnerability sources. Sources include NVD and the operating
    # system 			vendor, and scores can span CVSS versions.
    member cvss : ::Array(AWS::Imagebuilder::CvssScore), "cvss"

    # Vulnerabilities that are often related to the findings for the
    # package.
    member related_vulnerabilities : ::Array(::String), "relatedVulnerabilities"

    # A link to the source of the vulnerability information.
    member source_url : ::String, "sourceUrl"

    # The severity that the vendor assigned to this vulnerability type.
    member vendor_severity : ::String, "vendorSeverity"

    # The date and time when this vulnerability was first added to the
    # vendor's 			database.
    member vendor_created_at : ::Time, "vendorCreatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the vendor last updated this vulnerability in
    # their 			database.
    member vendor_updated_at : ::Time, "vendorUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Links to web pages that contain details about the vulnerabilities that
    # Amazon Inspector 			identified for the package.
    member reference_urls : ::Array(::String), "referenceUrls"

    define_shape_methods
  end

  # Settings for building on an instance that is already running, instead of
  # an 			instance that Image Builder launches for the build.
  class ParentInstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon EC2 Auto Scaling group that Image Builder takes the build
    # instance from. This is 			required when you specify `parentInstance`.
    member auto_scaling_group : AWS::Imagebuilder::AutoScalingGroupConfiguration, "autoScalingGroup", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::PipelineExecutionStartCondition, PipelineExecutionStartCondition,
    {ExpressionMatchOnly, "EXPRESSION_MATCH_ONLY", ""},
    {ExpressionMatchAndDependencyUpdatesAvailable, "EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE", ""},
  )

  # The logging configuration that's defined for pipeline execution.
  class PipelineLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the CloudWatch Logs log group name for image build logs.
    # 			The log group name can contain alphanumeric characters, hyphens,
    # 			underscores, forward slashes, and periods, up to 512 characters.
    # 			Log group names not starting with `/aws/imagebuilder/` 			require
    # an `executionRole` with CloudWatch Logs write 			permissions. If not
    # specified, defaults to 			`/aws/imagebuilder/image-name`.
    member image_log_group_name : ::String, "imageLogGroupName"

    # Specifies the CloudWatch Logs log group name for pipeline execution
    # 			logs. The log group name can contain alphanumeric characters,
    # hyphens, 			underscores, forward slashes, and periods, up to 512
    # characters. 			Log group names not starting with `/aws/imagebuilder/`
    # 			require an `executionRole` with CloudWatch Logs write
    # 			permissions. If not specified, defaults to
    # 			`/aws/imagebuilder/pipeline/pipeline-name`.
    member pipeline_log_group_name : ::String, "pipelineLogGroupName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::PipelineStatus, PipelineStatus,
    {Disabled, "DISABLED", ""},
    {Enabled, "ENABLED", ""},
  )

  # By default, EC2 instances run on shared tenancy hardware. This means
  # that multiple 			Amazon Web Services accounts might share the same
  # physical hardware. When you use dedicated hardware, 			the physical
  # server that hosts your instances is dedicated to your Amazon Web
  # Services account. 			Instance placement settings contain the details for
  # the physical hardware where 			instances that Image Builder launches
  # during image creation will run.
  class Placement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Availability Zone where your build and test instances will launch.
    member availability_zone : ::String, "availabilityZone"

    # The tenancy of the instance. An instance with a tenancy of `dedicated`
    # 			runs on single-tenant hardware. An instance with a tenancy of
    # `host` runs 			on a Dedicated Host.
    #
    # If tenancy is set to `host`, then you can optionally specify one
    # target 			for placement – either host ID or host resource group ARN.
    # If automatic placement 			is enabled for your host, and you don't
    # specify any placement target, Amazon EC2 will try to 			find an
    # available host for your build and test instances.
    member tenancy : (AWS::Imagebuilder::TenancyType | ::String), "tenancy", converter: AWS::Imagebuilder::Converters::TenancyType

    # The ID of the Dedicated Host on which build and test instances run.
    # This only 			applies if `tenancy` is `host`.
    member host_id : ::String, "hostId"

    # The Amazon Resource Name (ARN) of the host resource group in which to
    # launch build and test instances. 			This only applies if `tenancy` is
    # `host`.
    member host_resource_group_arn : ::String, "hostResourceGroupArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::Platform, Platform,
    {Windows, "Windows", ""},
    {Linux, "Linux", ""},
    {Macos, "macOS", ""},
  )

  # Information about a single product code.
  class ProductCodeListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # For Amazon Web Services Marketplace components, this contains the
    # product code ID that can be stamped onto 			an EC2 AMI to ensure that
    # components are billed correctly. If this property is empty, 			it
    # might mean that the component is not published.
    member product_code_id : ::String, "productCodeId", required: true

    # **Required.**
    # The owner of the product code that's billed. If this property is
    # 			empty, it might mean that the component is not published.
    member product_code_type : (AWS::Imagebuilder::ProductCodeType | ::String), "productCodeType", converter: AWS::Imagebuilder::Converters::ProductCodeType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ProductCodeType, ProductCodeType,
    {Marketplace, "marketplace", ""},
  )

  class PutComponentPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the component that this policy
    # should be applied 			to.
    member component_arn : ::String, "componentArn", required: true

    # **Required.**
    # The policy to apply.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutComponentPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the component that this policy was
    # applied 			to.
    member component_arn : ::String, "componentArn"

    define_shape_methods
  end

  class PutContainerRecipePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the container recipe that this
    # policy should be 			applied to.
    member container_recipe_arn : ::String, "containerRecipeArn", required: true

    # **Required.**
    # The policy to apply to the container recipe.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutContainerRecipePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the container recipe that this
    # policy was applied 			to.
    member container_recipe_arn : ::String, "containerRecipeArn"

    define_shape_methods
  end

  class PutImagePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image that this policy should be
    # applied 			to.
    member image_arn : ::String, "imageArn", required: true

    # **Required.**
    # The resource policy to apply to the image, as a JSON policy document.
    # 			Image Builder validates the policy with Amazon Web Services RAM
    # before applying it, and rejects 			invalid policies with
    # `InvalidParameterValueException`.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutImagePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the image that this policy was
    # applied to.
    member image_arn : ::String, "imageArn"

    define_shape_methods
  end

  class PutImageRecipePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image recipe that this policy
    # should be applied 			to.
    member image_recipe_arn : ::String, "imageRecipeArn", required: true

    # **Required.**
    # The policy to apply.
    member policy : ::String, "policy", required: true

    define_shape_methods
  end

  class PutImageRecipePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The Amazon Resource Name (ARN) of the image recipe that this policy
    # was applied 			to.
    member image_recipe_arn : ::String, "imageRecipeArn"

    define_shape_methods
  end

  # Contains details about a distribution or image configuration failure for
  # a single 			Region.
  class RegionFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Region where the failure occurred.
    member region : ::String, "region"

    # The failure status for the Region. Indicates whether the process
    # failed, was 			canceled, or timed out.
    member status : (AWS::Imagebuilder::RegionFailureStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::RegionFailureStatus

    # The image configuration step where the failure occurred. Image Builder
    # sets this property 			when the failure happened during
    # post-distribution configuration, such as launch 			template updates or
    # virtual machine (VM) export. This property doesn't appear 			for
    # failures that occurred while Image Builder copied the image to the
    # Region.
    member image_configuration_step : (AWS::Imagebuilder::ImageConfigurationStep | ::String), "imageConfigurationStep", converter: AWS::Imagebuilder::Converters::ImageConfigurationStep

    # The error message for the failure in the Region.
    member error_message : ::String, "errorMessage"

    # The account ID of the account that the image was distributed to in the
    # 			Region.
    member target_account_id : ::String, "targetAccountId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::RegionFailureStatus, RegionFailureStatus,
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Controls Secure Boot and UEFI data settings for the resulting image
  # 			during ISO imports. For more information, see [UEFI Secure Boot for
  # Amazon EC2
  # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/uefi-secure-boot.html)
  # in 			the *Amazon EC2 User Guide* .
  class RegisterImageOptions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether Secure Boot is enabled for the output AMI. 			The
    # default value is `true`. To disable Secure Boot 			for custom unsigned
    # drivers, set this value to `false`.
    member secure_boot_enabled : ::Bool, "secureBootEnabled"

    # A Base64-encoded representation of the non-volatile UEFI variable
    # store. 			You can specify this parameter only when
    # 			`secureBootEnabled` is `true` or 			unspecified. You can inspect
    # and modify the UEFI data by using 			the [python-uefivars tool on
    # GitHub](https://github.com/awslabs/python-uefivars).
    #
    # For more information, see [UEFI 				variables for Amazon EC2
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/uefi-variables.html).
    member uefi_data : ::String, "uefiData"

    define_shape_methods
  end

  # Information about how to remediate a finding.
  class Remediation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about the recommended course of
    # action to 			remediate the finding.
    member recommendation : AWS::Imagebuilder::RemediationRecommendation, "recommendation"

    define_shape_methods
  end

  # Details about the recommended course of action to remediate the finding.
  class RemediationRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recommended course of action to remediate the finding.
    member text : ::String, "text"

    # A link to more information about the recommended remediation for this
    # 			vulnerability.
    member url : ::String, "url"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource that you are trying to create already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted to mutate or delete a resource with a dependency that
  # prohibits 			this action. See the error message for more details.
  class ResourceDependencyException < ServiceError
    json_error ResourceDependencyExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource that you are trying to operate on is currently in use.
  # Review the message 			details and retry later.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # At least one of the resources referenced by your request does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The state to apply to the image resource in a resource state update
  # 			request.
  class ResourceState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status to which you want to move the image resource. Set the
    # status to 			`AVAILABLE` to restore an image that's currently
    # deprecated 			or disabled.
    member status : (AWS::Imagebuilder::ResourceStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::ResourceStatus

    define_shape_methods
  end

  # Additional rules to specify resources that should be exempt from ad-hoc
  # lifecycle actions.
  class ResourceStateUpdateExclusionRules
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Defines criteria for AMIs that Image Builder should exclude from the
    # resource 			state update.
    member amis : AWS::Imagebuilder::LifecyclePolicyDetailExclusionRulesAmis, "amis"

    define_shape_methods
  end

  # Specifies which underlying resources the resource state update applies
  # to, 			in addition to the Image Builder image resource itself:
  # distributed AMIs and their 			snapshots for AMI images, or distributed
  # container images for container 			images.
  class ResourceStateUpdateIncludeResources
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the lifecycle action should apply to distributed
    # AMIs.
    member amis : ::Bool, "amis", default: false

    # Specifies whether the lifecycle action should apply to snapshots
    # associated with distributed AMIs.
    member snapshots : ::Bool, "snapshots", default: false

    # Specifies whether the lifecycle action should apply to distributed
    # containers.
    member containers : ::Bool, "containers", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::ResourceStatus, ResourceStatus,
    {Available, "AVAILABLE", ""},
    {Deleted, "DELETED", ""},
    {Deprecated, "DEPRECATED", ""},
    {Disabled, "DISABLED", ""},
  )

  class RetryImageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image build version that you
    # want to retry. The image 			must be in the `FAILED` or `CANCELLED`
    # state.
    member image_build_version_arn : ::String, "imageBuildVersionArn", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RetryImageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The ARN of the image to be retried.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  # Properties that configure exporting the output image to a disk image
  # file in 			an Amazon S3 bucket, in a format that's compatible with your
  # VMs.
  class S3ExportConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the role that grants VM Import/Export permission to export
    # images to your 			S3 bucket.
    member role_name : ::String, "roleName", required: true

    # **Required.**
    # Export the updated image to one of the following supported disk image
    # formats:
    #
    # - **Virtual Hard Disk (VHD)** – Compatible with Citrix Xen and
    #   Microsoft Hyper-V virtualization products.
    # - **Stream-optimized ESX Virtual Machine Disk (VMDK)** – Compatible
    #   with VMware ESX and VMware vSphere versions 4, 5, and 6.
    # - **Raw** – Raw format.
    member disk_image_format : (AWS::Imagebuilder::DiskImageFormat | ::String), "diskImageFormat", converter: AWS::Imagebuilder::Converters::DiskImageFormat, required: true

    # **Required.**
    # The S3 bucket in which to store the output disk images for your VM.
    member s3_bucket : ::String, "s3Bucket", required: true

    # The Amazon S3 path for the bucket where the output disk images for
    # your VM are 			stored.
    member s3_prefix : ::String, "s3Prefix"

    define_shape_methods
  end

  # Amazon S3 logging configuration.
  class S3Logs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of an existing Amazon S3 bucket where Image Builder saves
    # build logs. The bucket 			isn't validated when you create or update
    # the configuration, and Image Builder 			doesn't create it. The
    # instance profile associated with this 			infrastructure configuration
    # must have permission to write to the 			bucket.
    member s3_bucket_name : ::String, "s3BucketName"

    # The Amazon S3 key prefix under which Image Builder writes build and
    # test logs in the 			bucket.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    define_shape_methods
  end

  # A condition that sets which findings from an on-demand AMI scan fail the
  # 			image. Image Builder checks the output AMI's findings against this
  # condition during 			the test phase.
  class ScanResultCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The maximum severity allowed for findings on the output AMI. 			A
    # finding above this severity fails the image, unless 			`fixAvailable`
    # excludes it. Valid values are 			`INFORMATIONAL`, `LOW`, `MEDIUM`,
    # 			and `HIGH`. A `CRITICAL` finding that counts 			always fails the
    # image.
    member maximum_severity_label : (AWS::Imagebuilder::MaximumSeverityLabel | ::String), "maximumSeverityLabel", converter: AWS::Imagebuilder::Converters::MaximumSeverityLabel, required: true

    # Specifies whether only findings that have a fix available count toward
    # 			`maximumSeverityLabel`. When `false`, Image Builder counts 			every
    # finding. The default is `true`.
    member fix_available : ::Bool, "fixAvailable"

    define_shape_methods
  end

  # A schedule configures when and how often a pipeline will automatically
  # create a new 			image.
  class Schedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The expression determines how often EC2 Image Builder evaluates your
    # 				`pipelineExecutionStartCondition`. You can specify a cron
    # 				expression, or a rate expression such as `rate(1 day)`.
    #
    # For information on how to format a cron expression in Image Builder,
    # see [Use 				cron expressions in EC2 Image
    # Builder](https://docs.aws.amazon.com/imagebuilder/latest/userguide/image-builder-cron.html).
    member schedule_expression : ::String, "scheduleExpression"

    # The timezone that applies to the scheduling expression. Specify a
    # value in 			[IANA timezone
    # 				format](https://www.joda.org/joda-time/timezones.html), for
    # example `Etc/UTC` or 			`America/Los_Angeles`. If not specified, this
    # defaults to UTC.
    member timezone : ::String, "timezone"

    # The start condition configures when the pipeline should trigger a new
    # image build, 			as follows. If no value is set Image Builder defaults
    # to 			`EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE`.
    #
    # - `EXPRESSION_MATCH_AND_DEPENDENCY_UPDATES_AVAILABLE` (default) –
    #   When you use semantic version filters on the base image or
    #   components in your image recipe, EC2 Image Builder builds a new
    #   image only when there are new versions of the base image or
    #   components in your recipe that match the filter. For semantic
    #   version syntax, see
    #   [CreateComponent](https://docs.aws.amazon.com/imagebuilder/latest/APIReference/API_CreateComponent.html).
    # - `EXPRESSION_MATCH_ONLY` – This condition builds a new image every
    #   time the CRON expression matches the current time.
    #
    # **Note:**
    #
    # If the recipe references its base image through an Amazon Web Services
    # Systems Manager Parameter 				Store parameter, a change in the
    # parameter's value also counts as an 				available dependency update.
    member pipeline_execution_start_condition : (AWS::Imagebuilder::PipelineExecutionStartCondition | ::String), "pipelineExecutionStartCondition", converter: AWS::Imagebuilder::Converters::PipelineExecutionStartCondition

    # The policy that configures when Image Builder should automatically
    # disable a pipeline that 			is failing.
    member auto_disable_policy : AWS::Imagebuilder::AutoDisablePolicy, "autoDisablePolicy"

    define_shape_methods
  end

  class SendWorkflowStepActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Uniquely identifies the waiting workflow step that you send the action
    # to. 			To get this identifier, call ListWaitingWorkflowSteps.
    member step_execution_id : ::String, "stepExecutionId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the image build version associated
    # with the workflow 			step execution. This value must match the image
    # that owns the waiting step. 			If the ARN does not correspond to the
    # image running the workflow, 			then the request fails with a
    # validation error.
    member image_build_version_arn : ::String, "imageBuildVersionArn", required: true

    # **Required.**
    # The action to perform on the paused workflow step. 			`RESUME`
    # completes the waiting step, and the workflow continues. 			`STOP`
    # fails the step, and the step's `onFailure` 			setting determines
    # whether the workflow continues or aborts. The workflow 			step must be
    # in a waiting state to accept an action. The request fails if 			the
    # step has already timed out or been actioned.
    member action : (AWS::Imagebuilder::WorkflowStepActionType | ::String), "action", converter: AWS::Imagebuilder::Converters::WorkflowStepActionType, required: true

    # The reason for the action. This value is stored with the step
    # 			execution record and is accessible in subsequent workflow steps
    # 			via step output references.
    member reason : ::String, "reason"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class SendWorkflowStepActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the workflow step that received the action,
    # as 			specified in the request.
    member step_execution_id : ::String, "stepExecutionId"

    # The Amazon Resource Name (ARN) of the image build version that
    # received the action 			request.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    define_shape_methods
  end

  struct ServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal server error occurred while Image Builder processed the
  # request. 			Retrying the request may succeed.
  class ServiceException < ServiceError
    json_error ServiceExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have exceeded the number of permitted resources or operations for
  # this service. 			For service quotas, see [EC2 Image Builder endpoints
  # and
  # 				quotas](https://docs.aws.amazon.com/general/latest/gr/imagebuilder.html#limits_imagebuilder).
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service is unable to process your request at this time.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  # Includes counts by severity level for medium severity and higher level
  # findings, plus a total 			for all of the findings for the specified
  # filter.
  class SeverityCounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings across all severity levels for the
    # specified filter.
    member all : ::Int64, "all"

    # The number of critical severity findings for the specified filter.
    member critical : ::Int64, "critical"

    # The number of high severity findings for the specified filter.
    member high : ::Int64, "high"

    # The number of medium severity findings for the specified filter.
    member medium : ::Int64, "medium"

    define_shape_methods
  end

  # Configuration for a single Parameter in the Amazon Web Services Systems
  # Manager (SSM) Parameter Store in 			a given Region.
  class SsmParameterConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This is the name of the Parameter in the target Region or account. The
    # image 			distribution creates the Parameter if it doesn't already
    # exist. Otherwise, it updates 			the parameter.
    member parameter_name : ::String, "parameterName", required: true

    # Specify the account that will own the Parameter in a given Region.
    # During distribution, 			this account must be specified in distribution
    # settings as a target account for the 			Region.
    member ami_account_id : ::String, "amiAccountId"

    # The type of value the parameter contains. 		We recommend the
    # `aws:ec2:image` data type.
    member data_type : (AWS::Imagebuilder::SsmParameterDataType | ::String), "dataType", converter: AWS::Imagebuilder::Converters::SsmParameterDataType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::SsmParameterDataType, SsmParameterDataType,
    {Text, "text", ""},
    {AwsEc2Image, "aws:ec2:image", ""},
  )

  class StartImagePipelineExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image pipeline that you want to
    # manually 			invoke.
    member image_pipeline_arn : ::String, "imagePipelineArn", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # The tags for Image Builder to apply to the image resource that's
    # created 			when pipeline execution starts.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartImagePipelineExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image that the request created.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    define_shape_methods
  end

  class StartResourceStateUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image build version to update.
    # The 			image must be in one of these terminal states: `AVAILABLE`,
    # 			`DEPRECATED`, `DISABLED`, 			`FAILED`, or `CANCELLED`. Images with
    # 			`FAILED` or `CANCELLED` status can transition only 			to `DELETED`.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # Specifies the lifecycle action to take for this request. For AMI-based
    # 			images, valid values are `AVAILABLE`, 			`DEPRECATED`, `DISABLED`,
    # and 			`DELETED`. For container-based images, only 			`DELETED` is
    # supported.
    member state : AWS::Imagebuilder::ResourceState, "state", required: true

    # The name or Amazon Resource Name (ARN) of the IAM role that's used to
    # update image state. You 			must provide this property together with
    # `includeResources`. 			Neither is valid without the other.
    member execution_role : ::String, "executionRole"

    # Specifies which underlying resources to update, in addition to the
    # Image Builder 			image resource itself. Snapshots and containers are
    # only valid for the 			`DELETED` state. To set an image to `DELETED`,
    # you 			must include its underlying resources. To delete only the Image
    # Builder image 			record, use the DeleteImage operation instead.
    member include_resources : AWS::Imagebuilder::ResourceStateUpdateIncludeResources, "includeResources"

    # Rules that Image Builder evaluates against each of the image's AMIs.
    # Matching 			AMIs and their snapshots are skipped. Exclusion rules only
    # take effect when 			the request includes AMIs. If the target state is
    # `DELETED` and 			any resource was skipped, the Image Builder image
    # resource itself is also retained. 			For the `DEPRECATED` and
    # `DISABLED` target states, 			Image Builder updates the image
    # resource's state regardless of 			exclusions.
    member exclusion_rules : AWS::Imagebuilder::ResourceStateUpdateExclusionRules, "exclusionRules"

    # The timestamp that indicates when resources are updated by a lifecycle
    # 			action. This property is valid only when the target status is
    # 			`DEPRECATED`, and the value must be a future time. If you 			don't
    # specify a value, Image Builder begins the state update right away. For
    # a 			scheduled deprecation, included AMIs get their EC2 deprecation
    # time set 			immediately, and Image Builder schedules the image
    # resource to transition to 			`DEPRECATED` at that time.
    member update_at : ::Time, "updateAt", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartResourceStateUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies the lifecycle execution that performs the resource state
    # update. 			Image Builder only returns this field when it started a
    # lifecycle execution for the 			update. Use it with
    # GetLifecycleExecution to track 			progress.
    member lifecycle_execution_id : ::String, "lifecycleExecutionId"

    # The requested Amazon Resource Name (ARN) of the Image Builder resource
    # for the asynchronous update.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # Contains settings for the Systems Manager agent on your build instance.
  # This setting 			applies to Linux and macOS build instances only.
  # Requests that set it for a 			recipe with a Windows base image are
  # rejected.
  class SystemsManagerAgent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the Systems Manager agent is removed from your final
    # build image 			before Image Builder creates the new AMI. If `true`,
    # the agent is 			removed. If `false`, the agent is kept, so that it's
    # 			included in the AMI. If you don't set this property, Image Builder
    # removes the 			agent only if Image Builder installed the agent during
    # the build. An agent that was 			pre-installed on the base image is
    # kept.
    member uninstall_after_build : ::Bool, "uninstallAfterBuild"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The container repository where the output container image is stored.
  class TargetContainerRepository
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the service in which this image was registered.
    member service : (AWS::Imagebuilder::ContainerRepositoryService | ::String), "service", converter: AWS::Imagebuilder::Converters::ContainerRepositoryService, required: true

    # **Required.**
    # The name of the container repository where the output container image
    # is 			stored. Provide the repository name only (a namespace path such
    # as 			`team-a/my-repo` is allowed, but not the registry 			hostname).
    member repository_name : ::String, "repositoryName", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::TenancyType, TenancyType,
    {Default, "default", ""},
    {Dedicated, "dedicated", ""},
    {Host, "host", ""},
  )

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You have attempted too many requests for the specific operation.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDistributionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the distribution configuration that
    # you want to 			update.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn", required: true

    # The description of the distribution configuration.
    member description : ::String, "description"

    # **Required.**
    # The distribution settings for the configuration. Each entry defines
    # how 			output images are distributed in one target Amazon Web Services
    # Region. A Region can 			appear at most once in the list. This list
    # replaces the configuration's existing 			distributions entirely.
    member distributions : ::Array(AWS::Imagebuilder::Distribution), "distributions", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateDistributionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # was updated by 			this request.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    define_shape_methods
  end

  class UpdateImagePipelineRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the image pipeline that you want to
    # update.
    member image_pipeline_arn : ::String, "imagePipelineArn", required: true

    # The description of the image pipeline.
    member description : ::String, "description"

    # The Amazon Resource Name (ARN) of the image recipe that configures
    # 			images created by this image pipeline. You must specify either this
    # property 			or `containerRecipeArn`, but not both.
    member image_recipe_arn : ::String, "imageRecipeArn"

    # The Amazon Resource Name (ARN) of the container recipe that is used to
    # configure images 			created by this container pipeline. You must
    # specify either this property or 			`imageRecipeArn`, but not both.
    member container_recipe_arn : ::String, "containerRecipeArn"

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that Image Builder uses to 			build images created by this image
    # pipeline.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", required: true

    # The Amazon Resource Name (ARN) of the distribution configuration that
    # Image Builder uses to 			configure and distribute images created by
    # this image pipeline.
    member distribution_configuration_arn : ::String, "distributionConfigurationArn"

    # Specifies the test settings that Image Builder applies to images that
    # this 			pipeline creates. If you don't provide test settings, Image
    # Builder stores a default 			configuration with image tests enabled.
    member image_tests_configuration : AWS::Imagebuilder::ImageTestsConfiguration, "imageTestsConfiguration"

    # Specifies whether to collect additional information about the image
    # being created, including the operating 			system (OS) version and
    # package list. Defaults to `true`.
    member enhanced_image_metadata_enabled : ::Bool, "enhancedImageMetadataEnabled"

    # The schedule of the image pipeline. Because the update replaces the
    # entire 			configuration, omitting this property removes any existing
    # schedule. The 			pipeline then runs only when you call
    # 			StartImagePipelineExecution.
    member schedule : AWS::Imagebuilder::Schedule, "schedule"

    # The status of the image pipeline. Defaults to `ENABLED` when
    # 			omitted. To keep a pipeline disabled, include this property set to
    # 			`DISABLED` in your update request.
    member status : (AWS::Imagebuilder::PipelineStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::PipelineStatus

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    # The updated settings that determine whether and how Amazon Inspector
    # scans the 			images that this pipeline creates.
    member image_scanning_configuration : AWS::Imagebuilder::ImageScanningConfiguration, "imageScanningConfiguration"

    # The array of workflow configuration objects for builds that this
    # pipeline 			starts. If you specify workflows, they replace the default
    # workflows that 			Image Builder otherwise runs for the pipeline's
    # builds. For example, if your 			list doesn't include a test workflow,
    # the pipeline's builds 			don't run one. You must also specify
    # `executionRole` when 			you provide workflows.
    member workflows : ::Array(AWS::Imagebuilder::WorkflowConfiguration), "workflows"

    # Specifies the logging configuration for the image pipeline. Use this
    # 			to define custom CloudWatch Logs log groups for your pipeline
    # execution 			logs and image build logs. The service manages log groups
    # with names 			starting with `/aws/imagebuilder/` using the
    # service-linked 			role. For custom log group names outside of this
    # prefix, you must also 			provide an `executionRole`.
    member logging_configuration : AWS::Imagebuilder::PipelineLoggingConfiguration, "loggingConfiguration"

    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants 			Image Builder access to perform workflow actions. If
    # you omit this property, the 			pipeline reverts to the Image Builder
    # service-linked role.
    member execution_role : ::String, "executionRole"

    # The tags that Image Builder applies to the Image Builder image
    # resource that this 			pipeline's scheduled executions create. These
    # tags don't apply to the 			output AMI. To tag output AMIs, use
    # `amiTags` in the 			pipeline's distribution configuration.
    member image_tags : ::Hash(::String, ::String), "imageTags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateImagePipelineResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the image pipeline that was updated
    # by this 			request.
    member image_pipeline_arn : ::String, "imagePipelineArn"

    define_shape_methods
  end

  class UpdateInfrastructureConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that you want to 			update.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn", required: true

    # The description of the infrastructure configuration.
    member description : ::String, "description"

    # The instance types of the infrastructure configuration. You can
    # specify one or more 			instance types to use for this build. Image
    # Builder picks one of these instance types 			based on availability. If
    # you don't specify instance types, Image Builder selects 			compatible
    # instance types automatically. If you specify a Dedicated Host,
    # 			Image Builder uses only instance types that the host supports.
    member instance_types : ::Array(::String), "instanceTypes"

    # **Required.**
    # The instance profile to associate with the instance used to customize
    # your Amazon EC2 			AMI. The instance profile must exist in your
    # account.
    member instance_profile_name : ::String, "instanceProfileName", required: true

    # The security group IDs to associate with the instance used to
    # customize your Amazon EC2 			AMI.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # The subnet ID in which to place the instance used to customize your
    # Amazon EC2 			AMI. If you specify `subnetId`, you must also specify
    # one or 			more security group IDs in `securityGroupIds`. Otherwise,
    # the 			request fails.
    member subnet_id : ::String, "subnetId"

    # The logging configuration of the infrastructure configuration. When
    # you 			configure S3 logs, Image Builder writes logs from the build and
    # test process to the 			specified bucket under the key prefix.
    member logging : AWS::Imagebuilder::Logging, "logging"

    # The key pair of the infrastructure configuration. You can use this to
    # log on to and 			debug the instance used to create your image.
    member key_pair : ::String, "keyPair"

    # Specifies whether to terminate the instance on failure. Set to
    # 			false if you want Image Builder to retain the instance used to
    # configure your AMI if the build or 			test phase of your workflow
    # fails. Defaults to `true`.
    member terminate_instance_on_failure : ::Bool, "terminateInstanceOnFailure"

    # Specifies whether Image Builder terminates build and test instances
    # when image creation 			ends without a failure (success, cancellation,
    # or expiration). Defaults to 			`true`.
    member terminate_instance_on_completion : ::Bool, "terminateInstanceOnCompletion"

    # The Amazon Resource Name (ARN) of the SNS topic to which Image Builder
    # 			sends image build event notifications. Specify a standard topic.
    # Image Builder doesn't support FIFO 			topics. Image Builder validates
    # the topic when you create or update the configuration. 			You must
    # have permission to publish to the topic.
    #
    # **Note:**
    #
    # EC2 Image Builder can't send notifications to SNS topics that are
    # encrypted using keys 				from other accounts. If your SNS topic is
    # encrypted, the key must be owned by the 				same account that owns
    # your Image Builder resources.
    member sns_topic_arn : ::String, "snsTopicArn"

    # The metadata tags to assign to the Amazon EC2 instance that Image
    # Builder launches during 			the build process. Tags are formatted as
    # key value pairs. Tag keys can't 			begin with `aws:` or match one of
    # the following reserved keys: 			`CreatedBy`, `Ec2ImageBuilderArn`,
    # `Name`, 			or `Tags`.
    member resource_tags : ::Hash(::String, ::String), "resourceTags"

    # The instance metadata service (IMDS) settings that Image Builder
    # applies to the EC2 			build and test instances it launches during
    # image creation. If you don't 			set these options, the EC2 launch
    # defaults for the instance apply. For more 			information about
    # instance metadata options, see one of the following 			links:
    #
    # - [Configure the instance metadata
    #   options](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/configuring-instance-metadata-options.html)
    #   in the *Amazon EC2 User Guide* for Linux instances.
    # - [Configure the instance metadata
    #   options](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/configuring-instance-metadata-options.html)
    #   in the *Amazon EC2 Windows Guide* for Windows instances.
    member instance_metadata_options : AWS::Imagebuilder::InstanceMetadataOptions, "instanceMetadataOptions"

    # The instance placement settings that define where the build and test
    # 			instances that Image Builder launches during image creation run.
    # These settings 			don't affect instances that you launch from the
    # output image.
    member placement : AWS::Imagebuilder::Placement, "placement"

    # The Amazon EC2 Auto Scaling group that Image Builder takes the build
    # instance from, instead of 			launching a new instance. This applies
    # only to the build phase.
    #
    # To use this feature, the execution role for the build must have
    # permissions to 			describe the Auto Scaling group, tag the instance
    # while it's still in the group, and 			detach it from the group. For
    # more information, see [Build on an 				instance from an Auto Scaling
    # group](https://docs.aws.amazon.com/imagebuilder/latest/userguide/infra-config-parent-instance.html)
    # in the *EC2 Image Builder User 				Guide*.
    member parent_instance : AWS::Imagebuilder::ParentInstanceConfiguration, "parentInstance"

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateInfrastructureConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The request ID that uniquely identifies this request.
    member request_id : ::String, "requestId"

    # The client token that uniquely identifies the request.
    member client_token : ::String, "clientToken"

    # The Amazon Resource Name (ARN) of the infrastructure configuration
    # that was updated by 			this request.
    member infrastructure_configuration_arn : ::String, "infrastructureConfigurationArn"

    define_shape_methods
  end

  class UpdateLifecyclePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the lifecycle policy resource.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn", required: true

    # Optional description for the lifecycle policy. Because the update
    # replaces the 			entire configuration, omitting this property removes
    # any existing 			description.
    member description : ::String, "description"

    # Indicates whether the lifecycle policy resource is enabled. Defaults
    # to 			`ENABLED` when omitted, so updating a disabled policy without
    # 			setting this property re-enables it.
    member status : (AWS::Imagebuilder::LifecyclePolicyStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::LifecyclePolicyStatus

    # **Required.**
    # The name or Amazon Resource Name (ARN) for the IAM role you create
    # that grants Image Builder access 			to run lifecycle actions.
    member execution_role : ::String, "executionRole", required: true

    # **Required.**
    # The type of image resource that the lifecycle policy applies to. The
    # value 			must match the policy's existing resource type. You can't
    # change the 			resource type of an existing lifecycle policy.
    member resource_type : (AWS::Imagebuilder::LifecyclePolicyResourceType | ::String), "resourceType", converter: AWS::Imagebuilder::Converters::LifecyclePolicyResourceType, required: true

    # **Required.**
    # The configuration details for a lifecycle policy resource.
    member policy_details : ::Array(AWS::Imagebuilder::LifecyclePolicyDetail), "policyDetails", required: true

    # **Required.**
    # Selection criteria for resources that the lifecycle policy applies to.
    # You 			must specify exactly one selection criteria: either recipes or
    # a tag map, 			not both.
    member resource_selection : AWS::Imagebuilder::LifecyclePolicyResourceSelection, "resourceSelection", required: true

    # **Required.**
    # A unique, case-sensitive identifier you provide to ensure that the
    # operation runs no more than one time. If you retry a request with the
    # same client 	 token, Image Builder returns the original response
    # without running the operation again. For more 	 information, see
    # [Ensuring
    # idempotency](https://docs.aws.amazon.com/AWSEC2/latest/APIReference/Run_Instance_Idempotency.html)
    # in the *Amazon EC2 API Reference*.
    member client_token : ::String, "clientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateLifecyclePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the image lifecycle policy resource
    # that was updated.
    member lifecycle_policy_arn : ::String, "lifecyclePolicyArn"

    define_shape_methods
  end

  # Includes counts of image and pipeline resource findings by
  # vulnerability.
  class VulnerabilityIdAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The vulnerability Id for this set of counts.
    member vulnerability_id : ::String, "vulnerabilityId"

    # Counts by severity level for medium severity and higher level
    # findings, plus a total 			for all of the findings for the specified
    # vulnerability.
    member severity_counts : AWS::Imagebuilder::SeverityCounts, "severityCounts"

    define_shape_methods
  end

  # Information about a vulnerable package that Amazon Inspector identifies
  # in a finding.
  class VulnerablePackage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the vulnerable package.
    member name : ::String, "name"

    # The version of the vulnerable package.
    member version : ::String, "version"

    # The source layer hash of the vulnerable package.
    member source_layer_hash : ::String, "sourceLayerHash"

    # The epoch of the vulnerable package.
    member epoch : ::Int32, "epoch"

    # The release of the vulnerable package.
    member release : ::String, "release"

    # The architecture of the vulnerable package.
    member arch : ::String, "arch"

    # The package manager of the vulnerable package.
    member package_manager : ::String, "packageManager"

    # The file path of the vulnerable package.
    member file_path : ::String, "filePath"

    # The version of the package that contains the vulnerability fix.
    member fixed_in_version : ::String, "fixedInVersion"

    # The code to run in your environment to update packages with a fix
    # available.
    member remediation : ::String, "remediation"

    define_shape_methods
  end

  # Windows-specific configuration settings for an ISO import, including
  # 			the edition to install from a multi-edition Windows ISO file.
  class WindowsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The 1-based index that specifies which Windows edition to install
    # 			from a multi-edition Windows ISO file. A Windows ISO can contain a
    # 			`.wim` file with multiple image indexes, each representing 			a
    # different edition.
    member image_index : ::Int64, "imageIndex", required: true

    define_shape_methods
  end

  # Defines a process that Image Builder runs during the build, test, or
  # distribution 			stage of the image creation process.
  class Workflow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow resource.
    member arn : ::String, "arn"

    # The name of the workflow resource.
    member name : ::String, "name"

    # The workflow resource version. Workflow resources are immutable. 			To
    # make a change, you can clone a workflow or create a new version.
    member version : ::String, "version"

    # The description of the workflow.
    member description : ::String, "description"

    # Describes what change has been made in this version of the workflow,
    # or 			what makes this version different from other versions of the
    # workflow.
    member change_description : ::String, "changeDescription"

    # The image creation stage that the workflow applies to.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType

    # Describes the current status of the workflow and the reason for
    # 			that status.
    member state : AWS::Imagebuilder::WorkflowState, "state"

    # The owner of the workflow resource.
    member owner : ::String, "owner"

    # Contains the YAML document content for the workflow.
    member data : ::String, "data"

    # The KMS key identifier used to encrypt the workflow resource. This can
    # be either the Key ARN or the Alias ARN. For more information, see [Key
    # identifiers
    # (KeyId)](https://docs.aws.amazon.com/kms/latest/developerguide/concepts.html#key-id-key-ARN)
    # 			in the *Key Management Service Developer Guide*.
    member kms_key_id : ::String, "kmsKeyId"

    # The timestamp when Image Builder created the workflow resource.
    member date_created : ::String, "dateCreated"

    # The tags that apply to the workflow resource.
    member tags : ::Hash(::String, ::String), "tags"

    # An array of input parameters that the image workflow uses 			to
    # control actions or configure settings.
    member parameters : ::Array(AWS::Imagebuilder::WorkflowParameterDetail), "parameters"

    define_shape_methods
  end

  # Contains control settings and configurable inputs for a workflow
  # 			resource.
  class WorkflowConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the workflow resource.
    member workflow_arn : ::String, "workflowArn", required: true

    # Contains parameter values for each of the parameters that the workflow
    # 			document defined for the workflow resource.
    member parameters : ::Array(AWS::Imagebuilder::WorkflowParameter), "parameters"

    # Test workflows are defined within named runtime groups called parallel
    # groups. 			The parallel group is the named group that contains this
    # test workflow. Test 			workflows within a parallel group can run at
    # the same time. Image Builder starts up to five 			test workflows in
    # the group at the same time, and starts additional workflows as
    # 			others complete, until all workflows in the group have completed.
    # This field only 			applies for test workflows.
    member parallel_group : ::String, "parallelGroup"

    # The action to take if the workflow fails. With `CONTINUE`, a 			failed
    # workflow is logged and image creation proceeds to the next workflow.
    # 			If you don't set a value, the image build fails when the workflow
    # fails. 			You can only set this property for test workflows.
    member on_failure : (AWS::Imagebuilder::OnWorkflowFailure | ::String), "onFailure", converter: AWS::Imagebuilder::Converters::OnWorkflowFailure

    define_shape_methods
  end

  # Metadata that includes details and status from this runtime instance of
  # the workflow.
  class WorkflowExecutionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow resource build version
    # that ran.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # Unique identifier that Image Builder assigns to keep track of runtime
    # resources each time it runs a 			workflow.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # Indicates what type of workflow that Image Builder ran for this
    # runtime instance of the workflow.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType

    # The current runtime status for this workflow.
    member status : (AWS::Imagebuilder::WorkflowExecutionStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::WorkflowExecutionStatus

    # The runtime output message from the workflow, if applicable.
    member message : ::String, "message"

    # The total number of steps that the workflow document defines for this
    # runtime 			instance of the workflow. Image Builder sets this count
    # before any steps run. The sum of 			succeeded, skipped, and failed
    # steps only reaches this total if every step 			finishes in one of
    # those states.
    member total_step_count : ::Int32, "totalStepCount", default: 0

    # A runtime count for the number of steps in the workflow that ran
    # successfully.
    member total_steps_succeeded : ::Int32, "totalStepsSucceeded", default: 0

    # A runtime count for the number of steps in the workflow that failed.
    member total_steps_failed : ::Int32, "totalStepsFailed", default: 0

    # A runtime count for the number of steps in the workflow that were
    # skipped.
    member total_steps_skipped : ::Int32, "totalStepsSkipped", default: 0

    # The timestamp when the runtime instance of this workflow started.
    member start_time : ::String, "startTime"

    # The timestamp when this runtime instance of the workflow finished.
    member end_time : ::String, "endTime"

    # The name of the test group that included the test workflow resource at
    # runtime.
    member parallel_group : ::String, "parallelGroup"

    # Indicates whether a retry of the image build superseded this runtime
    # instance of the workflow. When you retry a failed image build, Image
    # Builder sets this flag to `true` on the original workflow executions
    # that the retry re-ran.
    member retried : ::Bool, "retried"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowExecutionStatus, WorkflowExecutionStatus,
    {Pending, "PENDING", ""},
    {Skipped, "SKIPPED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {RollbackInProgress, "ROLLBACK_IN_PROGRESS", ""},
    {RollbackCompleted, "ROLLBACK_COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Contains a key/value pair that sets the named workflow parameter.
  class WorkflowParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the workflow parameter to set.
    member name : ::String, "name", required: true

    # **Required.**
    # Sets the value for the named workflow parameter.
    member value : ::Array(::String), "value", required: true

    define_shape_methods
  end

  # Defines a parameter that's used to provide configuration details for the
  # 			workflow.
  class WorkflowParameterDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of this input parameter.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of input this parameter provides. Supported values are
    # 			`string`, `integer`, `boolean`, and 			`stringList`.
    member type_ : ::String, "type", required: true

    # The default value of this parameter if no input is provided.
    member default_value : ::Array(::String), "defaultValue"

    # Describes this parameter.
    member description : ::String, "description"

    define_shape_methods
  end

  # A group of fields that describe the current status of the workflow.
  class WorkflowState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the workflow.
    member status : (AWS::Imagebuilder::WorkflowStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::WorkflowStatus

    # Describes how or why the workflow changed state.
    member reason : ::String, "reason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowStatus, WorkflowStatus,
    {Deprecated, "DEPRECATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowStepActionType, WorkflowStepActionType,
    {Resume, "RESUME", ""},
    {Stop, "STOP", ""},
  )

  # Contains runtime details for a workflow step that has paused at a
  # 			`WaitForAction` step, and is waiting for you to send an action.
  class WorkflowStepExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies the workflow step that ran for the associated
    # 			image build version.
    member step_execution_id : ::String, "stepExecutionId"

    # The Amazon Resource Name (ARN) of the image build version that ran the
    # workflow.
    member image_build_version_arn : ::String, "imageBuildVersionArn"

    # Uniquely identifies the runtime instance of the workflow that contains
    # 			the workflow step that ran for the associated image build version.
    member workflow_execution_id : ::String, "workflowExecutionId"

    # The Amazon Resource Name (ARN) of the workflow resource that ran.
    member workflow_build_version_arn : ::String, "workflowBuildVersionArn"

    # The name of the workflow step.
    member name : ::String, "name"

    # The name of the step action.
    member action : ::String, "action"

    # The timestamp when the workflow step started.
    member start_time : ::String, "startTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowStepExecutionRollbackStatus, WorkflowStepExecutionRollbackStatus,
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Skipped, "SKIPPED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowStepExecutionStatus, WorkflowStepExecutionStatus,
    {Pending, "PENDING", ""},
    {Skipped, "SKIPPED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Runtime details and status for the workflow step.
  class WorkflowStepMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the workflow step, assigned at runtime.
    member step_execution_id : ::String, "stepExecutionId"

    # The name of the workflow step.
    member name : ::String, "name"

    # Description of the workflow step.
    member description : ::String, "description"

    # The step action name.
    member action : ::String, "action"

    # Runtime status for the workflow step.
    member status : (AWS::Imagebuilder::WorkflowStepExecutionStatus | ::String), "status", converter: AWS::Imagebuilder::Converters::WorkflowStepExecutionStatus

    # Reports on the rollback status of the step, if applicable.
    member rollback_status : (AWS::Imagebuilder::WorkflowStepExecutionRollbackStatus | ::String), "rollbackStatus", converter: AWS::Imagebuilder::Converters::WorkflowStepExecutionRollbackStatus

    # Detailed output message that the workflow step provides at runtime.
    member message : ::String, "message"

    # Input parameters that Image Builder provides for the workflow step, as
    # a JSON-encoded 			string.
    member inputs : ::String, "inputs"

    # The output values that the workflow step produced for this runtime
    # instance 			of the workflow, as a JSON-encoded string. For example, a
    # step that launches 			an instance outputs the instance ID. If the step
    # failed, this field contains 			the error message.
    member outputs : ::String, "outputs"

    # The timestamp when the workflow step started.
    member start_time : ::String, "startTime"

    # The timestamp when the workflow step finished.
    member end_time : ::String, "endTime"

    # The current attempt number for the workflow step. The first run is
    # attempt one. 			The number increases by one for each retry.
    member attempt_number : ::Int32, "attemptNumber"

    # The maximum number of attempts allowed for the workflow step, based on
    # the 			retry configuration in the workflow document. If the step
    # doesn't configure 			retries, the maximum is one attempt.
    member max_attempts : ::Int32, "maxAttempts"

    define_shape_methods
  end

  # Contains metadata about the workflow resource.
  class WorkflowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow resource.
    member arn : ::String, "arn"

    # The name of the workflow.
    member name : ::String, "name"

    # The version of the workflow.
    member version : ::String, "version"

    # Describes the workflow.
    member description : ::String, "description"

    # The change description for the current version of the workflow
    # resource.
    member change_description : ::String, "changeDescription"

    # The image creation stage that this workflow applies to.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType

    # The owner of the workflow resource.
    member owner : ::String, "owner"

    # Describes the current state of the workflow resource.
    member state : AWS::Imagebuilder::WorkflowState, "state"

    # The original creation date of the workflow resource.
    member date_created : ::String, "dateCreated"

    # Contains a list of tags that are defined for the workflow.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Imagebuilder::WorkflowType, WorkflowType,
    {Build, "BUILD", ""},
    {Test, "TEST", ""},
    {Distribution, "DISTRIBUTION", ""},
  )

  # Contains details about this version of the workflow.
  class WorkflowVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the workflow resource.
    member arn : ::String, "arn"

    # The name of the workflow.
    member name : ::String, "name"

    # The semantic version of the workflow resource. The format includes
    # three nodes: ...
    member version : ::String, "version"

    # Describes the workflow.
    member description : ::String, "description"

    # The image creation stage that this workflow applies to.
    member type_ : (AWS::Imagebuilder::WorkflowType | ::String), "type", converter: AWS::Imagebuilder::Converters::WorkflowType

    # The owner of the workflow resource.
    member owner : ::String, "owner"

    # The timestamp when Image Builder created the workflow version.
    member date_created : ::String, "dateCreated"

    define_shape_methods
  end
end
