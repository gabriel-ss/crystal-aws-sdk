require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::AmplifyGen3
  class AcceptForkPullRequestDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The full commit SHA in the forked-repository pull request to accept.
    member commit_sha : ::String, "CommitSha", required: true

    # The number of the forked-repository pull request.
    member pull_request_number : ::String, "PullRequestNumber"

    define_shape_methods
  end

  class AcceptForkPullRequestDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome of the request. Indicates whether the commit was newly
    # accepted or had already been accepted.
    member outcome : (AWS::AmplifyGen3::ForkPullRequestAcceptanceOutcome | ::String), "Outcome", converter: AWS::AmplifyGen3::Converters::ForkPullRequestAcceptanceOutcome, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AccessControlGrantType, AccessControlGrantType,
    {Code, "CODE", ""},
    {CodeWithPkce, "CODE_WITH_PKCE", ""},
  )

  # A rule that determines which authenticated users can access deployments
  # that require sign-in.
  module AccessControlRule
    module Readers
      define_variant_readers(
        {as_user_claims, Variants::UserClaims, ::Array(AWS::AmplifyGen3::AccessRuleCondition)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Admits any user who signs in successfully.
      class AnyAuthenticatedUser
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # Admits users whose token claims match the specified conditions.
      class UserClaims
        getter value : ::Array(AWS::AmplifyGen3::AccessRuleCondition)

        def initialize(@value : ::Array(AWS::AmplifyGen3::AccessRuleCondition))
        end

        include Readers
        override_variant_reader(as_user_claims, ::Array(AWS::AmplifyGen3::AccessRuleCondition))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::AmplifyGen3::AccessRuleCondition
          pull.read_array { arr << AWS::AmplifyGen3::AccessRuleCondition.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AnyAuthenticatedUser | Variants::UserClaims | Unknown

    define_variant_factories(
      {any_authenticated_user, AnyAuthenticatedUser, ::Nil},
      {user_claims, UserClaims, ::Array(AWS::AmplifyGen3::AccessRuleCondition)},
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
                 when "AnyAuthenticatedUser" then Variants::AnyAuthenticatedUser.new(pull)
                 when "UserClaims"           then Variants::UserClaims.new(pull)
                 else                             Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AccessControlRule",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AccessControlRule",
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
              in Variants::AnyAuthenticatedUser then "AnyAuthenticatedUser"
              in Variants::UserClaims           then "UserClaims"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::AccessControlRule::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::AccessControlRule.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::AccessControlRule.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::AccessControlRule.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::AccessControlRule.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AccessControlScope, AccessControlScope,
    {AllDeployments, "ALL_DEPLOYMENTS", ""},
    {NonActiveDeployments, "NON_ACTIVE_DEPLOYMENTS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AccessControlStatus, AccessControlStatus,
    {Enabling, "ENABLING", ""},
    {Enabled, "ENABLED", ""},
    {EnableFailed, "ENABLE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Disabling, "DISABLING", ""},
    {Disabled, "DISABLED", ""},
    {DisableFailed, "DISABLE_FAILED", ""},
  )

  # Summary information for an environment's access control configuration.
  class AccessControlSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The status of the access control configuration.
    member status : (AWS::AmplifyGen3::AccessControlStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::AccessControlStatus, required: true

    # The type of identity provider.
    member provider_type : (AWS::AmplifyGen3::ProviderType | ::String), "ProviderType", converter: AWS::AmplifyGen3::Converters::ProviderType

    # The scope that the access control configuration applies to.
    member scope : (AWS::AmplifyGen3::AccessControlScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::AccessControlScope

    # The rule that determines which users are granted access.
    member rule : AWS::AmplifyGen3::AccessControlRule::Type, "Rule", converter: AWS::AmplifyGen3::AccessControlRule

    # The time at which access control was enabled for the environment.
    member enabled_at : ::Time, "EnabledAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AccessControlTokenType, AccessControlTokenType,
    {Id, "ID", ""},
    {Access, "ACCESS", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient permissions to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # The access log delivery settings for an environment.
  class AccessLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::CloudWatchLogsDeliveryConfig, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::S3DeliveryConfig, "S3Config"

    define_shape_methods
  end

  # The access log delivery settings to apply to an environment.
  class AccessLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::CloudWatchLogsDeliveryConfigRequest, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::S3DeliveryConfigRequest, "S3Config"

    define_shape_methods
  end

  # A condition that a user's claims must satisfy to be granted access.
  class AccessRuleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the user claim to evaluate.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value to compare the claim against.
    member value : ::String, "Value", required: true

    # The operator used to compare the claim value.
    member operator : (AWS::AmplifyGen3::AccessRuleOperator | ::String), "Operator", converter: AWS::AmplifyGen3::Converters::AccessRuleOperator

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AccessRuleOperator, AccessRuleOperator,
    {Equals, "EQUALS", ""},
    {Contains, "CONTAINS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {EndsWith, "ENDS_WITH", ""},
  )

  # The routing settings for an alias.
  class AliasRouting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias.
    member alias_arn : ::String, "AliasArn", required: true

    define_shape_methods
  end

  # Summary information for an alias.
  class AliasSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias.
    member alias_arn : ::String, "AliasArn", required: true

    # **Required.**
    # The type of the alias.
    member type_ : (AWS::AmplifyGen3::AliasType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::AliasType, required: true

    # **Required.**
    # The time at which the alias was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The URL of the alias.
    member url : ::String, "Url"

    # The traffic routing configuration.
    member routing_config : ::Array(AWS::AmplifyGen3::RoutingConfigEntry), "RoutingConfig"

    # The time at which the alias was last updated. The value is in ISO-8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AliasType, AliasType,
    {Environment, "ENVIRONMENT", ""},
    {Branch, "BRANCH", ""},
    {PullRequest, "PULL_REQUEST", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::ApiKeyStatus, ApiKeyStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Summary information about an API key. The summary doesn't include the
  # key value.
  class ApiKeySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the API key.
    member api_key_id : ::String, "ApiKeyId", required: true

    # **Required.**
    # The status of the API key.
    member status : (AWS::AmplifyGen3::ApiKeyStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::ApiKeyStatus, required: true

    # **Required.**
    # The time at which the API key was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the API key was last updated. The value is in
    # ISO-8601 format. For a key that was never updated, this is the same as
    # the creation time.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The backend settings for an app, with defaults applied.
  class AppBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The directory that contains the migration files, relative to the root
    # of the source.
    member migrations_directory : ::String, "MigrationsDirectory"

    # The status of the app's backend. The backend is created
    # asynchronously, so wait until the status is READY before you deploy.
    # Absent when the status can't be read. An absent status doesn't
    # indicate a failure.
    member status : (AWS::AmplifyGen3::BackendStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::BackendStatus

    # The usage of the backend's databases. Absent when the usage can't be
    # read.
    member database_usage : AWS::AmplifyGen3::BackendDatabaseUsage, "DatabaseUsage"

    define_shape_methods
  end

  # The backend settings for an app. To add a backend with the default
  # settings, specify an empty structure.
  class AppBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The directory that contains the migration files, relative to the root
    # of the source. The default is migrations. Specify an empty string to
    # reset to the default.
    member migrations_directory : ::String, "MigrationsDirectory"

    define_shape_methods
  end

  # The build settings for a Gen 3 app.
  class AppBuildConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The command that installs dependencies during the build.
    member install_command : ::String, "InstallCommand", required: true

    # **Required.**
    # The command that builds the application.
    member build_command : ::String, "BuildCommand", required: true

    # **Required.**
    # The directory that contains the build output to deploy.
    member output_directory : ::String, "OutputDirectory", required: true

    # The directory in the repository that contains the application source.
    member root_directory : ::String, "RootDirectory"

    define_shape_methods
  end

  # The build settings to apply to a Gen 3 app.
  class AppBuildConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The command that installs dependencies during the build.
    member install_command : ::String, "InstallCommand"

    # The command that builds the application.
    member build_command : ::String, "BuildCommand"

    # The directory in the repository that contains the application source.
    member root_directory : ::String, "RootDirectory"

    # The directory that contains the build output to deploy.
    member output_directory : ::String, "OutputDirectory"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::AppEnvironmentType, AppEnvironmentType,
    {Production, "PRODUCTION", ""},
    {Preview, "PREVIEW", ""},
  )

  # The GitHub source repository settings for a Gen 3 app.
  class AppGitHubSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    define_shape_methods
  end

  # The GitHub source repository settings to apply to a Gen 3 app.
  class AppGitHubSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    # **Required.**
    # The name of the production branch. CreateApp uses this only to set the
    # branch patterns of the Production and Preview environments that it
    # creates. The app doesn't store it. To change the branches that an
    # environment tracks, use UpdateEnvironment.
    member production_branch : ::String, "ProductionBranch", required: true

    define_shape_methods
  end

  # The GitLab source repository settings for a Gen 3 app.
  class AppGitLabSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    # **Required.**
    # The owner of the repository in the Git provider.
    member owner : ::String, "Owner", required: true

    define_shape_methods
  end

  # The GitLab source repository settings to apply to a Gen 3 app.
  class AppGitLabSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    # **Required.**
    # The owner of the repository in the Git provider.
    member owner : ::String, "Owner", required: true

    # **Required.**
    # The name of the production branch. CreateApp uses this only to set the
    # branch patterns of the Production and Preview environments that it
    # creates. The app doesn't store it. To change the branches that an
    # environment tracks, use UpdateEnvironment.
    member production_branch : ::String, "ProductionBranch", required: true

    define_shape_methods
  end

  # An app whose usage of a per-app limit exceeds the target plan's limit.
  class AppLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The AWS Region of the app.
    member region : ::String, "Region", required: true

    # **Required.**
    # The app's current usage.
    member current : ::Int32, "Current", required: true

    # **Required.**
    # The target plan's limit for each app.
    member target_limit : ::Int32, "TargetLimit", required: true

    define_shape_methods
  end

  # The source repository configuration for a Gen 3 app.
  module AppSourceConfig
    module Readers
      define_variant_readers(
        {as_git_hub_source, Variants::GitHubSource, AWS::AmplifyGen3::AppGitHubSource},
        {as_git_lab_source, Variants::GitLabSource, AWS::AmplifyGen3::AppGitLabSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub source repository settings.
      class GitHubSource
        getter value : AWS::AmplifyGen3::AppGitHubSource

        def initialize(@value : AWS::AmplifyGen3::AppGitHubSource)
        end

        include Readers
        override_variant_reader(as_git_hub_source, AWS::AmplifyGen3::AppGitHubSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppGitHubSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab source repository settings.
      class GitLabSource
        getter value : AWS::AmplifyGen3::AppGitLabSource

        def initialize(@value : AWS::AmplifyGen3::AppGitLabSource)
        end

        include Readers
        override_variant_reader(as_git_lab_source, AWS::AmplifyGen3::AppGitLabSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppGitLabSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitHubSource | Variants::GitLabSource | Unknown

    define_variant_factories(
      {git_hub_source, GitHubSource, AWS::AmplifyGen3::AppGitHubSource},
      {git_lab_source, GitLabSource, AWS::AmplifyGen3::AppGitLabSource},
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
                 when "GitHubSource" then Variants::GitHubSource.new(pull)
                 when "GitLabSource" then Variants::GitLabSource.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AppSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AppSourceConfig",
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
              in Variants::GitHubSource then "GitHubSource"
              in Variants::GitLabSource then "GitLabSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::AppSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::AppSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::AppSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::AppSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::AppSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The source repository configuration to apply to a Gen 3 app.
  module AppSourceConfigRequest
    module Readers
      define_variant_readers(
        {as_git_hub_source, Variants::GitHubSource, AWS::AmplifyGen3::AppGitHubSourceRequest},
        {as_git_lab_source, Variants::GitLabSource, AWS::AmplifyGen3::AppGitLabSourceRequest},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub source repository settings.
      class GitHubSource
        getter value : AWS::AmplifyGen3::AppGitHubSourceRequest

        def initialize(@value : AWS::AmplifyGen3::AppGitHubSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_hub_source, AWS::AmplifyGen3::AppGitHubSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppGitHubSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab source repository settings.
      class GitLabSource
        getter value : AWS::AmplifyGen3::AppGitLabSourceRequest

        def initialize(@value : AWS::AmplifyGen3::AppGitLabSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_lab_source, AWS::AmplifyGen3::AppGitLabSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppGitLabSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitHubSource | Variants::GitLabSource | Unknown

    define_variant_factories(
      {git_hub_source, GitHubSource, AWS::AmplifyGen3::AppGitHubSourceRequest},
      {git_lab_source, GitLabSource, AWS::AmplifyGen3::AppGitLabSourceRequest},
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
                 when "GitHubSource" then Variants::GitHubSource.new(pull)
                 when "GitLabSource" then Variants::GitLabSource.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AppSourceConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AppSourceConfigRequest",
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
              in Variants::GitHubSource then "GitHubSource"
              in Variants::GitLabSource then "GitLabSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::AppSourceConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::AppSourceConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::AppSourceConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::AppSourceConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::AppSourceConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information for a Gen 3 app.
  class AppSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app.
    member app_arn : ::String, "AppArn", required: true

    # **Required.**
    # The time at which the app was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The source configuration for the app.
    member source_config : AWS::AmplifyGen3::AppSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::AppSourceConfig

    # The time at which the app was last updated. The value is in ISO-8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The build settings to update for a Gen 3 app.
  class AppUpdateBuildConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The command that installs dependencies during the build.
    member install_command : ::String, "InstallCommand"

    # The command that builds the application.
    member build_command : ::String, "BuildCommand"

    # The directory in the repository that contains the application source.
    member root_directory : ::String, "RootDirectory"

    # The directory that contains the build output to deploy.
    member output_directory : ::String, "OutputDirectory"

    define_shape_methods
  end

  # The GitHub source repository settings to update for a Gen 3 app.
  class AppUpdateGitHubSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    define_shape_methods
  end

  # The GitLab source repository settings to update for a Gen 3 app.
  class AppUpdateGitLabSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    # **Required.**
    # The owner of the repository in the Git provider.
    member owner : ::String, "Owner", required: true

    define_shape_methods
  end

  # The source repository configuration to update for a Gen 3 app.
  module AppUpdateSourceConfigRequest
    module Readers
      define_variant_readers(
        {as_git_hub_source, Variants::GitHubSource, AWS::AmplifyGen3::AppUpdateGitHubSourceRequest},
        {as_git_lab_source, Variants::GitLabSource, AWS::AmplifyGen3::AppUpdateGitLabSourceRequest},
        {as_no_source, Variants::NoSource, AWS::AmplifyGen3::NoSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The GitHub source repository settings.
      class GitHubSource
        getter value : AWS::AmplifyGen3::AppUpdateGitHubSourceRequest

        def initialize(@value : AWS::AmplifyGen3::AppUpdateGitHubSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_hub_source, AWS::AmplifyGen3::AppUpdateGitHubSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppUpdateGitHubSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The GitLab source repository settings.
      class GitLabSource
        getter value : AWS::AmplifyGen3::AppUpdateGitLabSourceRequest

        def initialize(@value : AWS::AmplifyGen3::AppUpdateGitLabSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_lab_source, AWS::AmplifyGen3::AppUpdateGitLabSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AppUpdateGitLabSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Removes the configured source repository.
      class NoSource
        getter value : AWS::AmplifyGen3::NoSource

        def initialize(@value : AWS::AmplifyGen3::NoSource)
        end

        include Readers
        override_variant_reader(as_no_source, AWS::AmplifyGen3::NoSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::NoSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitHubSource | Variants::GitLabSource | Variants::NoSource | Unknown

    define_variant_factories(
      {git_hub_source, GitHubSource, AWS::AmplifyGen3::AppUpdateGitHubSourceRequest},
      {git_lab_source, GitLabSource, AWS::AmplifyGen3::AppUpdateGitLabSourceRequest},
      {no_source, NoSource, AWS::AmplifyGen3::NoSource},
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
                 when "GitHubSource" then Variants::GitHubSource.new(pull)
                 when "GitLabSource" then Variants::GitLabSource.new(pull)
                 when "NoSource"     then Variants::NoSource.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AppUpdateSourceConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AppUpdateSourceConfigRequest",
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
              in Variants::GitHubSource then "GitHubSource"
              in Variants::GitLabSource then "GitLabSource"
              in Variants::NoSource     then "NoSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::AppUpdateSourceConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::AppUpdateSourceConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::AppUpdateSourceConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::AppUpdateSourceConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::AppUpdateSourceConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # The web hosting settings to update for a Gen 3 app.
  class AppUpdateWebConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The build settings.
    member build_config : AWS::AmplifyGen3::AppUpdateBuildConfigRequest, "BuildConfig"

    define_shape_methods
  end

  # The web hosting settings for a Gen 3 app.
  class AppWebConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The build settings.
    member build_config : AWS::AmplifyGen3::AppBuildConfig, "BuildConfig", required: true

    define_shape_methods
  end

  # The web hosting settings to apply to a Gen 3 app.
  class AppWebConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The build settings.
    member build_config : AWS::AmplifyGen3::AppBuildConfigRequest, "BuildConfig"

    define_shape_methods
  end

  # The usage across all of a backend's branch databases, including branches
  # that were deleted.
  class BackendDatabaseUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time at which any of the backend's databases was last used, either
    # by a new connection or by load on an existing connection. An open idle
    # connection doesn't count as use. The value lags by a few minutes and
    # is in ISO-8601 format. Absent when it isn't reported.
    member last_used_at : ::Time, "LastUsedAt", converter: AWS::JSON::EpochSecondsConverter

    # The backend capacity unit hours (BCU-hours) that the backend's
    # databases used in the current calendar month (UTC), across all
    # branches. The value is 0 when the databases used none this month,
    # resets to 0 at 00:00 UTC on the first day of each month, and lags
    # actual use by about one hour. Only the Basic plan has a per-backend
    # allowance that this value is compared with.
    member monthly_backend_capacity_unit_hours : ::Float64, "MonthlyBackendCapacityUnitHours", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::BackendStatus, BackendStatus,
    {Ready, "READY", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {Pausing, "PAUSING", ""},
    {Paused, "PAUSED", ""},
    {Resuming, "RESUMING", ""},
  )

  # The configuration for an Amazon Bedrock integration resource.
  class BedrockConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Region of the resource.
    member region_name : ::String, "RegionName", required: true

    # The ID of the Amazon Bedrock model.
    member model_id : ::String, "ModelId"

    define_shape_methods
  end

  # The backend of a branch. Every member except Url is read from the
  # backend each time you call GetBranch. If the backend can't be read,
  # GetBranch fails with a ThrottlingException when the request is
  # throttled, or with a server error otherwise.
  class BranchBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the branch's backend.
    member url : ::String, "Url"

    # The lifecycle status of the branch. Absent only when the status isn't
    # one that this API recognizes.
    member status : (AWS::AmplifyGen3::BranchStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::BranchStatus

    # The database settings that are in effect on the branch's database
    # cluster. These are the settings that the most recent deployment
    # applied, or the cluster's defaults if no deployment has set any. A
    # deployment that changes them completes only after they are applied.
    # They can differ from the environment's Backend.Database settings,
    # which take effect at the next deployment. Absent before the branch has
    # its own database cluster.
    member database_config : AWS::AmplifyGen3::BranchDatabaseConfiguration, "DatabaseConfig"

    # The authentication settings of the branch's live deployment, as a JSON
    # document. These can differ from the environment's Backend.Auth
    # settings, which take effect at the next deployment. Absent when the
    # live deployment's configuration has no authentication settings, or
    # when no deployment with backend settings has gone live.
    member auth : ::String, "Auth"

    # The latest usage sample of the branch's database. Absent before the
    # first sample, or for a branch that was created by RestoreBranch.
    member database_usage : AWS::AmplifyGen3::BranchDatabaseUsage, "DatabaseUsage"

    # The connection details for the branch's database. Absent when
    # connections aren't available for the branch, or before the branch has
    # a database.
    member database_connection : AWS::AmplifyGen3::BranchDatabaseConnection, "DatabaseConnection"

    define_shape_methods
  end

  # The database settings that are in effect on a branch. A member is absent
  # when its value isn't available.
  class BranchDatabaseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of backend capacity units that the branch's
    # database can scale to.
    member max_backend_capacity_units : ::Int32, "MaxBackendCapacityUnits"

    # The number of days that automated backups are kept.
    member backup_retention_days : ::Int32, "BackupRetentionDays"

    define_shape_methods
  end

  # The connection details for a branch's database. To get the password,
  # generate an authentication token with your own credentials. None of
  # these values is a credential.
  class BranchDatabaseConnection
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The host name to connect to. Connect to this name, not to an IP
    # address, because the TLS server name routes the session.
    member host : ::String, "Host", required: true

    # **Required.**
    # The port to connect to.
    member port : ::Int32, "Port", required: true

    # **Required.**
    # The user name to connect as.
    member username : ::String, "Username", required: true

    # **Required.**
    # The name of the database to connect to.
    member database_name : ::String, "DatabaseName", required: true

    define_shape_methods
  end

  # The usage of a branch's database, sampled once per sampling window of a
  # few minutes. Sampling stops while the backend is paused. A member is
  # absent when its value isn't reported.
  class BranchDatabaseUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The size of the database, in bytes. The database's storage limit
    # applies to this size.
    member storage_bytes : ::Int64, "StorageBytes"

    # The number of sessions, including idle sessions, that were connected
    # to the database at the time of SampledAt.
    member connections : ::Int32, "Connections"

    # The end of the most recent sampling window in which the database was
    # used, either by a new connection or by load on an existing connection.
    # The value is in ISO-8601 format.
    member last_used_at : ::Time, "LastUsedAt", converter: AWS::JSON::EpochSecondsConverter

    # The end of the most recent sampling window in which one of these
    # values changed. For a branch with steady usage, this time can be old
    # even though the values are current. The value is in ISO-8601 format.
    member sampled_at : ::Time, "SampledAt", converter: AWS::JSON::EpochSecondsConverter

    # The backend capacity unit hours (BCU-hours) that the branch's database
    # used in the current calendar month (UTC). This value is the branch's
    # share of the backend's MonthlyBackendCapacityUnitHours and is counted
    # the same way. The value is 0 when the database used none this month,
    # resets to 0 at 00:00 UTC on the first day of each month, and lags
    # actual use by about one hour. It is absent when the value can't be
    # read.
    member monthly_backend_capacity_unit_hours : ::Float64, "MonthlyBackendCapacityUnitHours", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::BranchStatus, BranchStatus,
    {Ready, "READY", ""},
    {Creating, "CREATING", ""},
    {Deleting, "DELETING", ""},
    {FailedToCreate, "FAILED_TO_CREATE", ""},
    {Pausing, "PAUSING", ""},
    {Paused, "PAUSED", ""},
    {Resuming, "RESUMING", ""},
  )

  # Summary information about a branch.
  class BranchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "BranchName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch.
    member branch_arn : ::String, "BranchArn", required: true

    # **Required.**
    # The time at which the branch was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the Git branch that the branch was created for. Present
    # only for a branch that was created for a Git branch.
    member git_branch_name : ::String, "GitBranchName"

    # The branch that this branch was restored from. Present only for a
    # branch that was created by RestoreBranch.
    member source_branch : AWS::AmplifyGen3::RestoreSourceBranch, "SourceBranch"

    define_shape_methods
  end

  # The build step of a deployment.
  class BuildStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the step.
    member status : (AWS::AmplifyGen3::DeploymentStepStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStepStatus, required: true

    # The time at which the step started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CancelGradualRolloutRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", ignore_serialize: true, required: true, http: {location: :label, wire: "AliasName"}

    define_shape_methods
  end

  class CancelGradualRolloutResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::CertificateStatus, CertificateStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {Issued, "ISSUED", ""},
    {Failed, "FAILED", ""},
  )

  # The Amazon CloudWatch Logs delivery settings for access logs.
  class CloudWatchLogsDeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::CloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::CloudWatchLogsDeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    # group.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs delivery settings to apply for access logs.
  class CloudWatchLogsDeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::CloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::CloudWatchLogsDeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::CloudWatchLogsDeliveryStatus, CloudWatchLogsDeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::ConnectionType, ConnectionType,
    {Build, "BUILD", ""},
    {Compute, "COMPUTE", ""},
  )

  # Summary information for an environment that uses a network connector.
  class ConnectorReferenceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app.
    member app_arn : ::String, "AppArn", required: true

    # **Required.**
    # The connection types used by the environment.
    member connection_types : ::Array((AWS::AmplifyGen3::ConnectionType | ::String)), "ConnectionTypes", converter: ::JSON::ArrayConverter(AWS::AmplifyGen3::Converters::ConnectionType), required: true

    define_shape_methods
  end

  class CreateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # The source repository configuration for the app.
    member source_config : AWS::AmplifyGen3::AppSourceConfigRequest::Type, "SourceConfig", converter: AWS::AmplifyGen3::AppSourceConfigRequest

    # The web hosting settings for the app.
    member web : AWS::AmplifyGen3::AppWebConfigRequest, "Web"

    # The backend settings for the app. Omit this for a frontend-only app.
    member backend : AWS::AmplifyGen3::AppBackendRequest, "Backend"

    # **Required.**
    # The settings for the Production and Preview environments that Amplify
    # creates for the app. Specify one entry for each environment.
    member default_environments_configuration : ::Array(AWS::AmplifyGen3::DefaultEnvironmentConfiguration), "DefaultEnvironmentsConfiguration", required: true

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the app.
    member app_arn : ::String, "AppArn", required: true

    define_shape_methods
  end

  class CreateDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The source to deploy.
    member source_config : AWS::AmplifyGen3::DeploymentSourceConfigRequest::Type, "SourceConfig", converter: AWS::AmplifyGen3::DeploymentSourceConfigRequest

    # The description of the deployment.
    member description : ::String, "Description"

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The Amazon Resource Name (ARN) of the branch to deploy to. This
    # applies only to an app with a backend. The branch must belong to the
    # same app and environment. In the Production environment, it must be
    # the production branch. If you omit this, Amplify chooses the branch
    # and creates it if it doesn't exist.
    member branch_arn : ::String, "BranchArn"

    # Specifies what the deployment does with the branch's publishable key,
    # for an app with a backend. CREATE_NEW creates a new key that this
    # deployment and later deployments use. The previous key stays active
    # until you revoke it with RevokeApiKey. REUSE, the default, uses the
    # branch's current key.
    member publishable_key_action : (AWS::AmplifyGen3::PublishableKeyAction | ::String), "PublishableKeyAction", converter: AWS::AmplifyGen3::Converters::PublishableKeyAction

    define_shape_methods
  end

  class CreateDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "DeploymentArn", required: true

    # **Required.**
    # The status of the deployment.
    member status : (AWS::AmplifyGen3::DeploymentStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStatus, required: true

    define_shape_methods
  end

  class CreateDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The routing configuration for the domain.
    member routing : AWS::AmplifyGen3::Routing::Type, "Routing", converter: AWS::AmplifyGen3::Routing, required: true

    # **Required.**
    # How DNS records for the domain are managed.
    member dns_management_type : (AWS::AmplifyGen3::DnsManagementType | ::String), "DnsManagementType", converter: AWS::AmplifyGen3::Converters::DnsManagementType, required: true

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain association.
    member domain_association_arn : ::String, "DomainAssociationArn", required: true

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    # **Required.**
    # The DNS records that must be configured for the domain.
    member dns_records : ::Array(AWS::AmplifyGen3::DnsRecord), "DnsRecords", required: true

    define_shape_methods
  end

  class CreateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the environment.
    member environment_role_arn : ::String, "EnvironmentRoleArn", required: true

    # The permission mode for the environment's IAM role.
    member environment_role_permission_mode : (AWS::AmplifyGen3::EnvironmentRolePermissionMode | ::String), "EnvironmentRolePermissionMode", converter: AWS::AmplifyGen3::Converters::EnvironmentRolePermissionMode

    # The source configuration for the environment.
    member source_config : AWS::AmplifyGen3::EnvironmentSourceConfigRequest::Type, "SourceConfig", converter: AWS::AmplifyGen3::EnvironmentSourceConfigRequest

    # The gradual rollout settings for the environment.
    member gradual_rollout_config : AWS::AmplifyGen3::GradualRolloutConfig::Type, "GradualRolloutConfig", converter: AWS::AmplifyGen3::GradualRolloutConfig

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The web hosting settings for the environment.
    member web : AWS::AmplifyGen3::EnvironmentWebConfigRequest, "Web"

    # The VPC network configuration for the environment.
    member network_config : AWS::AmplifyGen3::EnvironmentNetworkConfigRequest, "NetworkConfig"

    # The backend settings for the environment. You can specify this only
    # when the app has a backend. If you omit this, the default
    # authentication settings and the plan's default database settings are
    # used.
    member backend : AWS::AmplifyGen3::EnvironmentBackendConfigRequest, "Backend"

    define_shape_methods
  end

  class CreateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    define_shape_methods
  end

  class CreateIntegrationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    # **Required.**
    # The ID of the integration type.
    member integration_type_id : ::String, "IntegrationTypeId", required: true

    # The resource configuration for the integration.
    member resource_configuration : AWS::AmplifyGen3::ResourceConfiguration::Type, "ResourceConfiguration", converter: AWS::AmplifyGen3::ResourceConfiguration

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::IntegrationEnvironmentVariableInput), "EnvironmentVariables"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_name="
      @integration_name.inspect(io)
      io << ", integration_type_id="
      @integration_type_id.inspect(io)
      io << ", resource_configuration="
      @resource_configuration.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateIntegrationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration configuration.
    member integration_arn : ::String, "IntegrationArn", required: true

    define_shape_methods
  end

  class CreateIntegrationConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration configuration to
    # connect.
    member integration_arn : ::String, "IntegrationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment to connect the
    # integration to.
    member environment_arn : ::String, "EnvironmentArn", required: true

    define_shape_methods
  end

  class CreateIntegrationConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the integration connection.
    member connection_id : ::String, "ConnectionId", required: true

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    define_shape_methods
  end

  class CreateNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", required: true

    # **Required.**
    # The IDs of the subnets for the network connector. The network
    # connector uses the virtual private cloud (VPC) that the subnets belong
    # to.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The IDs of the security groups for the network connector.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the network
    # connector.
    member network_connector_role_arn : ::String, "NetworkConnectorRoleArn", required: true

    # The tags to apply to the resource.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class CreateNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the network connector.
    member status : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, required: true

    define_shape_methods
  end

  class CreateSourceUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The .zip file to upload as the source.
    member zip_upload : AWS::AmplifyGen3::ZipUploadRequest, "ZipUpload", required: true

    define_shape_methods
  end

  class CreateSourceUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", required: true

    # **Required.**
    # The upload details, including the presigned URL for uploading the .zip
    # file.
    member zip_upload : AWS::AmplifyGen3::ZipUpload, "ZipUpload", required: true

    # **Required.**
    # The time at which the upload expires. The value is in ISO-8601 format.
    member upload_expires_at : ::Time, "UploadExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_upload_id="
      @source_upload_id.inspect(io)
      io << ", zip_upload="
      io << "[REDACTED]"
      io << ", upload_expires_at="
      @upload_expires_at.inspect(io)
      io << ">"
    end
  end

  # The configuration for a custom integration resource that you bring to
  # the integration.
  class CustomConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs delivery settings for database logs. Amplify
  # delivers the logs to a log group that it creates in your account, named
  # /aws/amplifygen3/app-name/environment-name/database-logs.
  class DatabaseCloudWatchLogsDeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether database logs are delivered to CloudWatch Logs.
    member status : (AWS::AmplifyGen3::DatabaseCloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DatabaseCloudWatchLogsDeliveryStatus, required: true

    # The percentage of database log lines that are delivered to CloudWatch
    # Logs, from 0 to 100. Absent when no rate is stored, in which case 100%
    # of the lines are delivered.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log group
    # that receives the database logs. Present while delivery is ENABLED.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs delivery settings to apply to database logs.
  # Amplify delivers the logs to a log group that it creates in your
  # account, named /aws/amplifygen3/app-name/environment-name/database-logs.
  class DatabaseCloudWatchLogsDeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to deliver database logs to CloudWatch Logs.
    member status : (AWS::AmplifyGen3::DatabaseCloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DatabaseCloudWatchLogsDeliveryStatus, required: true

    # The percentage of database log lines to deliver to CloudWatch Logs.
    # When Status is ENABLED, specify a value from 1 to 100. When Status is
    # DISABLED, omit this or specify 0. If you omit this, the stored rate is
    # used, or 100 if no rate is stored.
    member sampling_rate : ::Int32, "SamplingRate"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DatabaseCloudWatchLogsDeliveryStatus, DatabaseCloudWatchLogsDeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The database settings for an environment. An absent member uses the
  # plan's default.
  class DatabaseConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of backend capacity units that the environment's
    # database can scale to.
    member max_backend_capacity_units : ::Int32, "MaxBackendCapacityUnits"

    # The number of days that automated backups are kept. This is also how
    # far back the environment's database can be restored.
    member backup_retention_days : ::Int32, "BackupRetentionDays"

    define_shape_methods
  end

  # The database settings to apply to an environment. A member that you omit
  # uses the plan's default. A value above your plan's limit causes the next
  # deployment to fail.
  class DatabaseConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of backend capacity units that the environment's
    # database can scale to.
    member max_backend_capacity_units : ::Int32, "MaxBackendCapacityUnits"

    # The number of days to keep automated backups. This is also how far
    # back the environment's database can be restored.
    member backup_retention_days : ::Int32, "BackupRetentionDays"

    define_shape_methods
  end

  # The delivery settings for an environment's database logs. Database logs
  # contain the error, warning, and migration messages from the databases of
  # every branch of the environment. Each destination has its own status and
  # sampling rate.
  class DatabaseLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::DatabaseCloudWatchLogsDeliveryConfig, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::DatabaseS3DeliveryConfig, "S3Config"

    define_shape_methods
  end

  # The delivery settings to apply to an environment's database logs. If you
  # omit a destination, its stored settings are unchanged. For an
  # environment of an app with a backend, delivery to CloudWatch Logs is
  # enabled at 100% by default, and delivery to Amazon S3 isn't set.
  class DatabaseLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::DatabaseCloudWatchLogsDeliveryConfigRequest, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::DatabaseS3DeliveryConfigRequest, "S3Config"

    define_shape_methods
  end

  # The Amazon S3 delivery settings for database logs. Amplify delivers the
  # logs to an S3 bucket in your account.
  class DatabaseS3DeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies whether database logs are delivered to Amazon S3.
    member status : (AWS::AmplifyGen3::DatabaseS3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DatabaseS3DeliveryStatus, required: true

    # The percentage of database log lines that are delivered to Amazon S3,
    # from 0 to 100. Absent when no rate is stored, in which case 100% of
    # the lines are delivered.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the S3 bucket that receives the
    # database logs. The bucket is kept while delivery is DISABLED.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  # The Amazon S3 delivery settings to apply to database logs. Amplify
  # delivers the logs to an S3 bucket in your account.
  class DatabaseS3DeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether to deliver database logs to Amazon S3.
    member status : (AWS::AmplifyGen3::DatabaseS3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DatabaseS3DeliveryStatus, required: true

    # The percentage of database log lines to deliver to Amazon S3. When
    # Status is ENABLED, specify a value from 1 to 100. When Status is
    # DISABLED, omit this or specify 0. If you omit this, the stored rate is
    # used, or 100 if no rate is stored.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the S3 bucket to deliver the
    # database logs to. Required when Status is ENABLED, unless a bucket is
    # already stored. If you omit this, the stored bucket is used. If you
    # specify a different bucket, delivery moves to that bucket.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DatabaseS3DeliveryStatus, DatabaseS3DeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The settings for one of the environments that Amplify creates with an
  # app.
  class DefaultEnvironmentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the environment that these settings apply to.
    member environment_type : (AWS::AmplifyGen3::AppEnvironmentType | ::String), "EnvironmentType", converter: AWS::AmplifyGen3::Converters::AppEnvironmentType, required: true

    # **Required.**
    # The IAM role settings for the environment.
    member environment_permissions_config : AWS::AmplifyGen3::EnvironmentPermissionsConfigRequest, "EnvironmentPermissionsConfig", required: true

    # The VPC network configuration for the environment's build and
    # server-side rendering compute.
    member environment_network_config : AWS::AmplifyGen3::EnvironmentNetworkConfigRequest, "EnvironmentNetworkConfig"

    # The backend settings for the environment. You can specify this only
    # when the app has a backend.
    member backend : AWS::AmplifyGen3::EnvironmentBackendConfigRequest, "Backend"

    define_shape_methods
  end

  class DeleteAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", ignore_serialize: true, required: true, http: {location: :label, wire: "AliasName"}

    define_shape_methods
  end

  class DeleteAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class DeleteAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBackendFromAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class DeleteBackendFromAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the branch to delete.
    member branch_name : ::String, "BranchName", ignore_serialize: true, required: true, http: {location: :label, wire: "BranchName"}

    define_shape_methods
  end

  class DeleteBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    define_shape_methods
  end

  class DeleteDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class DeleteDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    define_shape_methods
  end

  class DeleteEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    define_shape_methods
  end

  class DeleteEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteEnvironmentVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The keys of the environment variables to delete.
    member keys : ::Array(::String), "Keys", ignore_serialize: true, required: true, http: {location: :query, wire: "keys", list: true}

    define_shape_methods
  end

  class DeleteEnvironmentVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteGitConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, ignore_serialize: true, required: true, http: {location: :query, wire: "provider"}

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, specify the user or organization name.
    # - For GitLab, specify the user name.
    #
    # To get this value, call ListGitConnections.
    member owner : ::String, "Owner", ignore_serialize: true, required: true, http: {location: :query, wire: "owner"}

    define_shape_methods
  end

  class DeleteIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class DeleteIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIntegrationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationName"}

    define_shape_methods
  end

  class DeleteIntegrationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIntegrationConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the integration connection.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  class DeleteIntegrationConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkConnectorName"}

    define_shape_methods
  end

  class DeleteNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the network connector.
    member status : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, required: true

    define_shape_methods
  end

  class DeleteSourceUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceUploadId"}

    define_shape_methods
  end

  # The deploy step of a deployment.
  class DeployStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the step.
    member status : (AWS::AmplifyGen3::DeploymentStepStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStepStatus, required: true

    # The time at which the step started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The backend settings that a deployment captured when it was created.
  class DeploymentBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The directory that contains the migration files, relative to the root
    # of the source.
    member migrations_directory : ::String, "MigrationsDirectory"

    # The authentication settings that the deployment sent to its branch, as
    # a JSON document, whether or not the deployment succeeded.
    member auth : ::String, "Auth"

    # The database settings that the deployment sent to its branch, whether
    # or not the deployment succeeded.
    member database : AWS::AmplifyGen3::DatabaseConfig, "Database"

    define_shape_methods
  end

  # The branch that a deployment ran against.
  class DeploymentBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "BranchName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch.
    member branch_arn : ::String, "BranchArn", required: true

    # The backend settings of the branch when the deployment ran.
    member backend : AWS::AmplifyGen3::DeploymentBranchBackend, "Backend"

    define_shape_methods
  end

  # The backend settings of a branch when a deployment ran.
  class DeploymentBranchBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the branch's backend when the deployment ran.
    member url : ::String, "Url"

    # The ID of the publishable key that the deployment was built with. Use
    # this ID with GetApiKey or RevokeApiKey.
    member publishable_key_id : ::String, "PublishableKeyId"

    define_shape_methods
  end

  # The Git source information for a deployment.
  class DeploymentGitSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Git reference to deploy, such as a branch or tag.
    member git_ref : ::String, "GitRef", required: true

    # **Required.**
    # The URL of the source repository.
    member repository_url : ::String, "RepositoryUrl", required: true

    # The commit ID of the source.
    member commit_id : ::String, "CommitId"

    # The commit message of the source.
    member commit_message : ::String, "CommitMessage"

    # The author of the commit.
    member author : ::String, "Author"

    define_shape_methods
  end

  # The Git source information to use for a deployment.
  class DeploymentGitSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git reference to deploy, such as a branch or tag.
    member git_ref : ::String, "GitRef", required: true

    define_shape_methods
  end

  # The manually uploaded source information for a deployment.
  class DeploymentManualUploadSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", required: true

    # **Required.**
    # The type of source, such as source code or a prebuilt artifact. If you
    # use PREBUILT_ARTIFACT, Amplify Gen 3 uploads your source as-is;
    # however, when you deploy your app, Amplify Gen 3 still optimizes
    # artifacts for performance.
    member source_type : (AWS::AmplifyGen3::SourceType | ::String), "SourceType", converter: AWS::AmplifyGen3::Converters::SourceType, required: true

    define_shape_methods
  end

  # The manually uploaded source information to use for a deployment.
  class DeploymentManualUploadSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", required: true

    # **Required.**
    # The type of source, such as source code or a prebuilt artifact.
    member source_type : (AWS::AmplifyGen3::SourceType | ::String), "SourceType", converter: AWS::AmplifyGen3::Converters::SourceType, required: true

    define_shape_methods
  end

  # The source configuration for a deployment.
  module DeploymentSourceConfig
    module Readers
      define_variant_readers(
        {as_git_source, Variants::GitSource, AWS::AmplifyGen3::DeploymentGitSource},
        {as_manual_upload_source, Variants::ManualUploadSource, AWS::AmplifyGen3::DeploymentManualUploadSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Git source information.
      class GitSource
        getter value : AWS::AmplifyGen3::DeploymentGitSource

        def initialize(@value : AWS::AmplifyGen3::DeploymentGitSource)
        end

        include Readers
        override_variant_reader(as_git_source, AWS::AmplifyGen3::DeploymentGitSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::DeploymentGitSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The manually uploaded source information.
      class ManualUploadSource
        getter value : AWS::AmplifyGen3::DeploymentManualUploadSource

        def initialize(@value : AWS::AmplifyGen3::DeploymentManualUploadSource)
        end

        include Readers
        override_variant_reader(as_manual_upload_source, AWS::AmplifyGen3::DeploymentManualUploadSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::DeploymentManualUploadSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitSource | Variants::ManualUploadSource | Unknown

    define_variant_factories(
      {git_source, GitSource, AWS::AmplifyGen3::DeploymentGitSource},
      {manual_upload_source, ManualUploadSource, AWS::AmplifyGen3::DeploymentManualUploadSource},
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
                 when "GitSource"          then Variants::GitSource.new(pull)
                 when "ManualUploadSource" then Variants::ManualUploadSource.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DeploymentSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DeploymentSourceConfig",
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
              in Variants::GitSource          then "GitSource"
              in Variants::ManualUploadSource then "ManualUploadSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::DeploymentSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::DeploymentSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::DeploymentSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::DeploymentSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::DeploymentSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The source configuration to use for a deployment.
  module DeploymentSourceConfigRequest
    module Readers
      define_variant_readers(
        {as_git_source, Variants::GitSource, AWS::AmplifyGen3::DeploymentGitSourceRequest},
        {as_manual_upload_source, Variants::ManualUploadSource, AWS::AmplifyGen3::DeploymentManualUploadSourceRequest},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Git source information.
      class GitSource
        getter value : AWS::AmplifyGen3::DeploymentGitSourceRequest

        def initialize(@value : AWS::AmplifyGen3::DeploymentGitSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_source, AWS::AmplifyGen3::DeploymentGitSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::DeploymentGitSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The manually uploaded source information.
      class ManualUploadSource
        getter value : AWS::AmplifyGen3::DeploymentManualUploadSourceRequest

        def initialize(@value : AWS::AmplifyGen3::DeploymentManualUploadSourceRequest)
        end

        include Readers
        override_variant_reader(as_manual_upload_source, AWS::AmplifyGen3::DeploymentManualUploadSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::DeploymentManualUploadSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitSource | Variants::ManualUploadSource | Unknown

    define_variant_factories(
      {git_source, GitSource, AWS::AmplifyGen3::DeploymentGitSourceRequest},
      {manual_upload_source, ManualUploadSource, AWS::AmplifyGen3::DeploymentManualUploadSourceRequest},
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
                 when "GitSource"          then Variants::GitSource.new(pull)
                 when "ManualUploadSource" then Variants::ManualUploadSource.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DeploymentSourceConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DeploymentSourceConfigRequest",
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
              in Variants::GitSource          then "GitSource"
              in Variants::ManualUploadSource then "ManualUploadSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::DeploymentSourceConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::DeploymentSourceConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::DeploymentSourceConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::DeploymentSourceConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::DeploymentSourceConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DeploymentStatus, DeploymentStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Expired, "EXPIRED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DeploymentStatusReasonCode, DeploymentStatusReasonCode,
    {InternalServiceError, "INTERNAL_SERVICE_ERROR", ""},
    {BuildFailed, "BUILD_FAILED", ""},
    {BuildTimeout, "BUILD_TIMEOUT", ""},
    {OutputDirectoryNotFound, "OUTPUT_DIRECTORY_NOT_FOUND", ""},
    {GitCloneFailed, "GIT_CLONE_FAILED", ""},
    {SourceDownloadFailed, "SOURCE_DOWNLOAD_FAILED", ""},
    {ConfigRetrievalFailed, "CONFIG_RETRIEVAL_FAILED", ""},
    {BindingResolutionFailed, "BINDING_RESOLUTION_FAILED", ""},
    {ResourceDeleted, "RESOURCE_DELETED", ""},
    {Collapsed, "COLLAPSED", ""},
    {AtAccountConcurrencyLimit, "AT_ACCOUNT_CONCURRENCY_LIMIT", ""},
    {OtherDeploymentInProgress, "OTHER_DEPLOYMENT_IN_PROGRESS", ""},
    {MigrationFailed, "MIGRATION_FAILED", ""},
    {BranchLimitExceeded, "BRANCH_LIMIT_EXCEEDED", ""},
    {PublishableKeyLimitExceeded, "PUBLISHABLE_KEY_LIMIT_EXCEEDED", ""},
    {RoleNotAssumable, "ROLE_NOT_ASSUMABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DeploymentStepStatus, DeploymentStepStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # The steps of a deployment. A step that doesn't apply to the deployment
  # is absent. For example, a frontend-only app has no migration step. A
  # step that hasn't run has a status of NOT_STARTED.
  class DeploymentSteps
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The build step.
    member build : AWS::AmplifyGen3::BuildStep, "Build"

    # The database migration step.
    member migration : AWS::AmplifyGen3::MigrationStep, "Migration"

    # The deploy step.
    member deploy : AWS::AmplifyGen3::DeployStep, "Deploy"

    define_shape_methods
  end

  # Summary information for a deployment.
  class DeploymentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "DeploymentArn", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The status of the deployment.
    member status : (AWS::AmplifyGen3::DeploymentStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStatus, required: true

    # **Required.**
    # The time at which the deployment was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the app.
    member app_name : ::String, "AppName"

    # The source configuration for the deployment.
    member source_config : AWS::AmplifyGen3::DeploymentSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::DeploymentSourceConfig

    # The description of the deployment.
    member description : ::String, "Description"

    # The fully qualified domain name.
    member domain_name : ::String, "DomainName"

    # The time at which processing started. The value is in ISO-8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which processing ended. The value is in ISO-8601 format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the deployment expired. The value is in ISO-8601
    # format.
    member expired_at : ::Time, "ExpiredAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    # A code that identifies the reason for the status.
    member status_reason_code : (AWS::AmplifyGen3::DeploymentStatusReasonCode | ::String), "StatusReasonCode", converter: AWS::AmplifyGen3::Converters::DeploymentStatusReasonCode

    # The name of the branch that the deployment ran against.
    member branch_name : ::String, "BranchName"

    # The Amazon Resource Name (ARN) of the branch that the deployment ran
    # against.
    member branch_arn : ::String, "BranchArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DeploymentTriggerEvent, DeploymentTriggerEvent,
    {Push, "PUSH", ""},
    {PullRequest, "PULL_REQUEST", ""},
    {ForkPullRequest, "FORK_PULL_REQUEST", ""},
  )

  class DisableAccessControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    define_shape_methods
  end

  class DisableAccessControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DnsManagementType, DnsManagementType,
    {Route53, "ROUTE_53", ""},
    {Manual, "MANUAL", ""},
    {NsDelegation, "NS_DELEGATION", ""},
  )

  # A DNS record that must be configured for a domain association.
  class DnsRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the DNS record.
    member type_ : (AWS::AmplifyGen3::DnsRecordType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::DnsRecordType, required: true

    # **Required.**
    # The name of the DNS record.
    member name : ::String, "Name", required: true

    # **Required.**
    # The value of the DNS record.
    member value : ::String, "Value", required: true

    # **Required.**
    # The purpose of the DNS record.
    member purpose : (AWS::AmplifyGen3::DnsRecordPurpose | ::String), "Purpose", converter: AWS::AmplifyGen3::Converters::DnsRecordPurpose, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DnsRecordPurpose, DnsRecordPurpose,
    {CertificateValidation, "CERTIFICATE_VALIDATION", ""},
    {OwnershipVerification, "OWNERSHIP_VERIFICATION", ""},
    {NameserverDelegation, "NAMESERVER_DELEGATION", ""},
    {DnsValidation, "DNS_VALIDATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DnsRecordType, DnsRecordType,
    {Cname, "CNAME", ""},
    {Txt, "TXT", ""},
    {A, "A", ""},
    {Aaaa, "AAAA", ""},
    {Ns, "NS", ""},
  )

  # Summary information for a domain association, including the app it
  # belongs to.
  class DomainAssociationAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    # **Required.**
    # The routing configuration for the domain.
    member routing : AWS::AmplifyGen3::Routing::Type, "Routing", converter: AWS::AmplifyGen3::Routing, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DomainAssociationStatus, DomainAssociationStatus,
    {Creating, "CREATING", ""},
    {PendingCertificateValidation, "PENDING_CERTIFICATE_VALIDATION", ""},
    {PendingOwnershipValidation, "PENDING_OWNERSHIP_VALIDATION", ""},
    {PendingDnsValidation, "PENDING_DNS_VALIDATION", ""},
    {PendingNsDelegation, "PENDING_NS_DELEGATION", ""},
    {Provisioning, "PROVISIONING", ""},
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {Deleting, "DELETING", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary information for a domain association.
  class DomainAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain association.
    member domain_association_arn : ::String, "DomainAssociationArn", required: true

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    # **Required.**
    # The routing configuration for the domain.
    member routing : AWS::AmplifyGen3::Routing::Type, "Routing", converter: AWS::AmplifyGen3::Routing, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DomainConnectStatus, DomainConnectStatus,
    {Supported, "SUPPORTED", ""},
    {Unsupported, "UNSUPPORTED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::DomainStatusReasonCode, DomainStatusReasonCode,
    {CertificateValidationTimeout, "CERTIFICATE_VALIDATION_TIMEOUT", ""},
    {DnsValidationTimeout, "DNS_VALIDATION_TIMEOUT", ""},
    {OwnershipValidationTimeout, "OWNERSHIP_VALIDATION_TIMEOUT", ""},
    {NsDelegationTimeout, "NS_DELEGATION_TIMEOUT", ""},
    {CaaRecordBlocked, "CAA_RECORD_BLOCKED", ""},
    {AliasNotFound, "ALIAS_NOT_FOUND", ""},
    {CloudfrontLimitExceeded, "CLOUDFRONT_LIMIT_EXCEEDED", ""},
    {CertificateIssuanceFailed, "CERTIFICATE_ISSUANCE_FAILED", ""},
    {CloudfrontConfigurationFailed, "CLOUDFRONT_CONFIGURATION_FAILED", ""},
    {CloudfrontUpdateFailed, "CLOUDFRONT_UPDATE_FAILED", ""},
    {CloudfrontCleanupFailed, "CLOUDFRONT_CLEANUP_FAILED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # The configuration for an Amazon Aurora DSQL integration resource.
  class DsqlConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Aurora DSQL cluster.
    member cluster_arn : ::String, "ClusterArn", required: true

    # **Required.**
    # The database user to connect as.
    member database_user : ::String, "DatabaseUser", required: true

    define_shape_methods
  end

  class EnableAccessControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The scope that the access control configuration applies to.
    member scope : (AWS::AmplifyGen3::AccessControlScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::AccessControlScope

    # The rule that determines which users are granted access.
    member rule : AWS::AmplifyGen3::AccessControlRule::Type, "Rule", converter: AWS::AmplifyGen3::AccessControlRule

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class EnableAccessControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the access control configuration.
    member status : (AWS::AmplifyGen3::AccessControlStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::AccessControlStatus, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  # The alias routing settings for an environment.
  class EnvironmentAliasConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How the environment alias routes traffic to deployments.
    member routing_mode : (AWS::AmplifyGen3::EnvironmentAliasRoutingMode | ::String), "RoutingMode", converter: AWS::AmplifyGen3::Converters::EnvironmentAliasRoutingMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::EnvironmentAliasRoutingMode, EnvironmentAliasRoutingMode,
    {AutoRouteToLatest, "AUTO_ROUTE_TO_LATEST", ""},
    {Manual, "MANUAL", ""},
  )

  # The backend settings for an environment.
  class EnvironmentBackend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication settings for the environment's backend, as a JSON
    # document, from the most recent successful CreateEnvironment or
    # UpdateEnvironment request. The settings take effect at the next
    # deployment.
    member auth : ::String, "Auth"

    # The database settings for the environment, from the most recent
    # successful CreateEnvironment or UpdateEnvironment request. The
    # settings take effect at the next deployment.
    member database : AWS::AmplifyGen3::DatabaseConfig, "Database"

    # The delivery settings for the environment's database logs.
    member database_log_config : AWS::AmplifyGen3::DatabaseLogConfig, "DatabaseLogConfig"

    define_shape_methods
  end

  # The backend settings to apply to an environment when you create it. You
  # can specify these only when the app has a backend.
  class EnvironmentBackendConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authentication settings for the environment's backend, as a JSON
    # document. A secret value must be a reference to a BACKEND-scoped
    # environment variable, in the form ${env:NAME}. If you omit this, the
    # default settings are used.
    member auth : ::String, "Auth"

    # The database settings for the environment. If you omit this, the
    # plan's defaults are used. A value above the limit of the account's
    # plan causes the next deployment to fail, not this request, because the
    # plan can change between the two.
    member database : AWS::AmplifyGen3::DatabaseConfigRequest, "Database"

    define_shape_methods
  end

  # Summary information about the backend settings for an environment.
  class EnvironmentBackendSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The delivery settings for the environment's database logs.
    member database_log_config : AWS::AmplifyGen3::DatabaseLogConfig, "DatabaseLogConfig"

    define_shape_methods
  end

  # The Git source settings for an environment.
  class EnvironmentGitSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The branch name patterns that trigger a deployment.
    member branch_match_patterns : ::Array(::String), "BranchMatchPatterns", required: true

    # The Git events that trigger a deployment.
    member deployment_trigger_events : ::Array((AWS::AmplifyGen3::DeploymentTriggerEvent | ::String)), "DeploymentTriggerEvents", converter: ::JSON::ArrayConverter(AWS::AmplifyGen3::Converters::DeploymentTriggerEvent)

    define_shape_methods
  end

  # The Git source settings to apply to an environment.
  class EnvironmentGitSourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The branch name patterns that trigger a deployment.
    member branch_match_patterns : ::Array(::String), "BranchMatchPatterns", required: true

    # The Git events that trigger a deployment.
    member deployment_trigger_events : ::Array((AWS::AmplifyGen3::DeploymentTriggerEvent | ::String)), "DeploymentTriggerEvents", converter: ::JSON::ArrayConverter(AWS::AmplifyGen3::Converters::DeploymentTriggerEvent)

    define_shape_methods
  end

  # The VPC network configuration for an environment.
  class EnvironmentNetworkConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access during builds.
    member build_network_connector_arn : ::String, "BuildNetworkConnectorArn"

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access at runtime.
    member compute_network_connector_arn : ::String, "ComputeNetworkConnectorArn"

    define_shape_methods
  end

  # The VPC network configuration to set for an environment.
  class EnvironmentNetworkConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access during builds.
    member build_network_connector_arn : ::String, "BuildNetworkConnectorArn"

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access at runtime.
    member compute_network_connector_arn : ::String, "ComputeNetworkConnectorArn"

    define_shape_methods
  end

  # The IAM role settings for an environment.
  class EnvironmentPermissionsConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the environment.
    member execution_role_arn : ::String, "ExecutionRoleArn", required: true

    # The permission mode for the environment's IAM role. The default is
    # SCOPED.
    member permission_mode : (AWS::AmplifyGen3::EnvironmentRolePermissionMode | ::String), "PermissionMode", converter: AWS::AmplifyGen3::Converters::EnvironmentRolePermissionMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::EnvironmentRolePermissionMode, EnvironmentRolePermissionMode,
    {Scoped, "SCOPED", ""},
    {Full, "FULL", ""},
  )

  # The source configuration for an environment.
  module EnvironmentSourceConfig
    module Readers
      define_variant_readers(
        {as_git_source, Variants::GitSource, AWS::AmplifyGen3::EnvironmentGitSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Git source information.
      class GitSource
        getter value : AWS::AmplifyGen3::EnvironmentGitSource

        def initialize(@value : AWS::AmplifyGen3::EnvironmentGitSource)
        end

        include Readers
        override_variant_reader(as_git_source, AWS::AmplifyGen3::EnvironmentGitSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::EnvironmentGitSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitSource | Unknown

    define_variant_factories(
      {git_source, GitSource, AWS::AmplifyGen3::EnvironmentGitSource},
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
                 when "GitSource" then Variants::GitSource.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EnvironmentSourceConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EnvironmentSourceConfig",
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
              in Variants::GitSource then "GitSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::EnvironmentSourceConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::EnvironmentSourceConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::EnvironmentSourceConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::EnvironmentSourceConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::EnvironmentSourceConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The source configuration to apply to an environment.
  module EnvironmentSourceConfigRequest
    module Readers
      define_variant_readers(
        {as_git_source, Variants::GitSource, AWS::AmplifyGen3::EnvironmentGitSourceRequest},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Git source information.
      class GitSource
        getter value : AWS::AmplifyGen3::EnvironmentGitSourceRequest

        def initialize(@value : AWS::AmplifyGen3::EnvironmentGitSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_source, AWS::AmplifyGen3::EnvironmentGitSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::EnvironmentGitSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitSource | Unknown

    define_variant_factories(
      {git_source, GitSource, AWS::AmplifyGen3::EnvironmentGitSourceRequest},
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
                 when "GitSource" then Variants::GitSource.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EnvironmentSourceConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EnvironmentSourceConfigRequest",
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
              in Variants::GitSource then "GitSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::EnvironmentSourceConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::EnvironmentSourceConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::EnvironmentSourceConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::EnvironmentSourceConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::EnvironmentSourceConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # Summary information for an environment.
  class EnvironmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    # **Required.**
    # The type of the environment.
    member type_ : (AWS::AmplifyGen3::EnvironmentType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentType, required: true

    # **Required.**
    # The time at which the environment was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The source configuration for the environment.
    member source_config : AWS::AmplifyGen3::EnvironmentSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::EnvironmentSourceConfig

    # A list of the environment's AWS WAF log configurations. Omitted when
    # the environment has no WAF log configuration.
    member waf_log_configs : ::Array(AWS::AmplifyGen3::WafLogConfig), "WafLogConfigs"

    # The web hosting settings for the environment.
    member web : AWS::AmplifyGen3::EnvironmentWebConfigSummary, "Web"

    # The backend log settings for the environment. Present only when the
    # app has a backend.
    member backend : AWS::AmplifyGen3::EnvironmentBackendSummary, "Backend"

    # The time at which the environment was last updated. The value is in
    # ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::EnvironmentType, EnvironmentType,
    {Production, "PRODUCTION", ""},
    {Preview, "PREVIEW", ""},
    {Custom, "CUSTOM", ""},
  )

  # The backend settings to update for an environment. If you omit a member,
  # that setting is unchanged.
  class EnvironmentUpdateBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The authentication settings for the environment's backend, as a JSON
    # document. If you omit this, the stored settings are unchanged. Specify
    # an empty JSON object ({}) to reset the settings to the defaults.
    member auth : ::String, "Auth"

    # The database settings for the environment. If you omit this, the
    # stored settings are unchanged. If you specify this, it replaces the
    # stored settings, so a member that you omit uses the plan's default. A
    # value above the limit of the account's plan causes the next deployment
    # to fail, not this request, because the plan can change between the
    # two.
    member database : AWS::AmplifyGen3::DatabaseConfigRequest, "Database"

    # The delivery settings for the environment's database logs. If you omit
    # this, the stored settings are unchanged. You can specify this only
    # when the app has a backend, unless the request only turns off delivery
    # destinations.
    member database_log_config : AWS::AmplifyGen3::DatabaseLogConfigRequest, "DatabaseLogConfig"

    define_shape_methods
  end

  # The VPC network configuration to update for an environment.
  class EnvironmentUpdateNetworkConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access during builds. Set an empty value to remove it.
    member build_network_connector_arn : ::String, "BuildNetworkConnectorArn"

    # The Amazon Resource Name (ARN) of the network connector used for VPC
    # access at runtime. Set an empty value to remove it.
    member compute_network_connector_arn : ::String, "ComputeNetworkConnectorArn"

    define_shape_methods
  end

  # The source configuration to update for an environment.
  module EnvironmentUpdateSourceConfigRequest
    module Readers
      define_variant_readers(
        {as_git_source, Variants::GitSource, AWS::AmplifyGen3::EnvironmentGitSourceRequest},
        {as_no_source, Variants::NoSource, AWS::AmplifyGen3::NoSource},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Git source information.
      class GitSource
        getter value : AWS::AmplifyGen3::EnvironmentGitSourceRequest

        def initialize(@value : AWS::AmplifyGen3::EnvironmentGitSourceRequest)
        end

        include Readers
        override_variant_reader(as_git_source, AWS::AmplifyGen3::EnvironmentGitSourceRequest)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::EnvironmentGitSourceRequest.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Removes the configured source repository.
      class NoSource
        getter value : AWS::AmplifyGen3::NoSource

        def initialize(@value : AWS::AmplifyGen3::NoSource)
        end

        include Readers
        override_variant_reader(as_no_source, AWS::AmplifyGen3::NoSource)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::NoSource.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::GitSource | Variants::NoSource | Unknown

    define_variant_factories(
      {git_source, GitSource, AWS::AmplifyGen3::EnvironmentGitSourceRequest},
      {no_source, NoSource, AWS::AmplifyGen3::NoSource},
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
                 when "GitSource" then Variants::GitSource.new(pull)
                 when "NoSource"  then Variants::NoSource.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EnvironmentUpdateSourceConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EnvironmentUpdateSourceConfigRequest",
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
              in Variants::GitSource then "GitSource"
              in Variants::NoSource  then "NoSource"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::EnvironmentUpdateSourceConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  # The web hosting settings to update for an environment.
  class EnvironmentUpdateWebConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The access log delivery settings.
    member access_log_config : AWS::AmplifyGen3::AccessLogConfigRequest, "AccessLogConfig"

    # The alias routing settings for the environment.
    member environment_alias_config : AWS::AmplifyGen3::EnvironmentAliasConfig, "EnvironmentAliasConfig"

    # The version skew protection settings.
    member skew_protection_config : AWS::AmplifyGen3::SkewProtectionConfig, "SkewProtectionConfig"

    define_shape_methods
  end

  # An environment variable to set.
  class EnvironmentVariableInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the environment variable.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the environment variable.
    member value : ::String, "Value", required: true

    # **Required.**
    # The type of the environment.
    member type_ : (AWS::AmplifyGen3::EnvironmentVariableType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableType, required: true

    # An optional comment describing the environment variable.
    member comment : ::String, "Comment"

    # The scope where the environment variable is available. Valid values
    # are BUILD, RUNTIME, BACKEND, and ALL. The default is ALL.
    member scope : (AWS::AmplifyGen3::EnvironmentVariableScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableScope

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ", comment="
      @comment.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  # An environment variable for an environment.
  class EnvironmentVariableOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the environment variable.
    member key : ::String, "Key", required: true

    # **Required.**
    # The type of the environment variable.
    member type_ : (AWS::AmplifyGen3::EnvironmentVariableType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableType, required: true

    # The value of the environment variable. Omitted for secrets.
    member value : ::String, "Value"

    # An optional comment describing the environment variable.
    member comment : ::String, "Comment"

    # The Amazon Resource Name (ARN) of the integration that provides this
    # environment variable, if any.
    member source_integration_arn : ::String, "SourceIntegrationArn"

    # The scope where the environment variable is available.
    member scope : (AWS::AmplifyGen3::EnvironmentVariableScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableScope

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", comment="
      @comment.inspect(io)
      io << ", source_integration_arn="
      @source_integration_arn.inspect(io)
      io << ", scope="
      @scope.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::EnvironmentVariableScope, EnvironmentVariableScope,
    {Build, "BUILD", ""},
    {Runtime, "RUNTIME", ""},
    {All, "ALL", ""},
    {Backend, "BACKEND", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::EnvironmentVariableType, EnvironmentVariableType,
    {Plaintext, "PLAINTEXT", ""},
    {Sensitive, "SENSITIVE", ""},
  )

  # The web hosting settings for an environment.
  class EnvironmentWebConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access log delivery settings.
    member access_log_config : AWS::AmplifyGen3::AccessLogConfig, "AccessLogConfig"

    # The alias routing settings for the environment.
    member environment_alias_config : AWS::AmplifyGen3::EnvironmentAliasConfig, "EnvironmentAliasConfig"

    # The version skew protection settings.
    member skew_protection_config : AWS::AmplifyGen3::SkewProtectionConfig, "SkewProtectionConfig"

    define_shape_methods
  end

  # The web hosting settings to apply to an environment.
  class EnvironmentWebConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The alias routing settings for the environment.
    member environment_alias_config : AWS::AmplifyGen3::EnvironmentAliasConfig, "EnvironmentAliasConfig"

    # The version skew protection settings.
    member skew_protection_config : AWS::AmplifyGen3::SkewProtectionConfig, "SkewProtectionConfig"

    define_shape_methods
  end

  # Summary of the web hosting settings for an environment.
  class EnvironmentWebConfigSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The access log delivery settings.
    member access_log_config : AWS::AmplifyGen3::AccessLogConfig, "AccessLogConfig"

    define_shape_methods
  end

  # A file in a repository.
  class FileReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path from the root of the repository, for example
    # src/app/index.ts.
    member absolute_path : ::String, "AbsolutePath", required: true

    # **Required.**
    # The name relative to the folder that was listed, for example index.ts.
    member relative_path : ::String, "RelativePath", required: true

    define_shape_methods
  end

  # A folder in a repository.
  class FolderReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path from the root of the repository, for example src/app.
    member absolute_path : ::String, "AbsolutePath", required: true

    # **Required.**
    # The name relative to the folder that was listed, for example app.
    member relative_path : ::String, "RelativePath", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::ForkPullRequestAcceptanceOutcome, ForkPullRequestAcceptanceOutcome,
    {Accepted, "ACCEPTED", ""},
    {AlreadyAccepted, "ALREADY_ACCEPTED", ""},
  )

  class GetAccessControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    define_shape_methods
  end

  class GetAccessControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The status of the access control configuration.
    member status : (AWS::AmplifyGen3::AccessControlStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::AccessControlStatus, required: true

    # The type of identity provider.
    member provider_type : (AWS::AmplifyGen3::ProviderType | ::String), "ProviderType", converter: AWS::AmplifyGen3::Converters::ProviderType

    # The scope that the access control configuration applies to.
    member scope : (AWS::AmplifyGen3::AccessControlScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::AccessControlScope

    # The rule that determines which users are granted access.
    member rule : AWS::AmplifyGen3::AccessControlRule::Type, "Rule", converter: AWS::AmplifyGen3::AccessControlRule

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    # The time at which access control was enabled for the environment.
    member enabled_at : ::Time, "EnabledAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the access control configuration was last updated.
    # The value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", ignore_serialize: true, required: true, http: {location: :label, wire: "AliasName"}

    define_shape_methods
  end

  class GetAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the alias.
    member alias_arn : ::String, "AliasArn", required: true

    # **Required.**
    # The type of the alias.
    member type_ : (AWS::AmplifyGen3::AliasType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::AliasType, required: true

    # **Required.**
    # The time at which the alias was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The URL of the alias.
    member url : ::String, "Url"

    # The traffic routing configuration.
    member routing_config : ::Array(AWS::AmplifyGen3::RoutingConfigEntry), "RoutingConfig"

    # The gradual rollout settings.
    member gradual_rollout_config : AWS::AmplifyGen3::GradualRolloutConfig::Type, "GradualRolloutConfig", converter: AWS::AmplifyGen3::GradualRolloutConfig

    # The current state of the gradual rollout.
    member gradual_rollout_state : AWS::AmplifyGen3::GradualRolloutState, "GradualRolloutState"

    # The time at which the alias was last updated. The value is in ISO-8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch that the API key belongs
    # to.
    member branch_arn : ::String, "BranchArn", ignore_serialize: true, required: true, http: {location: :query, wire: "branchArn"}

    # **Required.**
    # The ID of the API key to return.
    member api_key_id : ::String, "ApiKeyId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiKeyId"}

    define_shape_methods
  end

  class GetApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the API key. The key value is a credential. Store it
    # securely and don't log it.
    member api_key : ::String, "ApiKey", required: true

    # **Required.**
    # The ID of the API key. Use the ID to identify the key when you list or
    # revoke keys.
    member api_key_id : ::String, "ApiKeyId", required: true

    # **Required.**
    # The time at which the API key was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The status of the API key.
    member status : (AWS::AmplifyGen3::ApiKeyStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::ApiKeyStatus, required: true

    # **Required.**
    # The time at which the API key was last updated. The value is in
    # ISO-8601 format. For a key that was never updated, this is the same as
    # the creation time.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ", api_key_id="
      @api_key_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class GetAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the app.
    member app_arn : ::String, "AppArn", required: true

    # **Required.**
    # The time at which the app was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The source configuration for the app.
    member source_config : AWS::AmplifyGen3::AppSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::AppSourceConfig

    # The web hosting settings for the app.
    member web : AWS::AmplifyGen3::AppWebConfig, "Web"

    # The backend settings for the app. Present only when the app has a
    # backend.
    member backend : AWS::AmplifyGen3::AppBackend, "Backend"

    # A list of the app's AWS WAF configurations. Omitted when the app has
    # no web ACL association.
    member waf_configs : ::Array(AWS::AmplifyGen3::WafConfig), "WafConfigs"

    # The time at which the app was last updated. The value is in ISO-8601
    # format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "BranchName", ignore_serialize: true, required: true, http: {location: :label, wire: "BranchName"}

    define_shape_methods
  end

  class GetBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The name of the branch.
    member branch_name : ::String, "BranchName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch.
    member branch_arn : ::String, "BranchArn", required: true

    # **Required.**
    # The time at which the branch was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the Git branch that the branch was created for. Present
    # only for a branch that was created for a Git branch.
    member git_branch_name : ::String, "GitBranchName"

    # The backend of the branch. If Amplify can't read the state of the
    # backend, the request fails.
    member backend : AWS::AmplifyGen3::BranchBackend, "Backend"

    # The branch that this branch was restored from, and the point in time
    # it was restored to. Present only for a branch that was created by
    # RestoreBranch.
    member source_branch : AWS::AmplifyGen3::RestoreSourceBranch, "SourceBranch"

    define_shape_methods
  end

  class GetDeploymentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", ignore_serialize: true, required: true, http: {location: :label, wire: "DeploymentId"}

    define_shape_methods
  end

  class GetDeploymentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the deployment.
    member deployment_arn : ::String, "DeploymentArn", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The status of the deployment.
    member status : (AWS::AmplifyGen3::DeploymentStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStatus, required: true

    # **Required.**
    # The time at which the deployment was created. The value is in ISO-8601
    # format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The source configuration for the deployment.
    member source_config : AWS::AmplifyGen3::DeploymentSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::DeploymentSourceConfig

    # The description of the deployment.
    member description : ::String, "Description"

    # The fully qualified domain name.
    member domain_name : ::String, "DomainName"

    # The aliases.
    member aliases : ::Array(AWS::AmplifyGen3::AliasSummary), "Aliases"

    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::EnvironmentVariableOutput), "EnvironmentVariables"

    # The time at which processing started. The value is in ISO-8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which processing ended. The value is in ISO-8601 format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the deployment expired. The value is in ISO-8601
    # format.
    member expired_at : ::Time, "ExpiredAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    # A code that identifies the reason for the status.
    member status_reason_code : (AWS::AmplifyGen3::DeploymentStatusReasonCode | ::String), "StatusReasonCode", converter: AWS::AmplifyGen3::Converters::DeploymentStatusReasonCode

    # The IAM session policy, as a JSON document, that the app's runtime was
    # scoped to for this deployment.
    member session_policy : ::String, "SessionPolicy"

    # The branch that the deployment ran against. Present after the
    # deployment's branch exists.
    member branch : AWS::AmplifyGen3::DeploymentBranch, "Branch"

    # The backend settings that the deployment captured when it was created.
    # Present only when the app has a backend.
    member backend : AWS::AmplifyGen3::DeploymentBackend, "Backend"

    # The steps of the deployment. Each step that applies to the deployment
    # is present from the time that the deployment is created.
    member steps : AWS::AmplifyGen3::DeploymentSteps, "Steps"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_name="
      @app_name.inspect(io)
      io << ", deployment_id="
      @deployment_id.inspect(io)
      io << ", deployment_arn="
      @deployment_arn.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", source_config="
      @source_config.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", domain_name="
      @domain_name.inspect(io)
      io << ", aliases="
      @aliases.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", started_at="
      @started_at.inspect(io)
      io << ", ended_at="
      @ended_at.inspect(io)
      io << ", expired_at="
      @expired_at.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", status_reason_code="
      @status_reason_code.inspect(io)
      io << ", session_policy="
      @session_policy.inspect(io)
      io << ", branch="
      @branch.inspect(io)
      io << ", backend="
      @backend.inspect(io)
      io << ", steps="
      @steps.inspect(io)
      io << ">"
    end
  end

  class GetDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    define_shape_methods
  end

  class GetDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the domain association.
    member domain_association_arn : ::String, "DomainAssociationArn", required: true

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", required: true

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The routing configuration for the domain.
    member routing : AWS::AmplifyGen3::Routing::Type, "Routing", converter: AWS::AmplifyGen3::Routing, required: true

    # **Required.**
    # How DNS records for the domain are managed.
    member dns_management_type : (AWS::AmplifyGen3::DnsManagementType | ::String), "DnsManagementType", converter: AWS::AmplifyGen3::Converters::DnsManagementType, required: true

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    # **Required.**
    # The DNS records that must be configured for the domain.
    member dns_records : ::Array(AWS::AmplifyGen3::DnsRecord), "DnsRecords", required: true

    # **Required.**
    # The time at which the domain association was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the domain association was last updated. The value
    # is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A code that identifies the reason for the status.
    member status_reason_code : (AWS::AmplifyGen3::DomainStatusReasonCode | ::String), "StatusReasonCode", converter: AWS::AmplifyGen3::Converters::DomainStatusReasonCode

    # A message describing the status.
    member status_message : ::String, "StatusMessage"

    # The status of domain ownership verification.
    member ownership_verification_status : (AWS::AmplifyGen3::OwnershipVerificationStatus | ::String), "OwnershipVerificationStatus", converter: AWS::AmplifyGen3::Converters::OwnershipVerificationStatus

    # The status of the domain's TLS certificate.
    member certificate_status : (AWS::AmplifyGen3::CertificateStatus | ::String), "CertificateStatus", converter: AWS::AmplifyGen3::Converters::CertificateStatus

    define_shape_methods
  end

  class GetDomainConnectUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The URL to return to after the registrar setup completes.
    member callback_url : ::String, "CallbackUrl", ignore_serialize: true, http: {location: :query, wire: "callbackUrl"}

    define_shape_methods
  end

  class GetDomainConnectUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether one-click setup is available for the domain's registrar.
    member status : (AWS::AmplifyGen3::DomainConnectStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DomainConnectStatus, required: true

    # The signed URL that starts the registrar setup. Present only when
    # one-click setup is available.
    member signed_redirect_url : ::String, "SignedRedirectUrl"

    # The identifier of the domain's registrar.
    member provider_id : ::String, "ProviderId"

    # The display name of the domain's registrar.
    member provider_display_name : ::String, "ProviderDisplayName"

    define_shape_methods
  end

  class GetEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    define_shape_methods
  end

  class GetEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    # **Required.**
    # The type of the environment.
    member type_ : (AWS::AmplifyGen3::EnvironmentType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentType, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the environment.
    member environment_role_arn : ::String, "EnvironmentRoleArn", required: true

    # **Required.**
    # The time at which the environment was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The permission mode for the environment's IAM role.
    member environment_role_permission_mode : (AWS::AmplifyGen3::EnvironmentRolePermissionMode | ::String), "EnvironmentRolePermissionMode", converter: AWS::AmplifyGen3::Converters::EnvironmentRolePermissionMode

    # The source configuration for the environment.
    member source_config : AWS::AmplifyGen3::EnvironmentSourceConfig::Type, "SourceConfig", converter: AWS::AmplifyGen3::EnvironmentSourceConfig

    # A list of the environment's AWS WAF log configurations. Omitted when
    # the environment has no WAF log configuration.
    member waf_log_configs : ::Array(AWS::AmplifyGen3::WafLogConfig), "WafLogConfigs"

    # The gradual rollout settings.
    member gradual_rollout_config : AWS::AmplifyGen3::GradualRolloutConfig::Type, "GradualRolloutConfig", converter: AWS::AmplifyGen3::GradualRolloutConfig

    # The web hosting settings for the environment.
    member web : AWS::AmplifyGen3::EnvironmentWebConfig, "Web"

    # The backend settings for the environment. Database is present only
    # when the app has a backend. Auth is present whenever it is stored.
    member backend : AWS::AmplifyGen3::EnvironmentBackend, "Backend"

    # The VPC network configuration for the environment.
    member network_config : AWS::AmplifyGen3::EnvironmentNetworkConfig, "NetworkConfig"

    # The time at which the environment was last updated. The value is in
    # ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetEnvironmentsForNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkConnectorName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetEnvironmentsForNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environments that use the network connector.
    member connector_references : ::Array(AWS::AmplifyGen3::ConnectorReferenceSummary), "ConnectorReferences", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, ignore_serialize: true, required: true, http: {location: :query, wire: "provider"}

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, specify the user or organization name.
    # - For GitLab, specify the user name.
    #
    # To get this value, call ListGitConnections.
    member owner : ::String, "Owner", ignore_serialize: true, required: true, http: {location: :query, wire: "owner"}

    # The name of the repository, which is the last segment of
    # RepositoryPath.
    member repository_name : ::String, "RepositoryName", ignore_serialize: true, http: {location: :query, wire: "repositoryName"}

    # **Required.**
    # The full path of the repository in the Git provider, for example
    # my-org/my-app. GitLab paths can include subgroups, for example
    # my-group/subgroup/my-app. To get this value, call ListRepositories.
    member repository_path : ::String, "RepositoryPath", ignore_serialize: true, required: true, http: {location: :query, wire: "repositoryPath"}

    # **Required.**
    # The path of the file, relative to the root of the repository, for
    # example package.json.
    member file_path : ::String, "FilePath", ignore_serialize: true, required: true, http: {location: :query, wire: "filePath"}

    # **Required.**
    # The name of the branch to read from.
    member branch : ::String, "Branch", ignore_serialize: true, required: true, http: {location: :query, wire: "branch"}

    define_shape_methods
  end

  class GetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the file that was returned.
    member file_path : ::String, "FilePath", required: true

    # **Required.**
    # The contents of the file.
    member content : ::Bytes, "Content", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The Git object ID (blob SHA) of the file's contents. It changes
    # whenever the file's contents change.
    member sha : ::String, "Sha", required: true

    # **Required.**
    # The size of the file, in bytes.
    member size : ::Int64, "Size", required: true

    define_shape_methods
  end

  class GetFolderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, ignore_serialize: true, required: true, http: {location: :query, wire: "provider"}

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, specify the user or organization name.
    # - For GitLab, specify the user name.
    #
    # To get this value, call ListGitConnections.
    member owner : ::String, "Owner", ignore_serialize: true, required: true, http: {location: :query, wire: "owner"}

    # The name of the repository, which is the last segment of
    # RepositoryPath.
    member repository_name : ::String, "RepositoryName", ignore_serialize: true, http: {location: :query, wire: "repositoryName"}

    # **Required.**
    # The full path of the repository in the Git provider, for example
    # my-org/my-app. GitLab paths can include subgroups, for example
    # my-group/subgroup/my-app. To get this value, call ListRepositories.
    member repository_path : ::String, "RepositoryPath", ignore_serialize: true, required: true, http: {location: :query, wire: "repositoryPath"}

    # **Required.**
    # The path of the folder, relative to the root of the repository, for
    # example src/app. To list the root of the repository, use /.
    member folder_path : ::String, "FolderPath", ignore_serialize: true, required: true, http: {location: :query, wire: "folderPath"}

    # **Required.**
    # The name of the branch to read from.
    member branch : ::String, "Branch", ignore_serialize: true, required: true, http: {location: :query, wire: "branch"}

    define_shape_methods
  end

  class GetFolderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the folder that was listed.
    member folder_path : ::String, "FolderPath", required: true

    # **Required.**
    # The folders directly inside the folder.
    member sub_folders : ::Array(AWS::AmplifyGen3::FolderReference), "SubFolders", required: true

    # **Required.**
    # The files directly inside the folder.
    member files : ::Array(AWS::AmplifyGen3::FileReference), "Files", required: true

    define_shape_methods
  end

  class GetIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class GetIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the identity provider.
    member identity_provider_name : ::String, "IdentityProviderName", required: true

    # **Required.**
    # The identity provider configuration.
    member identity_provider_config : AWS::AmplifyGen3::IdentityProviderConfig::Type, "IdentityProviderConfig", converter: AWS::AmplifyGen3::IdentityProviderConfig, required: true

    # **Required.**
    # The status of the identity provider configuration.
    member status : (AWS::AmplifyGen3::IdentityProviderStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::IdentityProviderStatus, required: true

    # **Required.**
    # The time at which the identity provider configuration was created. The
    # value is in ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the identity provider configuration was last
    # updated. The value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  class GetIntegrationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationName"}

    define_shape_methods
  end

  class GetIntegrationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn", required: true

    # **Required.**
    # The ID of the integration type.
    member integration_type_id : ::String, "IntegrationTypeId", required: true

    # **Required.**
    # The time at which the integration configuration was created. The value
    # is in ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::IntegrationEnvironmentVariable), "EnvironmentVariables", required: true

    # The resource configuration for the integration.
    member resource_configuration : AWS::AmplifyGen3::ResourceConfiguration::Type, "ResourceConfiguration", converter: AWS::AmplifyGen3::ResourceConfiguration

    # The time at which the integration configuration was last updated. The
    # value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_name="
      @integration_name.inspect(io)
      io << ", integration_arn="
      @integration_arn.inspect(io)
      io << ", integration_type_id="
      @integration_type_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", resource_configuration="
      @resource_configuration.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  class GetIntegrationConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the integration connection.
    member connection_id : ::String, "ConnectionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ConnectionId"}

    define_shape_methods
  end

  class GetIntegrationConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the integration connection.
    member connection_id : ::String, "ConnectionId", required: true

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    # **Required.**
    # The time at which the integration connection was created. The value is
    # in ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which the integration connection was last updated. The
    # value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkConnectorName"}

    define_shape_methods
  end

  class GetNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member network_connector_arn : ::String, "NetworkConnectorArn", required: true

    # **Required.**
    # The IDs of the subnets.
    member subnet_ids : ::Array(::String), "SubnetIds", required: true

    # **Required.**
    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "SecurityGroupIds", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role for the network
    # connector.
    member network_connector_role_arn : ::String, "NetworkConnectorRoleArn", required: true

    # **Required.**
    # The status of the network connector.
    member status : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, required: true

    # **Required.**
    # The time at which the network connector was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    # The time at which the network connector was last updated. The value is
    # in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetRestoreWindowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the production branch of the
    # Production environment. Other branches can't be restored.
    member branch_arn : ::String, "BranchArn", ignore_serialize: true, required: true, http: {location: :query, wire: "branchArn"}

    define_shape_methods
  end

  class GetRestoreWindowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The earliest time that you can restore the production branch to.
    # Absent when no restore window is available yet.
    member earliest_restorable_time : ::Time, "EarliestRestorableTime", converter: AWS::JSON::EpochSecondsConverter

    # The latest time that you can restore the production branch to. Absent
    # when no restore window is available yet.
    member latest_restorable_time : ::Time, "LatestRestorableTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetSourceUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", ignore_serialize: true, required: true, http: {location: :label, wire: "SourceUploadId"}

    define_shape_methods
  end

  class GetSourceUploadResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", required: true

    # **Required.**
    # The .zip file upload information.
    member zip_upload : AWS::AmplifyGen3::ZipUpload, "ZipUpload", required: true

    # **Required.**
    # The time at which the source upload was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the upload expires. The value is in ISO-8601 format.
    member upload_expires_at : ::Time, "UploadExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The size of the source upload, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " source_upload_id="
      @source_upload_id.inspect(io)
      io << ", zip_upload="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", upload_expires_at="
      @upload_expires_at.inspect(io)
      io << ", size_in_bytes="
      @size_in_bytes.inspect(io)
      io << ">"
    end
  end

  # A branch of a repository.
  class GitBranchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the branch.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  struct GitConnectionDisconnectedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Git connection doesn't exist, or the Git provider no longer accepts
  # its access. For example, the app was uninstalled or access was revoked.
  # Reconnect the Git provider account, and then try again.
  class GitConnectionDisconnectedException < ServiceError
    json_error GitConnectionDisconnectedExceptionPayload, message: message, message_key: "message"
  end

  # A Git provider account that is connected to your AWS account.
  class GitConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, required: true

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, this is the user or organization name.
    # - For GitLab, this is the user name.
    member owner : ::String, "Owner", required: true

    define_shape_methods
  end

  # The Git provider. Supported providers are GitHub and GitLab.
  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::GitProvider, GitProvider,
    {Github, "GITHUB", ""},
    {Gitlab, "GITLAB", ""},
  )

  # The settings for a gradual rollout.
  module GradualRolloutConfig
    module Readers
      define_variant_readers(
        {as_preset_config, Variants::PresetConfig, AWS::AmplifyGen3::PresetConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The predefined gradual rollout schedule.
      class PresetConfig
        getter value : AWS::AmplifyGen3::PresetConfig

        def initialize(@value : AWS::AmplifyGen3::PresetConfig)
        end

        include Readers
        override_variant_reader(as_preset_config, AWS::AmplifyGen3::PresetConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::PresetConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PresetConfig | Unknown

    define_variant_factories(
      {preset_config, PresetConfig, AWS::AmplifyGen3::PresetConfig},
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
                 when "PresetConfig" then Variants::PresetConfig.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "GradualRolloutConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "GradualRolloutConfig",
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
              in Variants::PresetConfig then "PresetConfig"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::GradualRolloutConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::GradualRolloutConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::GradualRolloutConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::GradualRolloutConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::GradualRolloutConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The current state of a gradual rollout.
  class GradualRolloutState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::GradualRolloutStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::GradualRolloutStatus, required: true

    # **Required.**
    # The traffic routing at the start of the gradual rollout.
    member source_routing_config : ::Array(AWS::AmplifyGen3::RoutingConfigEntry), "SourceRoutingConfig", required: true

    # **Required.**
    # The traffic routing at the end of the gradual rollout.
    member target_routing_config : ::Array(AWS::AmplifyGen3::RoutingConfigEntry), "TargetRoutingConfig", required: true

    # **Required.**
    # The stages of the gradual rollout.
    member schedule : ::Array(AWS::AmplifyGen3::RolloutStage), "Schedule", required: true

    # **Required.**
    # The index of the current gradual rollout stage.
    member current_stage_index : ::Int32, "CurrentStageIndex", required: true

    # **Required.**
    # The time at which processing started. The value is in ISO-8601 format.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which processing ended. The value is in ISO-8601 format.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::GradualRolloutStatus, GradualRolloutStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # The IAM Identity Center settings for an identity provider.
  class IamIdentityCenterConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the IAM Identity Center instance.
    member instance_arn : ::String, "InstanceArn"

    # The ID of the IAM Identity Center group that is granted access.
    member group_id : ::String, "GroupId"

    define_shape_methods
  end

  # The identity provider configuration for a Gen 3 app.
  module IdentityProviderConfig
    module Readers
      define_variant_readers(
        {as_oidc, Variants::Oidc, AWS::AmplifyGen3::OidcConfigOutput},
        {as_iam_identity_center, Variants::IamIdentityCenter, AWS::AmplifyGen3::IamIdentityCenterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OpenID Connect (OIDC) settings.
      class Oidc
        getter value : AWS::AmplifyGen3::OidcConfigOutput

        def initialize(@value : AWS::AmplifyGen3::OidcConfigOutput)
        end

        include Readers
        override_variant_reader(as_oidc, AWS::AmplifyGen3::OidcConfigOutput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::OidcConfigOutput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The IAM Identity Center settings.
      class IamIdentityCenter
        getter value : AWS::AmplifyGen3::IamIdentityCenterConfig

        def initialize(@value : AWS::AmplifyGen3::IamIdentityCenterConfig)
        end

        include Readers
        override_variant_reader(as_iam_identity_center, AWS::AmplifyGen3::IamIdentityCenterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::IamIdentityCenterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Oidc | Variants::IamIdentityCenter | Unknown

    define_variant_factories(
      {oidc, Oidc, AWS::AmplifyGen3::OidcConfigOutput},
      {iam_identity_center, IamIdentityCenter, AWS::AmplifyGen3::IamIdentityCenterConfig},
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
                 when "Oidc"              then Variants::Oidc.new(pull)
                 when "IamIdentityCenter" then Variants::IamIdentityCenter.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityProviderConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityProviderConfig",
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
              in Variants::Oidc              then "Oidc"
              in Variants::IamIdentityCenter then "IamIdentityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::IdentityProviderConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::IdentityProviderConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::IdentityProviderConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::IdentityProviderConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::IdentityProviderConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # The identity provider configuration to apply to a Gen 3 app.
  module IdentityProviderConfigRequest
    module Readers
      define_variant_readers(
        {as_oidc, Variants::Oidc, AWS::AmplifyGen3::OidcConfig},
        {as_iam_identity_center, Variants::IamIdentityCenter, AWS::AmplifyGen3::IamIdentityCenterConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The OpenID Connect (OIDC) settings.
      class Oidc
        getter value : AWS::AmplifyGen3::OidcConfig

        def initialize(@value : AWS::AmplifyGen3::OidcConfig)
        end

        include Readers
        override_variant_reader(as_oidc, AWS::AmplifyGen3::OidcConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::OidcConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The IAM Identity Center settings.
      class IamIdentityCenter
        getter value : AWS::AmplifyGen3::IamIdentityCenterConfig

        def initialize(@value : AWS::AmplifyGen3::IamIdentityCenterConfig)
        end

        include Readers
        override_variant_reader(as_iam_identity_center, AWS::AmplifyGen3::IamIdentityCenterConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::IamIdentityCenterConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Oidc | Variants::IamIdentityCenter | Unknown

    define_variant_factories(
      {oidc, Oidc, AWS::AmplifyGen3::OidcConfig},
      {iam_identity_center, IamIdentityCenter, AWS::AmplifyGen3::IamIdentityCenterConfig},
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
                 when "Oidc"              then Variants::Oidc.new(pull)
                 when "IamIdentityCenter" then Variants::IamIdentityCenter.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IdentityProviderConfigRequest",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IdentityProviderConfigRequest",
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
              in Variants::Oidc              then "Oidc"
              in Variants::IamIdentityCenter then "IamIdentityCenter"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::IdentityProviderConfigRequest::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::IdentityProviderConfigRequest.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::IdentityProviderConfigRequest.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::IdentityProviderConfigRequest.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::IdentityProviderConfigRequest.to_json(__v, json) } }
        end
      end
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::IdentityProviderStatus, IdentityProviderStatus,
    {Active, "ACTIVE", ""},
    {Updating, "UPDATING", ""},
    {RolledBack, "ROLLED_BACK", ""},
  )

  # Summary information for an integration configuration.
  class IntegrationConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn", required: true

    # **Required.**
    # The ID of the integration type.
    member integration_type_id : ::String, "IntegrationTypeId", required: true

    # **Required.**
    # The time at which the integration configuration was created. The value
    # is in ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::IntegrationEnvironmentVariable), "EnvironmentVariables", required: true

    # The resource configuration for the integration.
    member resource_configuration : AWS::AmplifyGen3::ResourceConfiguration::Type, "ResourceConfiguration", converter: AWS::AmplifyGen3::ResourceConfiguration

    # The time at which the integration configuration was last updated. The
    # value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_name="
      @integration_name.inspect(io)
      io << ", integration_arn="
      @integration_arn.inspect(io)
      io << ", integration_type_id="
      @integration_type_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", resource_configuration="
      @resource_configuration.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Summary information for an integration connection.
  class IntegrationConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the integration connection.
    member connection_id : ::String, "ConnectionId", required: true

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", required: true

    # **Required.**
    # The time at which the integration connection was created. The value is
    # in ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time at which the integration connection was last updated. The
    # value is in ISO-8601 format.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An environment variable provided by an integration.
  class IntegrationEnvironmentVariable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the environment variable.
    member key : ::String, "Key", required: true

    # An alternate key to expose the environment variable under in your
    # environment.
    member key_override : ::String, "KeyOverride"

    # The value of the environment variable. Omitted for secrets.
    member value : ::String, "Value"

    # The type of the environment variable.
    member type_ : (AWS::AmplifyGen3::EnvironmentVariableType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", key_override="
      @key_override.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # An environment variable declared by an integration type.
  class IntegrationEnvironmentVariableDescriptor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key of the environment variable.
    member key : ::String, "Key", required: true

    define_shape_methods
  end

  # An environment variable to set for an integration.
  class IntegrationEnvironmentVariableInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the environment variable.
    member key : ::String, "Key", required: true

    # An alternate key to expose the environment variable under in your
    # environment.
    member key_override : ::String, "KeyOverride"

    # The value of the environment variable.
    member value : ::String, "Value"

    # The type of the environment variable.
    member type_ : (AWS::AmplifyGen3::EnvironmentVariableType | ::String), "Type", converter: AWS::AmplifyGen3::Converters::EnvironmentVariableType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", key_override="
      @key_override.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", type_="
      @type_.inspect(io)
      io << ">"
    end
  end

  # An available integration type.
  class IntegrationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the integration.
    member id : ::String, "Id", required: true

    # **Required.**
    # The name of the resource.
    member name : ::String, "Name", required: true

    # **Required.**
    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::IntegrationEnvironmentVariableDescriptor), "EnvironmentVariables", required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The number of seconds to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # An internal error occurred. Retry the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  class ListAccessControlsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAccessControlsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The access control configurations.
    member access_controls : ::Array(AWS::AmplifyGen3::AccessControlSummary), "AccessControls", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The aliases.
    member aliases : ::Array(AWS::AmplifyGen3::AliasSummary), "Aliases", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListApiKeysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch to list the API keys for.
    member branch_arn : ::String, "BranchArn", ignore_serialize: true, required: true, http: {location: :query, wire: "branchArn"}

    # The status to filter by. If you specify a status, the response
    # includes only the keys that have that status. If you omit this, the
    # response includes keys in every status.
    member status : (AWS::AmplifyGen3::ApiKeyStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::ApiKeyStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListApiKeysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The API keys for the branch. Each item includes the key's metadata,
    # not its value.
    member api_keys : ::Array(AWS::AmplifyGen3::ApiKeySummary), "ApiKeys", required: true

    # The pagination token to use to retrieve the next page of results. This
    # value is null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Gen 3 apps.
    member apps : ::Array(AWS::AmplifyGen3::AppSummary), "Apps", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListBranchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBranchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The branches for the environment.
    member branches : ::Array(AWS::AmplifyGen3::BranchSummary), "Branches", required: true

    # The pagination token to use to retrieve the next page of results. This
    # value is null when there are no more results to return.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDeploymentsForAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeploymentsForAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deployments.
    member deployments : ::Array(AWS::AmplifyGen3::DeploymentSummary), "Deployments", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDeploymentsForEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDeploymentsForEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The deployments.
    member deployments : ::Array(AWS::AmplifyGen3::DeploymentSummary), "Deployments", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDomainAssociationsForAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainAssociationsForAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain associations.
    member domain_associations : ::Array(AWS::AmplifyGen3::DomainAssociationAccountSummary), "DomainAssociations", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDomainAssociationsForAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDomainAssociationsForAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The domain associations.
    member domain_associations : ::Array(AWS::AmplifyGen3::DomainAssociationSummary), "DomainAssociations", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListEnvironmentVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListEnvironmentVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::EnvironmentVariableOutput), "EnvironmentVariables", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " environment_variables="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListEnvironmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListEnvironmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The environments.
    member environments : ::Array(AWS::AmplifyGen3::EnvironmentSummary), "Environments", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGitBranchesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, ignore_serialize: true, required: true, http: {location: :query, wire: "provider"}

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, specify the user or organization name.
    # - For GitLab, specify the user name.
    #
    # To get this value, call ListGitConnections.
    member owner : ::String, "Owner", ignore_serialize: true, required: true, http: {location: :query, wire: "owner"}

    # The name of the repository, which is the last segment of
    # RepositoryPath.
    member repository_name : ::String, "RepositoryName", ignore_serialize: true, http: {location: :query, wire: "repositoryName"}

    # **Required.**
    # The full path of the repository in the Git provider, for example
    # my-org/my-app. GitLab paths can include subgroups, for example
    # my-group/subgroup/my-app. To get this value, call ListRepositories.
    member repository_path : ::String, "RepositoryPath", ignore_serialize: true, required: true, http: {location: :query, wire: "repositoryPath"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGitBranchesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The branches of the repository.
    member branches : ::Array(AWS::AmplifyGen3::GitBranchSummary), "Branches", required: true

    # The token to use in the next request to get the next page of results.
    # This value is absent when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListGitConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListGitConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The connected Git provider accounts.
    member git_connections : ::Array(AWS::AmplifyGen3::GitConnectionSummary), "GitConnections", required: true

    # The token to use in the next request to get the next page of results.
    # This value is absent when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIntegrationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIntegrationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The integration configurations.
    member integration_configurations : ::Array(AWS::AmplifyGen3::IntegrationConfigurationSummary), "IntegrationConfigurations", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_configurations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListIntegrationConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the integration.
    member integration_arn : ::String, "IntegrationArn", ignore_serialize: true, http: {location: :query, wire: "integrationArn"}

    # The Amazon Resource Name (ARN) of the environment.
    member environment_arn : ::String, "EnvironmentArn", ignore_serialize: true, http: {location: :query, wire: "environmentArn"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIntegrationConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The integration connections.
    member integration_connections : ::Array(AWS::AmplifyGen3::IntegrationConnectionSummary), "IntegrationConnections", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListIntegrationTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of integration types to return in one page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListIntegrationTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The available integration types.
    member integration_types : ::Array(AWS::AmplifyGen3::IntegrationType), "IntegrationTypes", required: true

    # A pagination token to retrieve the next page of results. Absent on the
    # last page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNetworkConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filters the results to network connectors with the specified status.
    member status_filter : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "StatusFilter", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNetworkConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The network connectors.
    member network_connectors : ::Array(AWS::AmplifyGen3::NetworkConnectorSummary), "NetworkConnectors", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPlanViolationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The plan to check the account's resources against.
    member target_plan : (AWS::AmplifyGen3::PlanTier | ::String), "TargetPlan", converter: AWS::AmplifyGen3::Converters::PlanTier, ignore_serialize: true, required: true, http: {location: :query, wire: "targetPlan"}

    # The maximum number of violations to return in one page.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A pagination token returned from a previous request.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPlanViolationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reasons the account's resources do not fit the target plan. Empty
    # when the account fits the target plan
    member violations : ::Array(AWS::AmplifyGen3::PlanViolation), "Violations", required: true

    # A pagination token to retrieve the next page of results. Absent on the
    # last page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRepositoriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, ignore_serialize: true, required: true, http: {location: :query, wire: "provider"}

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, specify the user or organization name.
    # - For GitLab, specify the user name.
    #
    # To get this value, call ListGitConnections.
    member owner : ::String, "Owner", ignore_serialize: true, required: true, http: {location: :query, wire: "owner"}

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRepositoriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The repositories that the connection can access.
    member repositories : ::Array(AWS::AmplifyGen3::RepositorySummary), "Repositories", required: true

    # The token to use in the next request to get the next page of results.
    # This value is absent when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSourceUploadsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single response.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSourceUploadsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The source uploads.
    member source_uploads : ::Array(AWS::AmplifyGen3::SourceUploadSummary), "SourceUploads", required: true

    # The pagination token returned in a previous response, used to retrieve
    # the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to list the tags for.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tags for the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  # The database migration step of a deployment. A step with no migrations
  # to apply succeeds with an empty list of applied migrations.
  class MigrationStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the step.
    member status : (AWS::AmplifyGen3::DeploymentStepStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::DeploymentStepStatus, required: true

    # The time at which the step started.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time at which the step ended.
    member ended_at : ::Time, "EndedAt", converter: AWS::JSON::EpochSecondsConverter

    # The names of the migrations that the step applied.
    member applied_migration_names : ::Array(::String), "AppliedMigrationNames"

    # The names of the migrations that the step skipped.
    member skipped_migration_names : ::Array(::String), "SkippedMigrationNames"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::NetworkConnectorStatus, NetworkConnectorStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {Updating, "UPDATING", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {Deleting, "DELETING", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary information for a network connector.
  class NetworkConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the network connector.
    member network_connector_arn : ::String, "NetworkConnectorArn", required: true

    # **Required.**
    # The status of the network connector.
    member status : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  # Indicates that no source repository is configured.
  class NoSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The OpenID Connect (OIDC) settings for an identity provider.
  class OidcConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The issuer URL for the OpenID Connect (OIDC) provider.
    member issuer_url : ::String, "IssuerUrl", required: true

    # **Required.**
    # The client ID for the identity provider.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The client secret for the identity provider.
    member client_secret : ::String, "ClientSecret", required: true

    # The type of token used to authorize requests.
    member token_type : (AWS::AmplifyGen3::AccessControlTokenType | ::String), "TokenType", converter: AWS::AmplifyGen3::Converters::AccessControlTokenType

    # The validations applied to tokens.
    member token_validations : ::Array(::String), "TokenValidations"

    # The authorization endpoint of the OpenID Connect (OIDC) provider.
    member authorization_endpoint : ::String, "AuthorizationEndpoint"

    # The token endpoint of the OpenID Connect (OIDC) provider.
    member token_endpoint : ::String, "TokenEndpoint"

    # The OAuth grant type used to obtain tokens.
    member grant_type : (AWS::AmplifyGen3::AccessControlGrantType | ::String), "GrantType", converter: AWS::AmplifyGen3::Converters::AccessControlGrantType

    # The strategy used to obtain refresh tokens.
    member refresh_token_strategy : (AWS::AmplifyGen3::RefreshTokenStrategy | ::String), "RefreshTokenStrategy", converter: AWS::AmplifyGen3::Converters::RefreshTokenStrategy

    # Additional parameters to include in the authorization request.
    member authorize_request_params : ::Hash(::String, ::String), "AuthorizeRequestParams"

    # Additional parameters to include in the token request.
    member token_request_params : ::Hash(::String, ::String), "TokenRequestParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " issuer_url="
      @issuer_url.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", token_type="
      @token_type.inspect(io)
      io << ", token_validations="
      @token_validations.inspect(io)
      io << ", authorization_endpoint="
      @authorization_endpoint.inspect(io)
      io << ", token_endpoint="
      @token_endpoint.inspect(io)
      io << ", grant_type="
      @grant_type.inspect(io)
      io << ", refresh_token_strategy="
      @refresh_token_strategy.inspect(io)
      io << ", authorize_request_params="
      @authorize_request_params.inspect(io)
      io << ", token_request_params="
      @token_request_params.inspect(io)
      io << ">"
    end
  end

  # The OpenID Connect (OIDC) settings for an identity provider.
  class OidcConfigOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The issuer URL for the OpenID Connect (OIDC) provider.
    member issuer_url : ::String, "IssuerUrl"

    # The client ID for the identity provider.
    member client_id : ::String, "ClientId"

    # The type of token used to authorize requests.
    member token_type : (AWS::AmplifyGen3::AccessControlTokenType | ::String), "TokenType", converter: AWS::AmplifyGen3::Converters::AccessControlTokenType

    # The validations applied to tokens.
    member token_validations : ::Array(::String), "TokenValidations"

    # The authorization endpoint of the OpenID Connect (OIDC) provider.
    member authorization_endpoint : ::String, "AuthorizationEndpoint"

    # The token endpoint of the OpenID Connect (OIDC) provider.
    member token_endpoint : ::String, "TokenEndpoint"

    # The OAuth grant type used to obtain tokens.
    member grant_type : (AWS::AmplifyGen3::AccessControlGrantType | ::String), "GrantType", converter: AWS::AmplifyGen3::Converters::AccessControlGrantType

    # The strategy used to obtain refresh tokens.
    member refresh_token_strategy : (AWS::AmplifyGen3::RefreshTokenStrategy | ::String), "RefreshTokenStrategy", converter: AWS::AmplifyGen3::Converters::RefreshTokenStrategy

    # Additional parameters to include in the authorization request.
    member authorize_request_params : ::Hash(::String, ::String), "AuthorizeRequestParams"

    # Additional parameters to include in the token request.
    member token_request_params : ::Hash(::String, ::String), "TokenRequestParams"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::OwnershipVerificationStatus, OwnershipVerificationStatus,
    {PendingVerification, "PENDING_VERIFICATION", ""},
    {Verified, "VERIFIED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::PlanTier, PlanTier,
    {Basic, "BASIC", ""},
    {Pro, "PRO", ""},
  )

  # One reason an account's resources do not fit a target plan.
  class PlanViolation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The code that identifies the type of violation.
    member code : (AWS::AmplifyGen3::ViolationCode | ::String), "Code", converter: AWS::AmplifyGen3::Converters::ViolationCode, required: true

    # A human-readable description of the violation.
    member message : ::String, "Message"

    # The per-Region breakdown for a limit that the account exceeds under
    # the target plan.
    member region_limits : ::Array(AWS::AmplifyGen3::RegionLimit), "RegionLimits"

    # The per-app breakdown for a per-app limit that apps exceed under the
    # target plan.
    member app_limits : ::Array(AWS::AmplifyGen3::AppLimit), "AppLimits"

    # The resources the target plan does not support.
    member resources : ::Array(AWS::AmplifyGen3::ViolationResource), "Resources"

    define_shape_methods
  end

  # A predefined gradual rollout schedule.
  class PresetConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The predefined gradual rollout schedule to use.
    member preset : (AWS::AmplifyGen3::RolloutPreset | ::String), "Preset", converter: AWS::AmplifyGen3::Converters::RolloutPreset, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::ProviderType, ProviderType,
    {Oidc, "OIDC", ""},
    {IamIdentityCenter, "IAM_IDENTITY_CENTER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::PublishableKeyAction, PublishableKeyAction,
    {Reuse, "REUSE", ""},
    {CreateNew, "CREATE_NEW", ""},
  )

  class PutEnvironmentVariablesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::EnvironmentVariableInput), "EnvironmentVariables", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_name="
      @app_name.inspect(io)
      io << ", environment_name="
      @environment_name.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutEnvironmentVariablesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutIdentityProviderConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the identity provider.
    member identity_provider_name : ::String, "IdentityProviderName", required: true

    # **Required.**
    # The identity provider configuration.
    member identity_provider_config : AWS::AmplifyGen3::IdentityProviderConfigRequest::Type, "IdentityProviderConfig", converter: AWS::AmplifyGen3::IdentityProviderConfigRequest, required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_name="
      @app_name.inspect(io)
      io << ", identity_provider_name="
      @identity_provider_name.inspect(io)
      io << ", identity_provider_config="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class PutIdentityProviderConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the identity provider configuration.
    member status : (AWS::AmplifyGen3::IdentityProviderStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::IdentityProviderStatus, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  # The redirect settings for a domain.
  class RedirectRouting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL to redirect requests to.
    member target_url : ::String, "TargetUrl", required: true

    # **Required.**
    # The HTTP status code to return for the redirect.
    member status_code : (AWS::AmplifyGen3::RedirectStatusCode | ::String), "StatusCode", converter: AWS::AmplifyGen3::Converters::RedirectStatusCode, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::RedirectStatusCode, RedirectStatusCode,
    {Http301, "HTTP_301", ""},
    {Http302, "HTTP_302", ""},
    {Http307, "HTTP_307", ""},
    {Http308, "HTTP_308", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::RefreshTokenStrategy, RefreshTokenStrategy,
    {OfflineAccessScope, "OFFLINE_ACCESS_SCOPE", ""},
    {NoScope, "NO_SCOPE", ""},
  )

  # A Region where the account's usage of a limit exceeds the target plan's
  # limit.
  class RegionLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The AWS Region.
    member region : ::String, "Region", required: true

    # **Required.**
    # The account's current usage in the Region.
    member current : ::Int32, "Current", required: true

    # **Required.**
    # The target plan's limit for the Region.
    member target_limit : ::Int32, "TargetLimit", required: true

    define_shape_methods
  end

  # A repository that a Git connection can access.
  class RepositorySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, required: true

    # **Required.**
    # The account that the Git connection is for. The value depends on the
    # provider:
    #
    # - For GitHub, this is the user or organization name.
    # - For GitLab, this is the user name.
    member owner : ::String, "Owner", required: true

    # **Required.**
    # The name of the repository.
    member name : ::String, "Name", required: true

    # **Required.**
    # The repository's default branch, such as main.
    member default_branch : ::String, "DefaultBranch", required: true

    # **Required.**
    # The full path of the repository in the Git provider, for example
    # my-org/my-app. GitLab paths can include subgroups, for example
    # my-group/subgroup/my-app.
    member repository_path : ::String, "RepositoryPath", required: true

    # The time when the repository last changed in the Git provider.
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The HTTPS URL for cloning the repository with Git.
    member clone_url : ::String, "CloneUrl"

    define_shape_methods
  end

  class ResetCacheRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The cache tags that identify the content to remove.
    member cache_tags : ::Array(::String), "CacheTags", required: true

    define_shape_methods
  end

  class ResetCacheResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The resource configuration for an integration.
  module ResourceConfiguration
    module Readers
      define_variant_readers(
        {as_s3, Variants::S3, AWS::AmplifyGen3::S3Configuration},
        {as_dsql, Variants::Dsql, AWS::AmplifyGen3::DsqlConfiguration},
        {as_bedrock, Variants::Bedrock, AWS::AmplifyGen3::BedrockConfiguration},
        {as_custom, Variants::Custom, AWS::AmplifyGen3::CustomConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Amazon S3 integration resource configuration.
      class S3
        getter value : AWS::AmplifyGen3::S3Configuration

        def initialize(@value : AWS::AmplifyGen3::S3Configuration)
        end

        include Readers
        override_variant_reader(as_s3, AWS::AmplifyGen3::S3Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::S3Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Aurora DSQL integration resource configuration.
      class Dsql
        getter value : AWS::AmplifyGen3::DsqlConfiguration

        def initialize(@value : AWS::AmplifyGen3::DsqlConfiguration)
        end

        include Readers
        override_variant_reader(as_dsql, AWS::AmplifyGen3::DsqlConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::DsqlConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Bedrock integration resource configuration.
      class Bedrock
        getter value : AWS::AmplifyGen3::BedrockConfiguration

        def initialize(@value : AWS::AmplifyGen3::BedrockConfiguration)
        end

        include Readers
        override_variant_reader(as_bedrock, AWS::AmplifyGen3::BedrockConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::BedrockConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The custom integration resource configuration.
      class Custom
        getter value : AWS::AmplifyGen3::CustomConfiguration

        def initialize(@value : AWS::AmplifyGen3::CustomConfiguration)
        end

        include Readers
        override_variant_reader(as_custom, AWS::AmplifyGen3::CustomConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::CustomConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::S3 | Variants::Dsql | Variants::Bedrock | Variants::Custom | Unknown

    define_variant_factories(
      {s3, S3, AWS::AmplifyGen3::S3Configuration},
      {dsql, Dsql, AWS::AmplifyGen3::DsqlConfiguration},
      {bedrock, Bedrock, AWS::AmplifyGen3::BedrockConfiguration},
      {custom, Custom, AWS::AmplifyGen3::CustomConfiguration},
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
                 when "S3"      then Variants::S3.new(pull)
                 when "Dsql"    then Variants::Dsql.new(pull)
                 when "Bedrock" then Variants::Bedrock.new(pull)
                 when "Custom"  then Variants::Custom.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceConfiguration",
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
              in Variants::S3      then "S3"
              in Variants::Dsql    then "Dsql"
              in Variants::Bedrock then "Bedrock"
              in Variants::Custom  then "Custom"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::ResourceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::ResourceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::ResourceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::ResourceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::ResourceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class RestoreBranchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the production branch of the
    # Production environment. Other branches can't be restored.
    member branch_arn : ::String, "BranchArn", required: true

    # **Required.**
    # The point in time to restore the production branch to. The time must
    # be within the window that GetRestoreWindow returns and can't be in the
    # future. Fractions of a second are ignored.
    member restore_to_time : ::Time, "RestoreToTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class RestoreBranchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the new branch that contains the
    # restored data.
    member branch_arn : ::String, "BranchArn", required: true

    define_shape_methods
  end

  # The branch that a restored branch was restored from, and the point in
  # time it was restored to.
  class RestoreSourceBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the branch that the data was restored from.
    member branch_name : ::String, "BranchName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch that the data was
    # restored from.
    member branch_arn : ::String, "BranchArn", required: true

    # **Required.**
    # The point in time that the data was restored to.
    member restore_to_time : ::Time, "RestoreToTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class ResumeBackendRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    define_shape_methods
  end

  class ResumeBackendResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the backend after the request. The status is RESUMING,
    # or PAUSING if a pause is still in progress. In that case, the resume
    # starts after the pause finishes.
    member status : (AWS::AmplifyGen3::BackendStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::BackendStatus, required: true

    define_shape_methods
  end

  class RevokeApiKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the branch that the API key belongs
    # to.
    member branch_arn : ::String, "BranchArn", required: true

    # **Required.**
    # The ID of the API key to revoke.
    member api_key_id : ::String, "ApiKeyId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApiKeyId"}

    define_shape_methods
  end

  class RevokeApiKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the API key that was revoked.
    member api_key_id : ::String, "ApiKeyId", required: true

    # **Required.**
    # The status of the API key after the request. The status is always
    # INACTIVE.
    member status : (AWS::AmplifyGen3::ApiKeyStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::ApiKeyStatus, required: true

    define_shape_methods
  end

  struct RoleNotAssumableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified IAM role cannot be assumed. Verify the role and its trust
  # policy, and try again.
  class RoleNotAssumableException < ServiceError
    json_error RoleNotAssumableExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::RolloutPreset, RolloutPreset,
    {AllAtOnce, "ALL_AT_ONCE", ""},
    {Canary10Percent5Minutes, "CANARY_10_PERCENT_5_MINUTES", ""},
    {Canary10Percent15Minutes, "CANARY_10_PERCENT_15_MINUTES", ""},
    {Canary10Percent30Minutes, "CANARY_10_PERCENT_30_MINUTES", ""},
    {Linear10PercentEvery1Minute, "LINEAR_10_PERCENT_EVERY_1_MINUTE", ""},
    {Linear10PercentEvery3Minutes, "LINEAR_10_PERCENT_EVERY_3_MINUTES", ""},
    {Linear10PercentEvery10Minutes, "LINEAR_10_PERCENT_EVERY_10_MINUTES", ""},
  )

  # A stage in a gradual rollout schedule.
  class RolloutStage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The percentage of traffic shifted to the new deployment at this stage.
    member weight : ::Int32, "Weight", required: true

    # The time at which this rollout stage takes effect. The value is in
    # ISO-8601 format.
    member effective_at : ::Time, "EffectiveAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class RotateIdentityProviderSecretRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The new client secret for the identity provider.
    member client_secret : ::String, "ClientSecret", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " app_name="
      @app_name.inspect(io)
      io << ", client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RotateIdentityProviderSecretResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The routing configuration for a domain.
  module Routing
    module Readers
      define_variant_readers(
        {as_alias_v, Variants::Alias, AWS::AmplifyGen3::AliasRouting},
        {as_redirect, Variants::Redirect, AWS::AmplifyGen3::RedirectRouting},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Routes traffic for the domain to an alias.
      class Alias
        getter value : AWS::AmplifyGen3::AliasRouting

        def initialize(@value : AWS::AmplifyGen3::AliasRouting)
        end

        include Readers
        override_variant_reader(as_alias_v, AWS::AmplifyGen3::AliasRouting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::AliasRouting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Redirects traffic for the domain to another URL.
      class Redirect
        getter value : AWS::AmplifyGen3::RedirectRouting

        def initialize(@value : AWS::AmplifyGen3::RedirectRouting)
        end

        include Readers
        override_variant_reader(as_redirect, AWS::AmplifyGen3::RedirectRouting)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::AmplifyGen3::RedirectRouting.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Alias | Variants::Redirect | Unknown

    define_variant_factories(
      {alias_v, Alias, AWS::AmplifyGen3::AliasRouting},
      {redirect, Redirect, AWS::AmplifyGen3::RedirectRouting},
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
                 when "alias"    then Variants::Alias.new(pull)
                 when "redirect" then Variants::Redirect.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Routing",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Routing",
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
              in Variants::Alias    then "alias"
              in Variants::Redirect then "redirect"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("AmplifyGen3::Routing::Unknown"))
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
        pull.read_array { arr << ::AWS::AmplifyGen3::Routing.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::AmplifyGen3::Routing.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::AmplifyGen3::Routing.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::AmplifyGen3::Routing.to_json(__v, json) } }
        end
      end
    end
  end

  # An entry that maps a portion of traffic to a deployment.
  class RoutingConfigEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the deployment that receives the traffic.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The percentage of traffic to route to the deployment.
    member weight : ::Int32, "Weight", required: true

    define_shape_methods
  end

  # The configuration for an Amazon S3 integration resource.
  class S3Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    member bucket_arn : ::String, "BucketArn", required: true

    define_shape_methods
  end

  # The Amazon S3 delivery settings for access logs.
  class S3DeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::S3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::S3DeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  # The Amazon S3 delivery settings to apply for access logs.
  class S3DeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::S3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::S3DeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket. If you specify
    # a different bucket while S3 delivery is enabled, delivery moves to
    # that bucket. Logs written during the move may be lost.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::S3DeliveryStatus, S3DeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The code of the service quota that was exceeded.
    member quota_code : ::String, "quotaCode"

    # The code of the service that the quota belongs to.
    member service_code : ::String, "serviceCode"

    define_shape_methods
  end

  # The request would exceed a service quota for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The version skew protection settings for an environment.
  class SkewProtectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the resource.
    member status : (AWS::AmplifyGen3::SkewProtectionStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::SkewProtectionStatus

    # The maximum age, in seconds, of the version skew protection cookie.
    member cookie_max_age_seconds : ::Int32, "CookieMaxAgeSeconds"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::SkewProtectionStatus, SkewProtectionStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::SourceType, SourceType,
    {SourceCode, "SOURCE_CODE", ""},
    {PrebuiltArtifact, "PREBUILT_ARTIFACT", ""},
  )

  # Summary information for a source upload.
  class SourceUploadSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the source upload.
    member source_upload_id : ::String, "SourceUploadId", required: true

    # **Required.**
    # The time at which the source upload was created. The value is in
    # ISO-8601 format.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time at which the upload expires. The value is in ISO-8601 format.
    member upload_expires_at : ::Time, "UploadExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The size of the source upload, in bytes.
    member size_in_bytes : ::Int64, "SizeInBytes", required: true

    define_shape_methods
  end

  class StartAuthorizationFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Git provider.
    member provider : (AWS::AmplifyGen3::GitProvider | ::String), "Provider", converter: AWS::AmplifyGen3::Converters::GitProvider, required: true

    # **Required.**
    # The AWS Management Console page to return to after authorization
    # completes.
    member redirect_url : ::String, "RedirectUrl", required: true

    define_shape_methods
  end

  class StartAuthorizationFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Git provider page where you sign in and grant access.
    member git_provider_authorization_url : ::String, "GitProviderAuthorizationUrl", required: true

    define_shape_methods
  end

  class StartCacheRevalidationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", required: true

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", required: true

    # **Required.**
    # The ID of the deployment.
    member deployment_id : ::String, "DeploymentId", required: true

    # **Required.**
    # The cache tags that identify the content to revalidate.
    member cache_tags : ::Array(::String), "CacheTags", required: true

    # The period, in seconds, after which the revalidated content expires.
    member expiration_period_seconds : ::Int32, "ExpirationPeriodSeconds"

    define_shape_methods
  end

  class StartCacheRevalidationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Hash(::String, ::String), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    # The code of the service quota that caused the throttling.
    member quota_code : ::String, "quotaCode"

    # The code of the service that the quota belongs to.
    member service_code : ::String, "serviceCode"

    # The number of seconds to wait before you retry the request.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # The request was denied because the request rate exceeds the allowed
  # limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccessControlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The scope that the access control configuration applies to.
    member scope : (AWS::AmplifyGen3::AccessControlScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::AccessControlScope

    # The rule that determines which users are granted access.
    member rule : AWS::AmplifyGen3::AccessControlRule::Type, "Rule", converter: AWS::AmplifyGen3::AccessControlRule

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class UpdateAccessControlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the access control configuration.
    member status : (AWS::AmplifyGen3::AccessControlStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::AccessControlStatus, required: true

    # The reason for the status.
    member status_reason : ::String, "StatusReason"

    define_shape_methods
  end

  class UpdateAliasRoutingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # **Required.**
    # The name of the alias.
    member alias_name : ::String, "AliasName", ignore_serialize: true, required: true, http: {location: :label, wire: "AliasName"}

    # **Required.**
    # The traffic routing configuration to apply to the alias.
    member routing_config : ::Array(AWS::AmplifyGen3::RoutingConfigEntry), "RoutingConfig", required: true

    # The gradual rollout settings to apply to the alias.
    member gradual_rollout_config : AWS::AmplifyGen3::GradualRolloutConfig::Type, "GradualRolloutConfig", converter: AWS::AmplifyGen3::GradualRolloutConfig

    define_shape_methods
  end

  class UpdateAliasRoutingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current state of the gradual rollout.
    member gradual_rollout_state : AWS::AmplifyGen3::GradualRolloutState, "GradualRolloutState"

    define_shape_methods
  end

  class UpdateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # The source configuration for the app.
    member source_config : AWS::AmplifyGen3::AppUpdateSourceConfigRequest::Type, "SourceConfig", converter: AWS::AmplifyGen3::AppUpdateSourceConfigRequest

    # The web hosting settings for the app.
    member web : AWS::AmplifyGen3::AppUpdateWebConfigRequest, "Web"

    # The backend settings for the app. Specify this to add a backend to an
    # app that doesn't have one. For an app that already has a backend, you
    # can change only the migrations directory. Omit this to leave the
    # backend unchanged.
    member backend : AWS::AmplifyGen3::AppBackendRequest, "Backend"

    define_shape_methods
  end

  class UpdateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateDomainAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The fully qualified domain name.
    member domain_name : ::String, "DomainName", ignore_serialize: true, required: true, http: {location: :label, wire: "DomainName"}

    # The routing configuration for the domain.
    member routing : AWS::AmplifyGen3::Routing::Type, "Routing", converter: AWS::AmplifyGen3::Routing

    define_shape_methods
  end

  class UpdateDomainAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the domain association.
    member domain_status : (AWS::AmplifyGen3::DomainAssociationStatus | ::String), "DomainStatus", converter: AWS::AmplifyGen3::Converters::DomainAssociationStatus, required: true

    define_shape_methods
  end

  class UpdateEnvironmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the app.
    member app_name : ::String, "AppName", ignore_serialize: true, required: true, http: {location: :label, wire: "AppName"}

    # **Required.**
    # The name of the environment.
    member environment_name : ::String, "EnvironmentName", ignore_serialize: true, required: true, http: {location: :label, wire: "EnvironmentName"}

    # The Amazon Resource Name (ARN) of the IAM role for the environment.
    member environment_role_arn : ::String, "EnvironmentRoleArn"

    # The permission mode for the environment's IAM role.
    member environment_role_permission_mode : (AWS::AmplifyGen3::EnvironmentRolePermissionMode | ::String), "EnvironmentRolePermissionMode", converter: AWS::AmplifyGen3::Converters::EnvironmentRolePermissionMode

    # The source configuration for the environment.
    member source_config : AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest::Type, "SourceConfig", converter: AWS::AmplifyGen3::EnvironmentUpdateSourceConfigRequest

    # A list of the environment's AWS WAF log configurations.
    member waf_log_configs : ::Array(AWS::AmplifyGen3::WafLogConfigRequest), "WafLogConfigs"

    # The gradual rollout settings.
    member gradual_rollout_config : AWS::AmplifyGen3::GradualRolloutConfig::Type, "GradualRolloutConfig", converter: AWS::AmplifyGen3::GradualRolloutConfig

    # The web hosting settings for the environment.
    member web : AWS::AmplifyGen3::EnvironmentUpdateWebConfigRequest, "Web"

    # The backend settings for the environment. You can specify Auth and
    # Database only when the app has a backend. An app without a backend can
    # specify this only to turn off backend log delivery. If you omit a
    # member, that setting is unchanged.
    member backend : AWS::AmplifyGen3::EnvironmentUpdateBackendRequest, "Backend"

    # The VPC network configuration for the environment.
    member network_config : AWS::AmplifyGen3::EnvironmentUpdateNetworkConfigRequest, "NetworkConfig"

    define_shape_methods
  end

  class UpdateEnvironmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateIntegrationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the integration.
    member integration_name : ::String, "IntegrationName", ignore_serialize: true, required: true, http: {location: :label, wire: "IntegrationName"}

    # The ID of the integration type.
    member integration_type_id : ::String, "IntegrationTypeId"

    # The resource configuration for the integration.
    member resource_configuration : AWS::AmplifyGen3::ResourceConfiguration::Type, "ResourceConfiguration", converter: AWS::AmplifyGen3::ResourceConfiguration

    # The environment variables.
    member environment_variables : ::Array(AWS::AmplifyGen3::IntegrationEnvironmentVariableInput), "EnvironmentVariables"

    # The keys of the environment variables to remove.
    member remove_environment_variable_keys : ::Array(::String), "RemoveEnvironmentVariableKeys"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " integration_name="
      @integration_name.inspect(io)
      io << ", integration_type_id="
      @integration_type_id.inspect(io)
      io << ", resource_configuration="
      @resource_configuration.inspect(io)
      io << ", environment_variables="
      io << "[REDACTED]"
      io << ", remove_environment_variable_keys="
      @remove_environment_variable_keys.inspect(io)
      io << ">"
    end
  end

  class UpdateIntegrationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateNetworkConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the network connector.
    member network_connector_name : ::String, "NetworkConnectorName", ignore_serialize: true, required: true, http: {location: :label, wire: "NetworkConnectorName"}

    # The IDs of the subnets.
    member subnet_ids : ::Array(::String), "SubnetIds"

    # The IDs of the security groups.
    member security_group_ids : ::Array(::String), "SecurityGroupIds"

    # The Amazon Resource Name (ARN) of the IAM role for the network
    # connector.
    member network_connector_role_arn : ::String, "NetworkConnectorRoleArn"

    define_shape_methods
  end

  class UpdateNetworkConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the network connector.
    member status : (AWS::AmplifyGen3::NetworkConnectorStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::NetworkConnectorStatus, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request contains invalid parameters or is otherwise malformed.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::ViolationCode, ViolationCode,
    {AppLimit, "APP_LIMIT", ""},
    {EnvironmentLimit, "ENVIRONMENT_LIMIT", ""},
    {BackendLimit, "BACKEND_LIMIT", ""},
    {BranchLimit, "BRANCH_LIMIT", ""},
    {BranchStorageLimit, "BRANCH_STORAGE_LIMIT", ""},
    {DatabaseMaxCapacityLimit, "DATABASE_MAX_CAPACITY_LIMIT", ""},
    {DatabaseBackupRetentionLimit, "DATABASE_BACKUP_RETENTION_LIMIT", ""},
    {GradualDeploy, "GRADUAL_DEPLOY", ""},
    {VpcBinding, "VPC_BINDING", ""},
    {Oidc, "OIDC", ""},
  )

  # A resource the target plan does not support.
  class ViolationResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # The Amazon CloudWatch Logs delivery settings for AWS WAF logs.
  class WafCloudWatchLogsDeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::WafCloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::WafCloudWatchLogsDeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The scope that the setting applies to.
    member scope : (AWS::AmplifyGen3::WafLogScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::WafLogScope

    # The Amazon Resource Name (ARN) of the Amazon CloudWatch Logs log
    # group.
    member log_group_arn : ::String, "LogGroupArn"

    define_shape_methods
  end

  # The Amazon CloudWatch Logs delivery settings to apply for AWS WAF logs.
  class WafCloudWatchLogsDeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::WafCloudWatchLogsDeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::WafCloudWatchLogsDeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The scope that the setting applies to.
    member scope : (AWS::AmplifyGen3::WafLogScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::WafLogScope

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::WafCloudWatchLogsDeliveryStatus, WafCloudWatchLogsDeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The AWS WAF web ACL association settings for a Gen 3 app.
  class WafConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the AWS WAF web ACL.
    member web_acl_arn : ::String, "WebAclArn"

    # The status of the AWS WAF web ACL association.
    member waf_status : (AWS::AmplifyGen3::WafStatus | ::String), "WafStatus", converter: AWS::AmplifyGen3::Converters::WafStatus

    # A human-readable explanation of the status. Present when WafStatus is
    # ASSOCIATION_FAILED or DISASSOCIATION_FAILED.
    member status_reason : ::String, "StatusReason"

    # A code that identifies the reason for the status. Present when
    # WafStatus is ASSOCIATION_FAILED or DISASSOCIATION_FAILED.
    member status_reason_code : (AWS::AmplifyGen3::WafStatusReasonCode | ::String), "StatusReasonCode", converter: AWS::AmplifyGen3::Converters::WafStatusReasonCode

    define_shape_methods
  end

  # The AWS WAF log delivery settings for an environment.
  class WafLogConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::WafCloudWatchLogsDeliveryConfig, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::WafS3DeliveryConfig, "S3Config"

    define_shape_methods
  end

  # The AWS WAF log delivery settings to apply to an environment.
  class WafLogConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon CloudWatch Logs delivery settings.
    member cloud_watch_logs_config : AWS::AmplifyGen3::WafCloudWatchLogsDeliveryConfigRequest, "CloudWatchLogsConfig"

    # The Amazon S3 delivery settings.
    member s3_config : AWS::AmplifyGen3::WafS3DeliveryConfigRequest, "S3Config"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::WafLogScope, WafLogScope,
    {AllRequests, "ALL_REQUESTS", ""},
    {BlockedOnly, "BLOCKED_ONLY", ""},
  )

  # The Amazon S3 delivery settings for AWS WAF logs.
  class WafS3DeliveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::WafS3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::WafS3DeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The scope that the setting applies to.
    member scope : (AWS::AmplifyGen3::WafLogScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::WafLogScope

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  # The Amazon S3 delivery settings to apply for AWS WAF logs.
  class WafS3DeliveryConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the resource.
    member status : (AWS::AmplifyGen3::WafS3DeliveryStatus | ::String), "Status", converter: AWS::AmplifyGen3::Converters::WafS3DeliveryStatus, required: true

    # The percentage of requests to log.
    member sampling_rate : ::Int32, "SamplingRate"

    # The scope that the setting applies to.
    member scope : (AWS::AmplifyGen3::WafLogScope | ::String), "Scope", converter: AWS::AmplifyGen3::Converters::WafLogScope

    # The Amazon Resource Name (ARN) of the Amazon S3 bucket. If you specify
    # a different bucket while S3 delivery is enabled, delivery moves to
    # that bucket. Logs written during the move may be lost.
    member bucket_arn : ::String, "BucketArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::WafS3DeliveryStatus, WafS3DeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::WafStatus, WafStatus,
    {Associating, "ASSOCIATING", ""},
    {Associated, "ASSOCIATED", ""},
    {AssociationFailed, "ASSOCIATION_FAILED", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {DisassociationFailed, "DISASSOCIATION_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::AmplifyGen3::WafStatusReasonCode, WafStatusReasonCode,
    {WebaclNotFound, "WEBACL_NOT_FOUND", ""},
    {AssociationLimitExceeded, "ASSOCIATION_LIMIT_EXCEEDED", ""},
    {FirewallUpdateTimeout, "FIREWALL_UPDATE_TIMEOUT", ""},
    {FirewallUpdateFailed, "FIREWALL_UPDATE_FAILED", ""},
    {InternalError, "INTERNAL_ERROR", ""},
  )

  # The .zip file upload information for a source upload.
  class ZipUpload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The digest of the uploaded .zip file.
    member digest : ::String, "Digest", required: true

    # **Required.**
    # The presigned URL to upload the .zip file to.
    member upload_url : ::String, "UploadUrl", required: true

    # **Required.**
    # The time at which the URL expires. The value is in ISO-8601 format.
    member url_expires_at : ::Time, "UrlExpiresAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " digest="
      @digest.inspect(io)
      io << ", upload_url="
      io << "[REDACTED]"
      io << ", url_expires_at="
      @url_expires_at.inspect(io)
      io << ">"
    end
  end

  # The .zip file upload information to use for a source upload.
  class ZipUploadRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The digest of the uploaded .zip file.
    member digest : ::String, "Digest", required: true

    define_shape_methods
  end
end
