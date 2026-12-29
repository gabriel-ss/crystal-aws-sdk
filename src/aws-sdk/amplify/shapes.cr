require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Amplify
  # Represents the different branches of a repository for building,
  # deploying, and hosting an Amplify app.
  class App
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID of the Amplify app.
    member app_id : ::String, "appId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amplify app.
    member app_arn : ::String, "appArn", required: true

    # **Required.**
    # The name for the Amplify app.
    member name : ::String, "name", required: true

    # **Required.**
    # The description for the Amplify app.
    member description : ::String, "description", required: true

    # **Required.**
    # The Git repository for the Amplify app.
    member repository : ::String, "repository", required: true

    # **Required.**
    # The platform for the Amplify app. For a static app, set the platform
    # type to `WEB`. For a dynamic server-side rendered (SSR) app, set the
    # platform type to `WEB_COMPUTE`. For an app requiring Amplify Hosting's
    # original SSR support only, set the platform type to `WEB_DYNAMIC`.
    #
    # If you are deploying an SSG only app with Next.js 14 or later, you
    # must use the platform type `WEB_COMPUTE`.
    member platform : (AWS::Amplify::Platform | ::String), "platform", converter: AWS::Amplify::Converters::Platform, required: true

    # **Required.**
    # A timestamp of when Amplify created the application.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A timestamp of when Amplify updated the application.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The environment variables for the Amplify app.
    #
    # For a list of the environment variables that are accessible to Amplify
    # by default, see [Amplify Environment
    # variables](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-console-environment-variables.html)
    # in the *Amplify Hosting User Guide*.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables", required: true

    # **Required.**
    # The default domain for the Amplify app.
    member default_domain : ::String, "defaultDomain", required: true

    # **Required.**
    # Enables the auto-building of branches for the Amplify app.
    member enable_branch_auto_build : ::Bool, "enableBranchAutoBuild", required: true

    # **Required.**
    # Enables basic authorization for the Amplify app's branches.
    member enable_basic_auth : ::Bool, "enableBasicAuth", required: true

    # The tag for the Amplify app.
    member tags : ::Hash(::String, ::String), "tags"

    # The Amazon Resource Name (ARN) of the IAM role for an SSR app. The
    # Compute role allows the Amplify Hosting compute service to securely
    # access specific Amazon Web Services resources based on the role's
    # permissions. For more information about the SSR Compute role, see
    # [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role for the Amplify
    # app.
    member iam_service_role_arn : ::String, "iamServiceRoleArn"

    # Automatically disconnect a branch in the Amplify console when you
    # delete a branch from your Git repository.
    member enable_branch_auto_deletion : ::Bool, "enableBranchAutoDeletion"

    # The basic authorization credentials for branches for the Amplify app.
    # You must base64-encode the authorization credentials and provide them
    # in the format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # Describes the custom redirect and rewrite rules for the Amplify app.
    member custom_rules : ::Array(AWS::Amplify::CustomRule), "customRules"

    # Describes the information about a production branch of the Amplify
    # app.
    member production_branch : AWS::Amplify::ProductionBranch, "productionBranch"

    # Describes the content of the build specification (build spec) for the
    # Amplify app.
    member build_spec : ::String, "buildSpec"

    # Describes the custom HTTP headers for the Amplify app.
    member custom_headers : ::String, "customHeaders"

    # Enables automated branch creation for the Amplify app.
    member enable_auto_branch_creation : ::Bool, "enableAutoBranchCreation"

    # Describes the automated branch creation glob patterns for the Amplify
    # app.
    member auto_branch_creation_patterns : ::Array(::String), "autoBranchCreationPatterns"

    # Describes the automated branch creation configuration for the Amplify
    # app.
    member auto_branch_creation_config : AWS::Amplify::AutoBranchCreationConfig, "autoBranchCreationConfig"

    # **Note:**
    #
    # This is for internal use.
    #
    # The Amplify service uses this parameter to specify the authentication
    # protocol to use to access the Git repository for an Amplify app.
    # Amplify specifies `TOKEN` for a GitHub repository, `SIGV4` for an
    # Amazon Web Services CodeCommit repository, and `SSH` for GitLab and
    # Bitbucket repositories.
    member repository_clone_method : (AWS::Amplify::RepositoryCloneMethod | ::String), "repositoryCloneMethod", converter: AWS::Amplify::Converters::RepositoryCloneMethod

    # The cache configuration for the Amplify app. If you don't specify the
    # cache configuration `type`, Amplify uses the default `AMPLIFY_MANAGED`
    # setting.
    member cache_config : AWS::Amplify::CacheConfig, "cacheConfig"

    # A timestamp of when Amplify created the webhook in your Git
    # repository.
    member webhook_create_time : ::Time, "webhookCreateTime", converter: AWS::JSON::EpochSecondsConverter

    # Describes the Firewall configuration for the Amplify app. Firewall
    # support enables you to protect your hosted applications with a direct
    # integration with WAF.
    member waf_configuration : AWS::Amplify::WafConfiguration, "wafConfiguration"

    # The configuration details that apply to the jobs for an Amplify app.
    member job_config : AWS::Amplify::JobConfig, "jobConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", app_arn="
      @app_arn.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", repository="
      @repository.inspect(io)
      io << ", platform="
      @platform.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", default_domain="
      @default_domain.inspect(io)
      io << ", enable_branch_auto_build="
      @enable_branch_auto_build.inspect(io)
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ", iam_service_role_arn="
      @iam_service_role_arn.inspect(io)
      io << ", enable_branch_auto_deletion="
      @enable_branch_auto_deletion.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", custom_rules="
      @custom_rules.inspect(io)
      io << ", production_branch="
      @production_branch.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", custom_headers="
      @custom_headers.inspect(io)
      io << ", enable_auto_branch_creation="
      @enable_auto_branch_creation.inspect(io)
      io << ", auto_branch_creation_patterns="
      @auto_branch_creation_patterns.inspect(io)
      io << ", auto_branch_creation_config="
      io << "[REDACTED]"
      io << ", repository_clone_method="
      @repository_clone_method.inspect(io)
      io << ", cache_config="
      @cache_config.inspect(io)
      io << ", webhook_create_time="
      @webhook_create_time.inspect(io)
      io << ", waf_configuration="
      @waf_configuration.inspect(io)
      io << ", job_config="
      @job_config.inspect(io)
      io << ">"
    end
  end

  # Describes an artifact.
  class Artifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The file name for the artifact.
    member artifact_file_name : ::String, "artifactFileName", required: true

    # **Required.**
    # The unique ID for the artifact.
    member artifact_id : ::String, "artifactId", required: true

    define_shape_methods
  end

  # Describes the automated branch creation configuration.
  class AutoBranchCreationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the current stage for the autocreated branch.
    member stage : (AWS::Amplify::Stage | ::String), "stage", converter: AWS::Amplify::Converters::Stage

    # The framework for the autocreated branch.
    member framework : ::String, "framework"

    # Enables auto building for the autocreated branch.
    member enable_auto_build : ::Bool, "enableAutoBuild"

    # The environment variables for the autocreated branch.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The basic authorization credentials for the autocreated branch. You
    # must base64-encode the authorization credentials and provide them in
    # the format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # Enables basic authorization for the autocreated branch.
    member enable_basic_auth : ::Bool, "enableBasicAuth"

    # Enables performance mode for the branch.
    #
    # Performance mode optimizes for faster hosting performance by keeping
    # content cached at the edge for a longer interval. When performance
    # mode is enabled, hosting configuration or code changes can take up to
    # 10 minutes to roll out.
    member enable_performance_mode : ::Bool, "enablePerformanceMode"

    # The build specification (build spec) for the autocreated branch.
    member build_spec : ::String, "buildSpec"

    # Enables pull request previews for the autocreated branch.
    member enable_pull_request_preview : ::Bool, "enablePullRequestPreview"

    # The Amplify environment name for the pull request.
    member pull_request_environment_name : ::String, "pullRequestEnvironmentName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stage="
      @stage.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", enable_auto_build="
      @enable_auto_build.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", enable_performance_mode="
      @enable_performance_mode.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", enable_pull_request_preview="
      @enable_pull_request_preview.inspect(io)
      io << ", pull_request_environment_name="
      @pull_request_environment_name.inspect(io)
      io << ">"
    end
  end

  # Describes the backend associated with an Amplify `Branch`.
  #
  # This property is available to Amplify Gen 2 apps only. When you deploy
  # an application with Amplify Gen 2, you provision the app's backend
  # infrastructure using Typescript code.
  class Backend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) for the CloudFormation stack.
    member stack_arn : ::String, "stackArn"

    define_shape_methods
  end

  # Describes the backend environment associated with a `Branch` of a Gen 1
  # Amplify app. Amplify Gen 1 applications are created using Amplify Studio
  # or the Amplify command line interface (CLI).
  class BackendEnvironment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for a backend environment that is part
    # of an Amplify app.
    member backend_environment_arn : ::String, "backendEnvironmentArn", required: true

    # **Required.**
    # The name for a backend environment that is part of an Amplify app.
    member environment_name : ::String, "environmentName", required: true

    # **Required.**
    # The creation date and time for a backend environment that is part of
    # an Amplify app.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The last updated date and time for a backend environment that is part
    # of an Amplify app.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The AWS CloudFormation stack name of a backend environment.
    member stack_name : ::String, "stackName"

    # The name of deployment artifacts.
    member deployment_artifacts : ::String, "deploymentArtifacts"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A request contains unexpected data.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "message"
  end

  # The branch for an Amplify app, which maps to a third-party repository
  # branch.
  class Branch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for a branch that is part of an Amplify
    # app.
    member branch_arn : ::String, "branchArn", required: true

    # **Required.**
    # The name for the branch that is part of an Amplify app.
    member branch_name : ::String, "branchName", required: true

    # **Required.**
    # The description for the branch that is part of an Amplify app.
    member description : ::String, "description", required: true

    # **Required.**
    # The current stage for the branch that is part of an Amplify app.
    member stage : (AWS::Amplify::Stage | ::String), "stage", converter: AWS::Amplify::Converters::Stage, required: true

    # **Required.**
    # The display name for the branch. This is used as the default domain
    # prefix.
    member display_name : ::String, "displayName", required: true

    # **Required.**
    # Enables notifications for a branch that is part of an Amplify app.
    member enable_notification : ::Bool, "enableNotification", required: true

    # **Required.**
    # A timestamp of when Amplify created the branch.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A timestamp for the last updated time for a branch.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The environment variables specific to a branch of an Amplify app.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables", required: true

    # **Required.**
    # Enables auto-building on push for a branch of an Amplify app.
    member enable_auto_build : ::Bool, "enableAutoBuild", required: true

    # **Required.**
    # The custom domains for a branch of an Amplify app.
    member custom_domains : ::Array(::String), "customDomains", required: true

    # **Required.**
    # The framework for a branch of an Amplify app.
    member framework : ::String, "framework", required: true

    # **Required.**
    # The ID of the active job for a branch of an Amplify app.
    member active_job_id : ::String, "activeJobId", required: true

    # **Required.**
    # The total number of jobs that are part of an Amplify app.
    member total_number_of_jobs : ::String, "totalNumberOfJobs", required: true

    # **Required.**
    # Enables basic authorization for a branch of an Amplify app.
    member enable_basic_auth : ::Bool, "enableBasicAuth", required: true

    # **Required.**
    # The content Time to Live (TTL) for the website in seconds.
    member ttl : ::String, "ttl", required: true

    # **Required.**
    # Enables pull request previews for the branch.
    member enable_pull_request_preview : ::Bool, "enablePullRequestPreview", required: true

    # The tag for the branch of an Amplify app.
    member tags : ::Hash(::String, ::String), "tags"

    # Specifies whether the skew protection feature is enabled for the
    # branch.
    #
    # Deployment skew protection is available to Amplify applications to
    # eliminate version skew issues between client and servers in web
    # applications. When you apply skew protection to a branch, you can
    # ensure that your clients always interact with the correct version of
    # server-side assets, regardless of when a deployment occurs. For more
    # information about skew protection, see [Skew protection for Amplify
    # deployments](https://docs.aws.amazon.com/amplify/latest/userguide/skew-protection.html)
    # in the *Amplify User Guide*.
    member enable_skew_protection : ::Bool, "enableSkewProtection"

    # Enables performance mode for the branch.
    #
    # Performance mode optimizes for faster hosting performance by keeping
    # content cached at the edge for a longer interval. When performance
    # mode is enabled, hosting configuration or code changes can take up to
    # 10 minutes to roll out.
    member enable_performance_mode : ::Bool, "enablePerformanceMode"

    # The thumbnail URL for the branch of an Amplify app.
    member thumbnail_url : ::String, "thumbnailUrl"

    # The basic authorization credentials for a branch of an Amplify app.
    # You must base64-encode the authorization credentials and provide them
    # in the format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # The build specification (build spec) content for the branch of an
    # Amplify app.
    member build_spec : ::String, "buildSpec"

    # A list of custom resources that are linked to this branch.
    member associated_resources : ::Array(::String), "associatedResources"

    # The Amplify environment name for the pull request.
    member pull_request_environment_name : ::String, "pullRequestEnvironmentName"

    # The destination branch if the branch is a pull request branch.
    member destination_branch : ::String, "destinationBranch"

    # The source branch if the branch is a pull request branch.
    member source_branch : ::String, "sourceBranch"

    # The Amazon Resource Name (ARN) for a backend environment that is part
    # of an Amplify app.
    #
    # This property is available to Amplify Gen 1 apps only. When you deploy
    # an application with Amplify Gen 2, you provision the app's backend
    # infrastructure using Typescript code.
    member backend_environment_arn : ::String, "backendEnvironmentArn"

    member backend : AWS::Amplify::Backend, "backend"

    # The Amazon Resource Name (ARN) of the IAM role for a branch of an SSR
    # app. The Compute role allows the Amplify Hosting compute service to
    # securely access specific Amazon Web Services resources based on the
    # role's permissions. For more information about the SSR Compute role,
    # see [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branch_arn="
      @branch_arn.inspect(io)
      io << ", branch_name="
      @branch_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", enable_notification="
      @enable_notification.inspect(io)
      io << ", create_time="
      @create_time.inspect(io)
      io << ", update_time="
      @update_time.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", enable_auto_build="
      @enable_auto_build.inspect(io)
      io << ", custom_domains="
      @custom_domains.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", active_job_id="
      @active_job_id.inspect(io)
      io << ", total_number_of_jobs="
      @total_number_of_jobs.inspect(io)
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", ttl="
      @ttl.inspect(io)
      io << ", enable_pull_request_preview="
      @enable_pull_request_preview.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", enable_skew_protection="
      @enable_skew_protection.inspect(io)
      io << ", enable_performance_mode="
      @enable_performance_mode.inspect(io)
      io << ", thumbnail_url="
      @thumbnail_url.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", associated_resources="
      @associated_resources.inspect(io)
      io << ", pull_request_environment_name="
      @pull_request_environment_name.inspect(io)
      io << ", destination_branch="
      @destination_branch.inspect(io)
      io << ", source_branch="
      @source_branch.inspect(io)
      io << ", backend_environment_arn="
      @backend_environment_arn.inspect(io)
      io << ", backend="
      @backend.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::BuildComputeType, BuildComputeType,
    {Standard8Gb, "STANDARD_8GB", ""},
    {Large16Gb, "LARGE_16GB", ""},
    {Xlarge72Gb, "XLARGE_72GB", ""},
  )

  # Describes the cache configuration for an Amplify app.
  #
  # For more information about how Amplify applies an optimal cache
  # configuration for your app based on the type of content that is being
  # served, see [Managing cache
  # configuration](https://docs.aws.amazon.com/amplify/latest/userguide/managing-cache-configuration)
  # in the *Amplify User guide*.
  class CacheConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of cache configuration to use for an Amplify app.
    #
    # The `AMPLIFY_MANAGED` cache configuration automatically applies an
    # optimized cache configuration for your app based on its platform,
    # routing rules, and rewrite rules.
    #
    # The `AMPLIFY_MANAGED_NO_COOKIES` cache configuration type is the same
    # as `AMPLIFY_MANAGED`, except that it excludes all cookies from the
    # cache key. This is the default setting.
    member type_ : (AWS::Amplify::CacheConfigType | ::String), "type", converter: AWS::Amplify::Converters::CacheConfigType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::CacheConfigType, CacheConfigType,
    {AmplifyManaged, "AMPLIFY_MANAGED", ""},
    {AmplifyManagedNoCookies, "AMPLIFY_MANAGED_NO_COOKIES", ""},
  )

  # Describes the current SSL/TLS certificate that is in use for the domain.
  # If you are using `CreateDomainAssociation` to create a new domain
  # association, `Certificate` describes the new certificate that you are
  # creating.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of SSL/TLS certificate that you want to use.
    #
    # Specify `AMPLIFY_MANAGED` to use the default certificate that Amplify
    # provisions for you.
    #
    # Specify `CUSTOM` to use your own certificate that you have already
    # added to Certificate Manager in your Amazon Web Services account. Make
    # sure you request (or import) the certificate in the US East (N.
    # Virginia) Region (us-east-1). For more information about using ACM,
    # see [Importing certificates into Certificate
    # Manager](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *ACM User guide*.
    member type_ : (AWS::Amplify::CertificateType | ::String), "type", converter: AWS::Amplify::Converters::CertificateType, required: true

    # The Amazon resource name (ARN) for a custom certificate that you have
    # already added to Certificate Manager in your Amazon Web Services
    # account.
    #
    # This field is required only when the certificate type is `CUSTOM`.
    member custom_certificate_arn : ::String, "customCertificateArn"

    # The DNS record for certificate verification.
    member certificate_verification_dns_record : ::String, "certificateVerificationDNSRecord"

    define_shape_methods
  end

  # The type of SSL/TLS certificate to use for your custom domain. If a
  # certificate type isn't specified, Amplify uses the default
  # `AMPLIFY_MANAGED` certificate.
  class CertificateSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate type.
    #
    # Specify `AMPLIFY_MANAGED` to use the default certificate that Amplify
    # provisions for you.
    #
    # Specify `CUSTOM` to use your own certificate that you have already
    # added to Certificate Manager in your Amazon Web Services account. Make
    # sure you request (or import) the certificate in the US East (N.
    # Virginia) Region (us-east-1). For more information about using ACM,
    # see [Importing certificates into Certificate
    # Manager](https://docs.aws.amazon.com/acm/latest/userguide/import-certificate.html)
    # in the *ACM User guide*.
    member type_ : (AWS::Amplify::CertificateType | ::String), "type", converter: AWS::Amplify::Converters::CertificateType, required: true

    # The Amazon resource name (ARN) for the custom certificate that you
    # have already added to Certificate Manager in your Amazon Web Services
    # account.
    #
    # This field is required only when the certificate type is `CUSTOM`.
    member custom_certificate_arn : ::String, "customCertificateArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::CertificateType, CertificateType,
    {AmplifyManaged, "AMPLIFY_MANAGED", ""},
    {Custom, "CUSTOM", ""},
  )

  # The request structure used to create apps in Amplify.
  class CreateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Amplify app.
    member name : ::String, "name", required: true

    # The description of the Amplify app.
    member description : ::String, "description"

    # The Git repository for the Amplify app.
    member repository : ::String, "repository"

    # The platform for the Amplify app. For a static app, set the platform
    # type to `WEB`. For a dynamic server-side rendered (SSR) app, set the
    # platform type to `WEB_COMPUTE`. For an app requiring Amplify Hosting's
    # original SSR support only, set the platform type to `WEB_DYNAMIC`.
    #
    # If you are deploying an SSG only app with Next.js version 14 or later,
    # you must set the platform type to `WEB_COMPUTE` and set the artifacts
    # `baseDirectory` to `.next` in the application's build settings. For an
    # example of the build specification settings, see [Amplify build
    # settings for a Next.js 14 SSG
    # application](https://docs.aws.amazon.com/amplify/latest/userguide/deploy-nextjs-app.html#build-setting-detection-ssg-14)
    # in the *Amplify Hosting User Guide*.
    member platform : (AWS::Amplify::Platform | ::String), "platform", converter: AWS::Amplify::Converters::Platform

    # The Amazon Resource Name (ARN) of the IAM role to assign to an SSR
    # app. The SSR Compute role allows the Amplify Hosting compute service
    # to securely access specific Amazon Web Services resources based on the
    # role's permissions. For more information about the SSR Compute role,
    # see [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role for the Amplify
    # app.
    member iam_service_role_arn : ::String, "iamServiceRoleArn"

    # The OAuth token for a third-party source control system for an Amplify
    # app. The OAuth token is used to create a webhook and a read-only
    # deploy key using SSH cloning. The OAuth token is not stored.
    #
    # Use `oauthToken` for repository providers other than GitHub, such as
    # Bitbucket or CodeCommit. To authorize access to GitHub as your
    # repository provider, use `accessToken`.
    #
    # You must specify either `oauthToken` or `accessToken` when you create
    # a new app.
    #
    # Existing Amplify apps deployed from a GitHub repository using OAuth
    # continue to work with CI/CD. However, we strongly recommend that you
    # migrate these apps to use the GitHub App. For more information, see
    # [Migrating an existing OAuth app to the Amplify GitHub
    # App](https://docs.aws.amazon.com/amplify/latest/userguide/setting-up-GitHub-access.html#migrating-to-github-app-auth)
    # in the *Amplify User Guide* .
    member oauth_token : ::String, "oauthToken"

    # The personal access token for a GitHub repository for an Amplify app.
    # The personal access token is used to authorize access to a GitHub
    # repository using the Amplify GitHub App. The token is not stored.
    #
    # Use `accessToken` for GitHub repositories only. To authorize access to
    # a repository provider such as Bitbucket or CodeCommit, use
    # `oauthToken`.
    #
    # You must specify either `accessToken` or `oauthToken` when you create
    # a new app.
    #
    # Existing Amplify apps deployed from a GitHub repository using OAuth
    # continue to work with CI/CD. However, we strongly recommend that you
    # migrate these apps to use the GitHub App. For more information, see
    # [Migrating an existing OAuth app to the Amplify GitHub
    # App](https://docs.aws.amazon.com/amplify/latest/userguide/setting-up-GitHub-access.html#migrating-to-github-app-auth)
    # in the *Amplify User Guide* .
    member access_token : ::String, "accessToken"

    # The environment variables map for an Amplify app.
    #
    # For a list of the environment variables that are accessible to Amplify
    # by default, see [Amplify Environment
    # variables](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-console-environment-variables.html)
    # in the *Amplify Hosting User Guide*.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # Enables the auto building of branches for an Amplify app.
    member enable_branch_auto_build : ::Bool, "enableBranchAutoBuild"

    # Automatically disconnects a branch in the Amplify console when you
    # delete a branch from your Git repository.
    member enable_branch_auto_deletion : ::Bool, "enableBranchAutoDeletion"

    # Enables basic authorization for an Amplify app. This will apply to all
    # branches that are part of this app.
    member enable_basic_auth : ::Bool, "enableBasicAuth"

    # The credentials for basic authorization for an Amplify app. You must
    # base64-encode the authorization credentials and provide them in the
    # format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # The custom rewrite and redirect rules for an Amplify app.
    member custom_rules : ::Array(AWS::Amplify::CustomRule), "customRules"

    # The tag for an Amplify app.
    member tags : ::Hash(::String, ::String), "tags"

    # The build specification (build spec) for an Amplify app.
    member build_spec : ::String, "buildSpec"

    # The custom HTTP headers for an Amplify app.
    member custom_headers : ::String, "customHeaders"

    # Enables automated branch creation for an Amplify app.
    member enable_auto_branch_creation : ::Bool, "enableAutoBranchCreation"

    # The automated branch creation glob patterns for an Amplify app.
    member auto_branch_creation_patterns : ::Array(::String), "autoBranchCreationPatterns"

    # The automated branch creation configuration for an Amplify app.
    member auto_branch_creation_config : AWS::Amplify::AutoBranchCreationConfig, "autoBranchCreationConfig"

    # Describes the configuration details that apply to the jobs for an
    # Amplify app.
    member job_config : AWS::Amplify::JobConfig, "jobConfig"

    # The cache configuration for the Amplify app.
    member cache_config : AWS::Amplify::CacheConfig, "cacheConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", repository="
      @repository.inspect(io)
      io << ", platform="
      @platform.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ", iam_service_role_arn="
      @iam_service_role_arn.inspect(io)
      io << ", oauth_token="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", enable_branch_auto_build="
      @enable_branch_auto_build.inspect(io)
      io << ", enable_branch_auto_deletion="
      @enable_branch_auto_deletion.inspect(io)
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", custom_rules="
      @custom_rules.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", custom_headers="
      @custom_headers.inspect(io)
      io << ", enable_auto_branch_creation="
      @enable_auto_branch_creation.inspect(io)
      io << ", auto_branch_creation_patterns="
      @auto_branch_creation_patterns.inspect(io)
      io << ", auto_branch_creation_config="
      io << "[REDACTED]"
      io << ", job_config="
      @job_config.inspect(io)
      io << ", cache_config="
      @cache_config.inspect(io)
      io << ">"
    end
  end

  class CreateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member app : AWS::Amplify::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the backend environment create request.
  class CreateBackendEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name for the backend environment.
    member environment_name : ::String, "environmentName", required: true

    # The AWS CloudFormation stack name of a backend environment.
    member stack_name : ::String, "stackName"

    # The name of deployment artifacts.
    member deployment_artifacts : ::String, "deploymentArtifacts"

    define_shape_methods
  end

  # The result structure for the create backend environment request.
  class CreateBackendEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the backend environment for an Amplify app.
    member backend_environment : AWS::Amplify::BackendEnvironment, "backendEnvironment", required: true

    define_shape_methods
  end

  # The request structure for the create branch request.
  class CreateBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name for the branch.
    member branch_name : ::String, "branchName", required: true

    # The description for the branch.
    member description : ::String, "description"

    # Describes the current stage for the branch.
    member stage : (AWS::Amplify::Stage | ::String), "stage", converter: AWS::Amplify::Converters::Stage

    # The framework for the branch.
    member framework : ::String, "framework"

    # Enables notifications for the branch.
    member enable_notification : ::Bool, "enableNotification"

    # Enables auto building for the branch.
    member enable_auto_build : ::Bool, "enableAutoBuild"

    # Specifies whether the skew protection feature is enabled for the
    # branch.
    #
    # Deployment skew protection is available to Amplify applications to
    # eliminate version skew issues between client and servers in web
    # applications. When you apply skew protection to a branch, you can
    # ensure that your clients always interact with the correct version of
    # server-side assets, regardless of when a deployment occurs. For more
    # information about skew protection, see [Skew protection for Amplify
    # deployments](https://docs.aws.amazon.com/amplify/latest/userguide/skew-protection.html)
    # in the *Amplify User Guide*.
    member enable_skew_protection : ::Bool, "enableSkewProtection"

    # The environment variables for the branch.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The basic authorization credentials for the branch. You must
    # base64-encode the authorization credentials and provide them in the
    # format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # Enables basic authorization for the branch.
    member enable_basic_auth : ::Bool, "enableBasicAuth"

    # Enables performance mode for the branch.
    #
    # Performance mode optimizes for faster hosting performance by keeping
    # content cached at the edge for a longer interval. When performance
    # mode is enabled, hosting configuration or code changes can take up to
    # 10 minutes to roll out.
    member enable_performance_mode : ::Bool, "enablePerformanceMode"

    # The tag for the branch.
    member tags : ::Hash(::String, ::String), "tags"

    # The build specification (build spec) for the branch.
    member build_spec : ::String, "buildSpec"

    # The content Time To Live (TTL) for the website in seconds.
    member ttl : ::String, "ttl"

    # The display name for a branch. This is used as the default domain
    # prefix.
    member display_name : ::String, "displayName"

    # Enables pull request previews for this branch.
    member enable_pull_request_preview : ::Bool, "enablePullRequestPreview"

    # The Amplify environment name for the pull request.
    member pull_request_environment_name : ::String, "pullRequestEnvironmentName"

    # The Amazon Resource Name (ARN) for a backend environment that is part
    # of a Gen 1 Amplify app.
    #
    # This field is available to Amplify Gen 1 apps only where the backend
    # is created using Amplify Studio or the Amplify command line interface
    # (CLI).
    member backend_environment_arn : ::String, "backendEnvironmentArn"

    # The backend for a `Branch` of an Amplify app. Use for a backend
    # created from an CloudFormation stack.
    #
    # This field is available to Amplify Gen 2 apps only. When you deploy an
    # application with Amplify Gen 2, you provision the app's backend
    # infrastructure using Typescript code.
    member backend : AWS::Amplify::Backend, "backend"

    # The Amazon Resource Name (ARN) of the IAM role to assign to a branch
    # of an SSR app. The SSR Compute role allows the Amplify Hosting compute
    # service to securely access specific Amazon Web Services resources
    # based on the role's permissions. For more information about the SSR
    # Compute role, see [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", branch_name="
      @branch_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", enable_notification="
      @enable_notification.inspect(io)
      io << ", enable_auto_build="
      @enable_auto_build.inspect(io)
      io << ", enable_skew_protection="
      @enable_skew_protection.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", enable_performance_mode="
      @enable_performance_mode.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", ttl="
      @ttl.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", enable_pull_request_preview="
      @enable_pull_request_preview.inspect(io)
      io << ", pull_request_environment_name="
      @pull_request_environment_name.inspect(io)
      io << ", backend_environment_arn="
      @backend_environment_arn.inspect(io)
      io << ", backend="
      @backend.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ">"
    end
  end

  # The result structure for create branch request.
  class CreateBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the branch for an Amplify app, which maps to a third-party
    # repository branch.
    member branch : AWS::Amplify::Branch, "branch", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the create a new deployment request.
  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the job.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # An optional file map that contains the file name as the key and the
    # file content md5 hash as the value. If this argument is provided, the
    # service will generate a unique upload URL per file. Otherwise, the
    # service will only generate a single upload URL for the zipped files.
    member file_map : ::Hash(::String, ::String), "fileMap"

    define_shape_methods
  end

  # The result structure for the create a new deployment request.
  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # When the `fileMap` argument is provided in the request,
    # `fileUploadUrls` will contain a map of file names to upload URLs.
    member file_upload_urls : ::Hash(::String, ::String), "fileUploadUrls", required: true

    # **Required.**
    # When the `fileMap` argument is not provided in the request, this
    # `zipUploadUrl` is returned.
    member zip_upload_url : ::String, "zipUploadUrl", required: true

    # The job ID for this deployment. will supply to start deployment api.
    member job_id : ::String, "jobId"

    define_shape_methods
  end

  # The request structure for the create domain association request.
  class CreateDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The domain name for the domain association.
    member domain_name : ::String, "domainName", required: true

    # Enables the automated creation of subdomains for branches.
    member enable_auto_sub_domain : ::Bool, "enableAutoSubDomain"

    # **Required.**
    # The setting for the subdomain.
    member sub_domain_settings : ::Array(AWS::Amplify::SubDomainSetting), "subDomainSettings", required: true

    # Sets the branch patterns for automatic subdomain creation.
    member auto_sub_domain_creation_patterns : ::Array(::String), "autoSubDomainCreationPatterns"

    # The required AWS Identity and Access Management (IAM) service role for
    # the Amazon Resource Name (ARN) for automatically creating subdomains.
    member auto_sub_domain_iam_role : ::String, "autoSubDomainIAMRole"

    # The type of SSL/TLS certificate to use for your custom domain. If you
    # don't specify a certificate type, Amplify uses the default certificate
    # that it provisions and manages for you.
    member certificate_settings : AWS::Amplify::CertificateSettings, "certificateSettings"

    define_shape_methods
  end

  # The result structure for the create domain association request.
  class CreateDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the structure of a domain association, which associates a
    # custom domain with an Amplify app.
    member domain_association : AWS::Amplify::DomainAssociation, "domainAssociation", required: true

    define_shape_methods
  end

  # The request structure for the create webhook request.
  class CreateWebhookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name for a branch that is part of an Amplify app.
    member branch_name : ::String, "branchName", required: true

    # The description for a webhook.
    member description : ::String, "description"

    define_shape_methods
  end

  # The result structure for the create webhook request.
  class CreateWebhookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes a webhook that connects repository events to an Amplify app.
    member webhook : AWS::Amplify::Webhook, "webhook", required: true

    define_shape_methods
  end

  # Describes a custom rewrite or redirect rule.
  class CustomRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source pattern for a URL rewrite or redirect rule.
    member source : ::String, "source", required: true

    # **Required.**
    # The target pattern for a URL rewrite or redirect rule.
    member target : ::String, "target", required: true

    # The status code for a URL rewrite or redirect rule.
    #
    # 200
    #
    # Represents a 200 rewrite rule.
    #
    # 301
    #
    # Represents a 301 (moved permanently) redirect rule. This and all
    # future requests should be directed to the target URL.
    #
    # 302
    #
    # Represents a 302 temporary redirect rule.
    #
    # 404
    #
    # Represents a 404 redirect rule.
    #
    # 404-200
    #
    # Represents a 404 rewrite rule.
    member status : ::String, "status"

    # The condition for a URL rewrite or redirect rule, such as a country
    # code.
    member condition : ::String, "condition"

    define_shape_methods
  end

  # Describes the request structure for the delete app request.
  class DeleteAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    define_shape_methods
  end

  # The result structure for the delete app request.
  class DeleteAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member app : AWS::Amplify::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the delete backend environment request.
  class DeleteBackendEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of a backend environment of an Amplify app.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    define_shape_methods
  end

  # The result structure of the delete backend environment result.
  class DeleteBackendEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the backend environment for an Amplify app.
    member backend_environment : AWS::Amplify::BackendEnvironment, "backendEnvironment", required: true

    define_shape_methods
  end

  # The request structure for the delete branch request.
  class DeleteBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    define_shape_methods
  end

  # The result structure for the delete branch request.
  class DeleteBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The branch for an Amplify app, which maps to a third-party repository
    # branch.
    member branch : AWS::Amplify::Branch, "branch", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the delete domain association request.
  class DeleteDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique id for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  class DeleteDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member domain_association : AWS::Amplify::DomainAssociation, "domainAssociation", required: true

    define_shape_methods
  end

  # The request structure for the delete job request.
  class DeleteJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the job.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # **Required.**
    # The unique ID for the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  # The result structure for the delete job request.
  class DeleteJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member job_summary : AWS::Amplify::JobSummary, "jobSummary", required: true

    define_shape_methods
  end

  # The request structure for the delete webhook request.
  class DeleteWebhookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for a webhook.
    member webhook_id : ::String, "webhookId", ignore_serialize: true, required: true, http: {location: :label, wire: "webhookId"}

    define_shape_methods
  end

  # The result structure for the delete webhook request.
  class DeleteWebhookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes a webhook that connects repository events to an Amplify app.
    member webhook : AWS::Amplify::Webhook, "webhook", required: true

    define_shape_methods
  end

  struct DependentServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An operation failed because a dependent service threw an exception.
  class DependentServiceFailureException < ServiceError
    json_error DependentServiceFailureExceptionPayload, message: message, message_key: "message"
  end

  # Describes the association between a custom domain and an Amplify app.
  class DomainAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the domain association.
    member domain_association_arn : ::String, "domainAssociationArn", required: true

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # Enables the automated creation of subdomains for branches.
    member enable_auto_sub_domain : ::Bool, "enableAutoSubDomain", required: true

    # **Required.**
    # The current status of the domain association.
    member domain_status : (AWS::Amplify::DomainStatus | ::String), "domainStatus", converter: AWS::Amplify::Converters::DomainStatus, required: true

    # **Required.**
    # Additional information that describes why the domain association is in
    # the current state.
    member status_reason : ::String, "statusReason", required: true

    # **Required.**
    # The subdomains for the domain association.
    member sub_domains : ::Array(AWS::Amplify::SubDomain), "subDomains", required: true

    # Sets branch patterns for automatic subdomain creation.
    member auto_sub_domain_creation_patterns : ::Array(::String), "autoSubDomainCreationPatterns"

    # The required AWS Identity and Access Management (IAM) service role for
    # the Amazon Resource Name (ARN) for automatically creating subdomains.
    member auto_sub_domain_iam_role : ::String, "autoSubDomainIAMRole"

    # The status of the domain update operation that is currently in
    # progress. The following list describes the valid update states.
    #
    # REQUESTING_CERTIFICATE
    #
    # The certificate is in the process of being updated.
    #
    # PENDING_VERIFICATION
    #
    # Indicates that an Amplify managed certificate is in the process of
    # being verified. This occurs during the creation of a custom domain or
    # when a custom domain is updated to use a managed certificate.
    #
    # IMPORTING_CUSTOM_CERTIFICATE
    #
    # Indicates that an Amplify custom certificate is in the process of
    # being imported. This occurs during the creation of a custom domain or
    # when a custom domain is updated to use a custom certificate.
    #
    # PENDING_DEPLOYMENT
    #
    # Indicates that the subdomain or certificate changes are being
    # propagated.
    #
    # AWAITING_APP_CNAME
    #
    # Amplify is waiting for CNAME records corresponding to subdomains to be
    # propagated. If your custom domain is on Route 53, Amplify handles
    # this for you automatically. For more information about custom domains,
    # see [Setting up custom
    # domains](https://docs.aws.amazon.com/amplify/latest/userguide/custom-domains.html)
    # in the *Amplify Hosting User Guide*.
    #
    # UPDATE_COMPLETE
    #
    # The certificate has been associated with a domain.
    #
    # UPDATE_FAILED
    #
    # The certificate has failed to be provisioned or associated, and there
    # is no existing active certificate to roll back to.
    member update_status : (AWS::Amplify::UpdateStatus | ::String), "updateStatus", converter: AWS::Amplify::Converters::UpdateStatus

    # The DNS record for certificate verification.
    member certificate_verification_dns_record : ::String, "certificateVerificationDNSRecord"

    # Describes the SSL/TLS certificate for the domain association. This can
    # be your own custom certificate or the default certificate that Amplify
    # provisions for you.
    #
    # If you are updating your domain to use a different certificate,
    # `certificate` points to the new certificate that is being created
    # instead of the current active certificate. Otherwise, `certificate`
    # points to the current active certificate.
    member certificate : AWS::Amplify::Certificate, "certificate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::DomainStatus, DomainStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Available, "AVAILABLE", ""},
    {ImportingCustomCertificate, "IMPORTING_CUSTOM_CERTIFICATE", ""},
    {PendingDeployment, "PENDING_DEPLOYMENT", ""},
    {AwaitingAppCname, "AWAITING_APP_CNAME", ""},
    {Failed, "FAILED", ""},
    {Creating, "CREATING", ""},
    {RequestingCertificate, "REQUESTING_CERTIFICATE", ""},
    {Updating, "UPDATING", ""},
  )

  # The request structure for the generate access logs request.
  class GenerateAccessLogsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time at which the logs should start. The time range specified is
    # inclusive of the start time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the logs should end. The time range specified is
    # inclusive of the end time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "domainName", required: true

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    define_shape_methods
  end

  # The result structure for the generate access logs request.
  class GenerateAccessLogsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pre-signed URL for the requested access logs.
    member log_url : ::String, "logUrl"

    define_shape_methods
  end

  # The request structure for the get app request.
  class GetAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    define_shape_methods
  end

  class GetAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member app : AWS::Amplify::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Returns the request structure for the get artifact request.
  class GetArtifactUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an artifact.
    member artifact_id : ::String, "artifactId", ignore_serialize: true, required: true, http: {location: :label, wire: "artifactId"}

    define_shape_methods
  end

  # Returns the result structure for the get artifact request.
  class GetArtifactUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique ID for an artifact.
    member artifact_id : ::String, "artifactId", required: true

    # **Required.**
    # The presigned URL for the artifact.
    member artifact_url : ::String, "artifactUrl", required: true

    define_shape_methods
  end

  # The request structure for the get backend environment request.
  class GetBackendEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique id for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name for the backend environment.
    member environment_name : ::String, "environmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "environmentName"}

    define_shape_methods
  end

  # The result structure for the get backend environment result.
  class GetBackendEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the backend environment for an Amplify app.
    member backend_environment : AWS::Amplify::BackendEnvironment, "backendEnvironment", required: true

    define_shape_methods
  end

  # The request structure for the get branch request.
  class GetBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    define_shape_methods
  end

  class GetBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member branch : AWS::Amplify::Branch, "branch", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the get domain association request.
  class GetDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique id for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    define_shape_methods
  end

  # The result structure for the get domain association request.
  class GetDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the structure of a domain association, which associates a
    # custom domain with an Amplify app.
    member domain_association : AWS::Amplify::DomainAssociation, "domainAssociation", required: true

    define_shape_methods
  end

  # The request structure for the get job request.
  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the job.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # **Required.**
    # The unique ID for the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member job : AWS::Amplify::Job, "job", required: true

    define_shape_methods
  end

  # The request structure for the get webhook request.
  class GetWebhookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for a webhook.
    member webhook_id : ::String, "webhookId", ignore_serialize: true, required: true, http: {location: :label, wire: "webhookId"}

    define_shape_methods
  end

  # The result structure for the get webhook request.
  class GetWebhookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the structure of a webhook.
    member webhook : AWS::Amplify::Webhook, "webhook", required: true

    define_shape_methods
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The service failed to perform an operation due to an internal issue.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  # Describes an execution job for an Amplify app.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the summary for an execution job for an Amplify app.
    member summary : AWS::Amplify::JobSummary, "summary", required: true

    # **Required.**
    # The execution steps for an execution job, for an Amplify app.
    member steps : ::Array(AWS::Amplify::Step), "steps", required: true

    define_shape_methods
  end

  # Describes the configuration details that apply to the jobs for an
  # Amplify app.
  #
  # Use `JobConfig` to apply configuration to jobs, such as customizing the
  # build instance size when you create or update an Amplify app. For more
  # information about customizable build instances, see [Custom build
  # instances](https://docs.aws.amazon.com/amplify/latest/userguide/custom-build-instance.html)
  # in the *Amplify User Guide*.
  class JobConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the size of the build instance. Amplify supports three
    # instance sizes: `STANDARD_8GB`, `LARGE_16GB`, and `XLARGE_72GB`. If
    # you don't specify a value, Amplify uses the `STANDARD_8GB` default.
    #
    # The following list describes the CPU, memory, and storage capacity for
    # each build instance type:
    #
    # STANDARD_8GB
    #
    # - vCPUs: 4
    # - Memory: 8 GiB
    # - Disk space: 128 GB
    #
    # LARGE_16GB
    #
    # - vCPUs: 8
    # - Memory: 16 GiB
    # - Disk space: 128 GB
    #
    # XLARGE_72GB
    #
    # - vCPUs: 36
    # - Memory: 72 GiB
    # - Disk space: 256 GB
    member build_compute_type : (AWS::Amplify::BuildComputeType | ::String), "buildComputeType", converter: AWS::Amplify::Converters::BuildComputeType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::JobStatus, JobStatus,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Provisioning, "PROVISIONING", ""},
    {Running, "RUNNING", ""},
    {Failed, "FAILED", ""},
    {Succeed, "SUCCEED", ""},
    {Cancelling, "CANCELLING", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Describes the summary for an execution job for an Amplify app.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the job.
    member job_arn : ::String, "jobArn", required: true

    # **Required.**
    # The unique ID for the job.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The commit ID from a third-party repository provider for the job.
    member commit_id : ::String, "commitId", required: true

    # **Required.**
    # The commit message from a third-party repository provider for the job.
    member commit_message : ::String, "commitMessage", required: true

    # **Required.**
    # The commit date and time for the job.
    member commit_time : ::Time, "commitTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The start date and time for the job.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status for the job.
    member status : (AWS::Amplify::JobStatus | ::String), "status", converter: AWS::Amplify::Converters::JobStatus, required: true

    # **Required.**
    # The type for the job. If the value is `RELEASE`, the job was manually
    # released from its source by using the `StartJob` API. This value is
    # available only for apps that are connected to a repository.
    #
    # If the value is `RETRY`, the job was manually retried using the
    # `StartJob` API. If the value is `WEB_HOOK`, the job was automatically
    # triggered by webhooks. If the value is `MANUAL`, the job is for a
    # manually deployed app. Manually deployed apps are not connected to a
    # Git repository.
    member job_type : (AWS::Amplify::JobType | ::String), "jobType", converter: AWS::Amplify::Converters::JobType, required: true

    # The end date and time for the job.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # The source URL for the files to deploy. The source URL can be either
    # an HTTP GET URL that is publicly accessible and downloads a single
    # .zip file, or an Amazon S3 bucket and prefix.
    member source_url : ::String, "sourceUrl"

    # The type of source specified by the `sourceURL`. If the value is
    # `ZIP`, the source is a .zip file. If the value is `BUCKET_PREFIX`, the
    # source is an Amazon S3 bucket and prefix. If no value is specified,
    # the default is `ZIP`.
    member source_url_type : (AWS::Amplify::SourceUrlType | ::String), "sourceUrlType", converter: AWS::Amplify::Converters::SourceUrlType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::JobType, JobType,
    {Release, "RELEASE", ""},
    {Retry, "RETRY", ""},
    {Manual, "MANUAL", ""},
    {WebHook, "WEB_HOOK", ""},
  )

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # A resource could not be created because service quotas were exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The request structure for the list apps request.
  class ListAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A pagination token. If non-null, the pagination token is returned in a
    # result. Pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for an Amplify app list request.
  class ListAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Amplify apps.
    member apps : ::Array(AWS::Amplify::App), "apps", required: true

    # A pagination token. Set to null to start listing apps from start. If
    # non-null, the pagination token is returned in a result. Pass its value
    # in here to list more projects.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " apps="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Describes the request structure for the list artifacts request.
  class ListArtifactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of a branch that is part of an Amplify app.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # **Required.**
    # The unique ID for a job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # A pagination token. Set to null to start listing artifacts from start.
    # If a non-null pagination token is returned in a result, pass its value
    # in here to list more artifacts.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for the list artifacts request.
  class ListArtifactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of artifacts.
    member artifacts : ::Array(AWS::Amplify::Artifact), "artifacts", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request structure for the list backend environments request.
  class ListBackendEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The name of the backend environment
    member environment_name : ::String, "environmentName", ignore_serialize: true, http: {location: :query, wire: "environmentName"}

    # A pagination token. Set to null to start listing backend environments
    # from the start. If a non-null pagination token is returned in a
    # result, pass its value in here to list more backend environments.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for the list backend environments result.
  class ListBackendEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of backend environments for an Amplify app.
    member backend_environments : ::Array(AWS::Amplify::BackendEnvironment), "backendEnvironments", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request structure for the list branches request.
  class ListBranchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A pagination token. Set to null to start listing branches from the
    # start. If a non-null pagination token is returned in a result, pass
    # its value in here to list more branches.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for the list branches request.
  class ListBranchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of branches for an Amplify app.
    member branches : ::Array(AWS::Amplify::Branch), "branches", required: true

    # A pagination token. If a non-null pagination token is returned in a
    # result, pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branches="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The request structure for the list domain associations request.
  class ListDomainAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A pagination token. Set to null to start listing apps from the start.
    # If non-null, a pagination token is returned in a result. Pass its
    # value in here to list more projects.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for the list domain association request.
  class ListDomainAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of domain associations.
    member domain_associations : ::Array(AWS::Amplify::DomainAssociation), "domainAssociations", required: true

    # A pagination token. If non-null, a pagination token is returned in a
    # result. Pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request structure for the list jobs request.
  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the request.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # A pagination token. Set to null to start listing steps from the start.
    # If a non-null pagination token is returned in a result, pass its value
    # in here to list more steps.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The maximum number of records to list in a single response.
  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The result structure for the list job result request.
    member job_summaries : ::Array(AWS::Amplify::JobSummary), "jobSummaries", required: true

    # A pagination token. If non-null the pagination token is returned in a
    # result. Pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The request structure to use to list tags for a resource.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to list tags.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  # The response for the list tags for resource request.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of tags for the specified The Amazon Resource Name (ARN).
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # The request structure for the list webhooks request.
  class ListWebhooksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # A pagination token. Set to null to start listing webhooks from the
    # start. If non-null,the pagination token is returned in a result. Pass
    # its value in here to list more webhooks.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of records to list in a single response.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # The result structure for the list webhooks request.
  class ListWebhooksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of webhooks.
    member webhooks : ::Array(AWS::Amplify::Webhook), "webhooks", required: true

    # A pagination token. If non-null, the pagination token is returned in a
    # result. Pass its value in another request to retrieve more entries.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An entity was not found during an operation.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::Platform, Platform,
    {Web, "WEB", ""},
    {WebDynamic, "WEB_DYNAMIC", ""},
    {WebCompute, "WEB_COMPUTE", ""},
  )

  # Describes the information about a production branch for an Amplify app.
  class ProductionBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The last deploy time of the production branch.
    member last_deploy_time : ::Time, "lastDeployTime", converter: AWS::JSON::EpochSecondsConverter

    # The status of the production branch.
    member status : ::String, "status"

    # The thumbnail URL for the production branch.
    member thumbnail_url : ::String, "thumbnailUrl"

    # The branch name for the production branch.
    member branch_name : ::String, "branchName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::RepositoryCloneMethod, RepositoryCloneMethod,
    {Ssh, "SSH", ""},
    {Token, "TOKEN", ""},
    {Sigv4, "SIGV4", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member code : ::String, "code"

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An operation failed due to a non-existent resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::SourceUrlType, SourceUrlType,
    {Zip, "ZIP", ""},
    {BucketPrefix, "BUCKET_PREFIX", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Amplify::Stage, Stage,
    {Production, "PRODUCTION", ""},
    {Beta, "BETA", ""},
    {Development, "DEVELOPMENT", ""},
    {Experimental, "EXPERIMENTAL", ""},
    {PullRequest, "PULL_REQUEST", ""},
  )

  # The request structure for the start a deployment request.
  class StartDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the deployment job.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # The job ID for this deployment that is generated by the
    # `CreateDeployment` request.
    member job_id : ::String, "jobId"

    # The source URL for the deployment that is used when calling
    # `StartDeployment` without `CreateDeployment`. The source URL can be
    # either an HTTP GET URL that is publicly accessible and downloads a
    # single .zip file, or an Amazon S3 bucket and prefix.
    member source_url : ::String, "sourceUrl"

    # The type of source specified by the `sourceURL`. If the value is
    # `ZIP`, the source is a .zip file. If the value is `BUCKET_PREFIX`, the
    # source is an Amazon S3 bucket and prefix. If no value is specified,
    # the default is `ZIP`.
    member source_url_type : (AWS::Amplify::SourceUrlType | ::String), "sourceUrlType", converter: AWS::Amplify::Converters::SourceUrlType

    define_shape_methods
  end

  # The result structure for the start a deployment request.
  class StartDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary for the job.
    member job_summary : AWS::Amplify::JobSummary, "jobSummary", required: true

    define_shape_methods
  end

  # The request structure for the start job request.
  class StartJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the job.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # The unique ID for an existing job. This is required if the value of
    # `jobType` is `RETRY`.
    member job_id : ::String, "jobId"

    # **Required.**
    # Describes the type for the job. The job type `RELEASE` starts a new
    # job with the latest change from the specified branch. This value is
    # available only for apps that are connected to a repository.
    #
    # The job type `RETRY` retries an existing job. If the job type value is
    # `RETRY`, the `jobId` is also required.
    member job_type : (AWS::Amplify::JobType | ::String), "jobType", converter: AWS::Amplify::Converters::JobType, required: true

    # A descriptive reason for starting the job.
    member job_reason : ::String, "jobReason"

    # The commit ID from a third-party repository provider for the job.
    member commit_id : ::String, "commitId"

    # The commit message from a third-party repository provider for the job.
    member commit_message : ::String, "commitMessage"

    # The commit date and time for the job.
    member commit_time : ::Time, "commitTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The result structure for the run job request.
  class StartJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary for the job.
    member job_summary : AWS::Amplify::JobSummary, "jobSummary", required: true

    define_shape_methods
  end

  # Describes an execution step, for an execution job, for an Amplify app.
  class Step
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the execution step.
    member step_name : ::String, "stepName", required: true

    # **Required.**
    # The start date and time of the execution step.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the execution step.
    member status : (AWS::Amplify::JobStatus | ::String), "status", converter: AWS::Amplify::Converters::JobStatus, required: true

    # **Required.**
    # The end date and time of the execution step.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The URL to the logs for the execution step.
    member log_url : ::String, "logUrl"

    # The URL to the build artifact for the execution step.
    member artifacts_url : ::String, "artifactsUrl"

    # The URL to the test artifact for the execution step.
    member test_artifacts_url : ::String, "testArtifactsUrl"

    # The URL to the test configuration for the execution step.
    member test_config_url : ::String, "testConfigUrl"

    # The list of screenshot URLs for the execution step, if relevant.
    member screenshots : ::Hash(::String, ::String), "screenshots"

    # The reason for the current step status.
    member status_reason : ::String, "statusReason"

    # The context for the current step. Includes a build image if the step
    # is build.
    member context : ::String, "context"

    define_shape_methods
  end

  # The request structure for the stop job request.
  class StopJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch to use for the stop job request.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # **Required.**
    # The unique id for the job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  # The result structure for the stop job request.
  class StopJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The summary for the job.
    member job_summary : AWS::Amplify::JobSummary, "jobSummary", required: true

    define_shape_methods
  end

  # The subdomain for the domain association.
  class SubDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the settings for the subdomain.
    member sub_domain_setting : AWS::Amplify::SubDomainSetting, "subDomainSetting", required: true

    # **Required.**
    # The verified status of the subdomain
    member verified : ::Bool, "verified", required: true

    # **Required.**
    # The DNS record for the subdomain.
    member dns_record : ::String, "dnsRecord", required: true

    define_shape_methods
  end

  # Describes the settings for the subdomain.
  class SubDomainSetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The prefix setting for the subdomain.
    member prefix : ::String, "prefix", required: true

    # **Required.**
    # The branch name setting for the subdomain.
    member branch_name : ::String, "branchName", required: true

    define_shape_methods
  end

  # The request structure to tag a resource with a tag key and value.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to tag a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags used to tag the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # The response for the tag resource request.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # An operation failed due to a lack of access.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  # The request structure for the untag resource request.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) to use to untag a resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tag keys to use to untag a resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  # The response for the untag resource request.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The request structure for the update app request.
  class UpdateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # The name for an Amplify app.
    member name : ::String, "name"

    # The description for an Amplify app.
    member description : ::String, "description"

    # The platform for the Amplify app. For a static app, set the platform
    # type to `WEB`. For a dynamic server-side rendered (SSR) app, set the
    # platform type to `WEB_COMPUTE`. For an app requiring Amplify Hosting's
    # original SSR support only, set the platform type to `WEB_DYNAMIC`.
    #
    # If you are deploying an SSG only app with Next.js version 14 or later,
    # you must set the platform type to `WEB_COMPUTE`.
    member platform : (AWS::Amplify::Platform | ::String), "platform", converter: AWS::Amplify::Converters::Platform

    # The Amazon Resource Name (ARN) of the IAM role to assign to an SSR
    # app. The SSR Compute role allows the Amplify Hosting compute service
    # to securely access specific Amazon Web Services resources based on the
    # role's permissions. For more information about the SSR Compute role,
    # see [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    # The Amazon Resource Name (ARN) of the IAM service role for the Amplify
    # app.
    member iam_service_role_arn : ::String, "iamServiceRoleArn"

    # The environment variables for an Amplify app.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # Enables branch auto-building for an Amplify app.
    member enable_branch_auto_build : ::Bool, "enableBranchAutoBuild"

    # Automatically disconnects a branch in the Amplify console when you
    # delete a branch from your Git repository.
    member enable_branch_auto_deletion : ::Bool, "enableBranchAutoDeletion"

    # Enables basic authorization for an Amplify app.
    member enable_basic_auth : ::Bool, "enableBasicAuth"

    # The basic authorization credentials for an Amplify app. You must
    # base64-encode the authorization credentials and provide them in the
    # format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # The custom redirect and rewrite rules for an Amplify app.
    member custom_rules : ::Array(AWS::Amplify::CustomRule), "customRules"

    # The build specification (build spec) for an Amplify app.
    member build_spec : ::String, "buildSpec"

    # The custom HTTP headers for an Amplify app.
    member custom_headers : ::String, "customHeaders"

    # Enables automated branch creation for an Amplify app.
    member enable_auto_branch_creation : ::Bool, "enableAutoBranchCreation"

    # Describes the automated branch creation glob patterns for an Amplify
    # app.
    member auto_branch_creation_patterns : ::Array(::String), "autoBranchCreationPatterns"

    # The automated branch creation configuration for an Amplify app.
    member auto_branch_creation_config : AWS::Amplify::AutoBranchCreationConfig, "autoBranchCreationConfig"

    # The name of the Git repository for an Amplify app.
    member repository : ::String, "repository"

    # The OAuth token for a third-party source control system for an Amplify
    # app. The OAuth token is used to create a webhook and a read-only
    # deploy key using SSH cloning. The OAuth token is not stored.
    #
    # Use `oauthToken` for repository providers other than GitHub, such as
    # Bitbucket or CodeCommit.
    #
    # To authorize access to GitHub as your repository provider, use
    # `accessToken`.
    #
    # You must specify either `oauthToken` or `accessToken` when you update
    # an app.
    #
    # Existing Amplify apps deployed from a GitHub repository using OAuth
    # continue to work with CI/CD. However, we strongly recommend that you
    # migrate these apps to use the GitHub App. For more information, see
    # [Migrating an existing OAuth app to the Amplify GitHub
    # App](https://docs.aws.amazon.com/amplify/latest/userguide/setting-up-GitHub-access.html#migrating-to-github-app-auth)
    # in the *Amplify User Guide* .
    member oauth_token : ::String, "oauthToken"

    # The personal access token for a GitHub repository for an Amplify app.
    # The personal access token is used to authorize access to a GitHub
    # repository using the Amplify GitHub App. The token is not stored.
    #
    # Use `accessToken` for GitHub repositories only. To authorize access to
    # a repository provider such as Bitbucket or CodeCommit, use
    # `oauthToken`.
    #
    # You must specify either `accessToken` or `oauthToken` when you update
    # an app.
    #
    # Existing Amplify apps deployed from a GitHub repository using OAuth
    # continue to work with CI/CD. However, we strongly recommend that you
    # migrate these apps to use the GitHub App. For more information, see
    # [Migrating an existing OAuth app to the Amplify GitHub
    # App](https://docs.aws.amazon.com/amplify/latest/userguide/setting-up-GitHub-access.html#migrating-to-github-app-auth)
    # in the *Amplify User Guide* .
    member access_token : ::String, "accessToken"

    # Describes the configuration details that apply to the jobs for an
    # Amplify app.
    member job_config : AWS::Amplify::JobConfig, "jobConfig"

    # The cache configuration for the Amplify app.
    member cache_config : AWS::Amplify::CacheConfig, "cacheConfig"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", platform="
      @platform.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ", iam_service_role_arn="
      @iam_service_role_arn.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", enable_branch_auto_build="
      @enable_branch_auto_build.inspect(io)
      io << ", enable_branch_auto_deletion="
      @enable_branch_auto_deletion.inspect(io)
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", custom_rules="
      @custom_rules.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", custom_headers="
      @custom_headers.inspect(io)
      io << ", enable_auto_branch_creation="
      @enable_auto_branch_creation.inspect(io)
      io << ", auto_branch_creation_patterns="
      @auto_branch_creation_patterns.inspect(io)
      io << ", auto_branch_creation_config="
      io << "[REDACTED]"
      io << ", repository="
      @repository.inspect(io)
      io << ", oauth_token="
      io << "[REDACTED]"
      io << ", access_token="
      io << "[REDACTED]"
      io << ", job_config="
      @job_config.inspect(io)
      io << ", cache_config="
      @cache_config.inspect(io)
      io << ">"
    end
  end

  # The result structure for an Amplify app update request.
  class UpdateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the updated Amplify app.
    member app : AWS::Amplify::App, "app", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the update branch request.
  class UpdateBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "branchName", ignore_serialize: true, required: true, http: {location: :label, wire: "branchName"}

    # The description for the branch.
    member description : ::String, "description"

    # The framework for the branch.
    member framework : ::String, "framework"

    # Describes the current stage for the branch.
    member stage : (AWS::Amplify::Stage | ::String), "stage", converter: AWS::Amplify::Converters::Stage

    # Enables notifications for the branch.
    member enable_notification : ::Bool, "enableNotification"

    # Enables auto building for the branch.
    member enable_auto_build : ::Bool, "enableAutoBuild"

    # Specifies whether the skew protection feature is enabled for the
    # branch.
    #
    # Deployment skew protection is available to Amplify applications to
    # eliminate version skew issues between client and servers in web
    # applications. When you apply skew protection to a branch, you can
    # ensure that your clients always interact with the correct version of
    # server-side assets, regardless of when a deployment occurs. For more
    # information about skew protection, see [Skew protection for Amplify
    # deployments](https://docs.aws.amazon.com/amplify/latest/userguide/skew-protection.html)
    # in the *Amplify User Guide*.
    member enable_skew_protection : ::Bool, "enableSkewProtection"

    # The environment variables for the branch.
    member environment_variables : ::Hash(::String, ::String), "environmentVariables"

    # The basic authorization credentials for the branch. You must
    # base64-encode the authorization credentials and provide them in the
    # format `user:password`.
    member basic_auth_credentials : ::String, "basicAuthCredentials"

    # Enables basic authorization for the branch.
    member enable_basic_auth : ::Bool, "enableBasicAuth"

    # Enables performance mode for the branch.
    #
    # Performance mode optimizes for faster hosting performance by keeping
    # content cached at the edge for a longer interval. When performance
    # mode is enabled, hosting configuration or code changes can take up to
    # 10 minutes to roll out.
    member enable_performance_mode : ::Bool, "enablePerformanceMode"

    # The build specification (build spec) for the branch.
    member build_spec : ::String, "buildSpec"

    # The content Time to Live (TTL) for the website in seconds.
    member ttl : ::String, "ttl"

    # The display name for a branch. This is used as the default domain
    # prefix.
    member display_name : ::String, "displayName"

    # Enables pull request previews for this branch.
    member enable_pull_request_preview : ::Bool, "enablePullRequestPreview"

    # The Amplify environment name for the pull request.
    member pull_request_environment_name : ::String, "pullRequestEnvironmentName"

    # The Amazon Resource Name (ARN) for a backend environment that is part
    # of a Gen 1 Amplify app.
    #
    # This field is available to Amplify Gen 1 apps only where the backend
    # is created using Amplify Studio or the Amplify command line interface
    # (CLI).
    member backend_environment_arn : ::String, "backendEnvironmentArn"

    # The backend for a `Branch` of an Amplify app. Use for a backend
    # created from an CloudFormation stack.
    #
    # This field is available to Amplify Gen 2 apps only. When you deploy an
    # application with Amplify Gen 2, you provision the app's backend
    # infrastructure using Typescript code.
    member backend : AWS::Amplify::Backend, "backend"

    # The Amazon Resource Name (ARN) of the IAM role to assign to a branch
    # of an SSR app. The SSR Compute role allows the Amplify Hosting compute
    # service to securely access specific Amazon Web Services resources
    # based on the role's permissions. For more information about the SSR
    # Compute role, see [Adding an SSR Compute
    # role](https://docs.aws.amazon.com/amplify/latest/userguide/amplify-SSR-compute-role.html)
    # in the *Amplify User Guide*.
    member compute_role_arn : ::String, "computeRoleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_id="
      @app_id.inspect(io)
      io << ", branch_name="
      @branch_name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", framework="
      @framework.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", enable_notification="
      @enable_notification.inspect(io)
      io << ", enable_auto_build="
      @enable_auto_build.inspect(io)
      io << ", enable_skew_protection="
      @enable_skew_protection.inspect(io)
      io << ", environment_variables="
      @environment_variables.inspect(io)
      io << ", basic_auth_credentials="
      io << "[REDACTED]"
      io << ", enable_basic_auth="
      @enable_basic_auth.inspect(io)
      io << ", enable_performance_mode="
      @enable_performance_mode.inspect(io)
      io << ", build_spec="
      io << "[REDACTED]"
      io << ", ttl="
      @ttl.inspect(io)
      io << ", display_name="
      @display_name.inspect(io)
      io << ", enable_pull_request_preview="
      @enable_pull_request_preview.inspect(io)
      io << ", pull_request_environment_name="
      @pull_request_environment_name.inspect(io)
      io << ", backend_environment_arn="
      @backend_environment_arn.inspect(io)
      io << ", backend="
      @backend.inspect(io)
      io << ", compute_role_arn="
      @compute_role_arn.inspect(io)
      io << ">"
    end
  end

  # The result structure for the update branch request.
  class UpdateBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The branch for an Amplify app, which maps to a third-party repository
    # branch.
    member branch : AWS::Amplify::Branch, "branch", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " branch="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The request structure for the update domain association request.
  class UpdateDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for an Amplify app.
    member app_id : ::String, "appId", ignore_serialize: true, required: true, http: {location: :label, wire: "appId"}

    # **Required.**
    # The name of the domain.
    member domain_name : ::String, "domainName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainName"}

    # Enables the automated creation of subdomains for branches.
    member enable_auto_sub_domain : ::Bool, "enableAutoSubDomain"

    # Describes the settings for the subdomain.
    member sub_domain_settings : ::Array(AWS::Amplify::SubDomainSetting), "subDomainSettings"

    # Sets the branch patterns for automatic subdomain creation.
    member auto_sub_domain_creation_patterns : ::Array(::String), "autoSubDomainCreationPatterns"

    # The required AWS Identity and Access Management (IAM) service role for
    # the Amazon Resource Name (ARN) for automatically creating subdomains.
    member auto_sub_domain_iam_role : ::String, "autoSubDomainIAMRole"

    # The type of SSL/TLS certificate to use for your custom domain.
    member certificate_settings : AWS::Amplify::CertificateSettings, "certificateSettings"

    define_shape_methods
  end

  # The result structure for the update domain association request.
  class UpdateDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes a domain association, which associates a custom domain with
    # an Amplify app.
    member domain_association : AWS::Amplify::DomainAssociation, "domainAssociation", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::UpdateStatus, UpdateStatus,
    {RequestingCertificate, "REQUESTING_CERTIFICATE", ""},
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {ImportingCustomCertificate, "IMPORTING_CUSTOM_CERTIFICATE", ""},
    {PendingDeployment, "PENDING_DEPLOYMENT", ""},
    {AwaitingAppCname, "AWAITING_APP_CNAME", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # The request structure for the update webhook request.
  class UpdateWebhookRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID for a webhook.
    member webhook_id : ::String, "webhookId", ignore_serialize: true, required: true, http: {location: :label, wire: "webhookId"}

    # The name for a branch that is part of an Amplify app.
    member branch_name : ::String, "branchName"

    # The description for a webhook.
    member description : ::String, "description"

    define_shape_methods
  end

  # The result structure for the update webhook request.
  class UpdateWebhookResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes a webhook that connects repository events to an Amplify app.
    member webhook : AWS::Amplify::Webhook, "webhook", required: true

    define_shape_methods
  end

  # Describes the Firewall configuration for a hosted Amplify application.
  # Firewall support enables you to protect your web applications with a
  # direct integration with WAF. For more information about using WAF
  # protections for an Amplify application, see [Firewall support for hosted
  # sites](https://docs.aws.amazon.com/amplify/latest/userguide/WAF-integration.html)
  # in the *Amplify User Guide*.
  class WafConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the web ACL associated with an
    # Amplify app.
    member web_acl_arn : ::String, "webAclArn"

    # The status of the process to associate or disassociate a web ACL to an
    # Amplify app.
    member waf_status : (AWS::Amplify::WafStatus | ::String), "wafStatus", converter: AWS::Amplify::Converters::WafStatus

    # The reason for the current status of the Firewall configuration.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Amplify::WafStatus, WafStatus,
    {Associating, "ASSOCIATING", ""},
    {AssociationFailed, "ASSOCIATION_FAILED", ""},
    {AssociationSuccess, "ASSOCIATION_SUCCESS", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {DisassociationFailed, "DISASSOCIATION_FAILED", ""},
  )

  # Describes a webhook that connects repository events to an Amplify app.
  class Webhook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the webhook.
    member webhook_arn : ::String, "webhookArn", required: true

    # **Required.**
    # The ID of the webhook.
    member webhook_id : ::String, "webhookId", required: true

    # **Required.**
    # The URL of the webhook.
    member webhook_url : ::String, "webhookUrl", required: true

    # **Required.**
    # The name for a branch that is part of an Amplify app.
    member branch_name : ::String, "branchName", required: true

    # **Required.**
    # The description for a webhook.
    member description : ::String, "description", required: true

    # **Required.**
    # A timestamp of when Amplify created the webhook in your Git
    # repository.
    member create_time : ::Time, "createTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # A timestamp of when Amplify updated the webhook in your Git
    # repository.
    member update_time : ::Time, "updateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique ID of an Amplify app.
    member app_id : ::String, "appId"

    define_shape_methods
  end
end
