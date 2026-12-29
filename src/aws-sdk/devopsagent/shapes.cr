require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::DevOpsAgent
  # Configuration for AWS monitor account integration, allowing AIDevOps to
  # monitor AWS resources.
  class AWSConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Role ARN to be assumed by AIDevOps to operate on behalf of customer.
    member assumable_role_arn : ::String, "assumableRoleArn", required: true

    # **Required.**
    # AWS Account Id corresponding to provided resources.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # Account Type 'monitor' for AIDevOps monitoring.
    member account_type : (AWS::DevOpsAgent::MonitorAccountType | ::String), "accountType", converter: AWS::DevOpsAgent::Converters::MonitorAccountType, required: true

    # Optional IAM role ARN to be assumed by AIDevOps for elevated directed
    # actions on behalf of the customer. Used for mutating operations gated
    # by elevatedActionsEnabled on the AgentSpace. When not provided, only
    # non-elevated directed actions are available for this AWS account.
    member agent_elevated_role_arn : ::String, "agentElevatedRoleArn"

    # Validation status of the agentElevatedRoleArn. Updated asynchronously
    # after the customer registers an elevated role. Possible values:
    # PENDING_CONFIRMATION (validation in progress), VALID (role validated),
    # INVALID (validation failed).
    member agent_elevated_role_arn_status : (AWS::DevOpsAgent::ValidationStatus | ::String), "agentElevatedRoleArnStatus", converter: AWS::DevOpsAgent::Converters::ValidationStatus

    # The Amazon Resource Name (ARN) of the Organizations service-managed
    # role that AIDevOps uses to deploy and manage resources across the
    # accounts in your Amazon Web Services Organization.
    member service_management_role_arn : ::String, "serviceManagementRoleArn"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing why access was denied.
    member message : ::String, "message"

    define_shape_methods
  end

  # Access to the requested resource is denied due to insufficient
  # permissions.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Union of service-specific details for different service types.
  module AdditionalServiceDetails
    module Readers
      define_variant_readers(
        {as_github, Variants::Github, AWS::DevOpsAgent::RegisteredGithubServiceDetails},
        {as_slack, Variants::Slack, AWS::DevOpsAgent::RegisteredSlackServiceDetails},
        {as_mcpserverdatadog, Variants::Mcpserverdatadog, AWS::DevOpsAgent::RegisteredMCPServerDetails},
        {as_mcpserver, Variants::Mcpserver, AWS::DevOpsAgent::RegisteredMCPServerDetails},
        {as_servicenow, Variants::Servicenow, AWS::DevOpsAgent::RegisteredServiceNowDetails},
        {as_gitlab, Variants::Gitlab, AWS::DevOpsAgent::RegisteredGitLabServiceDetails},
        {as_mcpserversplunk, Variants::Mcpserversplunk, AWS::DevOpsAgent::RegisteredMCPServerDetails},
        {as_mcpservernewrelic, Variants::Mcpservernewrelic, AWS::DevOpsAgent::RegisteredNewRelicDetails},
        {as_azuredevops, Variants::Azuredevops, AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails},
        {as_azureidentity, Variants::Azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails},
        {as_mcpservergrafana, Variants::Mcpservergrafana, AWS::DevOpsAgent::RegisteredGrafanaServerDetails},
        {as_pagerduty, Variants::Pagerduty, AWS::DevOpsAgent::RegisteredPagerDutyDetails},
        {as_mcpserversigv4, Variants::Mcpserversigv4, AWS::DevOpsAgent::RegisteredMCPServerSigV4Details},
        {as_remoteagent, Variants::Remoteagent, AWS::DevOpsAgent::RegisteredRemoteAgentDetails},
        {as_remoteagentsigv4, Variants::Remoteagentsigv4, AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details},
        {as_agentspace, Variants::Agentspace, AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # GitHub-specific service details.
      class Github
        getter value : AWS::DevOpsAgent::RegisteredGithubServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredGithubServiceDetails)
        end

        include Readers
        override_variant_reader(as_github, AWS::DevOpsAgent::RegisteredGithubServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredGithubServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Slack-specific service details.
      class Slack
        getter value : AWS::DevOpsAgent::RegisteredSlackServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredSlackServiceDetails)
        end

        include Readers
        override_variant_reader(as_slack, AWS::DevOpsAgent::RegisteredSlackServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredSlackServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Datadog MCP server-specific service details.
      class Mcpserverdatadog
        getter value : AWS::DevOpsAgent::RegisteredMCPServerDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredMCPServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpserverdatadog, AWS::DevOpsAgent::RegisteredMCPServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredMCPServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server-specific service details.
      class Mcpserver
        getter value : AWS::DevOpsAgent::RegisteredMCPServerDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredMCPServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpserver, AWS::DevOpsAgent::RegisteredMCPServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredMCPServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # ServiceNow-specific service details.
      class Servicenow
        getter value : AWS::DevOpsAgent::RegisteredServiceNowDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredServiceNowDetails)
        end

        include Readers
        override_variant_reader(as_servicenow, AWS::DevOpsAgent::RegisteredServiceNowDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredServiceNowDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # GitLab-specific service details.
      class Gitlab
        getter value : AWS::DevOpsAgent::RegisteredGitLabServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredGitLabServiceDetails)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::DevOpsAgent::RegisteredGitLabServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredGitLabServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Splunk MCP server-specific service details.
      class Mcpserversplunk
        getter value : AWS::DevOpsAgent::RegisteredMCPServerDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredMCPServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpserversplunk, AWS::DevOpsAgent::RegisteredMCPServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredMCPServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # New Relic MCP server-specific service details.
      class Mcpservernewrelic
        getter value : AWS::DevOpsAgent::RegisteredNewRelicDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredNewRelicDetails)
        end

        include Readers
        override_variant_reader(as_mcpservernewrelic, AWS::DevOpsAgent::RegisteredNewRelicDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredNewRelicDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azure DevOps specific service details.
      class Azuredevops
        getter value : AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails)
        end

        include Readers
        override_variant_reader(as_azuredevops, AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azure identity details for services using Azure authentication.
      class Azureidentity
        getter value : AWS::DevOpsAgent::RegisteredAzureIdentityDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredAzureIdentityDetails)
        end

        include Readers
        override_variant_reader(as_azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredAzureIdentityDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Grafana MCP server-specific service details.
      class Mcpservergrafana
        getter value : AWS::DevOpsAgent::RegisteredGrafanaServerDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredGrafanaServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpservergrafana, AWS::DevOpsAgent::RegisteredGrafanaServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredGrafanaServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Pagerduty service details.
      class Pagerduty
        getter value : AWS::DevOpsAgent::RegisteredPagerDutyDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredPagerDutyDetails)
        end

        include Readers
        override_variant_reader(as_pagerduty, AWS::DevOpsAgent::RegisteredPagerDutyDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredPagerDutyDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # SigV4-authenticated MCP server-specific service details.
      class Mcpserversigv4
        getter value : AWS::DevOpsAgent::RegisteredMCPServerSigV4Details

        def initialize(@value : AWS::DevOpsAgent::RegisteredMCPServerSigV4Details)
        end

        include Readers
        override_variant_reader(as_mcpserversigv4, AWS::DevOpsAgent::RegisteredMCPServerSigV4Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredMCPServerSigV4Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent-specific service details (token-based auth).
      class Remoteagent
        getter value : AWS::DevOpsAgent::RegisteredRemoteAgentDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredRemoteAgentDetails)
        end

        include Readers
        override_variant_reader(as_remoteagent, AWS::DevOpsAgent::RegisteredRemoteAgentDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredRemoteAgentDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent-specific service details (SigV4 auth).
      class Remoteagentsigv4
        getter value : AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details

        def initialize(@value : AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details)
        end

        include Readers
        override_variant_reader(as_remoteagentsigv4, AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The registered AgentSpace service details. This member is present when
      # the associated or registered service is of type AgentSpace.
      class Agentspace
        getter value : AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails)
        end

        include Readers
        override_variant_reader(as_agentspace, AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Github | Variants::Slack | Variants::Mcpserverdatadog | Variants::Mcpserver | Variants::Servicenow | Variants::Gitlab | Variants::Mcpserversplunk | Variants::Mcpservernewrelic | Variants::Azuredevops | Variants::Azureidentity | Variants::Mcpservergrafana | Variants::Pagerduty | Variants::Mcpserversigv4 | Variants::Remoteagent | Variants::Remoteagentsigv4 | Variants::Agentspace | Unknown

    define_variant_factories(
      {github, Github, AWS::DevOpsAgent::RegisteredGithubServiceDetails},
      {slack, Slack, AWS::DevOpsAgent::RegisteredSlackServiceDetails},
      {mcpserverdatadog, Mcpserverdatadog, AWS::DevOpsAgent::RegisteredMCPServerDetails},
      {mcpserver, Mcpserver, AWS::DevOpsAgent::RegisteredMCPServerDetails},
      {servicenow, Servicenow, AWS::DevOpsAgent::RegisteredServiceNowDetails},
      {gitlab, Gitlab, AWS::DevOpsAgent::RegisteredGitLabServiceDetails},
      {mcpserversplunk, Mcpserversplunk, AWS::DevOpsAgent::RegisteredMCPServerDetails},
      {mcpservernewrelic, Mcpservernewrelic, AWS::DevOpsAgent::RegisteredNewRelicDetails},
      {azuredevops, Azuredevops, AWS::DevOpsAgent::RegisteredAzureDevOpsServiceDetails},
      {azureidentity, Azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails},
      {mcpservergrafana, Mcpservergrafana, AWS::DevOpsAgent::RegisteredGrafanaServerDetails},
      {pagerduty, Pagerduty, AWS::DevOpsAgent::RegisteredPagerDutyDetails},
      {mcpserversigv4, Mcpserversigv4, AWS::DevOpsAgent::RegisteredMCPServerSigV4Details},
      {remoteagent, Remoteagent, AWS::DevOpsAgent::RegisteredRemoteAgentDetails},
      {remoteagentsigv4, Remoteagentsigv4, AWS::DevOpsAgent::RegisteredRemoteAgentSigV4Details},
      {agentspace, Agentspace, AWS::DevOpsAgent::RegisteredAgentSpaceServiceDetails},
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
                 when "github"            then Variants::Github.new(pull)
                 when "slack"             then Variants::Slack.new(pull)
                 when "mcpserverdatadog"  then Variants::Mcpserverdatadog.new(pull)
                 when "mcpserver"         then Variants::Mcpserver.new(pull)
                 when "servicenow"        then Variants::Servicenow.new(pull)
                 when "gitlab"            then Variants::Gitlab.new(pull)
                 when "mcpserversplunk"   then Variants::Mcpserversplunk.new(pull)
                 when "mcpservernewrelic" then Variants::Mcpservernewrelic.new(pull)
                 when "azuredevops"       then Variants::Azuredevops.new(pull)
                 when "azureidentity"     then Variants::Azureidentity.new(pull)
                 when "mcpservergrafana"  then Variants::Mcpservergrafana.new(pull)
                 when "pagerduty"         then Variants::Pagerduty.new(pull)
                 when "mcpserversigv4"    then Variants::Mcpserversigv4.new(pull)
                 when "remoteagent"       then Variants::Remoteagent.new(pull)
                 when "remoteagentsigv4"  then Variants::Remoteagentsigv4.new(pull)
                 when "agentspace"        then Variants::Agentspace.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AdditionalServiceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AdditionalServiceDetails",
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
              in Variants::Github            then "github"
              in Variants::Slack             then "slack"
              in Variants::Mcpserverdatadog  then "mcpserverdatadog"
              in Variants::Mcpserver         then "mcpserver"
              in Variants::Servicenow        then "servicenow"
              in Variants::Gitlab            then "gitlab"
              in Variants::Mcpserversplunk   then "mcpserversplunk"
              in Variants::Mcpservernewrelic then "mcpservernewrelic"
              in Variants::Azuredevops       then "azuredevops"
              in Variants::Azureidentity     then "azureidentity"
              in Variants::Mcpservergrafana  then "mcpservergrafana"
              in Variants::Pagerduty         then "pagerduty"
              in Variants::Mcpserversigv4    then "mcpserversigv4"
              in Variants::Remoteagent       then "remoteagent"
              in Variants::Remoteagentsigv4  then "remoteagentsigv4"
              in Variants::Agentspace        then "agentspace"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::AdditionalServiceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::AdditionalServiceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::AdditionalServiceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::AdditionalServiceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::AdditionalServiceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Additional steps required to complete service registration.
  module AdditionalServiceRegistrationStep
    module Readers
      define_variant_readers(
        {as_oauth, Variants::Oauth, AWS::DevOpsAgent::OAuthAdditionalStepDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # OAuth authorization step required.
      class Oauth
        getter value : AWS::DevOpsAgent::OAuthAdditionalStepDetails

        def initialize(@value : AWS::DevOpsAgent::OAuthAdditionalStepDetails)
        end

        include Readers
        override_variant_reader(as_oauth, AWS::DevOpsAgent::OAuthAdditionalStepDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::OAuthAdditionalStepDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Oauth | Unknown

    define_variant_factories(
      {oauth, Oauth, AWS::DevOpsAgent::OAuthAdditionalStepDetails},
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
                 when "oauth" then Variants::Oauth.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AdditionalServiceRegistrationStep",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AdditionalServiceRegistrationStep",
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
              in Variants::Oauth then "oauth"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::AdditionalServiceRegistrationStep::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::AdditionalServiceRegistrationStep.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::AdditionalServiceRegistrationStep.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::AdditionalServiceRegistrationStep.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::AdditionalServiceRegistrationStep.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a complete AgentSpace with all its properties, timestamps,
  # encryption settings, and unique identifier.
  class AgentSpace
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the AgentSpace.
    member name : ::String, "name", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The description of the AgentSpace.
    member description : ::String, "description"

    # The locale for the AgentSpace, which determines the language used in
    # agent responses.
    member locale : ::String, "locale"

    # The ARN of the AWS Key Management Service (AWS KMS) customer managed
    # key that's used to encrypt resources.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The preferences configured on the agent space. Preferences that are
    # not set take their default values.
    member preferences : ::Hash((AWS::DevOpsAgent::AgentSpacePreferenceKey | ::String), ::Bool), "preferences", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::AgentSpacePreferenceKey, AWS::JSON::IdentityConverter(::Bool))

    # The Amazon Web Services source mode for the AgentSpace, indicating
    # whether its Amazon Web Services source configuration targets an
    # individual Amazon Web Services account or an Amazon Web Services
    # Organization.
    member aws_source_mode : (AWS::DevOpsAgent::AwsSourceMode | ::String), "awsSourceMode", converter: AWS::DevOpsAgent::Converters::AwsSourceMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", agent_space_id="
      @agent_space_id.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", locale="
      @locale.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", preferences="
      @preferences.inspect(io)
      io << ", aws_source_mode="
      @aws_source_mode.inspect(io)
      io << ">"
    end
  end

  # Configuration for linking this AgentSpace to another AgentSpace. Specify
  # the target AgentSpace and the type of relationship to establish.
  class AgentSpaceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the target AgentSpace resource to
    # associate.
    member target_agent_space_arn : ::String, "targetAgentSpaceArn", required: true

    # **Required.**
    # The type of relationship to establish with the target AgentSpace.
    member relationship_type : (AWS::DevOpsAgent::AgentSpaceRelationshipType | ::String), "relationshipType", converter: AWS::DevOpsAgent::Converters::AgentSpaceRelationshipType, required: true

    # The name of the target AgentSpace resource.
    member target_agent_space_name : ::String, "targetAgentSpaceName"

    # The description of the target AgentSpace resource.
    member target_agent_space_description : ::String, "targetAgentSpaceDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_agent_space_arn="
      @target_agent_space_arn.inspect(io)
      io << ", relationship_type="
      @relationship_type.inspect(io)
      io << ", target_agent_space_name="
      @target_agent_space_name.inspect(io)
      io << ", target_agent_space_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The key of a preference that can be configured on an agent space. The
  # `elevatedActionsEnabled` key controls whether elevated directed actions
  # are permitted in the agent space. Elevated directed actions are mutating
  # operations that also require per-action operator approval, and default
  # to `false` when not set.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::AgentSpacePreferenceKey, AgentSpacePreferenceKey,
    {ElevatedActionsEnabled, "elevatedActionsEnabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::AgentSpaceRelationshipType, AgentSpaceRelationshipType,
    {Lead, "lead", ""},
    {Member, "member", ""},
    {Dependency, "dependency", ""},
    {Consumer, "consumer", ""},
  )

  # Contains the service details for an AgentSpace integration, including
  # the role that AWS Ops Agent assumes as this AgentSpace's identity when
  # it calls linked AgentSpaces.
  class AgentSpaceServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that AWS Ops Agent
    # assumes as this AgentSpace's identity when it calls linked
    # AgentSpaces.
    member assumable_role_arn : ::String, "assumableRoleArn", required: true

    define_shape_methods
  end

  # An approval decision supplied when resuming a paused agent execution.
  # When an agent execution pauses to request approval for an elevated
  # action, SendMessage streams an approval request carrying interrupt
  # identifiers. This structure carries the decision back to the service —
  # which paused tool invocation is being resumed, the opaque interrupt
  # identifier that resumes it, the identifier of the approval request being
  # resolved, optional display text of the control the user chose, and the
  # action taken (APPROVED or REJECTED) — so the service can resume the
  # paused execution. All members are optional on the wire; service-side
  # validation is applied against the populated subset.
  class ApprovalAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Identifier of the specific paused tool invocation that requested
    # approval. Correlates the approval decision back to the paused
    # invocation.
    member tool_use_id : ::String, "toolUseId"

    # An opaque resume identifier issued by the service when an agent
    # execution pauses for approval. Provide it when resuming so the service
    # can resume the correct paused execution.
    member interrupt_id : ::String, "interruptId"

    # Identifier of the approval request being resolved.
    member approval_id : ::String, "approvalId"

    # Optional display text of the UI control the user chose (for example,
    # "Approve Exact", "Approve Broader", or "Reject"), provided as
    # auxiliary decision context.
    member button_text : ::String, "buttonText"

    # The action taken on the approval request — APPROVED or REJECTED.
    member action : (AWS::DevOpsAgent::ApprovalActionType | ::String), "action", converter: AWS::DevOpsAgent::Converters::ApprovalActionType

    define_shape_methods
  end

  # The action to take on an approval request — APPROVED or REJECTED.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ApprovalActionType, ApprovalActionType,
    {Approved, "APPROVED", "The agent's tool invocation is approved; finalPattern and ttlSeconds carry\nthe finalized scope and lifetime."},
    {Rejected, "REJECTED", "The agent's tool invocation is rejected; reason optionally carries a\nfree-text rationale."},
  )

  # Tool-invocation pattern primitive used to express both an
  # agent-requested approval and a finalized approval. The primitive is
  # uniform across AWS and third-party tools: a tool identifier plus a map
  # of argument pins that narrow which invocations the pattern matches.
  class ApprovalPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Identifier of the tool the pattern applies to (e.g. `use_aws` for AWS
    # actions, or a third-party tool name).
    member tool : ::String, "tool", required: true

    # **Required.**
    # Argument constraints that narrow which tool invocations the pattern
    # matches. For AWS tools, the map must include `operation` (the IAM
    # action, e.g. `ec2:AuthorizeSecurityGroupIngress`) and `resource_arn`
    # (the resource ARN or ARN glob); additional narrowing arguments go in
    # further pin keys. The same `{tool, argumentPins}` shape is used
    # uniformly for AWS and third-party tools, with tool-specific keys for
    # third-party tools. Requests whose argument pins are collectively too
    # large are rejected with a ValidationException.
    member argument_pins : ::Hash(::String, ::String), "argumentPins", required: true

    define_shape_methods
  end

  # Lifecycle status of an approval request, distinct from the action verb.
  # State machine: PENDING (awaiting a decision) -> APPROVED (the action was
  # APPROVED; redeemable until revoked or fully redeemed) or REJECTED (the
  # action was REJECTED; terminal). APPROVED -> REDEEMED (consumed by a
  # credential mint at least once; non-single-use approvals stay
  # re-redeemable until expiry) or REVOKED (administratively invalidated;
  # terminal).
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ApprovalStatus, ApprovalStatus,
    {Pending, "PENDING", "The approval request is awaiting a decision."},
    {Approved, "APPROVED", "The action was APPROVED; the approval request is live and may be redeemed\nvia a credential mint until it is revoked or fully redeemed."},
    {Rejected, "REJECTED", "The action was REJECTED; no further redemption is possible."},
    {Revoked, "REVOKED", "The approval was administratively invalidated; no further redemption is\npossible."},
    {Redeemed, "REDEEMED", "The approval was consumed by a credential mint at least once.\nNon-single-use approvals stay re-redeemable until expiry; single-use\napprovals are terminal."},
  )

  # Represents an asset in an agent space, including its identifier, type,
  # metadata, version, and timestamps.
  class Asset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this asset
    member asset_id : ::String, "assetId", required: true

    # **Required.**
    # The type of this asset
    member asset_type : ::String, "assetType", required: true

    # **Required.**
    # The metadata for this asset
    member metadata : ::AWS::Document, "metadata", required: true

    # **Required.**
    # The version number of this asset
    member version : ::Int32, "version", required: true

    # **Required.**
    # Timestamp when this asset was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this asset was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Content for an asset: a single file, a zip bundle, or a source URL to
  # import from
  module AssetContent
    module Readers
      define_variant_readers(
        {as_file, Variants::File, AWS::DevOpsAgent::AssetFileContent},
        {as_zip, Variants::Zip, AWS::DevOpsAgent::AssetZipContent},
        {as_source_url, Variants::SourceUrl, AWS::DevOpsAgent::AssetSourceUrlContent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single file with path and content
      class File
        getter value : AWS::DevOpsAgent::AssetFileContent

        def initialize(@value : AWS::DevOpsAgent::AssetFileContent)
        end

        include Readers
        override_variant_reader(as_file, AWS::DevOpsAgent::AssetFileContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AssetFileContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A zip file containing multiple files
      class Zip
        getter value : AWS::DevOpsAgent::AssetZipContent

        def initialize(@value : AWS::DevOpsAgent::AssetZipContent)
        end

        include Readers
        override_variant_reader(as_zip, AWS::DevOpsAgent::AssetZipContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AssetZipContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A source URL to import asset content from
      class SourceUrl
        getter value : AWS::DevOpsAgent::AssetSourceUrlContent

        def initialize(@value : AWS::DevOpsAgent::AssetSourceUrlContent)
        end

        include Readers
        override_variant_reader(as_source_url, AWS::DevOpsAgent::AssetSourceUrlContent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AssetSourceUrlContent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::File | Variants::Zip | Variants::SourceUrl | Unknown

    define_variant_factories(
      {file, File, AWS::DevOpsAgent::AssetFileContent},
      {zip, Zip, AWS::DevOpsAgent::AssetZipContent},
      {source_url, SourceUrl, AWS::DevOpsAgent::AssetSourceUrlContent},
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
                 when "file"      then Variants::File.new(pull)
                 when "zip"       then Variants::Zip.new(pull)
                 when "sourceUrl" then Variants::SourceUrl.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssetContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssetContent",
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
              in Variants::File      then "file"
              in Variants::Zip       then "zip"
              in Variants::SourceUrl then "sourceUrl"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::AssetContent::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::AssetContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::AssetContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::AssetContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::AssetContent.to_json(__v, json) } }
        end
      end
    end
  end

  # Represents a single file within an asset, including its path, content,
  # version, and timestamps.
  class AssetFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of this file within the asset
    member path : ::String, "path", required: true

    # **Required.**
    # The content of this file
    member content : AWS::DevOpsAgent::AssetFileBody::Type, "content", converter: AWS::DevOpsAgent::AssetFileBody, required: true

    # **Required.**
    # The asset version this file belongs to
    member version : ::Int32, "version", required: true

    # **Required.**
    # Timestamp when this file was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this file was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metadata for this file
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  # Content of an individual asset file
  module AssetFileBody
    module Readers
      define_variant_readers(
        {as_bytes, Variants::Bytes_, ::Bytes},
        {as_text, Variants::Text, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      class Bytes_
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_bytes, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Bytes_ | Variants::Text | Unknown

    define_variant_factories(
      {bytes, Bytes_, ::Bytes},
      {text, Text, ::String},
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
                 when "bytes" then Variants::Bytes_.new(pull)
                 when "text"  then Variants::Text.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssetFileBody",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssetFileBody",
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
              in Variants::Bytes_ then "bytes"
              in Variants::Text   then "text"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::AssetFileBody::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::AssetFileBody.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::AssetFileBody.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::AssetFileBody.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::AssetFileBody.to_json(__v, json) } }
        end
      end
    end
  end

  # A single file with path and content
  class AssetFileContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The path of the file within the asset
    member path : ::String, "path", required: true

    # **Required.**
    # The file content
    member body : AWS::DevOpsAgent::AssetFileBody::Type, "body", converter: AWS::DevOpsAgent::AssetFileBody, required: true

    # Optional metadata for this file
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  # Summary of a file within an asset, including its path, version, and
  # timestamps.
  class AssetFileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of this file within the asset
    member path : ::String, "path", required: true

    # **Required.**
    # The asset version this file belongs to
    member version : ::Int32, "version", required: true

    # **Required.**
    # Timestamp when this file was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this file was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The metadata for this file
    member metadata : ::AWS::Document, "metadata"

    define_shape_methods
  end

  # Content for an asset sourced from an external URL.
  class AssetSourceUrlContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The source URL to import asset content from.
    member url : ::String, "url", required: true

    define_shape_methods
  end

  # Summary of an asset type, including its identifier and description.
  class AssetTypeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset type identifier
    member asset_type : ::String, "assetType", required: true

    # **Required.**
    # A description of the asset type
    member description : ::String, "description", required: true

    define_shape_methods
  end

  # Metadata for a single version of an asset, including the version number
  # and timestamps.
  class AssetVersionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version number of this asset
    member version : ::Int32, "version", required: true

    # **Required.**
    # Timestamp when this asset version was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this asset version was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # A zip file containing asset files
  class AssetZipContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The zip file bytes
    member zip_file : ::Bytes, "zipFile", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  # A block of content in an assistant message.
  module AssistantMessageBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_tool_use, Variants::ToolUse, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text content from the assistant.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tool use request from the assistant.
      class ToolUse
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_tool_use, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolUse | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {tool_use, ToolUse, ::AWS::Document},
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
                 when "text"    then Variants::Text.new(pull)
                 when "toolUse" then Variants::ToolUse.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssistantMessageBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssistantMessageBlock",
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
              in Variants::Text    then "text"
              in Variants::ToolUse then "toolUse"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::AssistantMessageBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::AssistantMessageBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::AssistantMessageBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::AssistantMessageBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::AssistantMessageBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Input for creating a new service association within an AgentSpace.
  class AssociateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the service.
    member service_id : ::String, "serviceId", required: true

    # **Required.**
    # The configuration that directs how AgentSpace interacts with the given
    # service.
    member configuration : AWS::DevOpsAgent::ServiceConfiguration::Type, "configuration", converter: AWS::DevOpsAgent::ServiceConfiguration, required: true

    # Enabled capabilities for this association.
    member capabilities : ::Hash((AWS::DevOpsAgent::CapabilityType | ::String), AWS::DevOpsAgent::CapabilityConfiguration), "capabilities", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::CapabilityType, AWS::JSON::IdentityConverter(AWS::DevOpsAgent::CapabilityConfiguration))

    # The notification policy to set on the new association. If you omit it,
    # the association receives every notification.
    member notification_policy : AWS::DevOpsAgent::NotificationPolicy, "notificationPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", notification_policy="
      @notification_policy.inspect(io)
      io << ">"
    end
  end

  # Output containing the newly created association and optional webhook
  # configuration.
  class AssociateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member association : AWS::DevOpsAgent::Association, "association", required: true

    # Generic webhook configuration
    member webhook : AWS::DevOpsAgent::GenericWebhook, "webhook"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association="
      io << "[REDACTED]"
      io << ", webhook="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents a service association within an AgentSpace, defining how the
  # agent interacts with external services.
  class Association
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The timestamp when the resource was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the resource was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the given association.
    member association_id : ::String, "associationId", required: true

    # **Required.**
    # The identifier for associated service
    member service_id : ::String, "serviceId", required: true

    # **Required.**
    # The configuration that directs how AgentSpace interacts with the given
    # service.
    member configuration : AWS::DevOpsAgent::ServiceConfiguration::Type, "configuration", converter: AWS::DevOpsAgent::ServiceConfiguration, required: true

    # Validation status
    member status : (AWS::DevOpsAgent::ValidationStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::ValidationStatus

    # Enabled capabilities for this association.
    member capabilities : ::Hash((AWS::DevOpsAgent::CapabilityType | ::String), AWS::DevOpsAgent::CapabilityConfiguration), "capabilities", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::CapabilityType, AWS::JSON::IdentityConverter(AWS::DevOpsAgent::CapabilityConfiguration))

    # The notification policy stored on the association, if it has one.
    member notification_policy : AWS::DevOpsAgent::NotificationPolicy, "notificationPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", association_id="
      @association_id.inspect(io)
      io << ", service_id="
      @service_id.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", notification_policy="
      @notification_policy.inspect(io)
      io << ">"
    end
  end

  # Authentication flow type for operator app.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::AuthFlow, AuthFlow,
    {Iam, "iam", "IAM-based authentication flow"},
    {Idc, "idc", "Identity Center (IdC) authentication flow"},
    {Idp, "idp", "Identity Provider (IdP) authentication flow"},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::AwsSourceMode, AwsSourceMode,
    {Standalone, "standalone", ""},
    {Organization, "organization", ""},
  )

  # Configuration for Azure subscription integration.
  class AzureConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Azure subscription ID corresponding to provided resources.
    member subscription_id : ::String, "subscriptionId", required: true

    define_shape_methods
  end

  # Configuration for Azure DevOps project integration.
  class AzureDevOpsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Azure DevOps organization name.
    member organization_name : ::String, "organizationName", required: true

    # **Required.**
    # Azure DevOps project ID.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # Azure DevOps project name.
    member project_name : ::String, "projectName", required: true

    define_shape_methods
  end

  # Capability configuration for the AWS Ops Agent.
  class CapabilityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether the capability is enabled.
    member enabled : ::Bool, "enabled"

    # Optional trigger filter groups. Evaluated only when enabled=true;
    # retained while the capability is disabled, so re-enabling restores the
    # prior trigger behavior.
    member trigger_filter_groups : ::Array(AWS::DevOpsAgent::TriggerFilterGroup), "triggerFilterGroups"

    define_shape_methods
  end

  # AWS Ops Agent capability types representing the set of automated
  # capabilities that can be enabled per association.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::CapabilityType, CapabilityType,
    {ReleaseReadinessReview, "RELEASE_READINESS_REVIEW", "Release readiness review auto-trigger capability."},
    {ReleaseReadinessReviewAutomatedTesting, "RELEASE_READINESS_REVIEW_AUTOMATED_TESTING", "Release readiness review automated testing capability."},
    {CodeChangeRiskAnalysis, "CODE_CHANGE_RISK_ANALYSIS", ""},
    {CodeChangeRiskAnalysisAutomatedTesting, "CODE_CHANGE_RISK_ANALYSIS_AUTOMATED_TESTING", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ChatArchiveStatus, ChatArchiveStatus,
    {Active, "ACTIVE", ""},
    {Archived, "ARCHIVED", ""},
  )

  # A single chat execution summary
  class ChatExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the execution
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # Timestamp when the chat was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Timestamp when the chat was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Summary or title of the chat
    member summary : ::String, "summary"

    # Indicates whether the chat execution is archived or active.
    member archive_status : (AWS::DevOpsAgent::ChatArchiveStatus | ::String), "archiveStatus", converter: AWS::DevOpsAgent::Converters::ChatArchiveStatus

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing the conflict.
    member message : ::String, "message"

    # A machine-readable reason code that explains why the request
    # conflicted with the current state of the resource. For example,
    # `CHAT_ARCHIVED` indicates that the request acted on a chat that is
    # archived. This field is absent when no specific reason applies.
    member reason : (AWS::DevOpsAgent::ConflictExceptionReason | ::String), "reason", converter: AWS::DevOpsAgent::Converters::ConflictExceptionReason

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ConflictExceptionReason, ConflictExceptionReason,
    {ChatArchived, "CHAT_ARCHIVED", ""},
  )

  struct ContentSizeExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when the content size exceeds the allowed
  # limit.
  class ContentSizeExceededException < ServiceError
    json_error ContentSizeExceededExceptionPayload, message: message, message_key: "message"
  end

  # Input for creating a new AgentSpace.
  class CreateAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the AgentSpace.
    member name : ::String, "name", required: true

    # The description of the AgentSpace.
    member description : ::String, "description"

    # The locale for the AgentSpace, which determines the language used in
    # agent responses.
    member locale : ::String, "locale"

    # The ARN of the AWS Key Management Service (AWS KMS) customer managed
    # key that's used to encrypt resources.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Client-provided token to ensure request idempotency. When the same
    # token is provided in subsequent calls, the same response is returned
    # within a 8-hour window.
    member client_token : ::String, "clientToken"

    # Tags to add to the AgentSpace at creation time.
    member tags : ::Hash(::String, ::String), "tags"

    # The preferences to configure on the agent space. Preferences not
    # provided take their default values.
    member preferences : ::Hash((AWS::DevOpsAgent::AgentSpacePreferenceKey | ::String), ::Bool), "preferences", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::AgentSpacePreferenceKey, AWS::JSON::IdentityConverter(::Bool))

    # Specifies whether the AgentSpace's Amazon Web Services source
    # configuration targets an individual Amazon Web Services account or an
    # Amazon Web Services Organization.
    member aws_source_mode : (AWS::DevOpsAgent::AwsSourceMode | ::String), "awsSourceMode", converter: AWS::DevOpsAgent::Converters::AwsSourceMode

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", locale="
      @locale.inspect(io)
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", preferences="
      @preferences.inspect(io)
      io << ", aws_source_mode="
      @aws_source_mode.inspect(io)
      io << ">"
    end
  end

  # Output containing the newly created AgentSpace.
  class CreateAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member agent_space : AWS::DevOpsAgent::AgentSpace, "agentSpace", required: true

    # Tags associated with the created AgentSpace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Request structure for creating an asset file
  class CreateAssetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset to create the file in
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The path of the file within the asset
    member path : ::String, "path", ignore_serialize: true, required: true, http: {location: :label, wire: "path"}

    # **Required.**
    # The content of the file to create
    member content : AWS::DevOpsAgent::AssetFileBody::Type, "content", converter: AWS::DevOpsAgent::AssetFileBody, required: true

    # Optional metadata describing this file
    member metadata : ::AWS::Document, "metadata"

    # A unique, case-sensitive identifier used for idempotent asset file
    # creation
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating an asset file
  class CreateAssetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset file object
    member file : AWS::DevOpsAgent::AssetFile, "file", required: true

    define_shape_methods
  end

  # Request structure for creating a new asset
  class CreateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space where the asset will be
    # created
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The type of asset to create
    member asset_type : ::String, "assetType", required: true

    # The metadata describing this asset
    member metadata : ::AWS::Document, "metadata"

    # **Required.**
    # The content for the asset. Provide a single file, a zip bundle, or a
    # sourceUrl to import from an external source.
    member content : AWS::DevOpsAgent::AssetContent::Type, "content", converter: AWS::DevOpsAgent::AssetContent, required: true

    # A unique, case-sensitive identifier used for idempotent asset creation
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating a new asset
  class CreateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset object
    member asset : AWS::DevOpsAgent::Asset, "asset", required: true

    define_shape_methods
  end

  # Request structure for creating a new backlog task
  class CreateBacklogTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space where the task will be
    # created
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Optional reference information for the task
    member reference : AWS::DevOpsAgent::ReferenceInput, "reference"

    # **Required.**
    # The type of task being created
    member task_type : (AWS::DevOpsAgent::TaskType | ::String), "taskType", converter: AWS::DevOpsAgent::Converters::TaskType, required: true

    # **Required.**
    # The title of the backlog task
    member title : ::String, "title", required: true

    # Optional detailed description of the task
    member description : ::String, "description"

    # **Required.**
    # The priority level of the task
    member priority : (AWS::DevOpsAgent::Priority | ::String), "priority", converter: AWS::DevOpsAgent::Converters::Priority, required: true

    # Client-provided token for idempotent operations
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure containing the created backlog task
  class CreateBacklogTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The newly created task object
    member task : AWS::DevOpsAgent::Task, "task", required: true

    define_shape_methods
  end

  # Request structure for creating a new chat
  class CreateChatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space where the chat will be
    # created.
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Deprecated since 2026-04-15.** userId is managed by the service and
    # should not be provided by the caller
    #
    # The user identifier for the chat. This field is deprecated and will be
    # ignored — the service resolves user identity from the authenticated
    # session.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # The authentication type of the user
    member user_type : (AWS::DevOpsAgent::UserType | ::String), "userType", converter: AWS::DevOpsAgent::Converters::UserType, ignore_serialize: true, http: {location: :query, wire: "userType"}

    define_shape_methods
  end

  # Response structure for creating a new chat
  class CreateChatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the created execution
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # Timestamp when the chat was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for creating a new Private Connection.
  class CreatePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Unique name for this Private Connection within the account.
    member name : ::String, "name", required: true

    # **Required.**
    # Private Connection mode configuration.
    member mode : AWS::DevOpsAgent::PrivateConnectionMode::Type, "mode", converter: AWS::DevOpsAgent::PrivateConnectionMode, required: true

    # Tags to add to the Private Connection at creation time.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Output containing the newly created Private Connection summary.
  class CreatePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the Private Connection.
    member type_ : (AWS::DevOpsAgent::PrivateConnectionType | ::String), "type", converter: AWS::DevOpsAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The status of the Private Connection.
    member status : (AWS::DevOpsAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::PrivateConnectionStatus, required: true

    # The service-managed Resource Gateway ARN. Only present for
    # service-managed Private Connections.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # IP address or DNS name of the target resource. Only present for
    # service-managed Private Connections.
    member host_address : ::String, "hostAddress"

    # VPC identifier of the service-managed Resource Gateway. Only present
    # for service-managed Private Connections.
    member vpc_id : ::String, "vpcId"

    # The Resource Configuration ARN. Only present for self-managed Private
    # Connections.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The expiry time of the certificate associated with the Private
    # Connection. Only present when a certificate is associated.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # DNS resolution mode for the Private Connection's resource gateway.
    member dns_resolution : (AWS::DevOpsAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::DevOpsAgent::Converters::ResourceConfigDnsResolution

    # Message describing the reason for a failed Private Connection
    # creation, if applicable.
    member failure_message : ::String, "failureMessage"

    # Tags associated with the created Private Connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Request structure for creating a new Trigger
  class CreateTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space where the Trigger will be
    # created
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # How the new Trigger fires
    member type_ : ::String, "type", required: true

    # **Required.**
    # The condition that fires the new Trigger
    member condition : AWS::DevOpsAgent::TriggerCondition::Type, "condition", converter: AWS::DevOpsAgent::TriggerCondition, required: true

    # **Required.**
    # The action the new Trigger performs when it fires
    member action : ::AWS::Document, "action", required: true

    # The initial status of the Trigger
    member status : ::String, "status"

    # A unique, case-sensitive identifier used for idempotent Trigger
    # creation
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for creating a new Trigger
  class CreateTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Trigger object
    member trigger : AWS::DevOpsAgent::Trigger, "trigger", required: true

    define_shape_methods
  end

  # Cron or rate schedule. Trigger-created custom-agent schedules use an
  # EventBridge flexible window of up to 30 minutes for load distribution.
  class CronSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # EventBridge cron or rate expression that anchors the flexible window
    member expression : ::String, "expression", required: true

    define_shape_methods
  end

  # Daily recurrence
  class DailyRecurrence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Authorization configuration for Datadog MCP server (uses authorization
  # discovery only).
  module DatadogAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_authorization_discovery, Variants::AuthorizationDiscovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Datadog MCP server authorization discovery configuration.
      class AuthorizationDiscovery
        getter value : AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig)
        end

        include Readers
        override_variant_reader(as_authorization_discovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::AuthorizationDiscovery | Unknown

    define_variant_factories(
      {authorization_discovery, AuthorizationDiscovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig},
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
                 when "authorizationDiscovery" then Variants::AuthorizationDiscovery.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DatadogAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DatadogAuthorizationConfig",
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
              in Variants::AuthorizationDiscovery then "authorizationDiscovery"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::DatadogAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::DatadogAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::DatadogAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::DatadogAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::DatadogAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Complete service details for Datadog MCP server integration.
  class DatadogServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # Datadog MCP server authorization configuration (only authorization
    # discovery is supported).
    member authorization_config : AWS::DevOpsAgent::DatadogAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::DatadogAuthorizationConfig, required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      @authorization_config.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Day of week for a WEEKLY recurrence
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # Input for deleting an AgentSpace.
  class DeleteAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    define_shape_methods
  end

  # Empty output for successful AgentSpace deletion.
  class DeleteAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for deleting an asset file
  class DeleteAssetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset containing the file
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The path of the file within the asset to delete
    member path : ::String, "path", ignore_serialize: true, required: true, http: {location: :label, wire: "path"}

    define_shape_methods
  end

  # Response structure for deleting an asset file
  class DeleteAssetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Request structure for deleting an asset
  class DeleteAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset to delete
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    define_shape_methods
  end

  # Response structure for deleting an asset
  class DeleteAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for deleting an existing Private Connection.
  class DeletePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # Output containing the status of the Private Connection deletion.
  class DeletePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The status of the Private Connection.
    member status : (AWS::DevOpsAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::PrivateConnectionStatus, required: true

    define_shape_methods
  end

  # Request structure for deleting a Trigger
  class DeleteTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the Trigger
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the Trigger to delete
    member trigger_id : ::String, "triggerId", ignore_serialize: true, required: true, http: {location: :label, wire: "triggerId"}

    define_shape_methods
  end

  # Response structure for deleting a Trigger
  class DeleteTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for deregistering a service.
  class DeregisterServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The service id to deregister. A service can only be deregistered if it
    # is not associated with any AgentSpace.
    member service_id : ::String, "serviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceId"}

    define_shape_methods
  end

  # Empty output for successful service deregistration.
  class DeregisterServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for describing an existing Private Connection.
  class DescribePrivateConnectionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  # Output containing the Private Connection details.
  class DescribePrivateConnectionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the Private Connection.
    member type_ : (AWS::DevOpsAgent::PrivateConnectionType | ::String), "type", converter: AWS::DevOpsAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The status of the Private Connection.
    member status : (AWS::DevOpsAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::PrivateConnectionStatus, required: true

    # The service-managed Resource Gateway ARN. Only present for
    # service-managed Private Connections.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # IP address or DNS name of the target resource. Only present for
    # service-managed Private Connections.
    member host_address : ::String, "hostAddress"

    # VPC identifier of the service-managed Resource Gateway. Only present
    # for service-managed Private Connections.
    member vpc_id : ::String, "vpcId"

    # The Resource Configuration ARN. Only present for self-managed Private
    # Connections.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The expiry time of the certificate associated with the Private
    # Connection. Only present when a certificate is associated.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # DNS resolution mode for the Private Connection's resource gateway.
    member dns_resolution : (AWS::DevOpsAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::DevOpsAgent::Converters::ResourceConfigDnsResolution

    # Message describing the reason for a failed Private Connection, if
    # applicable.
    member failure_message : ::String, "failureMessage"

    # Tags associated with the Private Connection.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Input for disabling the Operator App for an AgentSpace.
  class DisableOperatorAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # The authentication flow configured for the operator App. e.g. idc
    member auth_flow : (AWS::DevOpsAgent::AuthFlow | ::String), "authFlow", converter: AWS::DevOpsAgent::Converters::AuthFlow, ignore_serialize: true, http: {location: :header, wire: "x-amzn-app-auth-flow"}

    define_shape_methods
  end

  # Input for removing a service association from an AgentSpace.
  class DisassociateServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the given association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  # Empty output for successful service disassociation.
  class DisassociateServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Configuration for Dynatrace monitoring integration.
  class DynatraceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynatrace environment id
    member env_id : ::String, "envId", required: true

    # List of Dynatrace resources to monitor
    member resources : ::Array(::String), "resources"

    define_shape_methods
  end

  # OAuth client credentials configuration for Dynatrace.
  class DynatraceOAuthClientCredentialsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # OAuth client secret for authenticating with the service.
    member client_secret : ::String, "clientSecret", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Authorization configuration options for Dynatrace service.
  module DynatraceServiceAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_o_auth_client_credentials, Variants::OAuthClientCredentials, AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # OAuth client credentials configuration.
      class OAuthClientCredentials
        getter value : AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig

        def initialize(@value : AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig)
        end

        include Readers
        override_variant_reader(as_o_auth_client_credentials, AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OAuthClientCredentials | Unknown

    define_variant_factories(
      {o_auth_client_credentials, OAuthClientCredentials, AWS::DevOpsAgent::DynatraceOAuthClientCredentialsConfig},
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
                 when "oAuthClientCredentials" then Variants::OAuthClientCredentials.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "DynatraceServiceAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "DynatraceServiceAuthorizationConfig",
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
              in Variants::OAuthClientCredentials then "oAuthClientCredentials"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::DynatraceServiceAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Complete service details for Dynatrace integration.
  class DynatraceServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Dynatrace resource account urn.
    member account_urn : ::String, "accountUrn", required: true

    # Dynatrace OAuth client credentials configuration. Use this when
    # registering with OAuth client credentials flow.
    member authorization_config : AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::DynatraceServiceAuthorizationConfig

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_urn="
      @account_urn.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Input for enabling the Operator App for an AgentSpace.
  class EnableOperatorAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The authentication flow configured for the operator App. e.g. iam or
    # idc
    member auth_flow : (AWS::DevOpsAgent::AuthFlow | ::String), "authFlow", converter: AWS::DevOpsAgent::Converters::AuthFlow, required: true

    # **Required.**
    # The IAM role end users assume to access AIDevOps APIs
    member operator_app_role_arn : ::String, "operatorAppRoleArn", required: true

    # The IdC instance Arn used to create an IdC auth application
    member idc_instance_arn : ::String, "idcInstanceArn"

    # The OIDC issuer URL of the external Identity Provider
    member issuer_url : ::String, "issuerUrl"

    # The OIDC client ID for the IdP application
    member idp_client_id : ::String, "idpClientId"

    # The OIDC client secret for the IdP application
    member idp_client_secret : ::String, "idpClientSecret"

    # The Identity Provider name (e.g., Entra, Okta, Google)
    member provider : ::String, "provider"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", auth_flow="
      @auth_flow.inspect(io)
      io << ", operator_app_role_arn="
      @operator_app_role_arn.inspect(io)
      io << ", idc_instance_arn="
      @idc_instance_arn.inspect(io)
      io << ", issuer_url="
      @issuer_url.inspect(io)
      io << ", idp_client_id="
      @idp_client_id.inspect(io)
      io << ", idp_client_secret="
      io << "[REDACTED]"
      io << ", provider="
      @provider.inspect(io)
      io << ">"
    end
  end

  # Output containing the enabled Operator App configuration.
  class EnableOperatorAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", required: true

    # The URL for operators to access the Operator App
    member operator_app_url : ::String, "operatorAppUrl"

    member iam : AWS::DevOpsAgent::IamAuthConfiguration, "iam"

    member idc : AWS::DevOpsAgent::IdcAuthConfiguration, "idc"

    member idp : AWS::DevOpsAgent::IdpAuthConfiguration, "idp"

    define_shape_methods
  end

  # Configuration for Event Channel integration.
  class EventChannelConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Service details for Event Channel integration.
  class EventChannelDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of event channel
    member type_ : (AWS::DevOpsAgent::EventChannelType | ::String), "type", converter: AWS::DevOpsAgent::Converters::EventChannelType

    define_shape_methods
  end

  # Event Channel type
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::EventChannelType, EventChannelType,
    {Webhook, "webhook", "Webhook-based event channel"},
  )

  # Represents an execution instance with its lifecycle information
  class Execution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the agent space containing this execution
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier for this execution
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The specific subtask being executed by the agent
    member agent_sub_task : ::String, "agentSubTask", required: true

    # **Required.**
    # Timestamp when this execution was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this execution was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The current status of this execution
    member execution_status : (AWS::DevOpsAgent::ExecutionStatus | ::String), "executionStatus", converter: AWS::DevOpsAgent::Converters::ExecutionStatus, required: true

    # The identifier of the parent execution, if this is a child execution
    member parent_execution_id : ::String, "parentExecutionId"

    # The type of agent that performed this execution.
    member agent_type : ::String, "agentType"

    # The unique identifier for the user session associated with this
    # execution
    member uid : ::String, "uid"

    define_shape_methods
  end

  # Possible states of an execution
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ExecutionStatus, ExecutionStatus,
    {Failed, "FAILED", "Execution has failed"},
    {Running, "RUNNING", "Execution is currently running"},
    {Stopped, "STOPPED", "Execution has been stopped"},
    {Canceled, "CANCELED", "Execution has been canceled"},
    {TimedOut, "TIMED_OUT", "Unlike in the case of user-initiated Cancelation, a customer won't be\nbilled"},
    {Waiting, "WAITING", ""},
  )

  # Generic webhook configuration for services that support webhook
  # notifications.
  class GenericWebhook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The webhook URL endpoint
    member webhook_url : ::String, "webhookUrl"

    # The unique webhook identifier
    member webhook_id : ::String, "webhookId"

    # The webhook authentication type
    member webhook_type : (AWS::DevOpsAgent::WebhookType | ::String), "webhookType", converter: AWS::DevOpsAgent::Converters::WebhookType

    # The webhook secret for authentication
    member webhook_secret : ::String, "webhookSecret"

    # API Key for API Key webhook authentication
    member api_key : ::String, "apiKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " webhook_url="
      @webhook_url.inspect(io)
      io << ", webhook_id="
      @webhook_id.inspect(io)
      io << ", webhook_type="
      @webhook_type.inspect(io)
      io << ", webhook_secret="
      io << "[REDACTED]"
      io << ", api_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAccountUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetAccountUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The start time of the usage tracking period
    member usage_period_start_time : ::Time, "usagePeriodStartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The end time of the usage tracking period
    member usage_period_end_time : ::Time, "usagePeriodEndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Monthly investigation hours usage and limit for an account
    member monthly_account_investigation_hours : AWS::DevOpsAgent::UsageMetric, "monthlyAccountInvestigationHours"

    # Monthly evaluation hours usage and limit for an account
    member monthly_account_evaluation_hours : AWS::DevOpsAgent::UsageMetric, "monthlyAccountEvaluationHours"

    # Monthly system learning hours usage and limit for an account
    member monthly_account_system_learning_hours : AWS::DevOpsAgent::UsageMetric, "monthlyAccountSystemLearningHours"

    # Monthly on-demand hours usage and limit for an account
    member monthly_account_on_demand_hours : AWS::DevOpsAgent::UsageMetric, "monthlyAccountOnDemandHours"

    member monthly_account_grader_hours : AWS::DevOpsAgent::UsageMetric, "monthlyAccountGraderHours"

    define_shape_methods
  end

  # Input for retrieving a specific AgentSpace by ID.
  class GetAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # How much data to include in the response.
    member included_data : (AWS::DevOpsAgent::IncludedData | ::String), "includedData", converter: AWS::DevOpsAgent::Converters::IncludedData, ignore_serialize: true, http: {location: :query, wire: "includedData"}

    define_shape_methods
  end

  # Output containing the requested AgentSpace details.
  class GetAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member agent_space : AWS::DevOpsAgent::AgentSpace, "agentSpace", required: true

    # Tags associated with the AgentSpace.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Request structure for getting an asset's content as a zip bundle
  class GetAssetContentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # The specific asset version to export. If omitted, the latest version
    # is returned.
    member asset_version : ::Int32, "assetVersion", ignore_serialize: true, http: {location: :query, wire: "assetVersion"}

    define_shape_methods
  end

  # Response structure for getting an asset's content as a zip bundle
  class GetAssetContentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset content as a zip file
    member content : AWS::DevOpsAgent::AssetZipContent, "content", required: true

    # **Required.**
    # The asset version this content belongs to
    member version : ::Int32, "version", required: true

    define_shape_methods
  end

  # Request structure for getting an asset file
  class GetAssetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset containing the file
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The path of the file within the asset to retrieve
    member path : ::String, "path", ignore_serialize: true, required: true, http: {location: :label, wire: "path"}

    # The specific asset version to retrieve the file from. If omitted, the
    # latest version is returned.
    member asset_version : ::Int32, "assetVersion", ignore_serialize: true, http: {location: :query, wire: "assetVersion"}

    define_shape_methods
  end

  # Response structure for getting an asset file
  class GetAssetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset file object
    member file : AWS::DevOpsAgent::AssetFile, "file", required: true

    define_shape_methods
  end

  # Request structure for getting an asset
  class GetAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset to retrieve
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # The specific version of the asset to retrieve. If omitted, the latest
    # version is returned.
    member asset_version : ::Int32, "assetVersion", ignore_serialize: true, http: {location: :query, wire: "assetVersion"}

    define_shape_methods
  end

  # Response structure for getting an asset
  class GetAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset object
    member asset : AWS::DevOpsAgent::Asset, "asset", required: true

    define_shape_methods
  end

  # Input for retrieving a specific service association.
  class GetAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the given association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  # Output containing the requested association details.
  class GetAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member association : AWS::DevOpsAgent::Association, "association", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for retrieving a specific backlog task
  class GetBacklogTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the task
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the task to retrieve
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  # Response structure containing the requested backlog task
  class GetBacklogTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested task object
    member task : AWS::DevOpsAgent::Task, "task", required: true

    define_shape_methods
  end

  class GetChatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the chat
    # execution.
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the chat execution to retrieve.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    define_shape_methods
  end

  class GetChatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the chat execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The date and time at which the chat execution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time at which the chat execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Indicates whether the chat execution is archived or active.
    member archive_status : (AWS::DevOpsAgent::ChatArchiveStatus | ::String), "archiveStatus", converter: AWS::DevOpsAgent::Converters::ChatArchiveStatus, required: true

    # The summary of the chat execution.
    member summary : ::String, "summary"

    define_shape_methods
  end

  # Input for retrieving Operator App configuration.
  class GetOperatorAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    define_shape_methods
  end

  # Output containing the Operator App configuration including
  # authentication details.
  class GetOperatorAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL for operators to access the Operator App
    member operator_app_url : ::String, "operatorAppUrl"

    member iam : AWS::DevOpsAgent::IamAuthConfiguration, "iam"

    member idc : AWS::DevOpsAgent::IdcAuthConfiguration, "idc"

    member idp : AWS::DevOpsAgent::IdpAuthConfiguration, "idp"

    define_shape_methods
  end

  # Request structure for retrieving a specific recommendation
  class GetRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the
    # recommendation
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier for the recommendation to retrieve
    member recommendation_id : ::String, "recommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationId"}

    # Specific version of the recommendation to retrieve. If not specified,
    # returns the latest version.
    member recommendation_version : ::Int64, "recommendationVersion", ignore_serialize: true, http: {location: :query, wire: "recommendationVersion"}

    define_shape_methods
  end

  # Response structure containing the requested recommendation
  class GetRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The requested recommendation
    member recommendation : AWS::DevOpsAgent::Recommendation, "recommendation", required: true

    define_shape_methods
  end

  # Input for retrieving a specific service association.
  class GetServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the given service.
    member service_id : ::String, "serviceId", ignore_serialize: true, required: true, http: {location: :label, wire: "serviceId"}

    define_shape_methods
  end

  # Output containing the requested service details.
  class GetServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member service : AWS::DevOpsAgent::RegisteredService, "service", required: true

    # Tags associated with the Service.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Request structure for getting a Trigger
  class GetTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the Trigger
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the Trigger to retrieve
    member trigger_id : ::String, "triggerId", ignore_serialize: true, required: true, http: {location: :label, wire: "triggerId"}

    define_shape_methods
  end

  # Response structure for getting a Trigger
  class GetTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Trigger object
    member trigger : AWS::DevOpsAgent::Trigger, "trigger", required: true

    define_shape_methods
  end

  # Configuration for GitHub repository integration.
  class GitHubConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Associated Github repo name
    member repo_name : ::String, "repoName", required: true

    # **Required.**
    # Associated Github repo ID
    member repo_id : ::String, "repoId", required: true

    # **Required.**
    # The GitHub repository owner name.
    member owner : ::String, "owner", required: true

    # **Required.**
    member owner_type : (AWS::DevOpsAgent::GithubRepoOwnerType | ::String), "ownerType", converter: AWS::DevOpsAgent::Converters::GithubRepoOwnerType, required: true

    # GitHub instance identifier (e.g., github.com or github.enterprise.com)
    member instance_identifier : ::String, "instanceIdentifier"

    # **Deprecated since 2026-08-04.** Superseded by the ReleaseManagement
    # association. Configure the runtime role on the ReleaseManagement
    # association and reference it via releaseManagementAssociationId.
    #
    # Optional role ARN that AIDevOps assumes at runtime for automatic
    # verification testing and VPC connectivity on this association.
    member runtime_role_arn : ::String, "runtimeRoleArn"

    # The identifier of the release management association that this
    # repository maps to for automatic verification testing.
    member release_management_association_id : ::String, "releaseManagementAssociationId"

    define_shape_methods
  end

  # Configuration for GitLab project integration.
  class GitLabConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # GitLab numeric project ID.
    member project_id : ::String, "projectId", required: true

    # **Required.**
    # Full GitLab project path (e.g., namespace/project-name).
    member project_path : ::String, "projectPath", required: true

    # GitLab instance identifier (e.g., gitlab.com or
    # e2e.gamma.dev.us-east-1.gitlab.falco.ai.aws.dev)
    member instance_identifier : ::String, "instanceIdentifier"

    # **Deprecated since 2026-08-04.** Superseded by the ReleaseManagement
    # association. Configure the runtime role on the ReleaseManagement
    # association and reference it via releaseManagementAssociationId.
    #
    # Optional role ARN that AIDevOps assumes at runtime for automatic
    # verification testing and VPC connectivity on this association.
    member runtime_role_arn : ::String, "runtimeRoleArn"

    # The identifier of the release management association that this project
    # maps to for automatic verification testing.
    member release_management_association_id : ::String, "releaseManagementAssociationId"

    define_shape_methods
  end

  # Service details for GitLab integration.
  class GitLabDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # GitLab instance URL (e.g., https://gitlab.com or self-hosted
    # instance).
    member target_url : ::String, "targetUrl", required: true

    # **Required.**
    # Type of GitLab access token
    member token_type : (AWS::DevOpsAgent::GitLabTokenType | ::String), "tokenType", converter: AWS::DevOpsAgent::Converters::GitLabTokenType, required: true

    # **Required.**
    # GitLab access token value
    member token_value : ::String, "tokenValue", required: true

    # Optional GitLab group ID for group-level access tokens
    member group_id : ::String, "groupId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_url="
      @target_url.inspect(io)
      io << ", token_type="
      @token_type.inspect(io)
      io << ", token_value="
      io << "[REDACTED]"
      io << ", group_id="
      @group_id.inspect(io)
      io << ">"
    end
  end

  # Type of GitLab access token.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::GitLabTokenType, GitLabTokenType,
    {Personal, "personal", "Personal access token"},
    {Group, "group", "Group access token"},
  )

  # Type of GitHub repository owner.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::GithubRepoOwnerType, GithubRepoOwnerType,
    {Organization, "organization", "Repository owned by a GitHub organization."},
    {User, "user", "Repository owned by an individual GitHub user."},
  )

  # Represents a goal with all its properties and metadata
  class Goal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the agent space containing this goal
    member agent_space_arn : ::String, "agentSpaceArn", required: true

    # **Required.**
    # The unique identifier for this goal
    member goal_id : ::String, "goalId", required: true

    # **Required.**
    # The title of the goal
    member title : ::String, "title", required: true

    # **Required.**
    # Content of the goal
    member content : AWS::DevOpsAgent::GoalContent, "content", required: true

    # **Required.**
    # Current status of the goal itself
    member status : (AWS::DevOpsAgent::GoalStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::GoalStatus, required: true

    # **Required.**
    # Type of goal based on its origin
    member goal_type : (AWS::DevOpsAgent::GoalType | ::String), "goalType", default: AWS::DevOpsAgent::GoalType::OncallReport, converter: AWS::DevOpsAgent::Converters::GoalType, required: true

    # **Required.**
    # Timestamp when this goal was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Timestamp when this goal was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Version number for optimistic locking
    member version : ::Int32, "version", required: true

    # Timestamp when the goal was last evaluated
    member last_evaluated_at : ::Time, "lastEvaluatedAt", converter: AWS::JSON::DateTimeStringConverter

    # ID of the most recent task associated with this goal
    member last_task_id : ::String, "lastTaskId"

    # ID of the most recent successful task associated with this goal
    member last_successful_task_id : ::String, "lastSuccessfulTaskId"

    # Goal Schedule. Allows to schedule the goal to run periodically, as
    # well as disable a goal temporarily
    member evaluation_schedule : AWS::DevOpsAgent::GoalSchedule, "evaluationSchedule"

    define_shape_methods
  end

  # Content of a goal
  class GoalContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A detailed description of the goal.
    member description : ::String, "description", required: true

    # **Required.**
    # The objectives to be achieved for this goal.
    member objectives : ::String, "objectives", required: true

    define_shape_methods
  end

  # Schedule configuration for goal evaluations
  class GoalSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Whether the schedule is enabled or disabled
    member state : (AWS::DevOpsAgent::SchedulerState | ::String), "state", converter: AWS::DevOpsAgent::Converters::SchedulerState, required: true

    # Schedule expression (e.g., 'rate(7 days)')
    member expression : ::String, "expression"

    define_shape_methods
  end

  # Schedule configuration for updating goal evaluations
  class GoalScheduleInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Whether the schedule is enabled or disabled
    member state : (AWS::DevOpsAgent::SchedulerState | ::String), "state", converter: AWS::DevOpsAgent::Converters::SchedulerState, required: true

    define_shape_methods
  end

  # Possible states of a goal throughout its lifecycle
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::GoalStatus, GoalStatus,
    {Active, "ACTIVE", "Goal is active and being evaluated according to schedule"},
    {Paused, "PAUSED", "Goal evaluations are temporarily paused"},
    {Complete, "COMPLETE", "Goal has been marked as completed"},
  )

  # Type of goal based on its origin
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::GoalType, GoalType,
    {CustomerDefined, "CUSTOMER_DEFINED", "Goal defined by customer"},
    {OncallReport, "ONCALL_REPORT", "Goal related to on-call reporting activities"},
  )

  # Complete service details for Grafana MCP server integration.
  class GrafanaServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # Grafana MCP server authorization configuration (experimental).
    member authorization_config : AWS::DevOpsAgent::MCPServerAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::MCPServerAuthorizationConfig, required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for IAM-based authentication flow for the Operator App.
  class IamAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IAM role end users assume to access AIDevOps APIs
    member operator_app_role_arn : ::String, "operatorAppRoleArn", required: true

    # **Required.**
    # The timestamp when the Operator App IAM auth flow was enabled.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the Operator App IAM auth flow was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Configuration for AWS Identity Center (IdC) authentication flow for the
  # Operator App.
  class IdcAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IAM role end users assume to access AIDevOps APIs
    member operator_app_role_arn : ::String, "operatorAppRoleArn", required: true

    # **Required.**
    # The IdC instance Arn used to create an IdC auth application
    member idc_instance_arn : ::String, "idcInstanceArn", required: true

    # **Required.**
    # The timestamp when the Operator App IdC auth flow was enabled.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The IdC application Arn created for IdC auth
    member idc_application_arn : ::String, "idcApplicationArn"

    # The timestamp when the Operator App IdC auth flow was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  struct IdentityCenterServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing why the call fails
    member message : ::String, "message"

    # The Idc error code
    member underlying_error_code : ::String, "underlyingErrorCode"

    define_shape_methods
  end

  # Calls to the customer Identity Center have failed
  class IdentityCenterServiceException < ServiceError
    json_error IdentityCenterServiceExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for external Identity Provider OIDC authentication flow
  # for the Operator App.
  class IdpAuthConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OIDC issuer URL of the external Identity Provider
    member issuer_url : ::String, "issuerUrl", required: true

    # **Required.**
    # The OIDC client ID for the IdP application
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The IAM role end users assume to access AIDevOps APIs
    member operator_app_role_arn : ::String, "operatorAppRoleArn", required: true

    # **Required.**
    # The Identity Provider name (e.g., Entra, Okta, Google)
    member provider : ::String, "provider", required: true

    # **Required.**
    # The timestamp when the Operator App IdP auth flow was enabled.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The timestamp when the Operator App IdP auth flow was updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # How much data to include in the response. Defaults to ALL_DATA.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::IncludedData, IncludedData,
    {MetadataOnly, "METADATA_ONLY", ""},
    {AllData, "ALL_DATA", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # This exception is thrown when an unexpected error occurs in the
  # processing of a request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing which parameter is invalid and why.
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters provided in the request are invalid.
  class InvalidParameterException < ServiceError
    json_error InvalidParameterExceptionPayload, message: message, message_key: "message"
  end

  # IP address type for a Resource Gateway.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::IpAddressType, IpAddressType,
    {Ipv4, "IPV4", ""},
    {Ipv6, "IPV6", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  # Represents a journal record containing execution details and content
  class JournalRecord
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the agent space containing this record
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The execution ID associated with this journal record
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The unique identifier for this journal record
    member record_id : ::String, "recordId", required: true

    # **Required.**
    # The content of this journal record
    member content : ::AWS::Document, "content", required: true

    # **Required.**
    # Timestamp when this journal record was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The type of this journal record
    member record_type : ::String, "recordType", required: true

    # Reference to the user associated with this journal record
    member user_reference : AWS::DevOpsAgent::UserReference, "userReference"

    define_shape_methods
  end

  # Input for listing AgentSpaces with pagination support.
  class ListAgentSpacesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # How much data to include in the response.
    member included_data : (AWS::DevOpsAgent::IncludedData | ::String), "includedData", converter: AWS::DevOpsAgent::Converters::IncludedData, ignore_serialize: true, http: {location: :query, wire: "includedData"}

    define_shape_methods
  end

  # Output containing a list of AgentSpaces and pagination token.
  class ListAgentSpacesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of AgentSpaces.
    member agent_spaces : ::Array(AWS::DevOpsAgent::AgentSpace), "agentSpaces", required: true

    # Token to retrieve the next page of results, if there are more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_spaces="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Request structure for listing asset files
  class ListAssetFilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset whose files to list
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # The specific asset version to list files from. If omitted, files from
    # the latest version are returned.
    member asset_version : ::Int32, "assetVersion", ignore_serialize: true, http: {location: :query, wire: "assetVersion"}

    # Pagination token from a previous response to retrieve the next page of
    # results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for listing asset files
  class ListAssetFilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of asset file summaries
    member items : ::Array(AWS::DevOpsAgent::AssetFileSummary), "items", required: true

    # Pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing asset types
  class ListAssetTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Pagination token from a previous response to retrieve the next page of
    # results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for listing asset types
  class ListAssetTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of supported asset types
    member items : ::Array(AWS::DevOpsAgent::AssetTypeSummary), "items", required: true

    # Pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing asset versions
  class ListAssetVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset whose versions to list
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # The maximum number of results to return in a single response
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Pagination token from a previous response to retrieve the next page of
    # results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  # Response structure for listing asset versions
  class ListAssetVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of version metadata for the asset
    member items : ::Array(AWS::DevOpsAgent::AssetVersionMetadata), "items", required: true

    # Pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing assets
  class ListAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space to list assets from
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Filter results to only assets of this type
    member asset_type : ::String, "assetType", ignore_serialize: true, http: {location: :query, wire: "assetType"}

    # Filter results to only assets updated after this timestamp
    member updated_after : ::Time, "updatedAfter", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "updatedAfter"}

    # Filter results to only assets updated before this timestamp
    member updated_before : ::Time, "updatedBefore", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "updatedBefore"}

    # Pagination token from a previous response to retrieve the next page of
    # results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for listing assets
  class ListAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of assets for the agent space
    member items : ::Array(AWS::DevOpsAgent::Asset), "items", required: true

    # Pagination token to retrieve the next page of results. Absent when
    # there are no more results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing service associations within an AgentSpace.
  class ListAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A comma-separated list of service types to filter list associations
    # output
    member filter_service_types : ::String, "filterServiceTypes", ignore_serialize: true, http: {location: :query, wire: "filterServiceTypes"}

    define_shape_methods
  end

  # Output containing a list of service associations and pagination token.
  class ListAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of associations.
    member associations : ::Array(AWS::DevOpsAgent::Association), "associations", required: true

    # Token to retrieve the next page of results, if there are more results.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " associations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Request structure for listing backlog tasks with filtering, sorting, and
  # pagination support
  class ListBacklogTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the tasks
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Filter criteria to apply when listing tasks Filtering restrictions: -
    # Each filter field list is limited to a single value - Filtering by
    # Priority and Status at the same time when not filtering by Type is not
    # permitted - Timestamp filters (createdAfter, createdBefore) can be
    # combined with other filters when not sorting by priority
    member filter : AWS::DevOpsAgent::TaskFilter, "filter"

    # Maximum number of tasks to return in a single response (1-1000,
    # default: 100)
    member limit : ::Int32, "limit"

    # Token for retrieving the next page of results
    member next_token : ::String, "nextToken"

    # Field to sort by Sorting restrictions: - Only sorting on createdAt is
    # supported when using priority or status filters alone. - Sorting by
    # priority is not supported when using Timestamp filters (createdAfter,
    # createdBefore)
    member sort_field : (AWS::DevOpsAgent::TaskSortField | ::String), "sortField", converter: AWS::DevOpsAgent::Converters::TaskSortField

    # Sort order for the tasks based on sortField (default: DESC)
    member order : (AWS::DevOpsAgent::TaskSortOrder | ::String), "order", converter: AWS::DevOpsAgent::Converters::TaskSortOrder

    define_shape_methods
  end

  # Response structure containing a list of backlog tasks
  class ListBacklogTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of backlog tasks
    member tasks : ::Array(AWS::DevOpsAgent::Task), "tasks", required: true

    # Token for retrieving the next page of results, if more results are
    # available
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing chats
  class ListChatsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space to list chats from.
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Deprecated since 2026-04-15.** userId is managed by the service and
    # should not be provided by the caller
    #
    # The user identifier to list chats for. This field is deprecated and
    # will be ignored — the service resolves user identity from the
    # authenticated session.
    member user_id : ::String, "userId", ignore_serialize: true, http: {location: :query, wire: "userId"}

    # Maximum number of results to return
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for pagination
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The archive status to filter by. Use this parameter to list only
    # archived chat executions or only active ones.
    member archive_status : (AWS::DevOpsAgent::ChatArchiveStatus | ::String), "archiveStatus", converter: AWS::DevOpsAgent::Converters::ChatArchiveStatus, ignore_serialize: true, http: {location: :query, wire: "archiveStatus"}

    define_shape_methods
  end

  # Response structure for listing chats
  class ListChatsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of recent chat executions
    member executions : ::Array(AWS::DevOpsAgent::ChatExecution), "executions", required: true

    # Token for retrieving the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing executions
  class ListExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the task whose executions to retrieve
    member task_id : ::String, "taskId", required: true

    # Maximum number of executions to return
    member limit : ::Int32, "limit"

    # Token for pagination to retrieve the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Response structure containing executions
  class ListExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of executions
    member executions : ::Array(AWS::DevOpsAgent::Execution), "executions", required: true

    # Token for retrieving the next page of results, if available
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing goals
  class ListGoalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Filter goals by goal status
    member status : (AWS::DevOpsAgent::GoalStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::GoalStatus

    # Filter goals by goal type
    member goal_type : (AWS::DevOpsAgent::GoalType | ::String), "goalType", converter: AWS::DevOpsAgent::Converters::GoalType

    # Maximum number of goals to return
    member limit : ::Int32, "limit"

    # Pagination token for the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Response structure containing the list of goals
  class ListGoalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of goals matching the criteria
    member goals : ::Array(AWS::DevOpsAgent::Goal), "goals", required: true

    # Pagination token for the next set of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing journal records with filtering and
  # pagination support
  class ListJournalRecordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the execution
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the execution whose journal records to
    # retrieve
    member execution_id : ::String, "executionId", required: true

    # Maximum number of records to return in a single response (1-100,
    # default: 100)
    member limit : ::Int32, "limit"

    # Token for retrieving the next page of results
    member next_token : ::String, "nextToken"

    # Filter records by type (empty string returns all types)
    member record_type : ::String, "recordType"

    # Sort order for the records based on timestamp (default: DESC)
    member order : (AWS::DevOpsAgent::OrderType | ::String), "order", converter: AWS::DevOpsAgent::Converters::OrderType

    define_shape_methods
  end

  # Response structure containing a list of journal records
  class ListJournalRecordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of journal records matching the request criteria
    member records : ::Array(AWS::DevOpsAgent::JournalRecord), "records", required: true

    # Token for retrieving the next page of results, if more results are
    # available
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Request structure for listing pending messages with filtering and
  # pagination support
  class ListPendingMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the execution whose journal records to
    # retrieve
    member execution_id : ::String, "executionId", required: true

    define_shape_methods
  end

  # Response structure containing a list of pending messages
  class ListPendingMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier for the execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The list of pending messages for the execution.
    member messages : ::Array(AWS::DevOpsAgent::PendingMessage), "messages", default: ::Array(AWS::DevOpsAgent::PendingMessage).new, required: true

    # **Required.**
    # Timestamp when the pending messages were created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Input for listing Private Connections in the caller's account.
  class ListPrivateConnectionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Output containing the list of Private Connections.
  class ListPrivateConnectionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Private Connections.
    member private_connections : ::Array(AWS::DevOpsAgent::PrivateConnectionSummary), "privateConnections", required: true

    define_shape_methods
  end

  # Request structure for listing recommendations with filtering and
  # pagination support
  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the
    # recommendations
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Optional task ID to filter recommendations by specific task
    member task_id : ::String, "taskId"

    # Optional goal ID to filter recommendations by specific goal
    member goal_id : ::String, "goalId"

    # Optional status to filter recommendations by their current status
    member status : (AWS::DevOpsAgent::RecommendationStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::RecommendationStatus

    # Optional priority to filter recommendations by priority level
    member priority : (AWS::DevOpsAgent::RecommendationPriority | ::String), "priority", converter: AWS::DevOpsAgent::Converters::RecommendationPriority

    # Maximum number of recommendations to return in a single response
    member limit : ::Int32, "limit"

    # Token for retrieving the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Response structure containing a list of recommendations
  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # List of recommendations matching the request criteria
    member recommendations : ::Array(AWS::DevOpsAgent::Recommendation), "recommendations", required: true

    # Token for retrieving the next page of results, if more results are
    # available
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing registered services with optional filtering by service
  # type.
  class ListServicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Optional filter to list only services of a specific type.
    member filter_service_type : (AWS::DevOpsAgent::Service | ::String), "filterServiceType", converter: AWS::DevOpsAgent::Converters::Service, ignore_serialize: true, http: {location: :query, wire: "filterServiceType"}

    define_shape_methods
  end

  # Output containing a list of registered services and pagination token.
  class ListServicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member services : ::Array(AWS::DevOpsAgent::RegisteredService), "services", required: true

    # Token to retrieve the next page of results, if there are more results.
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
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Tags associated with the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Request structure for listing Triggers in an agent space
  class ListTriggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space whose Triggers should be
    # listed
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # Filter results to Triggers in this status
    member status : ::String, "status", ignore_serialize: true, http: {location: :query, wire: "status"}

    # Pagination token from a previous response to retrieve the next page of
    # results
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in a single response
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  # Response structure for listing Triggers
  class ListTriggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of Triggers
    member items : ::Array(AWS::DevOpsAgent::Trigger), "items", required: true

    # Pagination token to retrieve the next page of results
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for listing service webhooks within an association.
  class ListWebhooksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the given association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    define_shape_methods
  end

  # Output containing a list of service association webhooks.
  class ListWebhooksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of association webhooks.
    member webhooks : ::Array(AWS::DevOpsAgent::Webhook), "webhooks", required: true

    define_shape_methods
  end

  # API key configuration for MCP server.
  class MCPServerAPIKeyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User friendly API key name specified by end user.
    member api_key_name : ::String, "apiKeyName", required: true

    # **Required.**
    # API key value for authenticating with the service.
    member api_key_value : ::String, "apiKeyValue", required: true

    # **Required.**
    # HTTP header name to send the API key in requests to the service.
    member api_key_header : ::String, "apiKeyHeader", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_name="
      @api_key_name.inspect(io)
      io << ", api_key_value="
      io << "[REDACTED]"
      io << ", api_key_header="
      @api_key_header.inspect(io)
      io << ">"
    end
  end

  # Authorization configuration options for MCP server, supporting OAuth, API
  # key, bearer token, and authorization discovery methods.
  module MCPServerAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_o_auth_client_credentials, Variants::OAuthClientCredentials, AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig},
        {as_o_auth3_lo, Variants::OAuth3LO, AWS::DevOpsAgent::MCPServerOAuth3LOConfig},
        {as_api_key, Variants::ApiKey, AWS::DevOpsAgent::MCPServerAPIKeyConfig},
        {as_bearer_token, Variants::BearerToken, AWS::DevOpsAgent::MCPServerBearerTokenConfig},
        {as_custom_headers, Variants::CustomHeaders, AWS::DevOpsAgent::MCPServerCustomHeadersConfig},
        {as_authorization_discovery, Variants::AuthorizationDiscovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # MCP server configuration with OAuth client credentials.
      class OAuthClientCredentials
        getter value : AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig)
        end

        include Readers
        override_variant_reader(as_o_auth_client_credentials, AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server configuration with OAuth 3LO.
      class OAuth3LO
        getter value : AWS::DevOpsAgent::MCPServerOAuth3LOConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerOAuth3LOConfig)
        end

        include Readers
        override_variant_reader(as_o_auth3_lo, AWS::DevOpsAgent::MCPServerOAuth3LOConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerOAuth3LOConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server configuration with API key authentication.
      class ApiKey
        getter value : AWS::DevOpsAgent::MCPServerAPIKeyConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerAPIKeyConfig)
        end

        include Readers
        override_variant_reader(as_api_key, AWS::DevOpsAgent::MCPServerAPIKeyConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerAPIKeyConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server configuration with Bearer token (RFC 6750).
      class BearerToken
        getter value : AWS::DevOpsAgent::MCPServerBearerTokenConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerBearerTokenConfig)
        end

        include Readers
        override_variant_reader(as_bearer_token, AWS::DevOpsAgent::MCPServerBearerTokenConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerBearerTokenConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server configuration with one or more custom authentication
      # headers.
      class CustomHeaders
        getter value : AWS::DevOpsAgent::MCPServerCustomHeadersConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerCustomHeadersConfig)
        end

        include Readers
        override_variant_reader(as_custom_headers, AWS::DevOpsAgent::MCPServerCustomHeadersConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerCustomHeadersConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server authorization discovery configuration.
      class AuthorizationDiscovery
        getter value : AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig

        def initialize(@value : AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig)
        end

        include Readers
        override_variant_reader(as_authorization_discovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OAuthClientCredentials | Variants::OAuth3LO | Variants::ApiKey | Variants::BearerToken | Variants::CustomHeaders | Variants::AuthorizationDiscovery | Unknown

    define_variant_factories(
      {o_auth_client_credentials, OAuthClientCredentials, AWS::DevOpsAgent::MCPServerOAuthClientCredentialsConfig},
      {o_auth3_lo, OAuth3LO, AWS::DevOpsAgent::MCPServerOAuth3LOConfig},
      {api_key, ApiKey, AWS::DevOpsAgent::MCPServerAPIKeyConfig},
      {bearer_token, BearerToken, AWS::DevOpsAgent::MCPServerBearerTokenConfig},
      {custom_headers, CustomHeaders, AWS::DevOpsAgent::MCPServerCustomHeadersConfig},
      {authorization_discovery, AuthorizationDiscovery, AWS::DevOpsAgent::MCPServerAuthorizationDiscoveryConfig},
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
                 when "oAuthClientCredentials" then Variants::OAuthClientCredentials.new(pull)
                 when "oAuth3LO"               then Variants::OAuth3LO.new(pull)
                 when "apiKey"                 then Variants::ApiKey.new(pull)
                 when "bearerToken"            then Variants::BearerToken.new(pull)
                 when "customHeaders"          then Variants::CustomHeaders.new(pull)
                 when "authorizationDiscovery" then Variants::AuthorizationDiscovery.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "MCPServerAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "MCPServerAuthorizationConfig",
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
              in Variants::OAuthClientCredentials then "oAuthClientCredentials"
              in Variants::OAuth3LO               then "oAuth3LO"
              in Variants::ApiKey                 then "apiKey"
              in Variants::BearerToken            then "bearerToken"
              in Variants::CustomHeaders          then "customHeaders"
              in Variants::AuthorizationDiscovery then "authorizationDiscovery"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::MCPServerAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::MCPServerAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::MCPServerAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::MCPServerAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::MCPServerAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Authorization discovery configuration for MCP server.
  class MCPServerAuthorizationDiscoveryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint to return to after OAuth flow completes (must be AWS
    # console domain)
    member return_to_endpoint : ::String, "returnToEndpoint", required: true

    define_shape_methods
  end

  # Supported authorization methods for MCP servers.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::MCPServerAuthorizationMethod, MCPServerAuthorizationMethod,
    {OauthClientCredentials, "oauth-client-credentials", "OAuth 2.0 client credentials flow."},
    {Oauth3Lo, "oauth-3lo", "OAuth 2.0 three-legged authorization flow."},
    {ApiKey, "api-key", "API key-based authentication."},
    {BearerToken, "bearer-token", "Bearer token authentication (RFC 6750)."},
    {CustomHeaders, "custom-headers", ""},
  )

  # Bearer token configuration for MCP server (RFC 6750).
  class MCPServerBearerTokenConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User friendly bearer token name specified by end user.
    member token_name : ::String, "tokenName", required: true

    # **Required.**
    # Bearer token value in alphanumeric for authenticating with the
    # service.
    member token_value : ::String, "tokenValue", required: true

    # HTTP header name to send the bearer token in requests to the service.
    # Defaults to 'Authorization' per RFC 6750.
    member authorization_header : ::String, "authorizationHeader", default: "Authorization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_name="
      @token_name.inspect(io)
      io << ", token_value="
      io << "[REDACTED]"
      io << ", authorization_header="
      @authorization_header.inspect(io)
      io << ">"
    end
  end

  # Configuration for Model Context Protocol (MCP) server integration.
  class MCPServerConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of MCP tools can be used with the association.
    member tools : ::Array(::String), "tools", required: true

    # List of MCP tools with their access categorization. When provided, the
    # tool names must match those in the tools member.
    member tool_details : ::Array(AWS::DevOpsAgent::MCPToolDetail), "toolDetails"

    define_shape_methods
  end

  # Configuration for authenticating to an MCP server with custom HTTP
  # headers.
  class MCPServerCustomHeadersConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member headers : ::Hash(::String, ::String), "headers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Mixin for webhook update support.
  class MCPServerDatadogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The subset of elevated-access tools enabled for this integration.
    member enabled_elevated_tools : ::Array(AWS::DevOpsAgent::MCPToolDetail), "enabledElevatedTools"

    define_shape_methods
  end

  # Complete service details for MCP server integration.
  class MCPServerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # MCP server authorization configuration.
    member authorization_config : AWS::DevOpsAgent::MCPServerAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::MCPServerAuthorizationConfig, required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for Grafana MCP server integration, used with an
  # AWS-hosted MCP server.
  class MCPServerGrafanaConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Grafana instance URL (e.g., https://your-instance.grafana.net)
    member endpoint : ::String, "endpoint", required: true

    # The Grafana organization ID that can be used.
    member organization_id : ::String, "organizationId"

    # List of MCP tools that can be used.
    member tools : ::Array(::String), "tools"

    # The subset of elevated-access tools enabled for this integration.
    member enabled_elevated_tools : ::Array(AWS::DevOpsAgent::MCPToolDetail), "enabledElevatedTools"

    define_shape_methods
  end

  # Mixin for webhook update support.
  class MCPServerNewRelicConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # New Relic Account ID
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # MCP server endpoint URL (e.g., https://mcp.newrelic.com/mcp/)
    member endpoint : ::String, "endpoint", required: true

    define_shape_methods
  end

  # OAuth 3-legged authorization configuration for MCP server.
  class MCPServerOAuth3LOConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The endpoint to return to after OAuth flow completes (must be AWS
    # console domain)
    member return_to_endpoint : ::String, "returnToEndpoint", required: true

    # **Required.**
    # OAuth authorization URL for 3LO authentication.
    member authorization_url : ::String, "authorizationUrl", required: true

    # **Required.**
    # OAuth token exchange URL.
    member exchange_url : ::String, "exchangeUrl", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    # OAuth client secret for authenticating with the service. Required for
    # confidential clients or when PKCE is not supported. Optional for
    # public clients using PKCE.
    member client_secret : ::String, "clientSecret"

    # Whether the service supports PKCE (Proof Key for Code Exchange) for
    # enhanced security during the OAuth flow.
    member support_code_challenge : ::Bool, "supportCodeChallenge", default: false

    # OAuth scopes for 3LO authentication. The service will always request
    # scope offline_access.
    member scopes : ::Array(::String), "scopes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", return_to_endpoint="
      @return_to_endpoint.inspect(io)
      io << ", authorization_url="
      @authorization_url.inspect(io)
      io << ", exchange_url="
      @exchange_url.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", support_code_challenge="
      @support_code_challenge.inspect(io)
      io << ", scopes="
      @scopes.inspect(io)
      io << ">"
    end
  end

  # OAuth client credentials configuration for MCP server.
  class MCPServerOAuthClientCredentialsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # OAuth client secret for authenticating with the service.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # OAuth token exchange URL.
    member exchange_url : ::String, "exchangeUrl", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    # OAuth scopes for 3LO authentication. The service will always request
    # scope offline_access.
    member scopes : ::Array(::String), "scopes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", exchange_url="
      @exchange_url.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ", scopes="
      @scopes.inspect(io)
      io << ">"
    end
  end

  # Authorization configuration for SigV4-authenticated MCP server.
  class MCPServerSigV4AuthorizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # AWS region for SigV4 signing. Use '*' for SigV4a multi-region signing.
    member region : ::String, "region", required: true

    # **Required.**
    # AWS service name for SigV4 signing.
    member service : ::String, "service", required: true

    # **Deprecated since 2026-05-27.** Use mcpRoleArn instead.
    #
    # Deprecated — use mcpRoleArn instead. IAM role ARN to assume for
    # SigV4 signing.
    member role_arn : ::String, "roleArn", default: ""

    # IAM role ARN to assume for SigV4 signing. Optional — when omitted,
    # credentials are resolved at runtime via a monitor account association.
    member mcp_role_arn : ::String, "mcpRoleArn"

    # Custom headers for the SigV4 MCP server.
    member custom_headers : ::Hash(::String, ::String), "customHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " region="
      @region.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", mcp_role_arn="
      @mcp_role_arn.inspect(io)
      io << ", custom_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configuration for SigV4-authenticated MCP server integration.
  class MCPServerSigV4Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of MCP tools available for the association.
    member tools : ::Array(::String), "tools", required: true

    # List of MCP tools with their access categorization. When provided, the
    # tool names must match those in the tools member.
    member tool_details : ::Array(AWS::DevOpsAgent::MCPToolDetail), "toolDetails"

    define_shape_methods
  end

  # Complete service details for SigV4-authenticated MCP server integration.
  class MCPServerSigV4ServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # MCP Server SigV4 authorization configuration.
    member authorization_config : AWS::DevOpsAgent::MCPServerSigV4AuthorizationConfig, "authorizationConfig", required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Mixin for webhook update support.
  class MCPServerSplunkConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # An MCP tool together with its access categorization.
  class MCPToolDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the MCP tool.
    member name : ::String, "name", required: true

    # The access categorization of the MCP tool.
    member tool_classification : (AWS::DevOpsAgent::ToolClassification | ::String), "toolClassification", converter: AWS::DevOpsAgent::Converters::ToolClassification

    define_shape_methods
  end

  # Configuration for bidirectional communication with a Microsoft Teams
  # channel. When enabled, the agent receives and responds to mentions in
  # the configured channel in addition to sending notifications.
  class MSTeamsBidirectionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that the agent assumes
    # to exchange messages with the Microsoft Teams team for this
    # association.
    member role_arn : ::String, "roleArn", required: true

    # Specifies whether bidirectional communication is enabled for this
    # association. If you set this value to `true`, you can mention the
    # agent in the configured Microsoft Teams channel and it responds in
    # that channel. If you omit this parameter or set it to `false`, the
    # agent only sends one-way notifications.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Represents a channel in a Microsoft Teams team that the DevOps Agent
  # service can send notifications to.
  class MSTeamsChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Microsoft Teams channel.
    member channel_name : ::String, "channelName", required: true

    # **Required.**
    # The unique identifier of the Microsoft Teams channel, for example
    # 19:abc123def456@thread.tacv2.
    member channel_id : ::String, "channelId", required: true

    define_shape_methods
  end

  # Configuration for connecting a Microsoft Teams team to the DevOps Agent
  # service. Use this configuration to specify which team to connect and how
  # to route agent notifications to channels within that team.
  class MSTeamsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Microsoft Teams team to connect to the DevOps
    # Agent service.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The name of the Microsoft Teams team to connect to the DevOps Agent
    # service.
    member team_name : ::String, "teamName", required: true

    # **Required.**
    # The Microsoft Teams channels that receive agent notifications.
    member transmission_target : AWS::DevOpsAgent::MSTeamsTransmissionTarget, "transmissionTarget", required: true

    # The bidirectional communication configuration for the Microsoft Teams
    # integration. Provide this configuration with `enabled` set to `true`
    # to allow users to interact with the agent directly from Microsoft
    # Teams.
    member bidirectional : AWS::DevOpsAgent::MSTeamsBidirectionalConfiguration, "bidirectional"

    define_shape_methods
  end

  # Specifies the Microsoft Teams channels that receive different types of
  # agent notifications.
  class MSTeamsTransmissionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Microsoft Teams channel that receives notifications from the
    # On-call Agent.
    member ops_oncall_target : AWS::DevOpsAgent::MSTeamsChannel, "opsOncallTarget"

    # The Microsoft Teams channel that receives notifications from the SRE
    # Agent.
    member ops_sre_target : AWS::DevOpsAgent::MSTeamsChannel, "opsSRETarget"

    define_shape_methods
  end

  # A message in a conversation, either from the user or the assistant.
  module Message
    module Readers
      define_variant_readers(
        {as_user_message, Variants::UserMessage, ::Array(AWS::DevOpsAgent::UserMessageBlock::Type)},
        {as_assistant_message, Variants::AssistantMessage, ::Array(AWS::DevOpsAgent::AssistantMessageBlock::Type)},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A message from the user.
      class UserMessage
        getter value : ::Array(AWS::DevOpsAgent::UserMessageBlock::Type)

        def initialize(@value : ::Array(AWS::DevOpsAgent::UserMessageBlock::Type))
        end

        include Readers
        override_variant_reader(as_user_message, ::Array(AWS::DevOpsAgent::UserMessageBlock::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::DevOpsAgent::UserMessageBlock::Type
          pull.read_array { arr << AWS::DevOpsAgent::UserMessageBlock.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::DevOpsAgent::UserMessageBlock::JSONArrayConverter.to_json(value, json)
        end
      end

      # A message from the assistant.
      class AssistantMessage
        getter value : ::Array(AWS::DevOpsAgent::AssistantMessageBlock::Type)

        def initialize(@value : ::Array(AWS::DevOpsAgent::AssistantMessageBlock::Type))
        end

        include Readers
        override_variant_reader(as_assistant_message, ::Array(AWS::DevOpsAgent::AssistantMessageBlock::Type))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of AWS::DevOpsAgent::AssistantMessageBlock::Type
          pull.read_array { arr << AWS::DevOpsAgent::AssistantMessageBlock.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          AWS::DevOpsAgent::AssistantMessageBlock::JSONArrayConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::UserMessage | Variants::AssistantMessage | Unknown

    define_variant_factories(
      {user_message, UserMessage, ::Array(AWS::DevOpsAgent::UserMessageBlock::Type)},
      {assistant_message, AssistantMessage, ::Array(AWS::DevOpsAgent::AssistantMessageBlock::Type)},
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
                 when "userMessage"      then Variants::UserMessage.new(pull)
                 when "assistantMessage" then Variants::AssistantMessage.new(pull)
                 else                         Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Message",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Message",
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
              in Variants::UserMessage      then "userMessage"
              in Variants::AssistantMessage then "assistantMessage"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::Message::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::Message.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::Message.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::Message.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::Message.to_json(__v, json) } }
        end
      end
    end
  end

  # AWS association type for monitoring account.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::MonitorAccountType, MonitorAccountType,
    {Monitor, "monitor", ""},
  )

  # Monthly recurrence
  class MonthlyRecurrence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Day of month the window recurs on
    member day_of_month : ::Int32, "dayOfMonth", required: true

    define_shape_methods
  end

  # Specifies how AWS Ops Agent reaches your application using a Release
  # Management Environment
  module NetworkAccessConfiguration
    module Readers
      define_variant_readers(
        {as_private_access, Variants::PrivateAccess, AWS::DevOpsAgent::PrivateNetworkAccess},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Private network access to the resource inside a VPC, using a private
      # connection.
      class PrivateAccess
        getter value : AWS::DevOpsAgent::PrivateNetworkAccess

        def initialize(@value : AWS::DevOpsAgent::PrivateNetworkAccess)
        end

        include Readers
        override_variant_reader(as_private_access, AWS::DevOpsAgent::PrivateNetworkAccess)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::PrivateNetworkAccess.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::PrivateAccess | Unknown

    define_variant_factories(
      {private_access, PrivateAccess, AWS::DevOpsAgent::PrivateNetworkAccess},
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
                 when "privateAccess" then Variants::PrivateAccess.new(pull)
                 else                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NetworkAccessConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NetworkAccessConfiguration",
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
              in Variants::PrivateAccess then "privateAccess"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::NetworkAccessConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::NetworkAccessConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::NetworkAccessConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::NetworkAccessConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::NetworkAccessConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # API key authentication configuration for New Relic service.
  class NewRelicApiKeyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # New Relic User API Key
    member api_key : ::String, "apiKey", required: true

    # **Required.**
    # New Relic Account ID
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # New Relic region (US or EU)
    member region : (AWS::DevOpsAgent::NewRelicRegion | ::String), "region", converter: AWS::DevOpsAgent::Converters::NewRelicRegion, required: true

    # List of monitored APM application IDs in New Relic
    member application_ids : ::Array(::String), "applicationIds"

    # List of globally unique IDs for New Relic resources (apps, hosts,
    # services)
    member entity_guids : ::Array(::String), "entityGuids"

    # List of alert policy IDs grouping related conditions
    member alert_policy_ids : ::Array(::String), "alertPolicyIds"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key="
      io << "[REDACTED]"
      io << ", account_id="
      @account_id.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", application_ids="
      @application_ids.inspect(io)
      io << ", entity_guids="
      @entity_guids.inspect(io)
      io << ", alert_policy_ids="
      @alert_policy_ids.inspect(io)
      io << ">"
    end
  end

  # The NewRelic region (determines API endpoint).
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::NewRelicRegion, NewRelicRegion,
    {Us, "US", "US region"},
    {Eu, "EU", "EU region"},
    {Jp, "JP", ""},
  )

  # Authorization configuration options for New Relic service.
  module NewRelicServiceAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_api_key, Variants::ApiKey, AWS::DevOpsAgent::NewRelicApiKeyConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # New Relic API Key authentication (apiKey, accountId, region).
      class ApiKey
        getter value : AWS::DevOpsAgent::NewRelicApiKeyConfig

        def initialize(@value : AWS::DevOpsAgent::NewRelicApiKeyConfig)
        end

        include Readers
        override_variant_reader(as_api_key, AWS::DevOpsAgent::NewRelicApiKeyConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::NewRelicApiKeyConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiKey | Unknown

    define_variant_factories(
      {api_key, ApiKey, AWS::DevOpsAgent::NewRelicApiKeyConfig},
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
                 when "apiKey" then Variants::ApiKey.new(pull)
                 else               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "NewRelicServiceAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "NewRelicServiceAuthorizationConfig",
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
              in Variants::ApiKey then "apiKey"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::NewRelicServiceAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Complete service details for New Relic integration.
  class NewRelicServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # New Relic MCP server authorization configuration.
    member authorization_config : AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::NewRelicServiceAuthorizationConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " authorization_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::NotificationDeliveryStatus, NotificationDeliveryStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # Criteria that choose which investigations post to an integration, by
  # priority, source integration and triage outcome. A field that you omit
  # doesn't filter.
  class NotificationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The investigation priorities that post to the integration. AWS Ops
    # Agent doesn't post updates about an investigation whose priority isn't
    # in this list.
    member priorities : ::Array((AWS::DevOpsAgent::NotificationFilterPriority | ::String)), "priorities", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::NotificationFilterPriority)

    # The IDs of the associations, in the same agent space, whose
    # investigations post to the integration. An investigation's source is
    # the integration that started it. An investigation without a source
    # always matches. Valid only on Slack and Microsoft Teams associations.
    member source_association_ids : ::Array(::String), "sourceAssociationIds"

    # The triage outcomes whose notices AWS Ops Agent leaves out. `LINKED`
    # leaves out notices that triage linked an incident to another
    # investigation, and `SKIPPED` leaves out notices that triage skipped
    # one. A left-out outcome also leaves out the later notice when the
    # incident is unlinked, unskipped or canceled.
    member excluded_triage_outcomes : ::Array((AWS::DevOpsAgent::NotificationFilterTriageOutcome | ::String)), "excludedTriageOutcomes", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::NotificationFilterTriageOutcome)

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::NotificationFilterPriority, NotificationFilterPriority,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
    {Minimal, "MINIMAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::NotificationFilterTriageOutcome, NotificationFilterTriageOutcome,
    {Linked, "LINKED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # Controls the notifications that AWS Ops Agent posts to an integration:
  # whether it posts, and which investigations it posts. An association
  # without a notification policy receives every notification.
  class NotificationPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Whether AWS Ops Agent posts notifications to the integration.
    # `DISABLED` stops investigation updates, mitigation updates, custom
    # agent notifications and triage notices. If you omit this field,
    # notifications are on.
    member delivery : (AWS::DevOpsAgent::NotificationDeliveryStatus | ::String), "delivery", converter: AWS::DevOpsAgent::Converters::NotificationDeliveryStatus

    # Chooses which investigations post to the integration. A post goes to
    # the integration only when it matches every field that you set. If you
    # omit this field, every investigation posts. The filter doesn't apply
    # to custom agent notifications.
    member filter : AWS::DevOpsAgent::NotificationFilter, "filter"

    define_shape_methods
  end

  # Details for completing OAuth authorization step.
  class OAuthAdditionalStepDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The URL to redirect the user to for OAuth authorization.
    member authorization_url : ::String, "authorizationUrl", required: true

    define_shape_methods
  end

  # Sort order options for journal operations
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::OrderType, OrderType,
    {Asc, "ASC", "Ascending order"},
    {Desc, "DESC", "Descending order"},
  )

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::OrgSourceAccountReasonCode, OrgSourceAccountReasonCode,
    {AccountSuspended, "accountSuspended", ""},
    {AccountNotInScope, "accountNotInScope", ""},
    {ManagementAccountNotSupported, "managementAccountNotSupported", ""},
    {StackInstanceInoperable, "stackInstanceInoperable", ""},
    {AccessDenied, "accessDenied", ""},
    {DeploymentFailed, "deploymentFailed", ""},
    {SecondaryAccountLimitExceeded, "secondaryAccountLimitExceeded", ""},
  )

  # Describes the current rollout state of an Amazon Web Services
  # Organization source configuration, including the number of accounts that
  # have been deployed to and any issues encountered during deployment.
  class OrgSourceDeploymentState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of accounts in the targeted Amazon Web Services
    # Organization or organizational unit that have successfully been
    # deployed to.
    member deployed_account_count : ::Int32, "deployedAccountCount"

    # The issues encountered while deploying the source configuration across
    # the accounts in the Amazon Web Services Organization.
    member issues : ::Array(AWS::DevOpsAgent::OrgSourceIssue), "issues"

    # The timestamp of the most recent evaluation of the organization-wide
    # deployment state.
    member last_evaluated_at : ::Time, "lastEvaluatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " deployed_account_count="
      @deployed_account_count.inspect(io)
      io << ", issues="
      io << "[REDACTED]"
      io << ", last_evaluated_at="
      @last_evaluated_at.inspect(io)
      io << ">"
    end
  end

  # Describes an issue encountered while deploying or evaluating an Amazon
  # Web Services Organization source configuration.
  class OrgSourceIssue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A code that identifies the reason for the issue.
    member reason_code : (AWS::DevOpsAgent::OrgSourceAccountReasonCode | ::String), "reasonCode", converter: AWS::DevOpsAgent::Converters::OrgSourceAccountReasonCode, required: true

    # **Required.**
    # The number of accounts affected by this issue.
    member account_count : ::Int32, "accountCount", required: true

    # **Required.**
    # The Amazon Web Services account IDs affected by this issue.
    member account_ids : ::Array(::String), "accountIds", required: true

    # A description of the issue.
    member message : ::String, "message"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " reason_code="
      @reason_code.inspect(io)
      io << ", account_count="
      @account_count.inspect(io)
      io << ", account_ids="
      @account_ids.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Authorization configuration options for PagerDuty service.
  module PagerDutyAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_o_auth_client_credentials, Variants::OAuthClientCredentials, AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # OAuth client credentials configuration.
      class OAuthClientCredentials
        getter value : AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig

        def initialize(@value : AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig)
        end

        include Readers
        override_variant_reader(as_o_auth_client_credentials, AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OAuthClientCredentials | Unknown

    define_variant_factories(
      {o_auth_client_credentials, OAuthClientCredentials, AWS::DevOpsAgent::PagerDutyOAuthClientCredentialsConfig},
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
                 when "oAuthClientCredentials" then Variants::OAuthClientCredentials.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PagerDutyAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PagerDutyAuthorizationConfig",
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
              in Variants::OAuthClientCredentials then "oAuthClientCredentials"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::PagerDutyAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::PagerDutyAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::PagerDutyAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::PagerDutyAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::PagerDutyAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for Pagerduty integration.
  class PagerDutyConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of Pagerduty service available for the association.
    member services : ::Array(::String), "services", required: true

    # **Required.**
    # Email to be used in Pagerduty API header
    member customer_email : ::String, "customerEmail", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " services="
      @services.inspect(io)
      io << ", customer_email="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Complete service details for PagerDuty integration
  class PagerDutyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # PagerDuty scopes.
    member scopes : ::Array(::String), "scopes", required: true

    # **Required.**
    # PagerDuty authorization configuration
    member authorization_config : AWS::DevOpsAgent::PagerDutyAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::PagerDutyAuthorizationConfig, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " scopes="
      @scopes.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # OAuth client credentials configuration for PagerDuty.
  class PagerDutyOAuthClientCredentialsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # OAuth client secret for authenticating with the service.
    member client_secret : ::String, "clientSecret", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A regex-based match condition. Passes when the value matches any
  # pattern.
  class PatternFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Anchored full-match regex patterns. The condition passes when the
    # value matches at least one pattern.
    member patterns : ::Array(::String), "patterns", required: true

    define_shape_methods
  end

  # Represents a pending message in an agent execution.
  class PendingMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this pending message.
    member message_id : ::String, "messageId", required: true

    # **Required.**
    # The message content.
    member message : AWS::DevOpsAgent::Message::Type, "message", converter: AWS::DevOpsAgent::Message, required: true

    define_shape_methods
  end

  # Services that can be registered via the post-registration API (excludes
  # OAuth 3LO services).
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::PostRegisterServiceSupportedService, PostRegisterServiceSupportedService,
    {Dynatrace, "dynatrace", ""},
    {Servicenow, "servicenow", ""},
    {Pagerduty, "pagerduty", ""},
    {Gitlab, "gitlab", ""},
    {Eventchannel, "eventChannel", ""},
    {McpServerNewrelic, "mcpservernewrelic", "NewRelic MCP server."},
    {McpServerGrafana, "mcpservergrafana", "Grafana MCP server."},
    {McpServerDatadog, "mcpserverdatadog", "Datadog MCP server."},
    {McpServer, "mcpserver", "Model Context Protocol server."},
    {McpServerSplunk, "mcpserversplunk", "Splunk MCP server."},
    {AzureIdentity, "azureidentity", "Azure Service with AWS Outbound Identity Federation."},
    {McpServerSigv4, "mcpserversigv4", "SigV4-authenticated MCP server."},
    {RemoteAgent, "remoteagent", "Remote A2A agent with token-based authentication (API key or OAuth)."},
    {RemoteAgentSigv4, "remoteagentsigv4", "Remote A2A agent with SigV4 authentication."},
    {Agentspace, "agentspace", ""},
  )

  # Priority levels for tasks, from highest to lowest urgency
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::Priority, Priority,
    {Critical, "CRITICAL", "Highest priority"},
    {High, "HIGH", "High priority"},
    {Medium, "MEDIUM", "Medium priority"},
    {Low, "LOW", "Low priority"},
    {Minimal, "MINIMAL", "Minimal priority"},
  )

  # Private Connection mode — either service-managed or self-managed.
  module PrivateConnectionMode
    module Readers
      define_variant_readers(
        {as_service_managed, Variants::ServiceManaged, AWS::DevOpsAgent::ServiceManagedInput},
        {as_self_managed, Variants::SelfManaged, AWS::DevOpsAgent::SelfManagedInput},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Service manages the Resource Gateway lifecycle.
      class ServiceManaged
        getter value : AWS::DevOpsAgent::ServiceManagedInput

        def initialize(@value : AWS::DevOpsAgent::ServiceManagedInput)
        end

        include Readers
        override_variant_reader(as_service_managed, AWS::DevOpsAgent::ServiceManagedInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ServiceManagedInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Caller manages their own resource configuration.
      class SelfManaged
        getter value : AWS::DevOpsAgent::SelfManagedInput

        def initialize(@value : AWS::DevOpsAgent::SelfManagedInput)
        end

        include Readers
        override_variant_reader(as_self_managed, AWS::DevOpsAgent::SelfManagedInput)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SelfManagedInput.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ServiceManaged | Variants::SelfManaged | Unknown

    define_variant_factories(
      {service_managed, ServiceManaged, AWS::DevOpsAgent::ServiceManagedInput},
      {self_managed, SelfManaged, AWS::DevOpsAgent::SelfManagedInput},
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
                 when "serviceManaged" then Variants::ServiceManaged.new(pull)
                 when "selfManaged"    then Variants::SelfManaged.new(pull)
                 else                       Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "PrivateConnectionMode",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "PrivateConnectionMode",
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
              in Variants::ServiceManaged then "serviceManaged"
              in Variants::SelfManaged    then "selfManaged"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::PrivateConnectionMode::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::PrivateConnectionMode.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::PrivateConnectionMode.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::PrivateConnectionMode.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::PrivateConnectionMode.to_json(__v, json) } }
        end
      end
    end
  end

  # Status of a Private Connection.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::PrivateConnectionStatus, PrivateConnectionStatus,
    {Active, "ACTIVE", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Summary of a Private Connection.
  class PrivateConnectionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the Private Connection.
    member type_ : (AWS::DevOpsAgent::PrivateConnectionType | ::String), "type", converter: AWS::DevOpsAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The status of the Private Connection.
    member status : (AWS::DevOpsAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::PrivateConnectionStatus, required: true

    # The service-managed Resource Gateway ARN. Only present for
    # service-managed Private Connections.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # IP address or DNS name of the target resource. Only present for
    # service-managed Private Connections.
    member host_address : ::String, "hostAddress"

    # VPC identifier of the service-managed Resource Gateway. Only present
    # for service-managed Private Connections.
    member vpc_id : ::String, "vpcId"

    # The Resource Configuration ARN. Only present for self-managed Private
    # Connections.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The expiry time of the certificate associated with the Private
    # Connection. Only present when a certificate is associated.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # DNS resolution mode for the Private Connection's resource gateway.
    member dns_resolution : (AWS::DevOpsAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::DevOpsAgent::Converters::ResourceConfigDnsResolution

    # Message describing the reason for a failed Private Connection, if
    # applicable.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # The type of Private Connection.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::PrivateConnectionType, PrivateConnectionType,
    {SelfManaged, "SELF_MANAGED", ""},
    {ServiceManaged, "SERVICE_MANAGED", ""},
  )

  # Private network access to the resource inside a VPC, using a private
  # connection.
  class PrivateNetworkAccess
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Name of the private connection that supplies the VPC configuration for
    # this release management environment.
    member private_connection_name : ::String, "privateConnectionName", required: true

    # **Required.**
    # Role ARN that AWS Ops Agent assumes at runtime to connect to your VPC.
    member runtime_role_arn : ::String, "runtimeRoleArn", required: true

    define_shape_methods
  end

  # Represents a recommendation with all its properties and metadata
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the agent space this recommendation belongs to
    member agent_space_arn : ::String, "agentSpaceArn", required: true

    # **Required.**
    # The unique identifier for this recommendation
    member recommendation_id : ::String, "recommendationId", required: true

    # **Required.**
    # ID of the task that generated the recommendation
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The title of the recommendation
    member title : ::String, "title", required: true

    # **Required.**
    # Content of the recommendation
    member content : AWS::DevOpsAgent::RecommendationContent, "content", required: true

    # **Required.**
    # Current status of the recommendation
    member status : (AWS::DevOpsAgent::RecommendationStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::RecommendationStatus, required: true

    # **Required.**
    # Priority level of the recommendation
    member priority : (AWS::DevOpsAgent::RecommendationPriority | ::String), "priority", converter: AWS::DevOpsAgent::Converters::RecommendationPriority, required: true

    # **Required.**
    # Timestamp when this recommendation was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Timestamp when this recommendation was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Version number for optimistic locking
    member version : ::Int64, "version", required: true

    # ID of the goal this recommendation is associated with
    member goal_id : ::String, "goalId"

    # Version of the goal at the time this recommendation was generated
    member goal_version : ::Int64, "goalVersion"

    # Additional context for recommendation
    member additional_context : ::String, "additionalContext"

    # Position in ranked list (1 = highest priority)
    member rank_position : ::Int32, "rankPosition"

    # Timestamp when the recommendation was last ranked
    member ranked_at : ::Time, "rankedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Content of a recommendation
  class RecommendationContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A brief summary of the recommendation.
    member summary : ::String, "summary", required: true

    # Agent-ready specification with detailed implementation steps
    member spec : ::String, "spec"

    define_shape_methods
  end

  # Priority level of a recommendation
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::RecommendationPriority, RecommendationPriority,
    {High, "HIGH", "High priority recommendation requiring immediate attention"},
    {Medium, "MEDIUM", "Medium priority recommendation for normal processing"},
    {Low, "LOW", "Low priority recommendation that can be addressed later"},
  )

  # Status of a recommendation
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::RecommendationStatus, RecommendationStatus,
    {Proposed, "PROPOSED", "Recommendation has been generated but not yet acted upon"},
    {Accepted, "ACCEPTED", "Recommendation has been accepted by the user"},
    {Rejected, "REJECTED", "Recommendation has been rejected by the user"},
    {Closed, "CLOSED", "Recommendation has been closed and is no longer relevant"},
    {Completed, "COMPLETED", "Recommendation has been completed by the user"},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", "Recommendation is being actively updated"},
  )

  # Recurrence cadence for a time-range schedule
  module Recurrence
    module Readers
      define_variant_readers(
        {as_daily, Variants::Daily, AWS::DevOpsAgent::DailyRecurrence},
        {as_weekly, Variants::Weekly, AWS::DevOpsAgent::WeeklyRecurrence},
        {as_monthly, Variants::Monthly, AWS::DevOpsAgent::MonthlyRecurrence},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The window recurs every day
      class Daily
        getter value : AWS::DevOpsAgent::DailyRecurrence

        def initialize(@value : AWS::DevOpsAgent::DailyRecurrence)
        end

        include Readers
        override_variant_reader(as_daily, AWS::DevOpsAgent::DailyRecurrence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::DailyRecurrence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The window recurs once per week
      class Weekly
        getter value : AWS::DevOpsAgent::WeeklyRecurrence

        def initialize(@value : AWS::DevOpsAgent::WeeklyRecurrence)
        end

        include Readers
        override_variant_reader(as_weekly, AWS::DevOpsAgent::WeeklyRecurrence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::WeeklyRecurrence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The window recurs once per month
      class Monthly
        getter value : AWS::DevOpsAgent::MonthlyRecurrence

        def initialize(@value : AWS::DevOpsAgent::MonthlyRecurrence)
        end

        include Readers
        override_variant_reader(as_monthly, AWS::DevOpsAgent::MonthlyRecurrence)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MonthlyRecurrence.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Daily | Variants::Weekly | Variants::Monthly | Unknown

    define_variant_factories(
      {daily, Daily, AWS::DevOpsAgent::DailyRecurrence},
      {weekly, Weekly, AWS::DevOpsAgent::WeeklyRecurrence},
      {monthly, Monthly, AWS::DevOpsAgent::MonthlyRecurrence},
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
                 when "daily"   then Variants::Daily.new(pull)
                 when "weekly"  then Variants::Weekly.new(pull)
                 when "monthly" then Variants::Monthly.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Recurrence",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Recurrence",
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
              in Variants::Daily   then "daily"
              in Variants::Weekly  then "weekly"
              in Variants::Monthly then "monthly"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::Recurrence::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::Recurrence.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::Recurrence.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::Recurrence.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::Recurrence.to_json(__v, json) } }
        end
      end
    end
  end

  # Reference information linking a task to external systems - for input
  # with validation
  class ReferenceInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the external system
    member system : ::String, "system", required: true

    # **Required.**
    # The unique identifier in the external system
    member reference_id : ::String, "referenceId", required: true

    # **Required.**
    # URL to access the reference in the external system
    member reference_url : ::String, "referenceUrl", required: true

    # **Required.**
    # Association identifier of the external system
    member association_id : ::String, "associationId", required: true

    # Optional title for the reference
    member title : ::String, "title"

    define_shape_methods
  end

  # Reference information linking a task to external systems - for output
  # without validation
  class ReferenceOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the external system
    member system : ::String, "system", required: true

    # **Required.**
    # The unique identifier in the external system
    member reference_id : ::String, "referenceId", required: true

    # **Required.**
    # URL to access the reference in the external system
    member reference_url : ::String, "referenceUrl", required: true

    # **Required.**
    # Association identifier of the external system
    member association_id : ::String, "associationId", required: true

    # Optional title for the reference
    member title : ::String, "title"

    define_shape_methods
  end

  # Input for registering a new service with the platform.
  class RegisterServiceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member service : (AWS::DevOpsAgent::PostRegisterServiceSupportedService | ::String), "service", converter: AWS::DevOpsAgent::Converters::PostRegisterServiceSupportedService, ignore_serialize: true, required: true, http: {location: :label, wire: "service"}

    # **Required.**
    # Service-specific authorization configuration parameters
    member service_details : AWS::DevOpsAgent::ServiceDetails::Type, "serviceDetails", converter: AWS::DevOpsAgent::ServiceDetails, required: true

    # The ARN of the AWS Key Management Service (AWS KMS) customer managed
    # key that's used to encrypt resources.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The name of the private connection to use for VPC connectivity.
    member private_connection_name : ::String, "privateConnectionName"

    # The name of the private connection to use for API calls (target URL)
    # only. Cannot be specified when privateConnectionName is provided.
    member target_url_private_connection_name : ::String, "targetUrlPrivateConnectionName"

    # The name of the private connection to use for OAuth token exchange
    # requests only. Cannot be specified when privateConnectionName is
    # provided.
    member exchange_url_private_connection_name : ::String, "exchangeUrlPrivateConnectionName"

    # The display name for the service registration.
    member name : ::String, "name"

    # Tags to add to the Service at registration time.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service="
      @service.inspect(io)
      io << ", service_details="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", private_connection_name="
      @private_connection_name.inspect(io)
      io << ", target_url_private_connection_name="
      @target_url_private_connection_name.inspect(io)
      io << ", exchange_url_private_connection_name="
      @exchange_url_private_connection_name.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Output containing the service ID and any additional steps required for
  # registration.
  class RegisterServiceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Service ID - present when registration is complete, absent when
    # additional steps are required
    member service_id : ::String, "serviceId"

    # Indicates if additional steps are required to complete service
    # registration (e.g., 3-legged OAuth)
    member additional_step : AWS::DevOpsAgent::AdditionalServiceRegistrationStep::Type, "additionalStep", converter: AWS::DevOpsAgent::AdditionalServiceRegistrationStep

    # The ARN of the AWS Key Management Service (AWS KMS) customer managed
    # key that's used to encrypt resources.
    member kms_key_arn : ::String, "kmsKeyArn"

    # Tags associated with the registered Service.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Contains the configuration details for a service of type AgentSpace that
  # has been registered.
  class RegisteredAgentSpaceServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role that AWS Ops Agent
    # assumes as this AgentSpace's identity when it calls linked
    # AgentSpaces.
    member assumable_role_arn : ::String, "assumableRoleArn", required: true

    define_shape_methods
  end

  # Details specific to a registered Azure DevOps service.
  class RegisteredAzureDevOpsServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Azure DevOps Organization name associated with the service.
    member organization_name : ::String, "organizationName", required: true

    define_shape_methods
  end

  # Details specific to a registered Azure identity using AWS Outbound
  # Identity Federation.
  class RegisteredAzureIdentityDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Azure Active Directory tenant ID for the identity.
    member tenant_id : ::String, "tenantId", required: true

    # **Required.**
    # The client ID of the service principal or managed identity used for
    # authentication.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # The role ARN to be assumed by AWS Ops Agent for requesting Web
    # Identity Token.
    member web_identity_role_arn : ::String, "webIdentityRoleArn", required: true

    # **Required.**
    # The audiences for the Web Identity Token.
    member web_identity_token_audiences : ::Array(::String), "webIdentityTokenAudiences", required: true

    define_shape_methods
  end

  # Details specific to a registered GitLab instance.
  class RegisteredGitLabServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The GitLab instance URL.
    member target_url : ::String, "targetUrl", required: true

    # **Required.**
    # Type of GitLab access token
    member token_type : (AWS::DevOpsAgent::GitLabTokenType | ::String), "tokenType", converter: AWS::DevOpsAgent::Converters::GitLabTokenType, required: true

    # Optional GitLab group ID for group-level access tokens
    member group_id : ::String, "groupId"

    define_shape_methods
  end

  # Details specific to a registered GitHub service.
  class RegisteredGithubServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The GitHub repository owner name.
    member owner : ::String, "owner", required: true

    # **Required.**
    # The GitHub repository owner type.
    member owner_type : (AWS::DevOpsAgent::GithubRepoOwnerType | ::String), "ownerType", converter: AWS::DevOpsAgent::Converters::GithubRepoOwnerType, required: true

    # The GitHub Enterprise Server instance URL (absent for github.com).
    member target_url : ::String, "targetUrl"

    define_shape_methods
  end

  # Details specific to a registered Grafana server, used by the built-in
  # MCP server.
  class RegisteredGrafanaServerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Grafana instance URL (e.g., https://your-instance.grafana.net)
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The authz method used by the MCP server.
    member authorization_method : (AWS::DevOpsAgent::MCPServerAuthorizationMethod | ::String), "authorizationMethod", converter: AWS::DevOpsAgent::Converters::MCPServerAuthorizationMethod, required: true

    define_shape_methods
  end

  # Details specific to a registered MCP (Model Context Protocol) server.
  class RegisteredMCPServerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # The MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The MCP server uses this authorization method.
    member authorization_method : (AWS::DevOpsAgent::MCPServerAuthorizationMethod | ::String), "authorizationMethod", converter: AWS::DevOpsAgent::Converters::MCPServerAuthorizationMethod, required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    # If the MCP server uses API key authentication, these details are
    # provided.
    member api_key_header : ::String, "apiKeyHeader"

    # The configured custom authentication header names when the MCP server
    # uses custom-header authentication. Secret values are not returned.
    member custom_header_names : ::Array(::String), "customHeaderNames"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_method="
      @authorization_method.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", api_key_header="
      @api_key_header.inspect(io)
      io << ", custom_header_names="
      @custom_header_names.inspect(io)
      io << ">"
    end
  end

  # Details specific to a registered SigV4-authenticated MCP server.
  class RegisteredMCPServerSigV4Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # MCP server name.
    member name : ::String, "name", required: true

    # **Required.**
    # MCP server endpoint URL.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # AWS region for SigV4 signing. Use '*' for SigV4a multi-region signing.
    member region : ::String, "region", required: true

    # **Required.**
    # AWS service name for SigV4 signing.
    member service : ::String, "service", required: true

    # **Required.**
    # **Deprecated since 2026-05-27.** Use mcpRoleArn instead.
    #
    # IAM role ARN to assume for SigV4 signing.
    member role_arn : ::String, "roleArn", default: "", required: true

    # Optional description for the MCP server.
    member description : ::String, "description"

    member mcp_role_arn : ::String, "mcpRoleArn"

    # Custom headers for the SigV4 MCP server.
    member custom_headers : ::Hash(::String, ::String), "customHeaders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", mcp_role_arn="
      @mcp_role_arn.inspect(io)
      io << ", custom_headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details specific to a registered NewRelic instance.
  class RegisteredNewRelicDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The NewRelic account ID.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The NewRelic region (determines API endpoint).
    member region : (AWS::DevOpsAgent::NewRelicRegion | ::String), "region", converter: AWS::DevOpsAgent::Converters::NewRelicRegion, required: true

    # Optional user description.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_id="
      @account_id.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Details specific to a registered PagerDuty service.
  class RegisteredPagerDutyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The scopes that were assigned to the service
    member scopes : ::Array(::String), "scopes", required: true

    define_shape_methods
  end

  # Details specific to a registered token-based remote A2A agent.
  class RegisteredRemoteAgentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The authorization method used by the remote agent.
    member authorization_method : (AWS::DevOpsAgent::RemoteAgentAuthorizationMethod | ::String), "authorizationMethod", converter: AWS::DevOpsAgent::Converters::RemoteAgentAuthorizationMethod, required: true

    member description : ::String, "description"

    # If the remote agent uses API key authentication, the header name.
    member api_key_header : ::String, "apiKeyHeader"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_method="
      @authorization_method.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", api_key_header="
      @api_key_header.inspect(io)
      io << ">"
    end
  end

  # Details specific to a registered SigV4-authenticated remote A2A agent.
  class RegisteredRemoteAgentSigV4Details
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    member region : ::String, "region", required: true

    # **Required.**
    # The AWS service name for SigV4 signing.
    member service : ::String, "service", required: true

    member description : ::String, "description"

    member role_arn : ::String, "roleArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", service="
      @service.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", role_arn="
      @role_arn.inspect(io)
      io << ">"
    end
  end

  # Represents a registered service with its configuration and accessible
  # resources.
  class RegisteredService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of a service.
    member service_id : ::String, "serviceId", required: true

    # **Required.**
    # The service type e.g github or dynatrace
    member service_type : (AWS::DevOpsAgent::Service | ::String), "serviceType", converter: AWS::DevOpsAgent::Converters::Service, required: true

    # The display name of the registered service.
    member name : ::String, "name"

    # List of accessible resources for this service.
    member accessible_resources : ::Array(::AWS::Document), "accessibleResources"

    # Additional details specific to the service type.
    member additional_service_details : AWS::DevOpsAgent::AdditionalServiceDetails::Type, "additionalServiceDetails", converter: AWS::DevOpsAgent::AdditionalServiceDetails

    # The ARN of the AWS Key Management Service (AWS KMS) customer managed
    # key that's used to encrypt resources.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The name of the private connection used for VPC connectivity.
    member private_connection_name : ::String, "privateConnectionName"

    # **Required.**
    # The timestamp when the service was registered.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The timestamp when the service was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " service_id="
      @service_id.inspect(io)
      io << ", service_type="
      @service_type.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", accessible_resources="
      @accessible_resources.inspect(io)
      io << ", additional_service_details="
      io << "[REDACTED]"
      io << ", kms_key_arn="
      @kms_key_arn.inspect(io)
      io << ", private_connection_name="
      @private_connection_name.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ">"
    end
  end

  # Details specific to a registered ServiceNow instance.
  class RegisteredServiceNowDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ServiceNow instance url
    member instance_url : ::String, "instanceUrl"

    define_shape_methods
  end

  # Details specific to a registered Slack workspace.
  class RegisteredSlackServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Slack team ID.
    member team_id : ::String, "teamId", required: true

    # **Required.**
    # The Slack team name.
    member team_name : ::String, "teamName", required: true

    define_shape_methods
  end

  # Configuration for a release management environment.
  class ReleaseManagementConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name for this release management environment.
    member name : ::String, "name", required: true

    # **Required.**
    # Specifies how AWS Ops Agent reaches your application using a Release
    # Management Environment
    member network_access : AWS::DevOpsAgent::NetworkAccessConfiguration::Type, "networkAccess", converter: AWS::DevOpsAgent::NetworkAccessConfiguration, required: true

    define_shape_methods
  end

  # API key configuration for remote A2A agent.
  class RemoteAgentAPIKeyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User friendly API key name specified by end user.
    member api_key_name : ::String, "apiKeyName", required: true

    # **Required.**
    # API key value for authenticating with the service.
    member api_key_value : ::String, "apiKeyValue", required: true

    # **Required.**
    # HTTP header name to send the API key in requests to the service.
    member api_key_header : ::String, "apiKeyHeader", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " api_key_name="
      @api_key_name.inspect(io)
      io << ", api_key_value="
      io << "[REDACTED]"
      io << ", api_key_header="
      @api_key_header.inspect(io)
      io << ">"
    end
  end

  # Authorization configuration for remote A2A agents with token-based auth
  # (API key, OAuth, bearer token).
  module RemoteAgentAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_api_key, Variants::ApiKey, AWS::DevOpsAgent::RemoteAgentAPIKeyConfig},
        {as_o_auth_client_credentials, Variants::OAuthClientCredentials, AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig},
        {as_bearer_token, Variants::BearerToken, AWS::DevOpsAgent::RemoteAgentBearerTokenConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Remote agent configuration with API key authentication.
      class ApiKey
        getter value : AWS::DevOpsAgent::RemoteAgentAPIKeyConfig

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentAPIKeyConfig)
        end

        include Readers
        override_variant_reader(as_api_key, AWS::DevOpsAgent::RemoteAgentAPIKeyConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentAPIKeyConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote agent configuration with OAuth client credentials.
      class OAuthClientCredentials
        getter value : AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig)
        end

        include Readers
        override_variant_reader(as_o_auth_client_credentials, AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote agent configuration with Bearer token (RFC 6750).
      class BearerToken
        getter value : AWS::DevOpsAgent::RemoteAgentBearerTokenConfig

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentBearerTokenConfig)
        end

        include Readers
        override_variant_reader(as_bearer_token, AWS::DevOpsAgent::RemoteAgentBearerTokenConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentBearerTokenConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ApiKey | Variants::OAuthClientCredentials | Variants::BearerToken | Unknown

    define_variant_factories(
      {api_key, ApiKey, AWS::DevOpsAgent::RemoteAgentAPIKeyConfig},
      {o_auth_client_credentials, OAuthClientCredentials, AWS::DevOpsAgent::RemoteAgentOAuthClientCredentialsConfig},
      {bearer_token, BearerToken, AWS::DevOpsAgent::RemoteAgentBearerTokenConfig},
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
                 when "apiKey"                 then Variants::ApiKey.new(pull)
                 when "oAuthClientCredentials" then Variants::OAuthClientCredentials.new(pull)
                 when "bearerToken"            then Variants::BearerToken.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RemoteAgentAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RemoteAgentAuthorizationConfig",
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
              in Variants::ApiKey                 then "apiKey"
              in Variants::OAuthClientCredentials then "oAuthClientCredentials"
              in Variants::BearerToken            then "bearerToken"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::RemoteAgentAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::RemoteAgentAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::RemoteAgentAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::RemoteAgentAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::RemoteAgentAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Supported authorization methods for remote A2A agents.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::RemoteAgentAuthorizationMethod, RemoteAgentAuthorizationMethod,
    {OauthClientCredentials, "oauth-client-credentials", "OAuth 2.0 client credentials flow."},
    {ApiKey, "api-key", "API key-based authentication."},
    {BearerToken, "bearer-token", "Bearer token authentication (RFC 6750)."},
  )

  # Bearer token configuration for remote A2A agent (RFC 6750).
  class RemoteAgentBearerTokenConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # User friendly bearer token name specified by end user.
    member token_name : ::String, "tokenName", required: true

    # **Required.**
    # Bearer token value in alphanumeric for authenticating with the
    # service.
    member token_value : ::String, "tokenValue", required: true

    # HTTP header name to send the bearer token in requests to the service.
    # Defaults to 'Authorization' per RFC 6750.
    member authorization_header : ::String, "authorizationHeader", default: "Authorization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " token_name="
      @token_name.inspect(io)
      io << ", token_value="
      io << "[REDACTED]"
      io << ", authorization_header="
      @authorization_header.inspect(io)
      io << ">"
    end
  end

  # Configuration for token-based remote A2A agent integration.
  class RemoteAgentConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # OAuth client credentials configuration for remote A2A agent.
  class RemoteAgentOAuthClientCredentialsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # OAuth client secret for authenticating with the service.
    member client_secret : ::String, "clientSecret", required: true

    # **Required.**
    # OAuth token exchange URL.
    member exchange_url : ::String, "exchangeUrl", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    # OAuth scopes for authentication.
    member scopes : ::Array(::String), "scopes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", exchange_url="
      @exchange_url.inspect(io)
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ", scopes="
      @scopes.inspect(io)
      io << ">"
    end
  end

  # Complete service details for token-based remote A2A agent integration.
  class RemoteAgentServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # Remote agent authorization configuration.
    member authorization_config : AWS::DevOpsAgent::RemoteAgentAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::RemoteAgentAuthorizationConfig, required: true

    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # SigV4 authorization configuration for remote A2A agent.
  class RemoteAgentSigV4AuthorizationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member region : ::String, "region", required: true

    # **Required.**
    # The AWS service name for SigV4 signing.
    member service : ::String, "service", required: true

    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # Configuration for SigV4-authenticated remote A2A agent integration.
  class RemoteAgentSigV4Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # Complete service details for SigV4-authenticated remote A2A agent
  # integration.
  class RemoteAgentSigV4ServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member name : ::String, "name", required: true

    # **Required.**
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # Remote agent SigV4 authorization configuration.
    member authorization_config : AWS::DevOpsAgent::RemoteAgentSigV4AuthorizationConfig, "authorizationConfig", required: true

    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", endpoint="
      @endpoint.inspect(io)
      io << ", authorization_config="
      @authorization_config.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # DNS resolution mode for a Resource Gateway.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ResourceConfigDnsResolution, ResourceConfigDnsResolution,
    {Public, "PUBLIC", "Use public DNS resolution for resources behind this resource gateway."},
    {InVpc, "IN_VPC", "Enable private DNS resolution within VPC for resources behind this\nresource gateway."},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing which resource was not found.
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested resource could not be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Expression-based schedule condition. CreateTrigger callers using this
  # condition supply expression and omit spec. Trigger responses always use
  # this condition, include the persisted or derived expression, and also
  # include spec when the trigger was created from a structured schedule.
  class ScheduleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # EventBridge cron or rate expression. Required for existing request and
    # response compatibility. For a structured schedule response, this is
    # the expression derived by Backlog.
    member expression : ::String, "expression"

    # Structured schedule source of truth (cron | timeRange). On
    # CreateTrigger supply exactly one of spec or expression. Present in
    # responses together with the derived expression for structured
    # triggers.
    member spec : AWS::DevOpsAgent::ScheduleSpec::Type, "spec", converter: AWS::DevOpsAgent::ScheduleSpec

    define_shape_methods
  end

  # Structured schedule specification. Select exactly one schedule form.
  module ScheduleSpec
    module Readers
      define_variant_readers(
        {as_cron, Variants::Cron, AWS::DevOpsAgent::CronSchedule},
        {as_time_range, Variants::TimeRange, AWS::DevOpsAgent::TimeRangeSchedule},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Runs on an EventBridge cron or rate cadence
      class Cron
        getter value : AWS::DevOpsAgent::CronSchedule

        def initialize(@value : AWS::DevOpsAgent::CronSchedule)
        end

        include Readers
        override_variant_reader(as_cron, AWS::DevOpsAgent::CronSchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::CronSchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Runs within a recurring time-of-day window
      class TimeRange
        getter value : AWS::DevOpsAgent::TimeRangeSchedule

        def initialize(@value : AWS::DevOpsAgent::TimeRangeSchedule)
        end

        include Readers
        override_variant_reader(as_time_range, AWS::DevOpsAgent::TimeRangeSchedule)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::TimeRangeSchedule.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Cron | Variants::TimeRange | Unknown

    define_variant_factories(
      {cron, Cron, AWS::DevOpsAgent::CronSchedule},
      {time_range, TimeRange, AWS::DevOpsAgent::TimeRangeSchedule},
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
                 when "cron"      then Variants::Cron.new(pull)
                 when "timeRange" then Variants::TimeRange.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ScheduleSpec",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ScheduleSpec",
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
              in Variants::Cron      then "cron"
              in Variants::TimeRange then "timeRange"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::ScheduleSpec::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::ScheduleSpec.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::ScheduleSpec.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::ScheduleSpec.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::ScheduleSpec.to_json(__v, json) } }
        end
      end
    end
  end

  # State of Goal Schedule. Mirrors EventBridge Scheduler State
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::SchedulerState, SchedulerState,
    {Enabled, "ENABLED", "Schedule is enabled and will trigger goal evaluations"},
    {Disabled, "DISABLED", "Schedule is disabled and will not trigger goal evaluations"},
  )

  # Configuration for a self-managed Private Connection.
  class SelfManagedInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID or ARN of the resource configuration.
    member resource_configuration_id : ::String, "resourceConfigurationId", required: true

    # Certificate for the Private Connection.
    member certificate : ::String, "certificate"

    define_shape_methods
  end

  # Union of possible delta payloads within a content block delta event
  module SendMessageContentBlockDelta
    module Readers
      define_variant_readers(
        {as_text_delta, Variants::TextDelta, AWS::DevOpsAgent::SendMessageTextDelta},
        {as_json_delta, Variants::JsonDelta, AWS::DevOpsAgent::SendMessageJsonDelta},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text delta for text-based content blocks
      class TextDelta
        getter value : AWS::DevOpsAgent::SendMessageTextDelta

        def initialize(@value : AWS::DevOpsAgent::SendMessageTextDelta)
        end

        include Readers
        override_variant_reader(as_text_delta, AWS::DevOpsAgent::SendMessageTextDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageTextDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # JSON delta for structured content blocks
      class JsonDelta
        getter value : AWS::DevOpsAgent::SendMessageJsonDelta

        def initialize(@value : AWS::DevOpsAgent::SendMessageJsonDelta)
        end

        include Readers
        override_variant_reader(as_json_delta, AWS::DevOpsAgent::SendMessageJsonDelta)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageJsonDelta.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextDelta | Variants::JsonDelta | Unknown

    define_variant_factories(
      {text_delta, TextDelta, AWS::DevOpsAgent::SendMessageTextDelta},
      {json_delta, JsonDelta, AWS::DevOpsAgent::SendMessageJsonDelta},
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
                 when "textDelta" then Variants::TextDelta.new(pull)
                 when "jsonDelta" then Variants::JsonDelta.new(pull)
                 else                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SendMessageContentBlockDelta",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SendMessageContentBlockDelta",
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
              in Variants::TextDelta then "textDelta"
              in Variants::JsonDelta then "jsonDelta"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::SendMessageContentBlockDelta::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::SendMessageContentBlockDelta.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::SendMessageContentBlockDelta.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::SendMessageContentBlockDelta.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::SendMessageContentBlockDelta.to_json(__v, json) } }
        end
      end
    end
  end

  # Event emitted for each incremental content delta within a content block
  class SendMessageContentBlockDeltaEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Zero-based index of the content block
    member index : ::Int32, "index"

    # The incremental content delta
    member delta : AWS::DevOpsAgent::SendMessageContentBlockDelta::Type, "delta", converter: AWS::DevOpsAgent::SendMessageContentBlockDelta

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event emitted when a new content block starts
  class SendMessageContentBlockStartEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Zero-based index of the content block
    member index : ::Int32, "index"

    # The type of content in this block
    member type_ : ::String, "type"

    # Block identifier
    member id : ::String, "id"

    # Optional parent block ID for nested content blocks (e.g. subagent tool
    # calls)
    member parent_id : ::String, "parentId"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event emitted when a content block is complete
  class SendMessageContentBlockStopEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Zero-based index of the content block
    member index : ::Int32, "index"

    # The type of content in this block
    member type_ : ::String, "type"

    # The accumulated complete content text
    member text : ::String, "text"

    # Whether this is the final content block in the response
    member last : ::Bool, "last"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Context object for additional message metadata
  class SendMessageContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The current page or view the user is on
    member current_page : ::String, "currentPage"

    # The ID of the last message in the conversation
    member last_message : ::String, "lastMessage"

    # Response to a UI prompt (not a text conversation message). Set this to
    # the sentinel value `"APPROVAL_ACTION"` when the request is resuming a
    # paused execution after an approval decision; in that case the
    # structured decision is provided on the sibling `approvalAction`
    # member. Preserved as a String for backward compatibility: clients that
    # predate the typed approval field may still encode UI-prompt responses
    # as JSON in this field.
    member user_action_response : ::String, "userActionResponse"

    # An approval decision supplied when resuming a paused agent execution.
    # When an agent execution pauses to request approval for an elevated
    # action, SendMessage streams an approval request carrying interrupt
    # identifiers. To resume the paused execution, call SendMessage again
    # with `userActionResponse` set to `"APPROVAL_ACTION"` and this member
    # populated with those identifiers and the decision (APPROVED or
    # REJECTED). Optional; omit it for messages that are not resuming an
    # approval.
    member approval_action : AWS::DevOpsAgent::ApprovalAction, "approvalAction"

    define_shape_methods
  end

  # Event stream for chat message responses using the content block model.
  # Events follow a lifecycle: responseCreated -> responseInProgress ->
  # (contentBlockStart/contentBlockDelta/contentBlockStop events) ->
  # responseCompleted|responseFailed SendMessage always uses content block
  # mode — legacy per-field events (outputTextDelta,
  # functionCallArgumentsDelta, etc.) are not emitted.
  module SendMessageEvents
    module Readers
      define_variant_readers(
        {as_response_created, Variants::ResponseCreated, AWS::DevOpsAgent::SendMessageResponseCreatedEvent},
        {as_response_in_progress, Variants::ResponseInProgress, AWS::DevOpsAgent::SendMessageResponseInProgressEvent},
        {as_response_completed, Variants::ResponseCompleted, AWS::DevOpsAgent::SendMessageResponseCompletedEvent},
        {as_response_failed, Variants::ResponseFailed, AWS::DevOpsAgent::SendMessageResponseFailedEvent},
        {as_summary, Variants::Summary, AWS::DevOpsAgent::SendMessageSummaryEvent},
        {as_heartbeat, Variants::Heartbeat, AWS::DevOpsAgent::SendMessageHeartbeatEvent},
        {as_content_block_start, Variants::ContentBlockStart, AWS::DevOpsAgent::SendMessageContentBlockStartEvent},
        {as_content_block_delta, Variants::ContentBlockDelta, AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent},
        {as_content_block_stop, Variants::ContentBlockStop, AWS::DevOpsAgent::SendMessageContentBlockStopEvent},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Emitted when the response is created
      class ResponseCreated
        getter value : AWS::DevOpsAgent::SendMessageResponseCreatedEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageResponseCreatedEvent)
        end

        include Readers
        override_variant_reader(as_response_created, AWS::DevOpsAgent::SendMessageResponseCreatedEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageResponseCreatedEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted while the response is being generated
      class ResponseInProgress
        getter value : AWS::DevOpsAgent::SendMessageResponseInProgressEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageResponseInProgressEvent)
        end

        include Readers
        override_variant_reader(as_response_in_progress, AWS::DevOpsAgent::SendMessageResponseInProgressEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageResponseInProgressEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted when the response completes successfully
      class ResponseCompleted
        getter value : AWS::DevOpsAgent::SendMessageResponseCompletedEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageResponseCompletedEvent)
        end

        include Readers
        override_variant_reader(as_response_completed, AWS::DevOpsAgent::SendMessageResponseCompletedEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageResponseCompletedEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted when the response fails
      class ResponseFailed
        getter value : AWS::DevOpsAgent::SendMessageResponseFailedEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageResponseFailedEvent)
        end

        include Readers
        override_variant_reader(as_response_failed, AWS::DevOpsAgent::SendMessageResponseFailedEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageResponseFailedEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted to provide a summary of agent actions
      class Summary
        getter value : AWS::DevOpsAgent::SendMessageSummaryEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageSummaryEvent)
        end

        include Readers
        override_variant_reader(as_summary, AWS::DevOpsAgent::SendMessageSummaryEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageSummaryEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Heartbeat event sent periodically to keep the connection alive during
      # idle periods
      class Heartbeat
        getter value : AWS::DevOpsAgent::SendMessageHeartbeatEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageHeartbeatEvent)
        end

        include Readers
        override_variant_reader(as_heartbeat, AWS::DevOpsAgent::SendMessageHeartbeatEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageHeartbeatEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted when a new content block starts
      class ContentBlockStart
        getter value : AWS::DevOpsAgent::SendMessageContentBlockStartEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageContentBlockStartEvent)
        end

        include Readers
        override_variant_reader(as_content_block_start, AWS::DevOpsAgent::SendMessageContentBlockStartEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageContentBlockStartEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted for each incremental content delta within a content block
      class ContentBlockDelta
        getter value : AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent)
        end

        include Readers
        override_variant_reader(as_content_block_delta, AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Emitted when a content block is complete
      class ContentBlockStop
        getter value : AWS::DevOpsAgent::SendMessageContentBlockStopEvent

        def initialize(@value : AWS::DevOpsAgent::SendMessageContentBlockStopEvent)
        end

        include Readers
        override_variant_reader(as_content_block_stop, AWS::DevOpsAgent::SendMessageContentBlockStopEvent)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SendMessageContentBlockStopEvent.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::ResponseCreated | Variants::ResponseInProgress | Variants::ResponseCompleted | Variants::ResponseFailed | Variants::Summary | Variants::Heartbeat | Variants::ContentBlockStart | Variants::ContentBlockDelta | Variants::ContentBlockStop | Unknown

    define_variant_factories(
      {response_created, ResponseCreated, AWS::DevOpsAgent::SendMessageResponseCreatedEvent},
      {response_in_progress, ResponseInProgress, AWS::DevOpsAgent::SendMessageResponseInProgressEvent},
      {response_completed, ResponseCompleted, AWS::DevOpsAgent::SendMessageResponseCompletedEvent},
      {response_failed, ResponseFailed, AWS::DevOpsAgent::SendMessageResponseFailedEvent},
      {summary, Summary, AWS::DevOpsAgent::SendMessageSummaryEvent},
      {heartbeat, Heartbeat, AWS::DevOpsAgent::SendMessageHeartbeatEvent},
      {content_block_start, ContentBlockStart, AWS::DevOpsAgent::SendMessageContentBlockStartEvent},
      {content_block_delta, ContentBlockDelta, AWS::DevOpsAgent::SendMessageContentBlockDeltaEvent},
      {content_block_stop, ContentBlockStop, AWS::DevOpsAgent::SendMessageContentBlockStopEvent},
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
                 when "responseCreated"    then Variants::ResponseCreated.new(pull)
                 when "responseInProgress" then Variants::ResponseInProgress.new(pull)
                 when "responseCompleted"  then Variants::ResponseCompleted.new(pull)
                 when "responseFailed"     then Variants::ResponseFailed.new(pull)
                 when "summary"            then Variants::Summary.new(pull)
                 when "heartbeat"          then Variants::Heartbeat.new(pull)
                 when "contentBlockStart"  then Variants::ContentBlockStart.new(pull)
                 when "contentBlockDelta"  then Variants::ContentBlockDelta.new(pull)
                 when "contentBlockStop"   then Variants::ContentBlockStop.new(pull)
                 else                           Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "SendMessageEvents",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "SendMessageEvents",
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
              in Variants::ResponseCreated    then "responseCreated"
              in Variants::ResponseInProgress then "responseInProgress"
              in Variants::ResponseCompleted  then "responseCompleted"
              in Variants::ResponseFailed     then "responseFailed"
              in Variants::Summary            then "summary"
              in Variants::Heartbeat          then "heartbeat"
              in Variants::ContentBlockStart  then "contentBlockStart"
              in Variants::ContentBlockDelta  then "contentBlockDelta"
              in Variants::ContentBlockStop   then "contentBlockStop"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::SendMessageEvents::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::SendMessageEvents.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::SendMessageEvents.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::SendMessageEvents.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::SendMessageEvents.to_json(__v, json) } }
        end
      end
    end
  end

  # Heartbeat event to keep connection alive
  class SendMessageHeartbeatEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # JSON delta containing partial JSON
  class SendMessageJsonDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Partial JSON string
    member partial_json : ::String, "partialJson"

    define_shape_methods
  end

  # Request structure for sending a chat message
  class SendMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent space identifier
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The execution identifier for the chat session
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The user message content
    member content : ::String, "content", required: true

    # Optional context for the message
    member context : AWS::DevOpsAgent::SendMessageContext, "context"

    # **Deprecated since 2026-04-15.** userId is managed by the service and
    # should not be provided by the caller
    #
    # User identifier. This field is deprecated and will be ignored — the
    # service resolves user identity from the authenticated session.
    member user_id : ::String, "userId"

    # Optional list of asset identifiers to attach to the message
    member asset_ids : ::Array(::String), "assetIds"

    # Optional model tier selection. Valid values: smart, balanced, fast.
    # Absent or unrecognized values default to balanced.
    member model_tier : ::String, "modelTier"

    define_shape_methods
  end

  # Response structure for sending chat message events
  class SendMessageResponse
    include ::JSON::Serializable

    # **Required.**
    # The stream of chat message events
    @[::JSON::Field(key: "events", ignore: true)]
    @events : ::AWS::Core::EventStream::EventStream(AWS::DevOpsAgent::SendMessageEvents::Type)? = nil
    define_field_accessors(events, ::AWS::Core::EventStream::EventStream(AWS::DevOpsAgent::SendMessageEvents::Type))

    def initialize(
      @events : ::AWS::Core::EventStream::EventStream(AWS::DevOpsAgent::SendMessageEvents::Type)? = nil,
    )
    end

    def correct_required_defaults! : Nil
    end

    def self.from_event_stream_response(response : ::HTTP::Client::Response, event_stream : ::AWS::Core::EventStream::EventStream(AWS::DevOpsAgent::SendMessageEvents::Type)) : self
      result = new
      result.events = event_stream
      result
    end
  end

  # Event emitted when the response completes successfully
  class SendMessageResponseCompletedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response ID
    member response_id : ::String, "responseId"

    # Token usage information
    member usage : AWS::DevOpsAgent::SendMessageUsageInfo, "usage"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event emitted when the response is created
  class SendMessageResponseCreatedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response ID
    member response_id : ::String, "responseId"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event emitted when the response fails
  class SendMessageResponseFailedEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response ID
    member response_id : ::String, "responseId"

    # Error code
    member error_code : ::String, "errorCode"

    # Error message
    member error_message : ::String, "errorMessage"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event emitted while the response is being generated
  class SendMessageResponseInProgressEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response ID
    member response_id : ::String, "responseId"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Event summarizing agent actions
  class SendMessageSummaryEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Summary content
    member content : ::String, "content"

    # Event sequence number
    member sequence_number : ::Int32, "sequenceNumber"

    define_shape_methods
  end

  # Text delta containing a text fragment
  class SendMessageTextDelta
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The text fragment
    member text : ::String, "text"

    define_shape_methods
  end

  # Token usage information
  class SendMessageUsageInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of input tokens
    member input_tokens : ::Int32, "inputTokens"

    # Number of output tokens
    member output_tokens : ::Int32, "outputTokens"

    # Total tokens used
    member total_tokens : ::Int32, "totalTokens"

    define_shape_methods
  end

  # Enumeration of all supported service types, combining OAuth 3-legged,
  # client credentials, and simple token authentication methods.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::Service, Service,
    {Github, "github", ""},
    {Slack, "slack", ""},
    {Azure, "azure", ""},
    {AzureDevops, "azuredevops", ""},
    {MsTeams, "msteams", ""},
    {Dynatrace, "dynatrace", ""},
    {Servicenow, "servicenow", ""},
    {Pagerduty, "pagerduty", ""},
    {Gitlab, "gitlab", ""},
    {Eventchannel, "eventChannel", ""},
    {McpServerNewrelic, "mcpservernewrelic", "NewRelic MCP server."},
    {McpServerGrafana, "mcpservergrafana", "Grafana MCP server."},
    {McpServerDatadog, "mcpserverdatadog", "Datadog MCP server."},
    {McpServer, "mcpserver", "Model Context Protocol server."},
    {McpServerSplunk, "mcpserversplunk", "Splunk MCP server."},
    {AzureIdentity, "azureidentity", "Azure Service with AWS Outbound Identity Federation."},
    {McpServerSigv4, "mcpserversigv4", "SigV4-authenticated MCP server."},
    {RemoteAgent, "remoteagent", "Remote A2A agent with token-based authentication (API key or OAuth)."},
    {RemoteAgentSigv4, "remoteagentsigv4", "Remote A2A agent with SigV4 authentication."},
    {Agentspace, "agentspace", ""},
  )

  # Union of all supported service configuration types. Each service has its
  # own specific configuration structure.
  module ServiceConfiguration
    module Readers
      define_variant_readers(
        {as_source_aws, Variants::SourceAws, AWS::DevOpsAgent::SourceAwsConfiguration},
        {as_source_aws_org, Variants::SourceAwsOrg, AWS::DevOpsAgent::SourceAwsOrgConfiguration},
        {as_aws, Variants::Aws, AWS::DevOpsAgent::AWSConfiguration},
        {as_github, Variants::Github, AWS::DevOpsAgent::GitHubConfiguration},
        {as_slack, Variants::Slack, AWS::DevOpsAgent::SlackConfiguration},
        {as_dynatrace, Variants::Dynatrace, AWS::DevOpsAgent::DynatraceConfiguration},
        {as_servicenow, Variants::Servicenow, AWS::DevOpsAgent::ServiceNowConfiguration},
        {as_mcpservernewrelic, Variants::Mcpservernewrelic, AWS::DevOpsAgent::MCPServerNewRelicConfiguration},
        {as_mcpserverdatadog, Variants::Mcpserverdatadog, AWS::DevOpsAgent::MCPServerDatadogConfiguration},
        {as_mcpserver, Variants::Mcpserver, AWS::DevOpsAgent::MCPServerConfiguration},
        {as_gitlab, Variants::Gitlab, AWS::DevOpsAgent::GitLabConfiguration},
        {as_mcpserversplunk, Variants::Mcpserversplunk, AWS::DevOpsAgent::MCPServerSplunkConfiguration},
        {as_event_channel, Variants::EventChannel, AWS::DevOpsAgent::EventChannelConfiguration},
        {as_azure, Variants::Azure, AWS::DevOpsAgent::AzureConfiguration},
        {as_azuredevops, Variants::Azuredevops, AWS::DevOpsAgent::AzureDevOpsConfiguration},
        {as_mcpservergrafana, Variants::Mcpservergrafana, AWS::DevOpsAgent::MCPServerGrafanaConfiguration},
        {as_pagerduty, Variants::Pagerduty, AWS::DevOpsAgent::PagerDutyConfiguration},
        {as_mcpserversigv4, Variants::Mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4Configuration},
        {as_remoteagent, Variants::Remoteagent, AWS::DevOpsAgent::RemoteAgentConfiguration},
        {as_remoteagentsigv4, Variants::Remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4Configuration},
        {as_msteams, Variants::Msteams, AWS::DevOpsAgent::MSTeamsConfiguration},
        {as_agentspace, Variants::Agentspace, AWS::DevOpsAgent::AgentSpaceConfiguration},
        {as_release_management, Variants::ReleaseManagement, AWS::DevOpsAgent::ReleaseManagementConfiguration},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # AWS source account configuration for monitoring resources.
      class SourceAws
        getter value : AWS::DevOpsAgent::SourceAwsConfiguration

        def initialize(@value : AWS::DevOpsAgent::SourceAwsConfiguration)
        end

        include Readers
        override_variant_reader(as_source_aws, AWS::DevOpsAgent::SourceAwsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SourceAwsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Web Services Organization source configuration used to
      # monitor resources across an entire Amazon Web Services Organization or
      # specified organizational units.
      class SourceAwsOrg
        getter value : AWS::DevOpsAgent::SourceAwsOrgConfiguration

        def initialize(@value : AWS::DevOpsAgent::SourceAwsOrgConfiguration)
        end

        include Readers
        override_variant_reader(as_source_aws_org, AWS::DevOpsAgent::SourceAwsOrgConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SourceAwsOrgConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # AWS monitor account configuration.
      class Aws
        getter value : AWS::DevOpsAgent::AWSConfiguration

        def initialize(@value : AWS::DevOpsAgent::AWSConfiguration)
        end

        include Readers
        override_variant_reader(as_aws, AWS::DevOpsAgent::AWSConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AWSConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # GitHub repository integration configuration.
      class Github
        getter value : AWS::DevOpsAgent::GitHubConfiguration

        def initialize(@value : AWS::DevOpsAgent::GitHubConfiguration)
        end

        include Readers
        override_variant_reader(as_github, AWS::DevOpsAgent::GitHubConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::GitHubConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Slack workspace integration configuration.
      class Slack
        getter value : AWS::DevOpsAgent::SlackConfiguration

        def initialize(@value : AWS::DevOpsAgent::SlackConfiguration)
        end

        include Readers
        override_variant_reader(as_slack, AWS::DevOpsAgent::SlackConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::SlackConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Dynatrace monitoring integration configuration.
      class Dynatrace
        getter value : AWS::DevOpsAgent::DynatraceConfiguration

        def initialize(@value : AWS::DevOpsAgent::DynatraceConfiguration)
        end

        include Readers
        override_variant_reader(as_dynatrace, AWS::DevOpsAgent::DynatraceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::DynatraceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # ServiceNow instance integration configuration.
      class Servicenow
        getter value : AWS::DevOpsAgent::ServiceNowConfiguration

        def initialize(@value : AWS::DevOpsAgent::ServiceNowConfiguration)
        end

        include Readers
        override_variant_reader(as_servicenow, AWS::DevOpsAgent::ServiceNowConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ServiceNowConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # NewRelic instance integration configuration.
      class Mcpservernewrelic
        getter value : AWS::DevOpsAgent::MCPServerNewRelicConfiguration

        def initialize(@value : AWS::DevOpsAgent::MCPServerNewRelicConfiguration)
        end

        include Readers
        override_variant_reader(as_mcpservernewrelic, AWS::DevOpsAgent::MCPServerNewRelicConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerNewRelicConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Datadog MCP server integration configuration.
      class Mcpserverdatadog
        getter value : AWS::DevOpsAgent::MCPServerDatadogConfiguration

        def initialize(@value : AWS::DevOpsAgent::MCPServerDatadogConfiguration)
        end

        include Readers
        override_variant_reader(as_mcpserverdatadog, AWS::DevOpsAgent::MCPServerDatadogConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerDatadogConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP (Model Context Protocol) server integration configuration.
      class Mcpserver
        getter value : AWS::DevOpsAgent::MCPServerConfiguration

        def initialize(@value : AWS::DevOpsAgent::MCPServerConfiguration)
        end

        include Readers
        override_variant_reader(as_mcpserver, AWS::DevOpsAgent::MCPServerConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # GitLab project integration configuration.
      class Gitlab
        getter value : AWS::DevOpsAgent::GitLabConfiguration

        def initialize(@value : AWS::DevOpsAgent::GitLabConfiguration)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::DevOpsAgent::GitLabConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::GitLabConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Splunk MCP server integration configuration.
      class Mcpserversplunk
        getter value : AWS::DevOpsAgent::MCPServerSplunkConfiguration

        def initialize(@value : AWS::DevOpsAgent::MCPServerSplunkConfiguration)
        end

        include Readers
        override_variant_reader(as_mcpserversplunk, AWS::DevOpsAgent::MCPServerSplunkConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerSplunkConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Event Channel instance integration configuration.
      class EventChannel
        getter value : AWS::DevOpsAgent::EventChannelConfiguration

        def initialize(@value : AWS::DevOpsAgent::EventChannelConfiguration)
        end

        include Readers
        override_variant_reader(as_event_channel, AWS::DevOpsAgent::EventChannelConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::EventChannelConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azure subscription integration configuration.
      class Azure
        getter value : AWS::DevOpsAgent::AzureConfiguration

        def initialize(@value : AWS::DevOpsAgent::AzureConfiguration)
        end

        include Readers
        override_variant_reader(as_azure, AWS::DevOpsAgent::AzureConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AzureConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azure DevOps project integration configuration.
      class Azuredevops
        getter value : AWS::DevOpsAgent::AzureDevOpsConfiguration

        def initialize(@value : AWS::DevOpsAgent::AzureDevOpsConfiguration)
        end

        include Readers
        override_variant_reader(as_azuredevops, AWS::DevOpsAgent::AzureDevOpsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AzureDevOpsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Grafana MCP server integration configuration.
      class Mcpservergrafana
        getter value : AWS::DevOpsAgent::MCPServerGrafanaConfiguration

        def initialize(@value : AWS::DevOpsAgent::MCPServerGrafanaConfiguration)
        end

        include Readers
        override_variant_reader(as_mcpservergrafana, AWS::DevOpsAgent::MCPServerGrafanaConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerGrafanaConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # PagerDuty integration configuration
      class Pagerduty
        getter value : AWS::DevOpsAgent::PagerDutyConfiguration

        def initialize(@value : AWS::DevOpsAgent::PagerDutyConfiguration)
        end

        include Readers
        override_variant_reader(as_pagerduty, AWS::DevOpsAgent::PagerDutyConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::PagerDutyConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # SigV4-authenticated MCP server integration configuration.
      class Mcpserversigv4
        getter value : AWS::DevOpsAgent::MCPServerSigV4Configuration

        def initialize(@value : AWS::DevOpsAgent::MCPServerSigV4Configuration)
        end

        include Readers
        override_variant_reader(as_mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerSigV4Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent integration configuration (token-based auth).
      class Remoteagent
        getter value : AWS::DevOpsAgent::RemoteAgentConfiguration

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentConfiguration)
        end

        include Readers
        override_variant_reader(as_remoteagent, AWS::DevOpsAgent::RemoteAgentConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent integration configuration (SigV4 auth).
      class Remoteagentsigv4
        getter value : AWS::DevOpsAgent::RemoteAgentSigV4Configuration

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentSigV4Configuration)
        end

        include Readers
        override_variant_reader(as_remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4Configuration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentSigV4Configuration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for connecting a Microsoft Teams team to the DevOps
      # Agent service.
      class Msteams
        getter value : AWS::DevOpsAgent::MSTeamsConfiguration

        def initialize(@value : AWS::DevOpsAgent::MSTeamsConfiguration)
        end

        include Readers
        override_variant_reader(as_msteams, AWS::DevOpsAgent::MSTeamsConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MSTeamsConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The configuration for a service of type AgentSpace. Specify this
      # configuration when associating or registering another AgentSpace as a
      # service.
      class Agentspace
        getter value : AWS::DevOpsAgent::AgentSpaceConfiguration

        def initialize(@value : AWS::DevOpsAgent::AgentSpaceConfiguration)
        end

        include Readers
        override_variant_reader(as_agentspace, AWS::DevOpsAgent::AgentSpaceConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AgentSpaceConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Release management network environment configuration
      class ReleaseManagement
        getter value : AWS::DevOpsAgent::ReleaseManagementConfiguration

        def initialize(@value : AWS::DevOpsAgent::ReleaseManagementConfiguration)
        end

        include Readers
        override_variant_reader(as_release_management, AWS::DevOpsAgent::ReleaseManagementConfiguration)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ReleaseManagementConfiguration.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::SourceAws | Variants::SourceAwsOrg | Variants::Aws | Variants::Github | Variants::Slack | Variants::Dynatrace | Variants::Servicenow | Variants::Mcpservernewrelic | Variants::Mcpserverdatadog | Variants::Mcpserver | Variants::Gitlab | Variants::Mcpserversplunk | Variants::EventChannel | Variants::Azure | Variants::Azuredevops | Variants::Mcpservergrafana | Variants::Pagerduty | Variants::Mcpserversigv4 | Variants::Remoteagent | Variants::Remoteagentsigv4 | Variants::Msteams | Variants::Agentspace | Variants::ReleaseManagement | Unknown

    define_variant_factories(
      {source_aws, SourceAws, AWS::DevOpsAgent::SourceAwsConfiguration},
      {source_aws_org, SourceAwsOrg, AWS::DevOpsAgent::SourceAwsOrgConfiguration},
      {aws, Aws, AWS::DevOpsAgent::AWSConfiguration},
      {github, Github, AWS::DevOpsAgent::GitHubConfiguration},
      {slack, Slack, AWS::DevOpsAgent::SlackConfiguration},
      {dynatrace, Dynatrace, AWS::DevOpsAgent::DynatraceConfiguration},
      {servicenow, Servicenow, AWS::DevOpsAgent::ServiceNowConfiguration},
      {mcpservernewrelic, Mcpservernewrelic, AWS::DevOpsAgent::MCPServerNewRelicConfiguration},
      {mcpserverdatadog, Mcpserverdatadog, AWS::DevOpsAgent::MCPServerDatadogConfiguration},
      {mcpserver, Mcpserver, AWS::DevOpsAgent::MCPServerConfiguration},
      {gitlab, Gitlab, AWS::DevOpsAgent::GitLabConfiguration},
      {mcpserversplunk, Mcpserversplunk, AWS::DevOpsAgent::MCPServerSplunkConfiguration},
      {event_channel, EventChannel, AWS::DevOpsAgent::EventChannelConfiguration},
      {azure, Azure, AWS::DevOpsAgent::AzureConfiguration},
      {azuredevops, Azuredevops, AWS::DevOpsAgent::AzureDevOpsConfiguration},
      {mcpservergrafana, Mcpservergrafana, AWS::DevOpsAgent::MCPServerGrafanaConfiguration},
      {pagerduty, Pagerduty, AWS::DevOpsAgent::PagerDutyConfiguration},
      {mcpserversigv4, Mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4Configuration},
      {remoteagent, Remoteagent, AWS::DevOpsAgent::RemoteAgentConfiguration},
      {remoteagentsigv4, Remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4Configuration},
      {msteams, Msteams, AWS::DevOpsAgent::MSTeamsConfiguration},
      {agentspace, Agentspace, AWS::DevOpsAgent::AgentSpaceConfiguration},
      {release_management, ReleaseManagement, AWS::DevOpsAgent::ReleaseManagementConfiguration},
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
                 when "sourceAws"         then Variants::SourceAws.new(pull)
                 when "sourceAwsOrg"      then Variants::SourceAwsOrg.new(pull)
                 when "aws"               then Variants::Aws.new(pull)
                 when "github"            then Variants::Github.new(pull)
                 when "slack"             then Variants::Slack.new(pull)
                 when "dynatrace"         then Variants::Dynatrace.new(pull)
                 when "servicenow"        then Variants::Servicenow.new(pull)
                 when "mcpservernewrelic" then Variants::Mcpservernewrelic.new(pull)
                 when "mcpserverdatadog"  then Variants::Mcpserverdatadog.new(pull)
                 when "mcpserver"         then Variants::Mcpserver.new(pull)
                 when "gitlab"            then Variants::Gitlab.new(pull)
                 when "mcpserversplunk"   then Variants::Mcpserversplunk.new(pull)
                 when "eventChannel"      then Variants::EventChannel.new(pull)
                 when "azure"             then Variants::Azure.new(pull)
                 when "azuredevops"       then Variants::Azuredevops.new(pull)
                 when "mcpservergrafana"  then Variants::Mcpservergrafana.new(pull)
                 when "pagerduty"         then Variants::Pagerduty.new(pull)
                 when "mcpserversigv4"    then Variants::Mcpserversigv4.new(pull)
                 when "remoteagent"       then Variants::Remoteagent.new(pull)
                 when "remoteagentsigv4"  then Variants::Remoteagentsigv4.new(pull)
                 when "msteams"           then Variants::Msteams.new(pull)
                 when "agentspace"        then Variants::Agentspace.new(pull)
                 when "releaseManagement" then Variants::ReleaseManagement.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceConfiguration",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceConfiguration",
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
              in Variants::SourceAws         then "sourceAws"
              in Variants::SourceAwsOrg      then "sourceAwsOrg"
              in Variants::Aws               then "aws"
              in Variants::Github            then "github"
              in Variants::Slack             then "slack"
              in Variants::Dynatrace         then "dynatrace"
              in Variants::Servicenow        then "servicenow"
              in Variants::Mcpservernewrelic then "mcpservernewrelic"
              in Variants::Mcpserverdatadog  then "mcpserverdatadog"
              in Variants::Mcpserver         then "mcpserver"
              in Variants::Gitlab            then "gitlab"
              in Variants::Mcpserversplunk   then "mcpserversplunk"
              in Variants::EventChannel      then "eventChannel"
              in Variants::Azure             then "azure"
              in Variants::Azuredevops       then "azuredevops"
              in Variants::Mcpservergrafana  then "mcpservergrafana"
              in Variants::Pagerduty         then "pagerduty"
              in Variants::Mcpserversigv4    then "mcpserversigv4"
              in Variants::Remoteagent       then "remoteagent"
              in Variants::Remoteagentsigv4  then "remoteagentsigv4"
              in Variants::Msteams           then "msteams"
              in Variants::Agentspace        then "agentspace"
              in Variants::ReleaseManagement then "releaseManagement"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::ServiceConfiguration::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::ServiceConfiguration.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::ServiceConfiguration.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::ServiceConfiguration.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::ServiceConfiguration.to_json(__v, json) } }
        end
      end
    end
  end

  # Union of service-specific configuration details for service registration.
  module ServiceDetails
    module Readers
      define_variant_readers(
        {as_dynatrace, Variants::Dynatrace, AWS::DevOpsAgent::DynatraceServiceDetails},
        {as_servicenow, Variants::Servicenow, AWS::DevOpsAgent::ServiceNowServiceDetails},
        {as_mcpserverdatadog, Variants::Mcpserverdatadog, AWS::DevOpsAgent::DatadogServiceDetails},
        {as_mcpserver, Variants::Mcpserver, AWS::DevOpsAgent::MCPServerDetails},
        {as_gitlab, Variants::Gitlab, AWS::DevOpsAgent::GitLabDetails},
        {as_mcpserversplunk, Variants::Mcpserversplunk, AWS::DevOpsAgent::MCPServerDetails},
        {as_mcpservernewrelic, Variants::Mcpservernewrelic, AWS::DevOpsAgent::NewRelicServiceDetails},
        {as_event_channel, Variants::EventChannel, AWS::DevOpsAgent::EventChannelDetails},
        {as_mcpservergrafana, Variants::Mcpservergrafana, AWS::DevOpsAgent::GrafanaServiceDetails},
        {as_pagerduty, Variants::Pagerduty, AWS::DevOpsAgent::PagerDutyDetails},
        {as_azureidentity, Variants::Azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails},
        {as_mcpserversigv4, Variants::Mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4ServiceDetails},
        {as_remoteagent, Variants::Remoteagent, AWS::DevOpsAgent::RemoteAgentServiceDetails},
        {as_remoteagentsigv4, Variants::Remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails},
        {as_agentspace, Variants::Agentspace, AWS::DevOpsAgent::AgentSpaceServiceDetails},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Dynatrace-specific service details.
      class Dynatrace
        getter value : AWS::DevOpsAgent::DynatraceServiceDetails

        def initialize(@value : AWS::DevOpsAgent::DynatraceServiceDetails)
        end

        include Readers
        override_variant_reader(as_dynatrace, AWS::DevOpsAgent::DynatraceServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::DynatraceServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # ServiceNow-specific service details.
      class Servicenow
        getter value : AWS::DevOpsAgent::ServiceNowServiceDetails

        def initialize(@value : AWS::DevOpsAgent::ServiceNowServiceDetails)
        end

        include Readers
        override_variant_reader(as_servicenow, AWS::DevOpsAgent::ServiceNowServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ServiceNowServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Datadog MCP server-specific service details.
      class Mcpserverdatadog
        getter value : AWS::DevOpsAgent::DatadogServiceDetails

        def initialize(@value : AWS::DevOpsAgent::DatadogServiceDetails)
        end

        include Readers
        override_variant_reader(as_mcpserverdatadog, AWS::DevOpsAgent::DatadogServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::DatadogServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # MCP server-specific service details.
      class Mcpserver
        getter value : AWS::DevOpsAgent::MCPServerDetails

        def initialize(@value : AWS::DevOpsAgent::MCPServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpserver, AWS::DevOpsAgent::MCPServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # GitLab-specific service details.
      class Gitlab
        getter value : AWS::DevOpsAgent::GitLabDetails

        def initialize(@value : AWS::DevOpsAgent::GitLabDetails)
        end

        include Readers
        override_variant_reader(as_gitlab, AWS::DevOpsAgent::GitLabDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::GitLabDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Splunk MCP server-specific service details.
      class Mcpserversplunk
        getter value : AWS::DevOpsAgent::MCPServerDetails

        def initialize(@value : AWS::DevOpsAgent::MCPServerDetails)
        end

        include Readers
        override_variant_reader(as_mcpserversplunk, AWS::DevOpsAgent::MCPServerDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # New Relic-specific service details.
      class Mcpservernewrelic
        getter value : AWS::DevOpsAgent::NewRelicServiceDetails

        def initialize(@value : AWS::DevOpsAgent::NewRelicServiceDetails)
        end

        include Readers
        override_variant_reader(as_mcpservernewrelic, AWS::DevOpsAgent::NewRelicServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::NewRelicServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Event Channel specific service details.
      class EventChannel
        getter value : AWS::DevOpsAgent::EventChannelDetails

        def initialize(@value : AWS::DevOpsAgent::EventChannelDetails)
        end

        include Readers
        override_variant_reader(as_event_channel, AWS::DevOpsAgent::EventChannelDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::EventChannelDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Datadog MCP server-specific service details.
      class Mcpservergrafana
        getter value : AWS::DevOpsAgent::GrafanaServiceDetails

        def initialize(@value : AWS::DevOpsAgent::GrafanaServiceDetails)
        end

        include Readers
        override_variant_reader(as_mcpservergrafana, AWS::DevOpsAgent::GrafanaServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::GrafanaServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # PagerDuty specific service details.
      class Pagerduty
        getter value : AWS::DevOpsAgent::PagerDutyDetails

        def initialize(@value : AWS::DevOpsAgent::PagerDutyDetails)
        end

        include Readers
        override_variant_reader(as_pagerduty, AWS::DevOpsAgent::PagerDutyDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::PagerDutyDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Azure integration with AWS Outbound Identity Federation specific
      # service details.
      class Azureidentity
        getter value : AWS::DevOpsAgent::RegisteredAzureIdentityDetails

        def initialize(@value : AWS::DevOpsAgent::RegisteredAzureIdentityDetails)
        end

        include Readers
        override_variant_reader(as_azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RegisteredAzureIdentityDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # SigV4-authenticated MCP server-specific service details.
      class Mcpserversigv4
        getter value : AWS::DevOpsAgent::MCPServerSigV4ServiceDetails

        def initialize(@value : AWS::DevOpsAgent::MCPServerSigV4ServiceDetails)
        end

        include Readers
        override_variant_reader(as_mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4ServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::MCPServerSigV4ServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent service details (token-based auth).
      class Remoteagent
        getter value : AWS::DevOpsAgent::RemoteAgentServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentServiceDetails)
        end

        include Readers
        override_variant_reader(as_remoteagent, AWS::DevOpsAgent::RemoteAgentServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Remote A2A agent service details (SigV4 auth).
      class Remoteagentsigv4
        getter value : AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails

        def initialize(@value : AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails)
        end

        include Readers
        override_variant_reader(as_remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The service-specific configuration details to use when registering a
      # service of type AgentSpace.
      class Agentspace
        getter value : AWS::DevOpsAgent::AgentSpaceServiceDetails

        def initialize(@value : AWS::DevOpsAgent::AgentSpaceServiceDetails)
        end

        include Readers
        override_variant_reader(as_agentspace, AWS::DevOpsAgent::AgentSpaceServiceDetails)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::AgentSpaceServiceDetails.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Dynatrace | Variants::Servicenow | Variants::Mcpserverdatadog | Variants::Mcpserver | Variants::Gitlab | Variants::Mcpserversplunk | Variants::Mcpservernewrelic | Variants::EventChannel | Variants::Mcpservergrafana | Variants::Pagerduty | Variants::Azureidentity | Variants::Mcpserversigv4 | Variants::Remoteagent | Variants::Remoteagentsigv4 | Variants::Agentspace | Unknown

    define_variant_factories(
      {dynatrace, Dynatrace, AWS::DevOpsAgent::DynatraceServiceDetails},
      {servicenow, Servicenow, AWS::DevOpsAgent::ServiceNowServiceDetails},
      {mcpserverdatadog, Mcpserverdatadog, AWS::DevOpsAgent::DatadogServiceDetails},
      {mcpserver, Mcpserver, AWS::DevOpsAgent::MCPServerDetails},
      {gitlab, Gitlab, AWS::DevOpsAgent::GitLabDetails},
      {mcpserversplunk, Mcpserversplunk, AWS::DevOpsAgent::MCPServerDetails},
      {mcpservernewrelic, Mcpservernewrelic, AWS::DevOpsAgent::NewRelicServiceDetails},
      {event_channel, EventChannel, AWS::DevOpsAgent::EventChannelDetails},
      {mcpservergrafana, Mcpservergrafana, AWS::DevOpsAgent::GrafanaServiceDetails},
      {pagerduty, Pagerduty, AWS::DevOpsAgent::PagerDutyDetails},
      {azureidentity, Azureidentity, AWS::DevOpsAgent::RegisteredAzureIdentityDetails},
      {mcpserversigv4, Mcpserversigv4, AWS::DevOpsAgent::MCPServerSigV4ServiceDetails},
      {remoteagent, Remoteagent, AWS::DevOpsAgent::RemoteAgentServiceDetails},
      {remoteagentsigv4, Remoteagentsigv4, AWS::DevOpsAgent::RemoteAgentSigV4ServiceDetails},
      {agentspace, Agentspace, AWS::DevOpsAgent::AgentSpaceServiceDetails},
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
                 when "dynatrace"         then Variants::Dynatrace.new(pull)
                 when "servicenow"        then Variants::Servicenow.new(pull)
                 when "mcpserverdatadog"  then Variants::Mcpserverdatadog.new(pull)
                 when "mcpserver"         then Variants::Mcpserver.new(pull)
                 when "gitlab"            then Variants::Gitlab.new(pull)
                 when "mcpserversplunk"   then Variants::Mcpserversplunk.new(pull)
                 when "mcpservernewrelic" then Variants::Mcpservernewrelic.new(pull)
                 when "eventChannel"      then Variants::EventChannel.new(pull)
                 when "mcpservergrafana"  then Variants::Mcpservergrafana.new(pull)
                 when "pagerduty"         then Variants::Pagerduty.new(pull)
                 when "azureidentity"     then Variants::Azureidentity.new(pull)
                 when "mcpserversigv4"    then Variants::Mcpserversigv4.new(pull)
                 when "remoteagent"       then Variants::Remoteagent.new(pull)
                 when "remoteagentsigv4"  then Variants::Remoteagentsigv4.new(pull)
                 when "agentspace"        then Variants::Agentspace.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceDetails",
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
              in Variants::Dynatrace         then "dynatrace"
              in Variants::Servicenow        then "servicenow"
              in Variants::Mcpserverdatadog  then "mcpserverdatadog"
              in Variants::Mcpserver         then "mcpserver"
              in Variants::Gitlab            then "gitlab"
              in Variants::Mcpserversplunk   then "mcpserversplunk"
              in Variants::Mcpservernewrelic then "mcpservernewrelic"
              in Variants::EventChannel      then "eventChannel"
              in Variants::Mcpservergrafana  then "mcpservergrafana"
              in Variants::Pagerduty         then "pagerduty"
              in Variants::Azureidentity     then "azureidentity"
              in Variants::Mcpserversigv4    then "mcpserversigv4"
              in Variants::Remoteagent       then "remoteagent"
              in Variants::Remoteagentsigv4  then "remoteagentsigv4"
              in Variants::Agentspace        then "agentspace"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::ServiceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::ServiceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::ServiceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::ServiceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::ServiceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  # Configuration for a service-managed Private Connection.
  class ServiceManagedInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # IP address or DNS name of the target resource.
    member host_address : ::String, "hostAddress", required: true

    # **Required.**
    # VPC to create the service-managed Resource Gateway in.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # Subnets that the service-managed Resource Gateway will span.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # Security groups to attach to the service-managed Resource Gateway. If
    # not specified, a default security group is created.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # IP address type of the service-managed Resource Gateway.
    member ip_address_type : (AWS::DevOpsAgent::IpAddressType | ::String), "ipAddressType", converter: AWS::DevOpsAgent::Converters::IpAddressType

    # Number of IPv4 addresses in each ENI for the service-managed Resource
    # Gateway.
    member ipv4_addresses_per_eni : ::Int32, "ipv4AddressesPerEni"

    # TCP port ranges that a consumer can use to access the resource.
    member port_ranges : ::Array(::String), "portRanges"

    # Certificate for the Private Connection.
    member certificate : ::String, "certificate"

    # DNS resolution mode for the resource gateway. Defaults to PUBLIC when
    # not set.
    member dns_resolution : (AWS::DevOpsAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::DevOpsAgent::Converters::ResourceConfigDnsResolution

    define_shape_methods
  end

  # Configuration for ServiceNow instance integration.
  class ServiceNowConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # ServiceNow instance ID
    member instance_id : ::String, "instanceId"

    # Scoped down authentication scopes for fine grained control
    member auth_scopes : ::Array(::String), "authScopes"

    define_shape_methods
  end

  # OAuth client credentials configuration for ServiceNow.
  class ServiceNowOAuthClientCredentialsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # OAuth client ID for authenticating with the service.
    member client_id : ::String, "clientId", required: true

    # **Required.**
    # OAuth client secret for authenticating with the service.
    member client_secret : ::String, "clientSecret", required: true

    # User friendly OAuth client name specified by end user.
    member client_name : ::String, "clientName"

    # OAuth token exchange parameters for authenticating with the service.
    member exchange_parameters : ::Hash(::String, ::String), "exchangeParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " client_id="
      io << "[REDACTED]"
      io << ", client_secret="
      io << "[REDACTED]"
      io << ", client_name="
      @client_name.inspect(io)
      io << ", exchange_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Authorization configuration options for ServiceNow service.
  module ServiceNowServiceAuthorizationConfig
    module Readers
      define_variant_readers(
        {as_o_auth_client_credentials, Variants::OAuthClientCredentials, AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # OAuth client credentials configuration.
      class OAuthClientCredentials
        getter value : AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig

        def initialize(@value : AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig)
        end

        include Readers
        override_variant_reader(as_o_auth_client_credentials, AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OAuthClientCredentials | Unknown

    define_variant_factories(
      {o_auth_client_credentials, OAuthClientCredentials, AWS::DevOpsAgent::ServiceNowOAuthClientCredentialsConfig},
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
                 when "oAuthClientCredentials" then Variants::OAuthClientCredentials.new(pull)
                 else                               Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ServiceNowServiceAuthorizationConfig",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ServiceNowServiceAuthorizationConfig",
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
              in Variants::OAuthClientCredentials then "oAuthClientCredentials"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::ServiceNowServiceAuthorizationConfig::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig.to_json(__v, json) } }
        end
      end
    end
  end

  # Complete service details for ServiceNow integration.
  class ServiceNowServiceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # ServiceNow instance URL.
    member instance_url : ::String, "instanceUrl", required: true

    # ServiceNow OAuth client credentials configuration. Use this when
    # registering with OAuth client credentials flow.
    member authorization_config : AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig::Type, "authorizationConfig", converter: AWS::DevOpsAgent::ServiceNowServiceAuthorizationConfig

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " instance_url="
      @instance_url.inspect(io)
      io << ", authorization_config="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing which quota was exceeded.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed the service quota limit.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Configuration for bidirectional Slack communication.
  class SlackBidirectionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # IAM role ARN that AWS Ops Agent assumes to exchange messages with your
    # Slack workspace on behalf of this association.
    member role_arn : ::String, "roleArn", required: true

    # Whether bidirectional communication is enabled for this association.
    # When you set this value to true, you can mention the agent in a
    # configured Slack channel and it responds in that channel. When you
    # omit this value or set it to false, the agent ignores mentions and
    # only sends notifications.
    member enabled : ::Bool, "enabled"

    define_shape_methods
  end

  # Represents a Slack channel with its ID and optional name.
  class SlackChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Slack channel ID
    member channel_id : ::String, "channelId", required: true

    # Slack channel name
    member channel_name : ::String, "channelName"

    define_shape_methods
  end

  # Configuration for Slack workspace integration.
  class SlackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Associated Slack workspace ID
    member workspace_id : ::String, "workspaceId", required: true

    # **Required.**
    # Associated Slack workspace name
    member workspace_name : ::String, "workspaceName", required: true

    # **Required.**
    # Transmission targets for agent notifications
    member transmission_target : AWS::DevOpsAgent::SlackTransmissionTarget, "transmissionTarget", required: true

    # Optional bidirectional communication configuration. Supply this
    # configuration and set enabled to true so you can interact with the
    # agent directly from Slack.
    member bidirectional : AWS::DevOpsAgent::SlackBidirectionalConfiguration, "bidirectional"

    define_shape_methods
  end

  # Defines Slack channels for different types of agent notifications.
  class SlackTransmissionTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Destination for On-call Agent (Ops1)
    member ops_oncall_target : AWS::DevOpsAgent::SlackChannel, "opsOncallTarget", required: true

    # Destination for SRE Agent (Ops1.5)
    member ops_sre_target : AWS::DevOpsAgent::SlackChannel, "opsSRETarget"

    define_shape_methods
  end

  # AWS association type for source account.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::SourceAccountType, SourceAccountType,
    {Source, "source", ""},
  )

  # Configuration for AWS source account integration. Setting the role ARNs
  # on this configuration requires the caller to have at least the
  # iam:PassRole permission (see assumableRoleArn).
  class SourceAwsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # AWS Account Id corresponding to provided resources.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # Account Type 'source' for AIDevOps monitoring.
    member account_type : (AWS::DevOpsAgent::SourceAccountType | ::String), "accountType", converter: AWS::DevOpsAgent::Converters::SourceAccountType, required: true

    # **Required.**
    # Role ARN to be assumed by AIDevOps to operate on behalf of customer.
    # To set this role ARN on AssociateService or UpdateAssociation, the
    # caller must have at least the iam:PassRole permission on
    # arn:aws:iam::<account-id>:role/* in the caller's own account, with the
    # condition iam:PassedToService set to aidevops.amazonaws.com. A broader
    # iam:PassRole grant also satisfies this requirement.
    member assumable_role_arn : ::String, "assumableRoleArn", required: true

    # External ID for additional security when assuming the role. Used to
    # prevent the confused deputy problem.
    member external_id : ::String, "externalId"

    # Optional IAM role ARN to be assumed by AIDevOps for elevated directed
    # actions on behalf of the customer. Used for mutating operations gated
    # by elevatedActionsEnabled on the AgentSpace. When not provided, only
    # non-elevated directed actions are available for this AWS account.
    # Setting this role is subject to the same minimum iam:PassRole
    # requirement described on assumableRoleArn.
    member agent_elevated_role_arn : ::String, "agentElevatedRoleArn"

    # Validation status of the agentElevatedRoleArn. Updated asynchronously
    # after the customer registers an elevated role. Possible values:
    # PENDING_CONFIRMATION (validation in progress), VALID (role validated),
    # INVALID (validation failed).
    member agent_elevated_role_arn_status : (AWS::DevOpsAgent::ValidationStatus | ::String), "agentElevatedRoleArnStatus", converter: AWS::DevOpsAgent::Converters::ValidationStatus

    define_shape_methods
  end

  # Configuration for Amazon Web Services Organization-wide source account
  # integration. Use this configuration to monitor Amazon Web Services
  # resources across multiple accounts within an organization or within
  # targeted organizational units.
  class SourceAwsOrgConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The account type for this configuration. For Amazon Web Services
    # Organization-level configurations, this value is `source`.
    member account_type : (AWS::DevOpsAgent::SourceAccountType | ::String), "accountType", converter: AWS::DevOpsAgent::Converters::SourceAccountType, required: true

    # **Required.**
    # The organizational units within the Amazon Web Services Organization
    # that are targeted for source monitoring.
    member organizational_unit : AWS::DevOpsAgent::SourceAwsOrgUnit, "organizationalUnit", required: true

    # The current deployment state of the Amazon Web Services
    # Organization-wide source configuration.
    member deployment_state : AWS::DevOpsAgent::OrgSourceDeploymentState, "deploymentState"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_type="
      @account_type.inspect(io)
      io << ", organizational_unit="
      @organizational_unit.inspect(io)
      io << ", deployment_state="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Identifies an Organizations organizational unit and its member accounts
  # that are targeted for source monitoring.
  class SourceAwsOrgUnit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier of the Organizations organizational unit.
    member organizational_unit_id : ::String, "organizationalUnitId", required: true

    # The Amazon Web Services account IDs that belong to this organizational
    # unit and are targeted for source monitoring.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to tag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tags to add to the resource.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Represents a backlog task with all its properties and metadata
  class Task
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the agent space containing this task
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # The unique identifier for this task
    member task_id : ::String, "taskId", required: true

    # **Required.**
    # The title of the task
    member title : ::String, "title", required: true

    # **Required.**
    # The type of this task
    member task_type : (AWS::DevOpsAgent::TaskType | ::String), "taskType", converter: AWS::DevOpsAgent::Converters::TaskType, required: true

    # **Required.**
    # The priority level of this task
    member priority : (AWS::DevOpsAgent::Priority | ::String), "priority", converter: AWS::DevOpsAgent::Converters::Priority, required: true

    # **Required.**
    # The current status of this task
    member status : (AWS::DevOpsAgent::TaskStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::TaskStatus, required: true

    # **Required.**
    # Timestamp when this task was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Timestamp when this task was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Version number for optimistic locking
    member version : ::Int32, "version", required: true

    # The execution ID associated with this task, if any
    member execution_id : ::String, "executionId"

    # Optional detailed description of the task
    member description : ::String, "description"

    # Optional reference information linking this task to external systems
    member reference : AWS::DevOpsAgent::ReferenceOutput, "reference"

    # Optional support metadata for the task
    member support_metadata : ::AWS::Document, "supportMetadata"

    # Optional metadata for the task
    member metadata : ::AWS::Document, "metadata"

    # The task ID of the primary investigation this task is linked to
    member primary_task_id : ::String, "primaryTaskId"

    # Explanation for why the task status was changed (e.g., linked reason)
    member status_reason : ::String, "statusReason"

    # Indicates if this task has other tasks linked to it
    member has_linked_tasks : ::Bool, "hasLinkedTasks", default: false

    define_shape_methods
  end

  # Filter criteria for listing backlog tasks, supporting time range,
  # priority, status, and type filters.
  class TaskFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter for tasks created after this timestamp inclusive
    member created_after : ::Time, "createdAfter", converter: AWS::JSON::DateTimeStringConverter

    # Filter for tasks created before this timestamp exclusive
    member created_before : ::Time, "createdBefore", converter: AWS::JSON::DateTimeStringConverter

    # Filter by priority (single value only)
    member priority : ::Array((AWS::DevOpsAgent::Priority | ::String)), "priority", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::Priority)

    # Filter by status (single value only)
    member status : ::Array((AWS::DevOpsAgent::TaskStatus | ::String)), "status", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::TaskStatus)

    # Filter by task type (single value only)
    member task_type : ::Array((AWS::DevOpsAgent::TaskType | ::String)), "taskType", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::TaskType)

    # Filter by primary task ID to get linked tasks
    member primary_task_id : ::String, "primaryTaskId"

    define_shape_methods
  end

  # Fields available for sorting tasks
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::TaskSortField, TaskSortField,
    {CreatedAt, "CREATED_AT", "Sort by task creation timestamp"},
    {Priority, "PRIORITY", "Sort by task priority level"},
  )

  # Sort order options
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::TaskSortOrder, TaskSortOrder,
    {Asc, "ASC", "Ascending order"},
    {Desc, "DESC", "Descending order"},
  )

  # Possible states of a task throughout its lifecycle
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::TaskStatus, TaskStatus,
    {PendingTriage, "PENDING_TRIAGE", "Task is awaiting triage analysis"},
    {Linked, "LINKED", "Task has been linked to another task"},
    {PendingStart, "PENDING_START", "Task is created but not yet started"},
    {InProgress, "IN_PROGRESS", "Task is currently being worked on"},
    {PendingCustomerApproval, "PENDING_CUSTOMER_APPROVAL", "Task is completed but awaiting customer approval (not in use)"},
    {Completed, "COMPLETED", "Task has been completed successfully"},
    {Failed, "FAILED", "Task has failed"},
    {TimedOut, "TIMED_OUT", "Task has exceeded its time limit"},
    {Canceled, "CANCELED", "Task has been canceled"},
    {Skipped, "SKIPPED", "Task has been skipped by triage"},
    {Waiting, "WAITING", ""},
  )

  # Types of tasks that can be created in the backlog
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::TaskType, TaskType,
    {Investigation, "INVESTIGATION", "Task for investigating issues or requirements"},
    {Evaluation, "EVALUATION", "Task for evaluating options or solutions (not in use)"},
    {ReleaseReadinessReview, "RELEASE_READINESS_REVIEW", "Task for reviewing changes for production readiness"},
    {ReleaseTesting, "RELEASE_TESTING", "Task for automated release testing"},
    {CodeChangeRiskAnalysis, "CODE_CHANGE_RISK_ANALYSIS", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Detailed error message describing the throttling condition.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was throttled due to too many requests. Please slow down and
  # try again.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Recurring time-of-day window in UTC. The service derives an EventBridge
  # expression anchored at startAfter and a flexible-window width from the
  # interval to startBefore. A startBefore earlier than startAfter wraps
  # past midnight.
  class TimeRangeSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Earliest time of day the trigger may fire
    member start_after : ::String, "startAfter", required: true

    # **Required.**
    # Latest time of day the trigger may fire
    member start_before : ::String, "startBefore", required: true

    # **Required.**
    # How the window recurs
    member recurrence : AWS::DevOpsAgent::Recurrence::Type, "recurrence", converter: AWS::DevOpsAgent::Recurrence, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ToolClassification, ToolClassification,
    {ReadOnly, "READ_ONLY", ""},
    {Mutative, "MUTATIVE", ""},
    {Destructive, "DESTRUCTIVE", ""},
  )

  # A Trigger fires on a schedule and invokes an agent
  class Trigger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for this Trigger
    member trigger_id : ::String, "triggerId", required: true

    # **Required.**
    # The agent space this Trigger belongs to
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    # How this Trigger fires
    member type_ : ::String, "type", required: true

    # **Required.**
    # The condition that fires this Trigger
    member condition : AWS::DevOpsAgent::TriggerCondition::Type, "condition", converter: AWS::DevOpsAgent::TriggerCondition, required: true

    # **Required.**
    # The action this Trigger performs when it fires
    member action : ::AWS::Document, "action", required: true

    # **Required.**
    # The status of this Trigger
    member status : ::String, "status", required: true

    # **Required.**
    # Timestamp when this Trigger was created
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Timestamp when this Trigger was last updated
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Defines how a Trigger fires.
  module TriggerCondition
    module Readers
      define_variant_readers(
        {as_schedule, Variants::Schedule, AWS::DevOpsAgent::ScheduleCondition},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Schedule-based firing condition. On CreateTrigger supply exactly one
      # of the schedule condition's expression or spec.
      class Schedule
        getter value : AWS::DevOpsAgent::ScheduleCondition

        def initialize(@value : AWS::DevOpsAgent::ScheduleCondition)
        end

        include Readers
        override_variant_reader(as_schedule, AWS::DevOpsAgent::ScheduleCondition)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::DevOpsAgent::ScheduleCondition.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Schedule | Unknown

    define_variant_factories(
      {schedule, Schedule, AWS::DevOpsAgent::ScheduleCondition},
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
                 when "schedule" then Variants::Schedule.new(pull)
                 else                 Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "TriggerCondition",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "TriggerCondition",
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
              in Variants::Schedule then "schedule"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::TriggerCondition::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::TriggerCondition.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::TriggerCondition.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::TriggerCondition.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::TriggerCondition.to_json(__v, json) } }
        end
      end
    end
  end

  # Webhook events that can auto-trigger a capability. PULL_REQUEST_* events
  # apply to RELEASE_READINESS_REVIEW; WORKFLOW_* events apply to
  # RELEASE_SHEPHERDING.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::TriggerEvent, TriggerEvent,
    {PullRequestReadyForReview, "PULL_REQUEST_READY_FOR_REVIEW", "A change request is created, updated, or marked ready for review while in\na non-draft state."},
    {PullRequestDraft, "PULL_REQUEST_DRAFT", "A change request is created or updated while in draft state."},
  )

  # A group of trigger conditions. The group matches when ALL present
  # conditions pass. A group cannot be empty: at least one condition must be
  # present.
  class TriggerFilterGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Passes when the webhook event is one of the listed events.
    member events : ::Array((AWS::DevOpsAgent::TriggerEvent | ::String)), "events", converter: ::JSON::ArrayConverter(AWS::DevOpsAgent::Converters::TriggerEvent)

    # Passes when the change request target branch matches. Applicable to
    # RELEASE_READINESS_REVIEW only.
    member target_branches : AWS::DevOpsAgent::PatternFilter, "targetBranches"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource to untag.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # Tag keys to remove.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for updating an existing AgentSpace's properties. All fields
  # except agentSpaceId are optional for partial updates.
  class UpdateAgentSpaceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # The updated name of the AgentSpace.
    member name : ::String, "name"

    # The updated description of the AgentSpace.
    member description : ::String, "description"

    # The updated locale for the AgentSpace, which determines the language
    # used in agent responses.
    member locale : ::String, "locale"

    # The preferences to configure on the agent space. When provided, this
    # replaces the full set of configured preferences; preferences not
    # included revert to their default values. When omitted, the current
    # preferences are left unchanged.
    member preferences : ::Hash((AWS::DevOpsAgent::AgentSpacePreferenceKey | ::String), ::Bool), "preferences", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::AgentSpacePreferenceKey, AWS::JSON::IdentityConverter(::Bool))

    # Specifies whether the AgentSpace's Amazon Web Services source
    # configuration targets an individual Amazon Web Services account or an
    # Amazon Web Services Organization. Use this parameter to switch an
    # existing AgentSpace between source modes.
    member aws_source_mode : (AWS::DevOpsAgent::AwsSourceMode | ::String), "awsSourceMode", converter: AWS::DevOpsAgent::Converters::AwsSourceMode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", locale="
      @locale.inspect(io)
      io << ", preferences="
      @preferences.inspect(io)
      io << ", aws_source_mode="
      @aws_source_mode.inspect(io)
      io << ">"
    end
  end

  # Output containing the updated AgentSpace.
  class UpdateAgentSpaceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member agent_space : AWS::DevOpsAgent::AgentSpace, "agentSpace", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for UpdateApprovalAction. Submits the terminal
  # decision (APPROVED or REJECTED) against an approval request, optionally
  # carrying the finalized pattern and time-to-live when the action is
  # APPROVED, or a free-text rationale when the action is REJECTED.
  # Cross-field invariants between `action` and the approve-only /
  # reject-only members are enforced by service-side validation.
  class UpdateApprovalActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The agent space identifier — multi-tenant workspace scope. Bound
    # from the request URI.
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # Identifier of the approval request being resolved. A UUID. Bound from
    # the request URI.
    member approval_id : ::String, "approvalId", ignore_serialize: true, required: true, http: {location: :label, wire: "approvalId"}

    # **Required.**
    # The action to take on the approval request — APPROVED or REJECTED.
    member action : (AWS::DevOpsAgent::ApprovalActionType | ::String), "action", converter: AWS::DevOpsAgent::Converters::ApprovalActionType, required: true

    # The finalized pattern (tool + argumentPins) that scopes the approval.
    # Required when `action` is APPROVED; must be absent when `action` is
    # REJECTED. The pattern narrows, and must not widen, the invocation
    # originally requested by the agent. This cross-field invariant is
    # enforced by service-side validation.
    member final_pattern : AWS::DevOpsAgent::ApprovalPattern, "finalPattern"

    # Optional free-text rationale for the decision. Permitted when `action`
    # is REJECTED; ignored when `action` is APPROVED.
    member reason : ::String, "reason"

    # Approval lifetime in seconds, starting from when the decision is
    # submitted. Required when `action` is APPROVED AND `singleUse` is
    # false; must be absent when `action` is REJECTED or when `singleUse` is
    # true (a single-use approval backs one executed action and the
    # redemption window collapses). Cross-field invariants are enforced by
    # service-side validation; the @range bound here is the
    # operation-boundary check that always applies (a maximum of 4 hours).
    member ttl_seconds : ::Int32, "ttlSeconds"

    # Whether the approved action backs a single executed tool call (true)
    # or is reusable within ttlSeconds (false). Required when `action` is
    # APPROVED; must be absent when `action` is REJECTED. When true,
    # ttlSeconds must be absent (the redemption window collapses to the
    # single use). When false, ttlSeconds is required and bounds the reuse
    # window. Cross-field invariants are enforced by service-side
    # validation.
    member single_use : ::Bool, "singleUse"

    define_shape_methods
  end

  # Response structure for UpdateApprovalAction. Reports the post-submission
  # lifecycle status of the approval request and, when applicable, the
  # absolute expiry timestamp. The status is a lifecycle state distinct from
  # the action verb — an APPROVED submission transitions the request to
  # APPROVED status (live, redeemable); a REJECTED submission transitions it
  # to REJECTED status (terminal).
  class UpdateApprovalActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Identifier of the approval request that was resolved. Echoed back so
    # the client can correlate the response with the request.
    member approval_id : ::String, "approvalId", required: true

    # **Required.**
    # Lifecycle status of the approval request immediately after submission.
    # Expected post-submission states are APPROVED (when the action is
    # APPROVED) or REJECTED (when the action is REJECTED); PENDING is not
    # returned from this operation, and REVOKED and REDEEMED are reachable
    # only via subsequent reads.
    member status : (AWS::DevOpsAgent::ApprovalStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::ApprovalStatus, required: true

    # Absolute timestamp at which the approval expires. Set when status is
    # APPROVED (computed as the submission time plus ttlSeconds); absent
    # when status is REJECTED.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Request structure for updating an asset file
  class UpdateAssetFileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset containing the file
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # **Required.**
    # The path of the file within the asset to update
    member path : ::String, "path", ignore_serialize: true, required: true, http: {location: :label, wire: "path"}

    # Updated file content. If omitted, the existing content is unchanged.
    member content : AWS::DevOpsAgent::AssetFileBody::Type, "content", converter: AWS::DevOpsAgent::AssetFileBody

    # Metadata fields to update. Only the fields present in this document
    # are updated. Omitted fields retain their current values.
    member metadata : ::AWS::Document, "metadata"

    # A unique, case-sensitive identifier used for idempotent asset file
    # update
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for updating an asset file
  class UpdateAssetFileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset file object
    member file : AWS::DevOpsAgent::AssetFile, "file", required: true

    define_shape_methods
  end

  # Request structure for updating an asset
  class UpdateAssetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the asset
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the asset to update
    member asset_id : ::String, "assetId", ignore_serialize: true, required: true, http: {location: :label, wire: "assetId"}

    # Metadata fields to update. Only the fields present in this document
    # are updated. Omitted fields retain their current values.
    member metadata : ::AWS::Document, "metadata"

    # Optional content update. A single file adds or replaces one file; a
    # zip replaces all files; a sourceUrl re-syncs from the original source.
    member content : AWS::DevOpsAgent::AssetContent::Type, "content", converter: AWS::DevOpsAgent::AssetContent

    # A unique, case-sensitive identifier used for idempotent asset update
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for updating an asset
  class UpdateAssetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The asset object
    member asset : AWS::DevOpsAgent::Asset, "asset", required: true

    define_shape_methods
  end

  # Input for updating an existing service association. Present fields are
  # fully replaced; absent fields are left unchanged.
  class UpdateAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the given association.
    member association_id : ::String, "associationId", ignore_serialize: true, required: true, http: {location: :label, wire: "associationId"}

    # **Required.**
    # The configuration that directs how AgentSpace interacts with the given
    # service. The entire configuration is replaced on update.
    member configuration : AWS::DevOpsAgent::ServiceConfiguration::Type, "configuration", converter: AWS::DevOpsAgent::ServiceConfiguration, required: true

    # Enabled capabilities for this association.
    member capabilities : ::Hash((AWS::DevOpsAgent::CapabilityType | ::String), AWS::DevOpsAgent::CapabilityConfiguration), "capabilities", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::DevOpsAgent::CapabilityType, AWS::JSON::IdentityConverter(AWS::DevOpsAgent::CapabilityConfiguration))

    # The notification policy to set on the association. It replaces the
    # stored policy: a policy without `delivery` turns notifications on, and
    # one without `filter` removes the filter. If you omit this field, the
    # stored policy doesn't change.
    member notification_policy : AWS::DevOpsAgent::NotificationPolicy, "notificationPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", association_id="
      @association_id.inspect(io)
      io << ", configuration="
      io << "[REDACTED]"
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", notification_policy="
      @notification_policy.inspect(io)
      io << ">"
    end
  end

  # Output containing the updated association and optional webhook
  # configuration.
  class UpdateAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member association : AWS::DevOpsAgent::Association, "association", required: true

    # Generic webhook configuration
    member webhook : AWS::DevOpsAgent::GenericWebhook, "webhook"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " association="
      io << "[REDACTED]"
      io << ", webhook="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Request structure for updating a task
  class UpdateBacklogTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the task
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the task to update
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # Updated task status
    member task_status : (AWS::DevOpsAgent::TaskStatus | ::String), "taskStatus", converter: AWS::DevOpsAgent::Converters::TaskStatus

    # Client-provided token for idempotent operations
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure containing the updated task
  class UpdateBacklogTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated task object
    member task : AWS::DevOpsAgent::Task, "task", required: true

    define_shape_methods
  end

  class UpdateChatRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agent space that contains the chat
    # execution to update.
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the chat execution to update.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    # The new summary to set for the chat execution.
    member summary : ::String, "summary"

    # The archive status to set for the chat execution. Use this parameter
    # to archive the chat execution, hiding it from the default chat list,
    # or to unarchive it, restoring it to the default chat list.
    member archive_status : (AWS::DevOpsAgent::ChatArchiveStatus | ::String), "archiveStatus", converter: AWS::DevOpsAgent::Converters::ChatArchiveStatus

    # A unique, case-sensitive identifier to ensure that the operation
    # completes no more than one time. If this token matches a previous
    # request, the service ignores the request, but does not return an
    # error.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateChatResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the updated chat execution.
    member execution_id : ::String, "executionId", required: true

    # **Required.**
    # The date and time at which the chat execution was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The archive status of the chat execution after the update.
    member archive_status : (AWS::DevOpsAgent::ChatArchiveStatus | ::String), "archiveStatus", converter: AWS::DevOpsAgent::Converters::ChatArchiveStatus, required: true

    # The summary of the chat execution after the update.
    member summary : ::String, "summary"

    define_shape_methods
  end

  # Request structure for updating a goal
  class UpdateGoalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the goal
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the goal to update
    member goal_id : ::String, "goalId", ignore_serialize: true, required: true, http: {location: :label, wire: "goalId"}

    # Update goal schedule state
    member evaluation_schedule : AWS::DevOpsAgent::GoalScheduleInput, "evaluationSchedule"

    # Client-provided token for idempotent operations
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure containing the updated goal
  class UpdateGoalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated goal object
    member goal : AWS::DevOpsAgent::Goal, "goal", required: true

    define_shape_methods
  end

  # Input for updating the external Identity Provider configuration for the
  # Operator App.
  class UpdateOperatorAppIdpConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # The OIDC client secret for the IdP application
    member idp_client_secret : ::String, "idpClientSecret"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agent_space_id="
      @agent_space_id.inspect(io)
      io << ", idp_client_secret="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Output containing the updated IdP configuration.
  class UpdateOperatorAppIdpConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", required: true

    # **Required.**
    member idp : AWS::DevOpsAgent::IdpAuthConfiguration, "idp", required: true

    define_shape_methods
  end

  # Input for updating the certificate of a Private Connection.
  class UpdatePrivateConnectionCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # The new certificate for the Private Connection.
    member certificate : ::String, "certificate", required: true

    define_shape_methods
  end

  # Output containing the updated Private Connection summary.
  class UpdatePrivateConnectionCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Private Connection.
    member name : ::String, "name", required: true

    # **Required.**
    # The type of the Private Connection.
    member type_ : (AWS::DevOpsAgent::PrivateConnectionType | ::String), "type", converter: AWS::DevOpsAgent::Converters::PrivateConnectionType, required: true

    # **Required.**
    # The status of the Private Connection.
    member status : (AWS::DevOpsAgent::PrivateConnectionStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::PrivateConnectionStatus, required: true

    # The service-managed Resource Gateway ARN. Only present for
    # service-managed Private Connections.
    member resource_gateway_id : ::String, "resourceGatewayId"

    # IP address or DNS name of the target resource. Only present for
    # service-managed Private Connections.
    member host_address : ::String, "hostAddress"

    # VPC identifier of the service-managed Resource Gateway. Only present
    # for service-managed Private Connections.
    member vpc_id : ::String, "vpcId"

    # The Resource Configuration ARN. Only present for self-managed Private
    # Connections.
    member resource_configuration_id : ::String, "resourceConfigurationId"

    # The expiry time of the certificate associated with the Private
    # Connection. Only present when a certificate is associated.
    member certificate_expiry_time : ::Time, "certificateExpiryTime", converter: AWS::JSON::DateTimeStringConverter

    # DNS resolution mode for the Private Connection's resource gateway.
    member dns_resolution : (AWS::DevOpsAgent::ResourceConfigDnsResolution | ::String), "dnsResolution", converter: AWS::DevOpsAgent::Converters::ResourceConfigDnsResolution

    # Message describing the reason for a failed Private Connection update,
    # if applicable.
    member failure_message : ::String, "failureMessage"

    define_shape_methods
  end

  # Request structure for updating an existing recommendation
  class UpdateRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the
    # recommendation
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier for the recommendation to update
    member recommendation_id : ::String, "recommendationId", ignore_serialize: true, required: true, http: {location: :label, wire: "recommendationId"}

    # Current status of the recommendation
    member status : (AWS::DevOpsAgent::RecommendationStatus | ::String), "status", converter: AWS::DevOpsAgent::Converters::RecommendationStatus

    # Additional context for recommendation
    member additional_context : ::String, "additionalContext"

    # A unique token that ensures idempotency of the request
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure containing the updated recommendation
  class UpdateRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated recommendation
    member recommendation : AWS::DevOpsAgent::Recommendation, "recommendation", required: true

    define_shape_methods
  end

  # Request structure for updating a Trigger
  class UpdateTriggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the agent space containing the Trigger
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    # **Required.**
    # The unique identifier of the Trigger to update
    member trigger_id : ::String, "triggerId", ignore_serialize: true, required: true, http: {location: :label, wire: "triggerId"}

    # The new status for the Trigger
    member status : ::String, "status"

    # A unique, case-sensitive identifier used for idempotent Trigger update
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Response structure for updating a Trigger
  class UpdateTriggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Trigger object
    member trigger : AWS::DevOpsAgent::Trigger, "trigger", required: true

    define_shape_methods
  end

  # Represents a usage metric with its configured limit and current usage
  # value.
  class UsageMetric
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Configured limit for this metric. A value of -1 indicates no limit is
    # enforced.
    member limit : ::Int32, "limit", required: true

    # **Required.**
    # Current usage for this metric
    member usage : ::Float64, "usage", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # A block of content in a user message.
  module UserMessageBlock
    module Readers
      define_variant_readers(
        {as_text, Variants::Text, ::String},
        {as_tool_result, Variants::ToolResult, ::AWS::Document},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Text content from the user.
      class Text
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_text, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Tool execution result provided by the user.
      class ToolResult
        getter value : ::AWS::Document

        def initialize(@value : ::AWS::Document)
        end

        include Readers
        override_variant_reader(as_tool_result, ::AWS::Document)

        def self.new(pull : ::JSON::PullParser)
          new(::AWS::Document.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Text | Variants::ToolResult | Unknown

    define_variant_factories(
      {text, Text, ::String},
      {tool_result, ToolResult, ::AWS::Document},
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
                 when "text"       then Variants::Text.new(pull)
                 when "toolResult" then Variants::ToolResult.new(pull)
                 else                   Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UserMessageBlock",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UserMessageBlock",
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
              in Variants::Text       then "text"
              in Variants::ToolResult then "toolResult"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("DevOpsAgent::UserMessageBlock::Unknown"))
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
        pull.read_array { arr << ::AWS::DevOpsAgent::UserMessageBlock.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::DevOpsAgent::UserMessageBlock.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::DevOpsAgent::UserMessageBlock.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::DevOpsAgent::UserMessageBlock.to_json(__v, json) } }
        end
      end
    end
  end

  # Reference to a user in the system
  class UserReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the user
    member user_id : ::String, "userId", required: true

    # **Required.**
    # The type of user
    member user_type : (AWS::DevOpsAgent::UserType | ::String), "userType", converter: AWS::DevOpsAgent::Converters::UserType, required: true

    define_shape_methods
  end

  # Types of users in the system
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::UserType, UserType,
    {Iam, "IAM", "AWS IAM user type"},
    {Idc, "IDC", "AWS IAM Identity Center user type"},
    {Idp, "IDP", "External Identity Provider user type"},
  )

  # Input for validating an aws association
  class ValidateAwsAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the AgentSpace
    member agent_space_id : ::String, "agentSpaceId", ignore_serialize: true, required: true, http: {location: :label, wire: "agentSpaceId"}

    define_shape_methods
  end

  # Empty Output for successful validating an aws association
  class ValidateAwsAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of specific failures encountered while validating the input. A
    # member can appear in this list more than once if it failed to satisfy
    # multiple constraints.
    member field_list : ::Array(AWS::DevOpsAgent::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes one specific validation failure for an input member.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraints.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # Represents the validation state of an association.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::ValidationStatus, ValidationStatus,
    {Valid, "valid", "The association has been validated and is functioning correctly."},
    {Invalid, "invalid", "The association has failed validation and requires attention."},
    {PendingConfirmation, "pending-confirmation", "The association is awaiting user confirmation before validation can be\ncompleted."},
  )

  # Represents a complete Webhook with all its properties, and unique
  # identifier.
  class Webhook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Webhook endpoint URL.
    member webhook_url : ::String, "webhookUrl", required: true

    # **Required.**
    # The unique identifier of the Webhook
    member webhook_id : ::String, "webhookId", required: true

    # Webhook authentication type.
    member webhook_type : (AWS::DevOpsAgent::WebhookType | ::String), "webhookType", converter: AWS::DevOpsAgent::Converters::WebhookType

    define_shape_methods
  end

  # Webhook authentication type.
  ::AWS::Core.define_aws_enum(::AWS::DevOpsAgent::WebhookType, WebhookType,
    {Hmac, "hmac", "HMAC-based webhook authentication"},
    {ApiKey, "apikey", "API key-based webhook authentication"},
    {Gitlab, "gitlab", "GitLab-specific webhook authentication"},
    {Pagerduty, "pagerduty", "pagerduty-specific webhook authentication"},
  )

  # Weekly recurrence
  class WeeklyRecurrence
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Day of week the window recurs on
    member day_of_week : (AWS::DevOpsAgent::DayOfWeek | ::String), "dayOfWeek", converter: AWS::DevOpsAgent::Converters::DayOfWeek, required: true

    define_shape_methods
  end
end
