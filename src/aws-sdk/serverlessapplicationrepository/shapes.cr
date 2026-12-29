require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ServerlessApplicationRepository
  # A nested application summary.
  class ApplicationDependencySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the nested application.
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The semantic version of the nested application.
    member semantic_version : ::String, "semanticVersion", required: true

    define_shape_methods
  end

  # Policy statement applied to the application.
  class ApplicationPolicyStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # For the list of actions supported for this operation, see [Application
    # Permissions](https://docs.aws.amazon.com/serverlessrepo/latest/devguide/access-control-resource-based.html#application-permissions).
    member actions : ::Array(::String), "actions", required: true

    # An array of PrinciplalOrgIDs, which corresponds to AWS IAM
    # [aws:PrincipalOrgID](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_policies_condition-keys.html#principal-org-id)
    # global condition key.
    member principal_org_i_ds : ::Array(::String), "principalOrgIDs"

    # **Required.**
    # An array of AWS account IDs, or * to make the application public.
    member principals : ::Array(::String), "principals", required: true

    # A unique ID for the statement.
    member statement_id : ::String, "statementId"

    define_shape_methods
  end

  # Summary of details about the application.
  class ApplicationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author", required: true

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # **Required.**
    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description", required: true

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # **Required.**
    # The name of the application.
    #
    # Minimum length=1. Maximum length=140
    #
    # Pattern: "[a-zA-Z0-9\\-]+";
    member name : ::String, "name", required: true

    # A valid identifier from
    # [https://spdx.org/licenses/](https://spdx.org/licenses/).
    member spdx_license_id : ::String, "spdxLicenseId"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 400
    member error_code : ::String, "errorCode"

    # One of the parameters in the request is invalid.
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the parameters in the request is invalid.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # Values that must be specified in order to deploy some applications.
  ::AWS::Core.define_aws_enum(::AWS::ServerlessApplicationRepository::Capability, Capability,
    {CapabilityIam, "CAPABILITY_IAM", ""},
    {CapabilityNamedIam, "CAPABILITY_NAMED_IAM", ""},
    {CapabilityAutoExpand, "CAPABILITY_AUTO_EXPAND", ""},
    {CapabilityResourcePolicy, "CAPABILITY_RESOURCE_POLICY", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 409
    member error_code : ::String, "errorCode"

    # The resource already exists.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource already exists.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author", required: true

    # **Required.**
    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description", required: true

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # A local text file that contains the license of the app that matches
    # the spdxLicenseID value of your application. The file has the format
    # file://<path>/<filename>.
    #
    # Maximum size 5 MB
    #
    # You can specify only one of licenseBody and licenseUrl; otherwise, an
    # error results.
    member license_body : ::String, "licenseBody"

    # A link to the S3 object that contains the license of the app that
    # matches the spdxLicenseID value of your application.
    #
    # Maximum size 5 MB
    #
    # You can specify only one of licenseBody and licenseUrl; otherwise, an
    # error results.
    member license_url : ::String, "licenseUrl"

    # **Required.**
    # The name of the application that you want to publish.
    #
    # Minimum length=1. Maximum length=140
    #
    # Pattern: "[a-zA-Z0-9\\-]+";
    member name : ::String, "name", required: true

    # A local text readme file in Markdown language that contains a more
    # detailed description of the application and how it works. The file has
    # the format file://<path>/<filename>.
    #
    # Maximum size 5 MB
    #
    # You can specify only one of readmeBody and readmeUrl; otherwise, an
    # error results.
    member readme_body : ::String, "readmeBody"

    # A link to the S3 object in Markdown language that contains a more
    # detailed description of the application and how it works.
    #
    # Maximum size 5 MB
    #
    # You can specify only one of readmeBody and readmeUrl; otherwise, an
    # error results.
    member readme_url : ::String, "readmeUrl"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # A link to the S3 object that contains the ZIP archive of the source
    # code for this version of your application.
    #
    # Maximum size 50 MB
    member source_code_archive_url : ::String, "sourceCodeArchiveUrl"

    # A link to a public repository for the source code of your application,
    # for example the URL of a specific GitHub commit.
    member source_code_url : ::String, "sourceCodeUrl"

    # A valid identifier from
    # [https://spdx.org/licenses/](https://spdx.org/licenses/).
    member spdx_license_id : ::String, "spdxLicenseId"

    # The local raw packaged AWS SAM template file of your application. The
    # file has the format file://<path>/<filename>.
    #
    # You can specify only one of templateBody and templateUrl; otherwise an
    # error results.
    member template_body : ::String, "templateBody"

    # A link to the S3 object containing the packaged AWS SAM template of
    # your application.
    #
    # You can specify only one of templateBody and templateUrl; otherwise an
    # error results.
    member template_url : ::String, "templateUrl"

    define_shape_methods
  end

  class CreateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description"

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Whether the author of this application has been verified. This means
    # means that AWS has made a good faith review, as a reasonable and
    # prudent service provider, of the information provided by the requester
    # and has confirmed that the requester's identity is as claimed.
    member is_verified_author : ::Bool, "isVerifiedAuthor"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # A link to a license file of the app that matches the spdxLicenseID
    # value of your application.
    #
    # Maximum size 5 MB
    member license_url : ::String, "licenseUrl"

    # The name of the application.
    #
    # Minimum length=1. Maximum length=140
    #
    # Pattern: "[a-zA-Z0-9\\-]+";
    member name : ::String, "name"

    # A link to the readme file in Markdown language that contains a more
    # detailed description of the application and how it works.
    #
    # Maximum size 5 MB
    member readme_url : ::String, "readmeUrl"

    # A valid identifier from https://spdx.org/licenses/.
    member spdx_license_id : ::String, "spdxLicenseId"

    # The URL to the public profile of a verified author. This URL is
    # submitted by the author.
    member verified_author_url : ::String, "verifiedAuthorUrl"

    # Version information about the application.
    member version : AWS::ServerlessApplicationRepository::Version, "version"

    define_shape_methods
  end

  class CreateApplicationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The semantic version of the new version.
    member semantic_version : ::String, "SemanticVersion", ignore_serialize: true, required: true, http: {location: :label, wire: "SemanticVersion"}

    # A link to the S3 object that contains the ZIP archive of the source
    # code for this version of your application.
    #
    # Maximum size 50 MB
    member source_code_archive_url : ::String, "sourceCodeArchiveUrl"

    # A link to a public repository for the source code of your application,
    # for example the URL of a specific GitHub commit.
    member source_code_url : ::String, "sourceCodeUrl"

    # The raw packaged AWS SAM template of your application.
    member template_body : ::String, "templateBody"

    # A link to the packaged AWS SAM template of your application.
    member template_url : ::String, "templateUrl"

    define_shape_methods
  end

  class CreateApplicationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # An array of parameter types supported by the application.
    member parameter_definitions : ::Array(AWS::ServerlessApplicationRepository::ParameterDefinition), "parameterDefinitions"

    # A list of values that you must specify before you can deploy certain
    # applications. Some applications might include resources that can
    # affect permissions in your AWS account, for example, by creating new
    # AWS Identity and Access Management (IAM) users. For those
    # applications, you must explicitly acknowledge their capabilities by
    # specifying this parameter.
    #
    # The only valid values are CAPABILITY_IAM, CAPABILITY_NAMED_IAM,
    # CAPABILITY_RESOURCE_POLICY, and CAPABILITY_AUTO_EXPAND.
    #
    # The following resources require you to specify CAPABILITY_IAM or
    # CAPABILITY_NAMED_IAM:
    # [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-iam-group.html),
    # [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-instanceprofile.html),
    # [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # and
    # [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-role.html).
    # If the application contains IAM resources, you can specify either
    # CAPABILITY_IAM or CAPABILITY_NAMED_IAM. If the application contains
    # IAM resources with custom names, you must specify
    # CAPABILITY_NAMED_IAM.
    #
    # The following resources require you to specify
    # CAPABILITY_RESOURCE_POLICY:
    # [AWS::Lambda::Permission](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-lambda-permission.html),
    # [AWS::IAM:Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # [AWS::ApplicationAutoScaling::ScalingPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-applicationautoscaling-scalingpolicy.html),
    # [AWS::S3::BucketPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-s3-policy.html),
    # [AWS::SQS::QueuePolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sqs-policy.html),
    # and
    # [AWS::SNS::TopicPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sns-policy.html).
    #
    # Applications that contain one or more nested applications require you
    # to specify CAPABILITY_AUTO_EXPAND.
    #
    # If your application template contains any of the above resources, we
    # recommend that you review all permissions associated with the
    # application before deploying. If you don't specify this parameter for
    # an application that requires capabilities, the call will fail.
    member required_capabilities : ::Array((AWS::ServerlessApplicationRepository::Capability | ::String)), "requiredCapabilities", converter: ::JSON::ArrayConverter(AWS::ServerlessApplicationRepository::Converters::Capability)

    # Whether all of the AWS resources contained in this application are
    # supported in the region in which it is being retrieved.
    member resources_supported : ::Bool, "resourcesSupported"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # A link to the S3 object that contains the ZIP archive of the source
    # code for this version of your application.
    #
    # Maximum size 50 MB
    member source_code_archive_url : ::String, "sourceCodeArchiveUrl"

    # A link to a public repository for the source code of your application,
    # for example the URL of a specific GitHub commit.
    member source_code_url : ::String, "sourceCodeUrl"

    # A link to the packaged AWS SAM template of your application.
    member template_url : ::String, "templateUrl"

    define_shape_methods
  end

  class CreateCloudFormationChangeSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # A list of values that you must specify before you can deploy certain
    # applications. Some applications might include resources that can
    # affect permissions in your AWS account, for example, by creating new
    # AWS Identity and Access Management (IAM) users. For those
    # applications, you must explicitly acknowledge their capabilities by
    # specifying this parameter.
    #
    # The only valid values are CAPABILITY_IAM, CAPABILITY_NAMED_IAM,
    # CAPABILITY_RESOURCE_POLICY, and CAPABILITY_AUTO_EXPAND.
    #
    # The following resources require you to specify CAPABILITY_IAM or
    # CAPABILITY_NAMED_IAM:
    # [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-iam-group.html),
    # [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-instanceprofile.html),
    # [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # and
    # [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-role.html).
    # If the application contains IAM resources, you can specify either
    # CAPABILITY_IAM or CAPABILITY_NAMED_IAM. If the application contains
    # IAM resources with custom names, you must specify
    # CAPABILITY_NAMED_IAM.
    #
    # The following resources require you to specify
    # CAPABILITY_RESOURCE_POLICY:
    # [AWS::Lambda::Permission](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-lambda-permission.html),
    # [AWS::IAM:Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # [AWS::ApplicationAutoScaling::ScalingPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-applicationautoscaling-scalingpolicy.html),
    # [AWS::S3::BucketPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-s3-policy.html),
    # [AWS::SQS::QueuePolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sqs-policy.html),
    # and
    # [AWS::SNS:TopicPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sns-policy.html).
    #
    # Applications that contain one or more nested applications require you
    # to specify CAPABILITY_AUTO_EXPAND.
    #
    # If your application template contains any of the above resources, we
    # recommend that you review all permissions associated with the
    # application before deploying. If you don't specify this parameter for
    # an application that requires capabilities, the call will fail.
    member capabilities : ::Array(::String), "capabilities"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member change_set_name : ::String, "changeSetName"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member client_token : ::String, "clientToken"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member description : ::String, "description"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member notification_arns : ::Array(::String), "notificationArns"

    # A list of parameter values for the parameters of the application.
    member parameter_overrides : ::Array(AWS::ServerlessApplicationRepository::ParameterValue), "parameterOverrides"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member resource_types : ::Array(::String), "resourceTypes"

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member rollback_configuration : AWS::ServerlessApplicationRepository::RollbackConfiguration, "rollbackConfiguration"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # **Required.**
    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member stack_name : ::String, "stackName", required: true

    # This property corresponds to the parameter of the same name for the
    # *AWS CloudFormation
    # [CreateChangeSet](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/CreateChangeSet)*
    # API.
    member tags : ::Array(AWS::ServerlessApplicationRepository::Tag), "tags"

    # The UUID returned by CreateCloudFormationTemplate.
    #
    # Pattern:
    # [0-9a-fA-F]{8}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{12}
    member template_id : ::String, "templateId"

    define_shape_methods
  end

  class CreateCloudFormationChangeSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The Amazon Resource Name (ARN) of the change set.
    #
    # Length constraints: Minimum length of 1.
    #
    # Pattern: ARN:[-a-zA-Z0-9:/]*
    member change_set_id : ::String, "changeSetId"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # The unique ID of the stack.
    member stack_id : ::String, "stackId"

    define_shape_methods
  end

  class CreateCloudFormationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    define_shape_methods
  end

  class CreateCloudFormationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # The date and time this template expires. Templates expire 1 hour after
    # creation.
    member expiration_time : ::String, "expirationTime"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # Status of the template creation workflow.
    #
    # Possible values: PREPARING | ACTIVE | EXPIRED
    member status : (AWS::ServerlessApplicationRepository::Status | ::String), "status", converter: AWS::ServerlessApplicationRepository::Converters::Status

    # The UUID returned by CreateCloudFormationTemplate.
    #
    # Pattern:
    # [0-9a-fA-F]{8}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{12}
    member template_id : ::String, "templateId"

    # A link to the template that can be used to deploy the application
    # using AWS CloudFormation.
    member template_url : ::String, "templateUrl"

    define_shape_methods
  end

  class DeleteApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 403
    member error_code : ::String, "errorCode"

    # The client is not authenticated.
    member message : ::String, "message"

    define_shape_methods
  end

  # The client is not authenticated.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "message"
  end

  class GetApplicationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApplicationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of policy statements applied to the application.
    member statements : ::Array(AWS::ServerlessApplicationRepository::ApplicationPolicyStatement), "statements"

    define_shape_methods
  end

  class GetApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The semantic version of the application to get.
    member semantic_version : ::String, "SemanticVersion", ignore_serialize: true, http: {location: :query, wire: "semanticVersion"}

    define_shape_methods
  end

  class GetApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description"

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Whether the author of this application has been verified. This means
    # means that AWS has made a good faith review, as a reasonable and
    # prudent service provider, of the information provided by the requester
    # and has confirmed that the requester's identity is as claimed.
    member is_verified_author : ::Bool, "isVerifiedAuthor"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # A link to a license file of the app that matches the spdxLicenseID
    # value of your application.
    #
    # Maximum size 5 MB
    member license_url : ::String, "licenseUrl"

    # The name of the application.
    #
    # Minimum length=1. Maximum length=140
    #
    # Pattern: "[a-zA-Z0-9\\-]+";
    member name : ::String, "name"

    # A link to the readme file in Markdown language that contains a more
    # detailed description of the application and how it works.
    #
    # Maximum size 5 MB
    member readme_url : ::String, "readmeUrl"

    # A valid identifier from https://spdx.org/licenses/.
    member spdx_license_id : ::String, "spdxLicenseId"

    # The URL to the public profile of a verified author. This URL is
    # submitted by the author.
    member verified_author_url : ::String, "verifiedAuthorUrl"

    # Version information about the application.
    member version : AWS::ServerlessApplicationRepository::Version, "version"

    define_shape_methods
  end

  class GetCloudFormationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The UUID returned by CreateCloudFormationTemplate.
    #
    # Pattern:
    # [0-9a-fA-F]{8}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{12}
    member template_id : ::String, "TemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateId"}

    define_shape_methods
  end

  class GetCloudFormationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # The date and time this template expires. Templates expire 1 hour after
    # creation.
    member expiration_time : ::String, "expirationTime"

    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion"

    # Status of the template creation workflow.
    #
    # Possible values: PREPARING | ACTIVE | EXPIRED
    member status : (AWS::ServerlessApplicationRepository::Status | ::String), "status", converter: AWS::ServerlessApplicationRepository::Converters::Status

    # The UUID returned by CreateCloudFormationTemplate.
    #
    # Pattern:
    # [0-9a-fA-F]{8}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{4}\-[0-9a-fA-F]{12}
    member template_id : ::String, "templateId"

    # A link to the template that can be used to deploy the application
    # using AWS CloudFormation.
    member template_url : ::String, "templateUrl"

    define_shape_methods
  end

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 500
    member error_code : ::String, "errorCode"

    # The AWS Serverless Application Repository service encountered an
    # internal error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The AWS Serverless Application Repository service encountered an
  # internal error.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "message"
  end

  class ListApplicationDependenciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The total number of items to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # A token to specify where to start paginating.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The semantic version of the application to get.
    member semantic_version : ::String, "SemanticVersion", ignore_serialize: true, http: {location: :query, wire: "semanticVersion"}

    define_shape_methods
  end

  class ListApplicationDependenciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of application summaries nested in the application.
    member dependencies : ::Array(AWS::ServerlessApplicationRepository::ApplicationDependencySummary), "dependencies"

    # The token to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListApplicationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The total number of items to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # A token to specify where to start paginating.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListApplicationVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to request the next page of results.
    member next_token : ::String, "nextToken"

    # An array of version summaries for the application.
    member versions : ::Array(AWS::ServerlessApplicationRepository::VersionSummary), "versions"

    define_shape_methods
  end

  class ListApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The total number of items to return.
    member max_items : ::Int32, "MaxItems", ignore_serialize: true, http: {location: :query, wire: "maxItems"}

    # A token to specify where to start paginating.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of application summaries.
    member applications : ::Array(AWS::ServerlessApplicationRepository::ApplicationSummary), "applications"

    # The token to request the next page of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 404
    member error_code : ::String, "errorCode"

    # The resource (for example, an access policy statement) specified in
    # the request doesn't exist.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource (for example, an access policy statement) specified in the
  # request doesn't exist.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Parameters supported by the application.
  class ParameterDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A regular expression that represents the patterns to allow for String
    # types.
    member allowed_pattern : ::String, "allowedPattern"

    # An array containing the list of values allowed for the parameter.
    member allowed_values : ::Array(::String), "allowedValues"

    # A string that explains a constraint when the constraint is violated.
    # For example, without a constraint description, a parameter that has an
    # allowed pattern of [A-Za-z0-9]+ displays the following error message
    # when the user specifies an invalid value:
    #
    # Malformed input-Parameter MyParameter must match pattern [A-Za-z0-9]+
    #
    # By adding a constraint description, such as "must contain only
    # uppercase and lowercase letters and numbers," you can display the
    # following customized error message:
    #
    # Malformed input-Parameter MyParameter must contain only uppercase and
    # lowercase letters and numbers.
    member constraint_description : ::String, "constraintDescription"

    # A value of the appropriate type for the template to use if no value is
    # specified when a stack is created. If you define constraints for the
    # parameter, you must specify a value that adheres to those constraints.
    member default_value : ::String, "defaultValue"

    # A string of up to 4,000 characters that describes the parameter.
    member description : ::String, "description"

    # An integer value that determines the largest number of characters that
    # you want to allow for String types.
    member max_length : ::Int32, "maxLength"

    # A numeric value that determines the largest numeric value that you
    # want to allow for Number types.
    member max_value : ::Int32, "maxValue"

    # An integer value that determines the smallest number of characters
    # that you want to allow for String types.
    member min_length : ::Int32, "minLength"

    # A numeric value that determines the smallest numeric value that you
    # want to allow for Number types.
    member min_value : ::Int32, "minValue"

    # **Required.**
    # The name of the parameter.
    member name : ::String, "name", required: true

    # Whether to mask the parameter value whenever anyone makes a call that
    # describes the stack. If you set the value to true, the parameter value
    # is masked with asterisks (*****).
    member no_echo : ::Bool, "noEcho"

    # **Required.**
    # A list of AWS SAM resources that use this parameter.
    member referenced_by_resources : ::Array(::String), "referencedByResources", required: true

    # The type of the parameter.
    #
    # Valid values: String | Number | List<Number> | CommaDelimitedList
    #
    # String: A literal string.
    #
    # For example, users can specify "MyUserName".
    #
    # Number: An integer or float. AWS CloudFormation validates the
    # parameter value as a number. However, when you use the parameter
    # elsewhere in your template (for example, by using the Ref intrinsic
    # function), the parameter value becomes a string.
    #
    # For example, users might specify "8888".
    #
    # List<Number>: An array of integers or floats that are separated by
    # commas. AWS CloudFormation validates the parameter value as numbers.
    # However, when you use the parameter elsewhere in your template (for
    # example, by using the Ref intrinsic function), the parameter value
    # becomes a list of strings.
    #
    # For example, users might specify "80,20", and then Ref results in
    # ["80","20"].
    #
    # CommaDelimitedList: An array of literal strings that are separated by
    # commas. The total number of strings should be one more than the total
    # number of commas. Also, each member string is space-trimmed.
    #
    # For example, users might specify "test,dev,prod", and then Ref results
    # in ["test","dev","prod"].
    member type_ : ::String, "type"

    define_shape_methods
  end

  # Parameter value of the application.
  class ParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key associated with the parameter. If you don't specify a key and
    # value for a particular parameter, AWS CloudFormation uses the default
    # value that is specified in your template.
    member name : ::String, "name", required: true

    # **Required.**
    # The input value associated with the parameter.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class PutApplicationPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # An array of policy statements applied to the application.
    member statements : ::Array(AWS::ServerlessApplicationRepository::ApplicationPolicyStatement), "statements", required: true

    define_shape_methods
  end

  class PutApplicationPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of policy statements applied to the application.
    member statements : ::Array(AWS::ServerlessApplicationRepository::ApplicationPolicyStatement), "statements"

    define_shape_methods
  end

  # This property corresponds to the *AWS CloudFormation
  # [RollbackConfiguration](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackConfiguration)*
  # Data Type.
  class RollbackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [RollbackConfiguration](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackConfiguration)*
    # Data Type.
    member monitoring_time_in_minutes : ::Int32, "monitoringTimeInMinutes"

    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [RollbackConfiguration](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackConfiguration)*
    # Data Type.
    member rollback_triggers : ::Array(AWS::ServerlessApplicationRepository::RollbackTrigger), "rollbackTriggers"

    define_shape_methods
  end

  # This property corresponds to the *AWS CloudFormation
  # [RollbackTrigger](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackTrigger)*
  # Data Type.
  class RollbackTrigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [RollbackTrigger](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackTrigger)*
    # Data Type.
    member arn : ::String, "arn", required: true

    # **Required.**
    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [RollbackTrigger](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/RollbackTrigger)*
    # Data Type.
    member type_ : ::String, "type", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServerlessApplicationRepository::Status, Status,
    {Preparing, "PREPARING", ""},
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
  )

  # This property corresponds to the *AWS CloudFormation
  # [Tag](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/Tag)*
  # Data Type.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [Tag](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/Tag)*
    # Data Type.
    member key : ::String, "key", required: true

    # **Required.**
    # This property corresponds to the content of the same name for the *AWS
    # CloudFormation
    # [Tag](https://docs.aws.amazon.com/goto/WebAPI/cloudformation-2010-05-15/Tag)*
    # Data Type.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # 429
    member error_code : ::String, "errorCode"

    # The client is sending more than the allowed number of requests per
    # unit of time.
    member message : ::String, "message"

    define_shape_methods
  end

  # The client is sending more than the allowed number of requests per unit
  # of time.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "message"
  end

  class UnshareApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The AWS Organization ID to unshare the application from.
    member organization_id : ::String, "organizationId", required: true

    define_shape_methods
  end

  class UpdateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author"

    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description"

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # A text readme file in Markdown language that contains a more detailed
    # description of the application and how it works.
    #
    # Maximum size 5 MB
    member readme_body : ::String, "readmeBody"

    # A link to the readme file in Markdown language that contains a more
    # detailed description of the application and how it works.
    #
    # Maximum size 5 MB
    member readme_url : ::String, "readmeUrl"

    define_shape_methods
  end

  class UpdateApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId"

    # The name of the author publishing the app.
    #
    # Minimum length=1. Maximum length=127.
    #
    # Pattern "^[a-z0-9](([a-z0-9]|-(?!-))*[a-z0-9])?$";
    member author : ::String, "author"

    # The date and time this resource was created.
    member creation_time : ::String, "creationTime"

    # The description of the application.
    #
    # Minimum length=1. Maximum length=256
    member description : ::String, "description"

    # A URL with more information about the application, for example the
    # location of your GitHub repository for the application.
    member home_page_url : ::String, "homePageUrl"

    # Whether the author of this application has been verified. This means
    # means that AWS has made a good faith review, as a reasonable and
    # prudent service provider, of the information provided by the requester
    # and has confirmed that the requester's identity is as claimed.
    member is_verified_author : ::Bool, "isVerifiedAuthor"

    # Labels to improve discovery of apps in search results.
    #
    # Minimum length=1. Maximum length=127. Maximum number of labels: 10
    #
    # Pattern: "^[a-zA-Z0-9+\\-_:\\/@]+$";
    member labels : ::Array(::String), "labels"

    # A link to a license file of the app that matches the spdxLicenseID
    # value of your application.
    #
    # Maximum size 5 MB
    member license_url : ::String, "licenseUrl"

    # The name of the application.
    #
    # Minimum length=1. Maximum length=140
    #
    # Pattern: "[a-zA-Z0-9\\-]+";
    member name : ::String, "name"

    # A link to the readme file in Markdown language that contains a more
    # detailed description of the application and how it works.
    #
    # Maximum size 5 MB
    member readme_url : ::String, "readmeUrl"

    # A valid identifier from https://spdx.org/licenses/.
    member spdx_license_id : ::String, "spdxLicenseId"

    # The URL to the public profile of a verified author. This URL is
    # submitted by the author.
    member verified_author_url : ::String, "verifiedAuthorUrl"

    # Version information about the application.
    member version : AWS::ServerlessApplicationRepository::Version, "version"

    define_shape_methods
  end

  # Application version details.
  class Version
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The date and time this resource was created.
    member creation_time : ::String, "creationTime", required: true

    # **Required.**
    # An array of parameter types supported by the application.
    member parameter_definitions : ::Array(AWS::ServerlessApplicationRepository::ParameterDefinition), "parameterDefinitions", required: true

    # **Required.**
    # A list of values that you must specify before you can deploy certain
    # applications. Some applications might include resources that can
    # affect permissions in your AWS account, for example, by creating new
    # AWS Identity and Access Management (IAM) users. For those
    # applications, you must explicitly acknowledge their capabilities by
    # specifying this parameter.
    #
    # The only valid values are CAPABILITY_IAM, CAPABILITY_NAMED_IAM,
    # CAPABILITY_RESOURCE_POLICY, and CAPABILITY_AUTO_EXPAND.
    #
    # The following resources require you to specify CAPABILITY_IAM or
    # CAPABILITY_NAMED_IAM:
    # [AWS::IAM::Group](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-iam-group.html),
    # [AWS::IAM::InstanceProfile](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-instanceprofile.html),
    # [AWS::IAM::Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # and
    # [AWS::IAM::Role](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-role.html).
    # If the application contains IAM resources, you can specify either
    # CAPABILITY_IAM or CAPABILITY_NAMED_IAM. If the application contains
    # IAM resources with custom names, you must specify
    # CAPABILITY_NAMED_IAM.
    #
    # The following resources require you to specify
    # CAPABILITY_RESOURCE_POLICY:
    # [AWS::Lambda::Permission](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-lambda-permission.html),
    # [AWS::IAM:Policy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-iam-policy.html),
    # [AWS::ApplicationAutoScaling::ScalingPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-resource-applicationautoscaling-scalingpolicy.html),
    # [AWS::S3::BucketPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-s3-policy.html),
    # [AWS::SQS::QueuePolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sqs-policy.html),
    # and
    # [AWS::SNS::TopicPolicy](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-properties-sns-policy.html).
    #
    # Applications that contain one or more nested applications require you
    # to specify CAPABILITY_AUTO_EXPAND.
    #
    # If your application template contains any of the above resources, we
    # recommend that you review all permissions associated with the
    # application before deploying. If you don't specify this parameter for
    # an application that requires capabilities, the call will fail.
    member required_capabilities : ::Array((AWS::ServerlessApplicationRepository::Capability | ::String)), "requiredCapabilities", converter: ::JSON::ArrayConverter(AWS::ServerlessApplicationRepository::Converters::Capability), required: true

    # **Required.**
    # Whether all of the AWS resources contained in this application are
    # supported in the region in which it is being retrieved.
    member resources_supported : ::Bool, "resourcesSupported", required: true

    # **Required.**
    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion", required: true

    # A link to the S3 object that contains the ZIP archive of the source
    # code for this version of your application.
    #
    # Maximum size 50 MB
    member source_code_archive_url : ::String, "sourceCodeArchiveUrl"

    # A link to a public repository for the source code of your application,
    # for example the URL of a specific GitHub commit.
    member source_code_url : ::String, "sourceCodeUrl"

    # **Required.**
    # A link to the packaged AWS SAM template of your application.
    member template_url : ::String, "templateUrl", required: true

    define_shape_methods
  end

  # An application version summary.
  class VersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The application Amazon Resource Name (ARN).
    member application_id : ::String, "applicationId", required: true

    # **Required.**
    # The date and time this resource was created.
    member creation_time : ::String, "creationTime", required: true

    # **Required.**
    # The semantic version of the application:
    #
    # [https://semver.org/](https://semver.org/)
    member semantic_version : ::String, "semanticVersion", required: true

    # A link to a public repository for the source code of your application,
    # for example the URL of a specific GitHub commit.
    member source_code_url : ::String, "sourceCodeUrl"

    define_shape_methods
  end
end
