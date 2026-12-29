require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::IoT
  ::AWS::Core.define_aws_enum(::AWS::IoT::AbortAction, AbortAction,
    {Cancel, "CANCEL", ""},
  )

  # The criteria that determine when and how a job abort takes place.
  class AbortConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of criteria that determine when and how to abort the job.
    member criteria_list : ::Array(AWS::IoT::AbortCriteria), "criteriaList", required: true

    define_shape_methods
  end

  # The criteria that determine when and how a job abort takes place.
  class AbortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of job execution failures that can initiate a job abort.
    member failure_type : (AWS::IoT::JobExecutionFailureType | ::String), "failureType", converter: AWS::IoT::Converters::JobExecutionFailureType, required: true

    # **Required.**
    # The type of job action to take to initiate the job abort.
    member action : (AWS::IoT::AbortAction | ::String), "action", converter: AWS::IoT::Converters::AbortAction, required: true

    # **Required.**
    # The minimum percentage of job execution failures that must occur to
    # initiate the job abort.
    #
    # Amazon Web Services IoT Core supports up to two digits after the
    # decimal (for example, 10.9 and 10.99, but not 10.999).
    member threshold_percentage : ::Float64, "thresholdPercentage", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum number of things which must receive job execution
    # notifications before the job can be aborted.
    member min_number_of_executed_things : ::Int32, "minNumberOfExecutedThings", required: true

    define_shape_methods
  end

  # The input for the AcceptCertificateTransfer operation.
  class AcceptCertificateTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # Specifies whether the certificate is active.
    member set_as_active : ::Bool, "setAsActive", ignore_serialize: true, http: {location: :query, wire: "setAsActive"}

    define_shape_methods
  end

  # Describes the actions associated with a rule.
  class Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Write to a DynamoDB table.
    member dynamo_db : AWS::IoT::DynamoDBAction, "dynamoDB"

    # Write to a DynamoDB table. This is a new version of the DynamoDB
    # action. It allows you to write each attribute in an MQTT message
    # payload into a separate DynamoDB column.
    member dynamo_d_bv2 : AWS::IoT::DynamoDBv2Action, "dynamoDBv2"

    # Invoke a Lambda function.
    member lambda : AWS::IoT::LambdaAction, "lambda"

    # Publish to an Amazon SNS topic.
    member sns : AWS::IoT::SnsAction, "sns"

    # Publish to an Amazon SQS queue.
    member sqs : AWS::IoT::SqsAction, "sqs"

    # Write data to an Amazon Kinesis stream.
    member kinesis : AWS::IoT::KinesisAction, "kinesis"

    # Publish to another MQTT topic.
    member republish : AWS::IoT::RepublishAction, "republish"

    # Write to an Amazon S3 bucket.
    member s3 : AWS::IoT::S3Action, "s3"

    # Write to an Amazon Kinesis Firehose stream.
    member firehose : AWS::IoT::FirehoseAction, "firehose"

    # Capture a CloudWatch metric.
    member cloudwatch_metric : AWS::IoT::CloudwatchMetricAction, "cloudwatchMetric"

    # Change the state of a CloudWatch alarm.
    member cloudwatch_alarm : AWS::IoT::CloudwatchAlarmAction, "cloudwatchAlarm"

    # Send data to CloudWatch Logs.
    member cloudwatch_logs : AWS::IoT::CloudwatchLogsAction, "cloudwatchLogs"

    # Write data to an Amazon OpenSearch Service domain.
    #
    # **Note:**
    #
    # The `Elasticsearch` action can only be used by existing rule actions.
    # To create a new rule action or to update an existing rule action, use
    # the `OpenSearch` rule action instead. For more information, see
    # [OpenSearchAction](https://docs.aws.amazon.com/iot/latest/apireference/API_OpenSearchAction.html).
    member elasticsearch : AWS::IoT::ElasticsearchAction, "elasticsearch"

    # Send a message to a Salesforce IoT Cloud Input Stream.
    member salesforce : AWS::IoT::SalesforceAction, "salesforce"

    # Sends message data to an IoT Analytics channel.
    member iot_analytics : AWS::IoT::IotAnalyticsAction, "iotAnalytics"

    # Sends an input to an IoT Events detector.
    member iot_events : AWS::IoT::IotEventsAction, "iotEvents"

    # Sends data from the MQTT message that triggered the rule to IoT
    # SiteWise asset properties.
    member iot_site_wise : AWS::IoT::IotSiteWiseAction, "iotSiteWise"

    # Starts execution of a Step Functions state machine.
    member step_functions : AWS::IoT::StepFunctionsAction, "stepFunctions"

    # The Timestream rule action writes attributes (measures) from an MQTT
    # message into an Amazon Timestream table. For more information, see the
    # [Timestream](https://docs.aws.amazon.com/iot/latest/developerguide/timestream-rule-action.html)
    # topic rule action documentation.
    member timestream : AWS::IoT::TimestreamAction, "timestream"

    # Send data to an HTTPS endpoint.
    member http : AWS::IoT::HttpAction, "http"

    # Send messages to an Amazon Managed Streaming for Apache Kafka (Amazon
    # MSK) or self-managed Apache Kafka cluster.
    member kafka : AWS::IoT::KafkaAction, "kafka"

    # Write data to an Amazon OpenSearch Service domain.
    member open_search : AWS::IoT::OpenSearchAction, "openSearch"

    # The Amazon Location Service rule action sends device location updates
    # from an MQTT message to an Amazon Location tracker resource.
    member location : AWS::IoT::LocationAction, "location"

    # Write data to an InfluxDB database.
    member influx_db : AWS::IoT::InfluxDBAction, "influxDB"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ActionType, ActionType,
    {Publish, "PUBLISH", ""},
    {Subscribe, "SUBSCRIBE", ""},
    {Receive, "RECEIVE", ""},
    {Connect, "CONNECT", ""},
  )

  # Information about an active Device Defender security profile behavior
  # violation.
  class ActiveViolation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the active violation.
    member violation_id : ::String, "violationId"

    # The name of the thing responsible for the active violation.
    member thing_name : ::String, "thingName"

    # The security profile with the behavior is in violation.
    member security_profile_name : ::String, "securityProfileName"

    # The behavior that is being violated.
    member behavior : AWS::IoT::Behavior, "behavior"

    # The value of the metric (the measurement) that caused the most recent
    # violation.
    member last_violation_value : AWS::IoT::MetricValue, "lastViolationValue"

    # The details of a violation event.
    member violation_event_additional_info : AWS::IoT::ViolationEventAdditionalInfo, "violationEventAdditionalInfo"

    # The verification state of the violation (detect alarm).
    member verification_state : (AWS::IoT::VerificationState | ::String), "verificationState", converter: AWS::IoT::Converters::VerificationState

    # The description of the verification state of the violation.
    member verification_state_description : ::String, "verificationStateDescription"

    # The time the most recent violation occurred.
    member last_violation_time : ::Time, "lastViolationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the violation started.
    member violation_start_time : ::Time, "violationStartTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class AddThingToBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the billing group.
    #
    # **Note:**
    #
    # This call is asynchronous. It might take several seconds for the
    # detachment to propagate.
    member billing_group_name : ::String, "billingGroupName"

    # The ARN of the billing group.
    member billing_group_arn : ::String, "billingGroupArn"

    # The name of the thing to be added to the billing group.
    member thing_name : ::String, "thingName"

    # The ARN of the thing to be added to the billing group.
    member thing_arn : ::String, "thingArn"

    define_shape_methods
  end

  class AddThingToBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class AddThingToThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the group to which you are adding a thing.
    member thing_group_name : ::String, "thingGroupName"

    # The ARN of the group to which you are adding a thing.
    member thing_group_arn : ::String, "thingGroupArn"

    # The name of the thing to add to a group.
    member thing_name : ::String, "thingName"

    # The ARN of the thing to add to a group.
    member thing_arn : ::String, "thingArn"

    # Override dynamic thing groups with static thing groups when 10-group
    # limit is 			reached. If a thing belongs to 10 thing groups, and one or
    # more of those groups are 			dynamic thing groups, adding a thing to a
    # static group removes the thing from the last 			dynamic group.
    member override_dynamic_groups : ::Bool, "overrideDynamicGroups"

    define_shape_methods
  end

  class AddThingToThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Parameters used when defining a mitigation action that move a set of
  # things to a thing group.
  class AddThingsToThingGroupParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of groups to which you want to add the things that triggered
    # the mitigation action. You can add a thing to a maximum of 10 groups,
    # but you can't add a thing to more than one group in the same
    # hierarchy.
    member thing_group_names : ::Array(::String), "thingGroupNames", required: true

    # Specifies if this mitigation action can move the things that triggered
    # the mitigation action even if they are part of one or more dynamic
    # thing groups.
    member override_dynamic_groups : ::Bool, "overrideDynamicGroups"

    define_shape_methods
  end

  # The type of aggregation queries.
  class AggregationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the aggregation type.
    member name : (AWS::IoT::AggregationTypeName | ::String), "name", converter: AWS::IoT::Converters::AggregationTypeName, required: true

    # A list of the values of aggregation types.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AggregationTypeName, AggregationTypeName,
    {Statistics, "Statistics", ""},
    {Percentiles, "Percentiles", ""},
    {Cardinality, "Cardinality", ""},
  )

  # A structure containing the alert target ARN and the role ARN.
  class AlertTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the notification target to which
    # alerts are sent.
    member alert_target_arn : ::String, "alertTargetArn", required: true

    # **Required.**
    # The ARN of the role that grants permission to send alerts to the
    # notification target.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # The type of alert target: one of "SNS".
  ::AWS::Core.define_aws_enum(::AWS::IoT::AlertTargetType, AlertTargetType,
    {Sns, "SNS", ""},
  )

  # Contains information that allowed the authorization.
  class Allowed
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of policies that allowed the authentication.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ApplicationProtocol, ApplicationProtocol,
    {SecureMqtt, "SECURE_MQTT", ""},
    {MqttWss, "MQTT_WSS", ""},
    {Https, "HTTPS", ""},
    {Default, "DEFAULT", ""},
  )

  # An asset property timestamp entry containing the following information.
  class AssetPropertyTimestamp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string that contains the time in seconds since epoch. Accepts
    # substitution templates.
    member time_in_seconds : ::String, "timeInSeconds", required: true

    # Optional. A string that contains the nanosecond time offset. Accepts
    # substitution templates.
    member offset_in_nanos : ::String, "offsetInNanos"

    define_shape_methods
  end

  # An asset property value entry containing the following information.
  class AssetPropertyValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The value of the asset property.
    member value : AWS::IoT::AssetPropertyVariant::Type, "value", converter: AWS::IoT::AssetPropertyVariant, required: true

    # **Required.**
    # The asset property value timestamp.
    member timestamp : AWS::IoT::AssetPropertyTimestamp, "timestamp", required: true

    # Optional. A string that describes the quality of the value. Accepts
    # substitution templates. Must be `GOOD`, `BAD`, or `UNCERTAIN`.
    member quality : ::String, "quality"

    define_shape_methods
  end

  # Contains an asset property value (of a single type).
  module AssetPropertyVariant
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_integer_value, Variants::IntegerValue, ::String},
        {as_double_value, Variants::DoubleValue, ::String},
        {as_boolean_value, Variants::BooleanValue, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Optional. The string value of the value entry. Accepts substitution
      # templates.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Optional. A string that contains the integer value of the value entry.
      # Accepts substitution templates.
      class IntegerValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_integer_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Optional. A string that contains the double value of the value entry.
      # Accepts substitution templates.
      class DoubleValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_double_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Optional. A string that contains the boolean value (`true` or `false`)
      # of the value entry. Accepts substitution templates.
      class BooleanValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_boolean_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::IntegerValue | Variants::DoubleValue | Variants::BooleanValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {integer_value, IntegerValue, ::String},
      {double_value, DoubleValue, ::String},
      {boolean_value, BooleanValue, ::String},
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
                 when "stringValue"  then Variants::StringValue.new(pull)
                 when "integerValue" then Variants::IntegerValue.new(pull)
                 when "doubleValue"  then Variants::DoubleValue.new(pull)
                 when "booleanValue" then Variants::BooleanValue.new(pull)
                 else                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "AssetPropertyVariant",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "AssetPropertyVariant",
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
              in Variants::StringValue  then "stringValue"
              in Variants::IntegerValue then "integerValue"
              in Variants::DoubleValue  then "doubleValue"
              in Variants::BooleanValue then "booleanValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("IoT::AssetPropertyVariant::Unknown"))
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
        pull.read_array { arr << ::AWS::IoT::AssetPropertyVariant.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::IoT::AssetPropertyVariant.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::IoT::AssetPropertyVariant.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::IoT::AssetPropertyVariant.to_json(__v, json) } }
        end
      end
    end
  end

  class AssociateSbomWithPackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the new package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # **Required.**
    member sbom : AWS::IoT::Sbom, "sbom", required: true

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateSbomWithPackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the new software package.
    member package_name : ::String, "packageName"

    # The name of the new package version.
    member version_name : ::String, "versionName"

    member sbom : AWS::IoT::Sbom, "sbom"

    # The status of the initial validation for the software bill of
    # materials against the Software Package Data Exchange (SPDX) and
    # CycloneDX industry standard formats.
    member sbom_validation_status : (AWS::IoT::SbomValidationStatus | ::String), "sbomValidationStatus", converter: AWS::IoT::Converters::SbomValidationStatus

    define_shape_methods
  end

  class AssociateTargetsWithJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of thing group ARNs that define the targets of the job.
    member targets : ::Array(::String), "targets", required: true

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # An optional comment string describing why the job was associated with
    # the targets.
    member comment : ::String, "comment"

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    define_shape_methods
  end

  class AssociateTargetsWithJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN identifying the job.
    member job_arn : ::String, "jobArn"

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # A short text description of the job.
    member description : ::String, "description"

    define_shape_methods
  end

  class AttachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy to attach.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The
    # [identity](https://docs.aws.amazon.com/iot/latest/developerguide/security-iam.html)
    # to which the policy is attached. For example, a thing group or a
    # certificate.
    member target : ::String, "target", required: true

    define_shape_methods
  end

  # The input for the AttachPrincipalPolicy operation.
  class AttachPrincipalPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The principal, which can be a certificate ARN (as returned from the
    # CreateCertificate operation) or an Amazon Cognito ID.
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-iot-principal"}

    define_shape_methods
  end

  class AttachSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The security profile that is attached.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # **Required.**
    # The ARN of the target (thing group) to which the security profile is
    # attached.
    member security_profile_target_arn : ::String, "securityProfileTargetArn", ignore_serialize: true, required: true, http: {location: :query, wire: "securityProfileTargetArn"}

    define_shape_methods
  end

  class AttachSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the AttachThingPrincipal operation.
  class AttachThingPrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # **Required.**
    # The principal, which can be a certificate ARN (as returned from the
    # 			CreateCertificate operation) or an Amazon Cognito ID.
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-principal"}

    # The type of the relation you want to specify when you attach a
    # principal to a thing.
    #
    # - `EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing, exclusively. The thing will be the only thing
    #   that’s attached to the principal.
    #
    # - `NON_EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing. Multiple things can be attached to the principal.
    member thing_principal_type : (AWS::IoT::ThingPrincipalType | ::String), "thingPrincipalType", converter: AWS::IoT::Converters::ThingPrincipalType, ignore_serialize: true, http: {location: :query, wire: "thingPrincipalType"}

    define_shape_methods
  end

  # The output from the AttachThingPrincipal operation.
  class AttachThingPrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The attribute payload.
  class AttributePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A JSON string containing up to three key-value pair in JSON format.
    # For example:
    #
    # `{\"attributes\":{\"string1\":\"string2\"}}`
    member attributes : ::Hash(::String, ::String), "attributes"

    # Specifies whether the list of attributes provided in the
    # `AttributePayload` is merged with 			the attributes stored in the
    # registry, instead of overwriting them.
    #
    # To remove an attribute, call `UpdateThing` with an empty attribute
    # value.
    #
    # **Note:**
    #
    # The `merge` attribute is only valid when calling `UpdateThing` or
    # `UpdateThingGroup`.
    member merge : ::Bool, "merge", default: false

    define_shape_methods
  end

  # Which audit checks are enabled and disabled for this account.
  class AuditCheckConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True if this audit check is enabled for this account.
    member enabled : ::Bool, "enabled", default: false

    # A structure containing the configName and corresponding configValue
    # for configuring audit checks.
    member configuration : ::Hash((AWS::IoT::ConfigName | ::String), ::String), "configuration", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::ConfigName, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # Information about the audit check.
  class AuditCheckDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The completion status of this check. One of "IN_PROGRESS",
    # "WAITING_FOR_DATA_COLLECTION", "CANCELED", "COMPLETED_COMPLIANT",
    # "COMPLETED_NON_COMPLIANT", or "FAILED".
    member check_run_status : (AWS::IoT::AuditCheckRunStatus | ::String), "checkRunStatus", converter: AWS::IoT::Converters::AuditCheckRunStatus

    # True if the check is complete and found all resources compliant.
    member check_compliant : ::Bool, "checkCompliant"

    # The number of resources on which the check was performed.
    member total_resources_count : ::Int64, "totalResourcesCount"

    # The number of resources that were found noncompliant during the check.
    member non_compliant_resources_count : ::Int64, "nonCompliantResourcesCount"

    # Describes how many of the non-compliant resources created during the
    # evaluation of an audit check were marked as suppressed.
    member suppressed_non_compliant_resources_count : ::Int64, "suppressedNonCompliantResourcesCount"

    # The code of any error encountered when this check is performed during
    # this audit. One of "INSUFFICIENT_PERMISSIONS" or
    # "AUDIT_CHECK_DISABLED".
    member error_code : ::String, "errorCode"

    # The message associated with any error encountered when this check is
    # performed during this audit.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditCheckRunStatus, AuditCheckRunStatus,
    {InProgress, "IN_PROGRESS", ""},
    {WaitingForDataCollection, "WAITING_FOR_DATA_COLLECTION", ""},
    {Canceled, "CANCELED", ""},
    {CompletedCompliant, "COMPLETED_COMPLIANT", ""},
    {CompletedNonCompliant, "COMPLETED_NON_COMPLIANT", ""},
    {Failed, "FAILED", ""},
  )

  # The findings (results) of the audit.
  class AuditFinding
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for this set of audit findings. This identifier is
    # used to apply mitigation tasks to one or more sets of findings.
    member finding_id : ::String, "findingId"

    # The ID of the audit that generated this result (finding).
    member task_id : ::String, "taskId"

    # The audit check that generated this result.
    member check_name : ::String, "checkName"

    # The time the audit started.
    member task_start_time : ::Time, "taskStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the result (finding) was discovered.
    member finding_time : ::Time, "findingTime", converter: AWS::JSON::EpochSecondsConverter

    # The severity of the result (finding).
    member severity : (AWS::IoT::AuditFindingSeverity | ::String), "severity", converter: AWS::IoT::Converters::AuditFindingSeverity

    # The resource that was found to be noncompliant with the audit check.
    member non_compliant_resource : AWS::IoT::NonCompliantResource, "nonCompliantResource"

    # The list of related resources.
    member related_resources : ::Array(AWS::IoT::RelatedResource), "relatedResources"

    # The reason the resource was noncompliant.
    member reason_for_non_compliance : ::String, "reasonForNonCompliance"

    # A code that indicates the reason that the resource was noncompliant.
    member reason_for_non_compliance_code : ::String, "reasonForNonComplianceCode"

    # Indicates whether the audit finding was suppressed or not during
    # reporting.
    member is_suppressed : ::Bool, "isSuppressed"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditFindingSeverity, AuditFindingSeverity,
    {Critical, "CRITICAL", ""},
    {High, "HIGH", ""},
    {Medium, "MEDIUM", ""},
    {Low, "LOW", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditFrequency, AuditFrequency,
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Biweekly, "BIWEEKLY", ""},
    {Monthly, "MONTHLY", ""},
  )

  # Returned by ListAuditMitigationActionsTask, this object contains
  # information that describes a mitigation action that has been started.
  class AuditMitigationActionExecutionMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the task that applies the mitigation action.
    member task_id : ::String, "taskId"

    # The unique identifier for the findings to which the task and
    # associated mitigation action are applied.
    member finding_id : ::String, "findingId"

    # The friendly name of the mitigation action being applied by the task.
    member action_name : ::String, "actionName"

    # The unique identifier for the mitigation action being applied by the
    # task.
    member action_id : ::String, "actionId"

    # The current status of the task being executed.
    member status : (AWS::IoT::AuditMitigationActionsExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::AuditMitigationActionsExecutionStatus

    # The date and time when the task was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the task was completed or canceled. Blank if
    # the task is still running.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # If an error occurred, the code that indicates which type of error
    # occurred.
    member error_code : ::String, "errorCode"

    # If an error occurred, a message that describes the error.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditMitigationActionsExecutionStatus, AuditMitigationActionsExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
    {Skipped, "SKIPPED", ""},
    {Pending, "PENDING", ""},
  )

  # Information about an audit mitigation actions task that is returned by
  # `ListAuditMitigationActionsTasks`.
  class AuditMitigationActionsTaskMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the task.
    member task_id : ::String, "taskId"

    # The time at which the audit mitigation actions task was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The current state of the audit mitigation actions task.
    member task_status : (AWS::IoT::AuditMitigationActionsTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditMitigationActionsTaskStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditMitigationActionsTaskStatus, AuditMitigationActionsTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Used in MitigationActionParams, this information identifies the target
  # findings to which the mitigation actions are applied. Only one entry
  # appears.
  class AuditMitigationActionsTaskTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the task will apply a mitigation action to findings from a specific
    # audit, this value uniquely identifies the audit.
    member audit_task_id : ::String, "auditTaskId"

    # If the task will apply a mitigation action to one or more listed
    # findings, this value uniquely identifies those findings.
    member finding_ids : ::Array(::String), "findingIds"

    # Specifies a filter in the form of an audit check and set of reason
    # codes that identify the findings from the audit to which the audit
    # mitigation actions task apply.
    member audit_check_to_reason_code_filter : ::Hash(::String, ::Array(::String)), "auditCheckToReasonCodeFilter"

    define_shape_methods
  end

  # Information about the targets to which audit notifications are sent.
  class AuditNotificationTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the target (SNS topic) to which audit notifications are
    # sent.
    member target_arn : ::String, "targetArn"

    # The ARN of the role that grants permission to send notifications to
    # the target.
    member role_arn : ::String, "roleArn"

    # True if notifications to the target are enabled.
    member enabled : ::Bool, "enabled", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditNotificationType, AuditNotificationType,
    {Sns, "SNS", ""},
  )

  # Filters out specific findings of a Device Defender audit.
  class AuditSuppression
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member check_name : ::String, "checkName", required: true

    # **Required.**
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier", required: true

    # The expiration date (epoch timestamp in seconds) that you want the
    # suppression to adhere to.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a suppression should exist indefinitely or not.
    member suppress_indefinitely : ::Bool, "suppressIndefinitely"

    # The description of the audit suppression.
    member description : ::String, "description"

    define_shape_methods
  end

  # The audits that were performed.
  class AuditTaskMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of this audit.
    member task_id : ::String, "taskId"

    # The status of this audit. One of "IN_PROGRESS", "COMPLETED", "FAILED",
    # or "CANCELED".
    member task_status : (AWS::IoT::AuditTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditTaskStatus

    # The type of this audit. One of "ON_DEMAND_AUDIT_TASK" or
    # "SCHEDULED_AUDIT_TASK".
    member task_type : (AWS::IoT::AuditTaskType | ::String), "taskType", converter: AWS::IoT::Converters::AuditTaskType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditTaskStatus, AuditTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuditTaskType, AuditTaskType,
    {OnDemandAuditTask, "ON_DEMAND_AUDIT_TASK", ""},
    {ScheduledAuditTask, "SCHEDULED_AUDIT_TASK", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuthDecision, AuthDecision,
    {Allowed, "ALLOWED", ""},
    {ExplicitDeny, "EXPLICIT_DENY", ""},
    {ImplicitDeny, "IMPLICIT_DENY", ""},
  )

  # A collection of authorization information.
  class AuthInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resources for which the principal is being authorized to perform
    # the specified action.
    member resources : ::Array(::String), "resources", required: true

    # The type of action for which the principal is being authorized.
    member action_type : (AWS::IoT::ActionType | ::String), "actionType", converter: AWS::IoT::Converters::ActionType

    define_shape_methods
  end

  # The authorizer result.
  class AuthResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Authorization information.
    member auth_info : AWS::IoT::AuthInfo, "authInfo"

    # The policies and statements that allowed the specified action.
    member allowed : AWS::IoT::Allowed, "allowed"

    # The policies and statements that denied the specified action.
    member denied : AWS::IoT::Denied, "denied"

    # The final authorization decision of this scenario. Multiple statements
    # are taken into account when determining the authorization decision. An
    # explicit deny statement can override multiple allow statements.
    member auth_decision : (AWS::IoT::AuthDecision | ::String), "authDecision", converter: AWS::IoT::Converters::AuthDecision

    # Contains any missing context values found while evaluating policy.
    member missing_context_values : ::Array(::String), "missingContextValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuthenticationType, AuthenticationType,
    {CustomAuthX509, "CUSTOM_AUTH_X509", ""},
    {CustomAuth, "CUSTOM_AUTH", ""},
    {AwsX509, "AWS_X509", ""},
    {AwsSigv4, "AWS_SIGV4", ""},
    {Default, "DEFAULT", ""},
  )

  # An object that specifies the authorization service for a domain.
  class AuthorizerConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the authorization service for a domain configuration.
    member default_authorizer_name : ::String, "defaultAuthorizerName"

    # A Boolean that specifies whether the domain configuration's
    # authorization service can be overridden.
    member allow_authorizer_override : ::Bool, "allowAuthorizerOverride"

    define_shape_methods
  end

  # The authorizer description.
  class AuthorizerDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer name.
    member authorizer_name : ::String, "authorizerName"

    # The authorizer ARN.
    member authorizer_arn : ::String, "authorizerArn"

    # The authorizer's Lambda function ARN.
    member authorizer_function_arn : ::String, "authorizerFunctionArn"

    # The key used to extract the token from the HTTP headers.
    member token_key_name : ::String, "tokenKeyName"

    # The public keys used to validate the token signature returned by your
    # custom authentication service.
    member token_signing_public_keys : ::Hash(::String, ::String), "tokenSigningPublicKeys"

    # The status of the authorizer.
    member status : (AWS::IoT::AuthorizerStatus | ::String), "status", converter: AWS::IoT::Converters::AuthorizerStatus

    # The UNIX timestamp of when the authorizer was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The UNIX timestamp of when the authorizer was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether IoT validates the token signature in an
    # authorization request.
    member signing_disabled : ::Bool, "signingDisabled"

    # When `true`, the result from the authorizer’s Lambda function is
    # cached for the time specified in `refreshAfterInSeconds`. The cached
    # result is used while the device reuses the same HTTP connection.
    member enable_caching_for_http : ::Bool, "enableCachingForHttp"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AuthorizerStatus, AuthorizerStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The authorizer summary.
  class AuthorizerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer name.
    member authorizer_name : ::String, "authorizerName"

    # The authorizer ARN.
    member authorizer_arn : ::String, "authorizerArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AutoRegistrationStatus, AutoRegistrationStatus,
    {Enable, "ENABLE", ""},
    {Disable, "DISABLE", ""},
  )

  # The criteria that determine when and how a job abort takes place.
  class AwsJobAbortConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of criteria that determine when and how to abort the job.
    member abort_criteria_list : ::Array(AWS::IoT::AwsJobAbortCriteria), "abortCriteriaList", required: true

    define_shape_methods
  end

  # The criteria that determine when and how a job abort takes place.
  class AwsJobAbortCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of job execution failures that can initiate a job abort.
    member failure_type : (AWS::IoT::AwsJobAbortCriteriaFailureType | ::String), "failureType", converter: AWS::IoT::Converters::AwsJobAbortCriteriaFailureType, required: true

    # **Required.**
    # The type of job action to take to initiate the job abort.
    member action : (AWS::IoT::AwsJobAbortCriteriaAbortAction | ::String), "action", converter: AWS::IoT::Converters::AwsJobAbortCriteriaAbortAction, required: true

    # **Required.**
    # The minimum percentage of job execution failures that must occur to
    # initiate the job abort.
    #
    # Amazon Web Services IoT Core supports up to two digits after the
    # decimal (for example, 10.9 and 10.99, but not 10.999).
    member threshold_percentage : ::Float64, "thresholdPercentage", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The minimum number of things which must receive job execution
    # notifications before the job can be aborted.
    member min_number_of_executed_things : ::Int32, "minNumberOfExecutedThings", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::AwsJobAbortCriteriaAbortAction, AwsJobAbortCriteriaAbortAction,
    {Cancel, "CANCEL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::AwsJobAbortCriteriaFailureType, AwsJobAbortCriteriaFailureType,
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  # Configuration for the rollout of OTA updates.
  class AwsJobExecutionsRolloutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of OTA update job executions started per minute.
    member maximum_per_minute : ::Int32, "maximumPerMinute"

    # The rate of increase for a job rollout. This parameter allows you to
    # define an exponential rate increase for a job rollout.
    member exponential_rate : AWS::IoT::AwsJobExponentialRolloutRate, "exponentialRate"

    define_shape_methods
  end

  # The rate of increase for a job rollout. This parameter allows you to
  # define an exponential rate increase for a job rollout.
  class AwsJobExponentialRolloutRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum number of things that will be notified of a pending job,
    # per minute, at the start of the job rollout. This is the initial rate
    # of the rollout.
    member base_rate_per_minute : ::Int32, "baseRatePerMinute", required: true

    # **Required.**
    # The rate of increase for a job rollout. The number of things notified
    # is multiplied by this factor.
    member increment_factor : ::Float64, "incrementFactor", default: 0.0, converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The criteria to initiate the increase in rate of rollout for a job.
    #
    # Amazon Web Services IoT Core supports up to one digit after the
    # decimal (for example, 1.5, but not 1.55).
    member rate_increase_criteria : AWS::IoT::AwsJobRateIncreaseCriteria, "rateIncreaseCriteria", required: true

    define_shape_methods
  end

  # Configuration information for pre-signed URLs. Valid when `protocols`
  # contains HTTP.
  class AwsJobPresignedUrlConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How long (in seconds) pre-signed URLs are valid. Valid values are 60 -
    # 3600, the default value is 1800 seconds. Pre-signed URLs are generated
    # when a request for the job document is received.
    member expires_in_sec : ::Int64, "expiresInSec"

    define_shape_methods
  end

  # The criteria to initiate the increase in rate of rollout for a job.
  class AwsJobRateIncreaseCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When this number of things have been notified, it will initiate an
    # increase in the rollout rate.
    member number_of_notified_things : ::Int32, "numberOfNotifiedThings"

    # When this number of things have succeeded in their job execution, it
    # will initiate an increase in the rollout rate.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    define_shape_methods
  end

  # Specifies the amount of time each device has to finish its execution of
  # the job. A timer is started when the job execution status is set to
  # `IN_PROGRESS`. If the job execution status is not set to another
  # terminal state before the timer expires, it will be automatically set to
  # `TIMED_OUT`.
  class AwsJobTimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the amount of time, in minutes, this device has to finish
    # execution of this job. The timeout interval can be anywhere between 1
    # minute and 7 days (1 to 10080 minutes). The in progress timer can't be
    # updated and will apply to all job executions for the job. Whenever a
    # job execution remains in the IN_PROGRESS status for longer than this
    # interval, the job execution will fail and switch to the terminal
    # `TIMED_OUT` status.
    member in_progress_timeout_in_minutes : ::Int64, "inProgressTimeoutInMinutes"

    define_shape_methods
  end

  # Configures the command to treat the `payloadTemplate` as a JSON document
  # for preprocessing. This preprocessor substitutes placeholders with
  # parameter values to generate the command execution request payload.
  class AwsJsonSubstitutionCommandPreprocessorConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Converts the command preprocessor result to the format defined by this
    # parameter, before sending it to the device.
    member output_format : (AWS::IoT::OutputFormat | ::String), "outputFormat", converter: AWS::IoT::Converters::OutputFormat, required: true

    define_shape_methods
  end

  # Configuration settings for batching.
  class BatchConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum amount of time (in milliseconds) that an outgoing call
    # waits for other calls with which it batches messages of the same type.
    # The higher the setting, the longer the latency of the batched HTTP
    # Action will be.
    member max_batch_open_ms : ::Int32, "maxBatchOpenMs"

    # The maximum number of messages that are batched together in a single
    # action execution.
    member max_batch_size : ::Int32, "maxBatchSize"

    # Maximum size of a message batch, in bytes.
    member max_batch_size_bytes : ::Int32, "maxBatchSizeBytes"

    # Whether to allow batching messages from different MQTT topics into a
    # single HTTP request. By default, only messages from the same topic are
    # batched together. The default value is `false`.
    #
    # **Note:**
    #
    # When `batchAcrossTopics` is enabled, the error payload format changes:
    # the `topic` field moves from the top level to inside each entry in the
    # `payloadsWithMetadata` array, since each message in the batch may
    # originate from a different topic.
    #
    # **Note:**
    #
    # Messages are always batched within the scope of the same account, rule
    # name, target HTTP endpoint URL, and billing group. Messages that
    # differ in any of these attributes are never combined into the same
    # batch, regardless of the `batchAcrossTopics` setting.
    member batch_across_topics : ::Bool, "batchAcrossTopics", default: false

    define_shape_methods
  end

  # A Device Defender security profile behavior.
  class Behavior
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name you've given to the behavior.
    member name : ::String, "name", required: true

    # What is measured by the behavior.
    member metric : ::String, "metric"

    # The dimension for a metric in your behavior. For example, using a
    # `TOPIC_FILTER` dimension, you can narrow down the scope of the metric
    # to only MQTT topics where the name matches the pattern specified in
    # the dimension. This can't be used with custom metrics.
    member metric_dimension : AWS::IoT::MetricDimension, "metricDimension"

    # The criteria that determine if a device is behaving normally in regard
    # to the `metric`.
    #
    # **Note:**
    #
    # In the IoT console, you can choose to be sent an alert through Amazon
    # SNS when IoT Device Defender detects that a device is behaving
    # anomalously.
    member criteria : AWS::IoT::BehaviorCriteria, "criteria"

    # Suppresses alerts.
    member suppress_alerts : ::Bool, "suppressAlerts"

    # Value indicates exporting metrics related to the behavior when it is
    # true.
    member export_metric : ::Bool, "exportMetric"

    define_shape_methods
  end

  # The criteria by which the behavior is determined to be normal.
  class BehaviorCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The operator that relates the thing measured (`metric`) to the
    # criteria (containing a `value` or `statisticalThreshold`). Valid
    # operators include:
    #
    # - `string-list`: `in-set` and `not-in-set`
    # - `number-list`: `in-set` and `not-in-set`
    # - `ip-address-list`: `in-cidr-set` and `not-in-cidr-set`
    # - `number`: `less-than`, `less-than-equals`, `greater-than`, and
    #   `greater-than-equals`
    member comparison_operator : (AWS::IoT::ComparisonOperator | ::String), "comparisonOperator", converter: AWS::IoT::Converters::ComparisonOperator

    # The value to be compared with the `metric`.
    member value : AWS::IoT::MetricValue, "value"

    # Use this to specify the time duration over which the behavior is
    # evaluated, for those criteria that have a time dimension (for example,
    # `NUM_MESSAGES_SENT`). For a `statisticalThreshhold` metric comparison,
    # measurements from all devices are accumulated over this time duration
    # before being used to calculate percentiles, and later, measurements
    # from an individual device are also accumulated over this time duration
    # before being given a percentile rank. Cannot be used with list-based
    # metric datatypes.
    member duration_seconds : ::Int32, "durationSeconds"

    # If a device is in violation of the behavior for the specified number
    # of consecutive datapoints, an alarm occurs. If not specified, the
    # default is 1.
    member consecutive_datapoints_to_alarm : ::Int32, "consecutiveDatapointsToAlarm"

    # If an alarm has occurred and the offending device is no longer in
    # violation of the behavior for the specified number of consecutive
    # datapoints, the alarm is cleared. If not specified, the default is 1.
    member consecutive_datapoints_to_clear : ::Int32, "consecutiveDatapointsToClear"

    # A statistical ranking (percentile)that indicates a threshold value by
    # which a behavior is determined to be in compliance or in violation of
    # the behavior.
    member statistical_threshold : AWS::IoT::StatisticalThreshold, "statisticalThreshold"

    # The configuration of an ML Detect
    member ml_detection_config : AWS::IoT::MachineLearningDetectionConfig, "mlDetectionConfig"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::BehaviorCriteriaType, BehaviorCriteriaType,
    {Static, "STATIC", ""},
    {Statistical, "STATISTICAL", ""},
    {MachineLearning, "MACHINE_LEARNING", ""},
  )

  # The summary of an ML Detect behavior model.
  class BehaviorModelTrainingSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security profile.
    member security_profile_name : ::String, "securityProfileName"

    # The name of the behavior.
    member behavior_name : ::String, "behaviorName"

    # The date a training model started collecting data.
    member training_data_collection_start_date : ::Time, "trainingDataCollectionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of the behavior model.
    member model_status : (AWS::IoT::ModelStatus | ::String), "modelStatus", converter: AWS::IoT::Converters::ModelStatus

    # The percentage of datapoints collected.
    member datapoints_collection_percentage : ::Float64, "datapointsCollectionPercentage", converter: AWS::JSON::Float64Converter

    # The date the model was last refreshed.
    member last_model_refresh_date : ::Time, "lastModelRefreshDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Additional information about the billing group.
  class BillingGroupMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date the billing group was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The properties of a billing group.
  class BillingGroupProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the billing group.
    member billing_group_description : ::String, "billingGroupDescription"

    define_shape_methods
  end

  # A count of documents that meets a specific aggregation criteria.
  class Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value counted for the particular bucket.
    member key_value : ::String, "keyValue"

    # The number of documents that have the value counted for the particular
    # bucket.
    member count : ::Int32, "count", default: 0

    define_shape_methods
  end

  # The type of bucketed aggregation performed.
  class BucketsAggregationType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Performs an aggregation that will return a list of buckets. The list
    # of buckets is a ranked list of the number of occurrences of an
    # aggregation field value.
    member terms_aggregation : AWS::IoT::TermsAggregation, "termsAggregation"

    define_shape_methods
  end

  # A CA certificate.
  class CACertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the CA certificate.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the CA certificate.
    member certificate_id : ::String, "certificateId"

    # The status of the CA certificate.
    #
    # The status value REGISTER_INACTIVE is deprecated and should not be
    # used.
    member status : (AWS::IoT::CACertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CACertificateStatus

    # The date the CA certificate was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a CA certificate.
  class CACertificateDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CA certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # The CA certificate ID.
    member certificate_id : ::String, "certificateId"

    # The status of a CA certificate.
    member status : (AWS::IoT::CACertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CACertificateStatus

    # The CA certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem"

    # The owner of the CA certificate.
    member owned_by : ::String, "ownedBy"

    # The date the CA certificate was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # Whether the CA certificate configured for auto registration of device
    # certificates. Valid values are "ENABLE" and "DISABLE"
    member auto_registration_status : (AWS::IoT::AutoRegistrationStatus | ::String), "autoRegistrationStatus", converter: AWS::IoT::Converters::AutoRegistrationStatus

    # The date the CA certificate was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The customer version of the CA certificate.
    member customer_version : ::Int32, "customerVersion"

    # The generation ID of the CA certificate.
    member generation_id : ::String, "generationId"

    # When the CA certificate is valid.
    member validity : AWS::IoT::CertificateValidity, "validity"

    # The mode of the CA.
    #
    # All the device certificates that are registered using this CA will be
    # registered in the same mode as the CA. For more information about
    # certificate mode for device certificates, see [certificate
    # mode](https://docs.aws.amazon.com/iot/latest/apireference/API_CertificateDescription.html#iot-Type-CertificateDescription-certificateMode).
    member certificate_mode : (AWS::IoT::CertificateMode | ::String), "certificateMode", converter: AWS::IoT::Converters::CertificateMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CACertificateStatus, CACertificateStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::CACertificateUpdateAction, CACertificateUpdateAction,
    {Deactivate, "DEACTIVATE", ""},
  )

  class CancelAuditMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the task that you want to cancel.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class CancelAuditMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelAuditTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the audit you want to cancel. You can only cancel an audit
    # that is "IN_PROGRESS".
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class CancelAuditTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the CancelCertificateTransfer operation.
  class CancelCertificateTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    define_shape_methods
  end

  class CancelDetectMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class CancelDetectMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CancelJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job to be canceled.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The name of the thing whose execution of the job will be canceled.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # (Optional) If `true` the job execution will be canceled if it has
    # status IN_PROGRESS or QUEUED, otherwise the job execution will be
    # canceled only if it has status QUEUED. If you attempt to cancel a job
    # execution that is IN_PROGRESS, and you do not set `force` to `true`,
    # then an `InvalidStateTransitionException` will be thrown. The default
    # is `false`.
    #
    # Canceling a job execution which is "IN_PROGRESS", will cause the
    # device to be unable to update the job execution status. Use caution
    # and ensure that the device is able to recover to a valid state.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # (Optional) The expected current version of the job execution. Each
    # time you update the job execution, its version is incremented. If the
    # version of the job execution stored in Jobs does not match, the update
    # is rejected with a VersionMismatch error, and an ErrorResponse that
    # contains the current job execution status data is returned. (This
    # makes it unnecessary to perform a separate DescribeJobExecution
    # request in order to obtain the job execution status data.)
    member expected_version : ::Int64, "expectedVersion"

    # A collection of name/value pairs that describe the status of the job
    # execution. If not specified, the statusDetails are unchanged. You can
    # specify at most 10 name/value pairs.
    member status_details : ::Hash(::String, ::String), "statusDetails"

    define_shape_methods
  end

  class CancelJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # (Optional)A reason code string that explains why the job was canceled.
    member reason_code : ::String, "reasonCode"

    # An optional comment string describing why the job was canceled.
    member comment : ::String, "comment"

    # (Optional) If `true` job executions with status "IN_PROGRESS" and
    # "QUEUED" are canceled, otherwise only job executions with status
    # "QUEUED" are canceled. The default is `false`.
    #
    # Canceling a job which is "IN_PROGRESS", will cause a device which is
    # executing the job to be unable to update the job execution status. Use
    # caution and ensure that each device executing a job which is canceled
    # is able to recover to a valid state.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    define_shape_methods
  end

  class CancelJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ARN.
    member job_arn : ::String, "jobArn"

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # A short text description of the job.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CannedAccessControlList, CannedAccessControlList,
    {Private, "private", ""},
    {PublicRead, "public-read", ""},
    {PublicReadWrite, "public-read-write", ""},
    {AwsExecRead, "aws-exec-read", ""},
    {AuthenticatedRead, "authenticated-read", ""},
    {BucketOwnerRead, "bucket-owner-read", ""},
    {BucketOwnerFullControl, "bucket-owner-full-control", ""},
    {LogDeliveryWrite, "log-delivery-write", ""},
  )

  # Information about a certificate.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId"

    # The status of the certificate.
    #
    # The status value REGISTER_INACTIVE is deprecated and should not be
    # used.
    member status : (AWS::IoT::CertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CertificateStatus

    # The mode of the certificate.
    #
    # `DEFAULT`: A certificate in `DEFAULT` mode is either generated by
    # Amazon Web Services IoT Core or registered with an issuer certificate
    # authority (CA) in `DEFAULT` mode. Devices with certificates in
    # `DEFAULT` mode aren't required to send the Server Name Indication
    # (SNI) extension when connecting to Amazon Web Services IoT Core.
    # However, to use features such as custom domains and VPC endpoints, we
    # recommend that you use the SNI extension when connecting to Amazon Web
    # Services IoT Core.
    #
    # `SNI_ONLY`: A certificate in `SNI_ONLY` mode is registered without an
    # issuer CA. Devices with certificates in `SNI_ONLY` mode must send the
    # SNI extension when connecting to Amazon Web Services IoT Core.
    member certificate_mode : (AWS::IoT::CertificateMode | ::String), "certificateMode", converter: AWS::IoT::Converters::CertificateMode

    # The date and time the certificate was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct CertificateConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # Unable to verify the CA certificate used to sign the device certificate
  # you are attempting to register. This is happens when you have registered
  # more than one CA certificate that has the same subject field and public
  # key.
  class CertificateConflictException < ServiceError
    json_error CertificateConflictExceptionPayload, message: message, message_key: "message"
  end

  # Describes a certificate.
  class CertificateDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the certificate.
    member certificate_id : ::String, "certificateId"

    # The certificate ID of the CA certificate used to sign this
    # certificate.
    member ca_certificate_id : ::String, "caCertificateId"

    # The status of the certificate.
    member status : (AWS::IoT::CertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CertificateStatus

    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem"

    # The ID of the Amazon Web Services account that owns the certificate.
    member owned_by : ::String, "ownedBy"

    # The ID of the Amazon Web Services account of the previous owner of the
    # certificate.
    member previous_owned_by : ::String, "previousOwnedBy"

    # The date and time the certificate was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time the certificate was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The customer version of the certificate.
    member customer_version : ::Int32, "customerVersion"

    # The transfer data.
    member transfer_data : AWS::IoT::TransferData, "transferData"

    # The generation ID of the certificate.
    member generation_id : ::String, "generationId"

    # When the certificate is valid.
    member validity : AWS::IoT::CertificateValidity, "validity"

    # The mode of the certificate.
    #
    # `DEFAULT`: A certificate in `DEFAULT` mode is either generated by
    # Amazon Web Services IoT Core or registered with an issuer certificate
    # authority (CA) in `DEFAULT` mode. Devices with certificates in
    # `DEFAULT` mode aren't required to send the Server Name Indication
    # (SNI) extension when connecting to Amazon Web Services IoT Core.
    # However, to use features such as custom domains and VPC endpoints, we
    # recommend that you use the SNI extension when connecting to Amazon Web
    # Services IoT Core.
    #
    # `SNI_ONLY`: A certificate in `SNI_ONLY` mode is registered without an
    # issuer CA. Devices with certificates in `SNI_ONLY` mode must send the
    # SNI extension when connecting to Amazon Web Services IoT Core.
    #
    # For more information about the value for SNI extension, see [Transport
    # security in
    # IoT](https://docs.aws.amazon.com/iot/latest/developerguide/transport-security.html).
    member certificate_mode : (AWS::IoT::CertificateMode | ::String), "certificateMode", converter: AWS::IoT::Converters::CertificateMode

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CertificateMode, CertificateMode,
    {Default, "DEFAULT", ""},
    {SniOnly, "SNI_ONLY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::CertificateProviderOperation, CertificateProviderOperation,
    {CreateCertificateFromCsr, "CreateCertificateFromCsr", ""},
  )

  # The certificate provider summary.
  class CertificateProviderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName"

    # The ARN of the certificate provider.
    member certificate_provider_arn : ::String, "certificateProviderArn"

    define_shape_methods
  end

  struct CertificateStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate operation is not allowed.
  class CertificateStateException < ServiceError
    json_error CertificateStateExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CertificateStatus, CertificateStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Revoked, "REVOKED", ""},
    {PendingTransfer, "PENDING_TRANSFER", ""},
    {RegisterInactive, "REGISTER_INACTIVE", ""},
    {PendingActivation, "PENDING_ACTIVATION", ""},
  )

  struct CertificateValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The certificate is invalid.
  class CertificateValidationException < ServiceError
    json_error CertificateValidationExceptionPayload, message: message, message_key: "message"
  end

  # When the certificate is valid.
  class CertificateValidity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate is not valid before this date.
    member not_before : ::Time, "notBefore", converter: AWS::JSON::EpochSecondsConverter

    # The certificate is not valid after this date.
    member not_after : ::Time, "notAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ClearDefaultAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class ClearDefaultAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # An object that speciﬁes the client certificate conﬁguration for a
  # domain.
  class ClientCertificateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the Lambda function that IoT invokes after mutual TLS
    # authentication during the connection.
    member client_certificate_callback_arn : ::String, "clientCertificateCallbackArn"

    define_shape_methods
  end

  # Describes an action that updates a CloudWatch alarm.
  class CloudwatchAlarmAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role that allows access to the CloudWatch alarm.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The CloudWatch alarm name.
    member alarm_name : ::String, "alarmName", required: true

    # **Required.**
    # The reason for the alarm change.
    member state_reason : ::String, "stateReason", required: true

    # **Required.**
    # The value of the alarm state. Acceptable values are: OK, ALARM,
    # INSUFFICIENT_DATA.
    member state_value : ::String, "stateValue", required: true

    define_shape_methods
  end

  # Describes an action that sends data to CloudWatch Logs.
  class CloudwatchLogsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role that allows access to the CloudWatch log.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The CloudWatch log group to which the action sends data.
    member log_group_name : ::String, "logGroupName", required: true

    # Indicates whether batches of log records will be extracted and
    # uploaded into CloudWatch. Values include `true` or `false`
    # *(default)*.
    member batch_mode : ::Bool, "batchMode"

    define_shape_methods
  end

  # Describes an action that captures a CloudWatch metric.
  class CloudwatchMetricAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role that allows access to the CloudWatch metric.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The CloudWatch metric namespace name.
    member metric_namespace : ::String, "metricNamespace", required: true

    # **Required.**
    # The CloudWatch metric name.
    member metric_name : ::String, "metricName", required: true

    # **Required.**
    # The CloudWatch metric value.
    member metric_value : ::String, "metricValue", required: true

    # **Required.**
    # The [metric
    # unit](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/cloudwatch_concepts.html#Unit)
    # supported by CloudWatch.
    member metric_unit : ::String, "metricUnit", required: true

    # An optional [Unix
    # timestamp](https://docs.aws.amazon.com/AmazonCloudWatch/latest/DeveloperGuide/cloudwatch_concepts.html#about_timestamp).
    member metric_timestamp : ::String, "metricTimestamp"

    define_shape_methods
  end

  # Describes the method to use when code signing a file.
  class CodeSigning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the `AWSSignerJob` which was created to sign the file.
    member aws_signer_job_id : ::String, "awsSignerJobId"

    # Describes the code-signing job.
    member start_signing_job_parameter : AWS::IoT::StartSigningJobParameter, "startSigningJobParameter"

    # A custom method for code signing a file.
    member custom_code_signing : AWS::IoT::CustomCodeSigning, "customCodeSigning"

    define_shape_methods
  end

  # Describes the certificate chain being used when code signing a file.
  class CodeSigningCertificateChain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the certificate.
    member certificate_name : ::String, "certificateName"

    # A base64 encoded binary representation of the code signing certificate
    # chain.
    member inline_document : ::String, "inlineDocument"

    define_shape_methods
  end

  # Describes the signature for a file.
  class CodeSigningSignature
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A base64 encoded binary representation of the code signing signature.
    member inline_document : ::Bytes, "inlineDocument", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The result value of the command execution. The device can use the result
  # field to share additional details about the execution such as a return
  # value of a remote function call.
  #
  # **Note:**
  #
  # This field is not applicable if you use the `AWS-IoT-FleetWise`
  # namespace.
  class CommandExecutionResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An attribute of type String. For example:
    #
    # `"S": "Hello"`
    member s : ::String, "S"

    # An attribute of type Boolean. For example:
    #
    # `"BOOL": true`
    member b : ::Bool, "B"

    # An attribute of type Binary.
    member bin : ::Bytes, "BIN", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CommandExecutionStatus, CommandExecutionStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
  )

  # Summary information about a particular command execution.
  class CommandExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the command execution.
    member command_arn : ::String, "commandArn"

    # The unique identifier of the command execution.
    member execution_id : ::String, "executionId"

    # The Amazon Resource Name (ARN) of the target device for which the
    # command is being executed.
    member target_arn : ::String, "targetArn"

    # The status of the command executions.
    member status : (AWS::IoT::CommandExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::CommandExecutionStatus

    # The date and time at which the command execution was created for the
    # target device.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the command started executing on the target
    # device.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time at which the command completed executing on the
    # target device.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CommandNamespace, CommandNamespace,
    {AwsIot, "AWS-IoT", ""},
    {AwsIoTFleetWise, "AWS-IoT-FleetWise", ""},
  )

  # A map of key-value pairs that describe the command.
  class CommandParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a specific parameter used in a command and command
    # execution.
    member name : ::String, "name", required: true

    # The type of the command parameter.
    member type_ : (AWS::IoT::CommandParameterType | ::String), "type", converter: AWS::IoT::Converters::CommandParameterType

    # Parameter value that overrides the default value, if set.
    member value : AWS::IoT::CommandParameterValue, "value"

    # The default value used to describe the command. This is the value
    # assumed by the parameter if no other value is assigned to it.
    member default_value : AWS::IoT::CommandParameterValue, "defaultValue"

    # The list of conditions that a command parameter value must satisfy to
    # create a command execution.
    member value_conditions : ::Array(AWS::IoT::CommandParameterValueCondition), "valueConditions"

    # The description of the command parameter.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CommandParameterType, CommandParameterType,
    {String, "STRING", ""},
    {Integer, "INTEGER", ""},
    {Double, "DOUBLE", ""},
    {Long, "LONG", ""},
    {Unsignedlong, "UNSIGNEDLONG", ""},
    {Boolean, "BOOLEAN", ""},
    {Binary, "BINARY", ""},
  )

  # The value of a command parameter used to create a command execution.
  #
  # **Note:**
  #
  # The `commandParameterValue` can only have one of the below fields
  # listed.
  class CommandParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An attribute of type String. For example:
    #
    # `"S": "Hello"`
    member s : ::String, "S"

    # An attribute of type Boolean. For example:
    #
    # `"BOOL": true`
    member b : ::Bool, "B"

    # An attribute of type Integer (Thirty-Two Bits).
    member i : ::Int32, "I"

    # An attribute of type Long.
    member l : ::Int64, "L"

    # An attribute of type Double (Sixty-Four Bits).
    member d : ::Float64, "D", converter: AWS::JSON::Float64Converter

    # An attribute of type Binary. For example:
    #
    # `"B": "dGhpcyB0ZXh0IGlzIGJhc2U2NC1lbmNvZGVk"`
    member bin : ::Bytes, "BIN", converter: AWS::JSON::Base64Converter

    # An attribute of type unsigned long.
    member ul : ::String, "UL"

    define_shape_methods
  end

  # The comparison operand used to compare the defined value against the
  # value supplied in request.
  class CommandParameterValueComparisonOperand
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An operand of number value type, defined as a string.
    member number : ::String, "number"

    # A List of operands of numerical value type, defined as strings.
    member numbers : ::Array(::String), "numbers"

    # An operand of string value type.
    member string : ::String, "string"

    # A List of operands of string value type.
    member strings : ::Array(::String), "strings"

    # An operand of numerical range value type.
    member number_range : AWS::IoT::CommandParameterValueNumberRange, "numberRange"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CommandParameterValueComparisonOperator, CommandParameterValueComparisonOperator,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {LessThan, "LESS_THAN", ""},
    {LessThanEquals, "LESS_THAN_EQUALS", ""},
    {GreaterThan, "GREATER_THAN", ""},
    {GreaterThanEquals, "GREATER_THAN_EQUALS", ""},
    {InSet, "IN_SET", ""},
    {NotInSet, "NOT_IN_SET", ""},
    {InRange, "IN_RANGE", ""},
    {NotInRange, "NOT_IN_RANGE", ""},
  )

  # A condition for the command parameter that must be evaluated to true for
  # successful creation of a command execution.
  class CommandParameterValueCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The comparison operator for the command parameter.
    #
    # **Note:**
    #
    # IN_RANGE, and NOT_IN_RANGE operators include boundary values.
    member comparison_operator : (AWS::IoT::CommandParameterValueComparisonOperator | ::String), "comparisonOperator", converter: AWS::IoT::Converters::CommandParameterValueComparisonOperator, required: true

    # **Required.**
    # The comparison operand for the command parameter.
    member operand : AWS::IoT::CommandParameterValueComparisonOperand, "operand", required: true

    define_shape_methods
  end

  # The numerical range value type to compare a command parameter value
  # against.
  class CommandParameterValueNumberRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum value of a numerical range of a command parameter value.
    member min : ::String, "min", required: true

    # **Required.**
    # The maximum value of a numerical range of a command parameter value.
    member max : ::String, "max", required: true

    define_shape_methods
  end

  # The command payload object that contains the instructions for the device
  # to process.
  class CommandPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The static payload file for the command.
    member content : ::Bytes, "content", converter: AWS::JSON::Base64Converter

    # The content type that specifies the format type of the payload file.
    # This field must use a type/subtype format, such as `application/json`.
    # For information about various content types, see [Common MIME
    # types](https://developer.mozilla.org/en-US/docs/Web/HTTP/MIME_types/Common_types).
    member content_type : ::String, "contentType"

    define_shape_methods
  end

  # Configuration that determines how the `payloadTemplate` is processed by
  # the service to generate the final payload sent to devices at
  # `StartCommandExecution` API invocation.
  class CommandPreprocessor
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration for the JSON substitution preprocessor.
    member aws_json_substitution : AWS::IoT::AwsJsonSubstitutionCommandPreprocessorConfig, "awsJsonSubstitution"

    define_shape_methods
  end

  # Summary information about a particular command resource.
  class CommandSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the command.
    member command_arn : ::String, "commandArn"

    # The unique identifier of the command.
    member command_id : ::String, "commandId"

    # The display name of the command.
    member display_name : ::String, "displayName"

    # Indicates whether the command has been deprecated.
    member deprecated : ::Bool, "deprecated"

    # The timestamp, when the command was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp, when the command was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the command is pending deletion.
    member pending_deletion : ::Bool, "pendingDeletion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ComparisonOperator, ComparisonOperator,
    {LessThan, "less-than", ""},
    {LessThanEquals, "less-than-equals", ""},
    {GreaterThan, "greater-than", ""},
    {GreaterThanEquals, "greater-than-equals", ""},
    {InCidrSet, "in-cidr-set", ""},
    {NotInCidrSet, "not-in-cidr-set", ""},
    {InPortSet, "in-port-set", ""},
    {NotInPortSet, "not-in-port-set", ""},
    {InSet, "in-set", ""},
    {NotInSet, "not-in-set", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::ConfidenceLevel, ConfidenceLevel,
    {Low, "LOW", ""},
    {Medium, "MEDIUM", ""},
    {High, "HIGH", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::ConfigName, ConfigName,
    {CertAgeThresholdInDays, "CERT_AGE_THRESHOLD_IN_DAYS", ""},
    {CertExpirationThresholdInDays, "CERT_EXPIRATION_THRESHOLD_IN_DAYS", ""},
  )

  # Configuration.
  class Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # True to enable the configuration.
    member enabled : ::Bool, "Enabled", default: false

    define_shape_methods
  end

  # The encryption configuration details that include the status information
  # of the Key Management Service (KMS) key and the KMS access role.
  class ConfigurationDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The health status of KMS key and KMS access role. If either KMS key or
    # KMS access role is `UNHEALTHY`, the return value will be `UNHEALTHY`.
    # To use a customer managed KMS key, the value of `configurationStatus`
    # must be `HEALTHY`.
    member configuration_status : (AWS::IoT::ConfigurationStatus | ::String), "configurationStatus", converter: AWS::IoT::Converters::ConfigurationStatus

    # The error code that indicates either the KMS key or the KMS access
    # role is `UNHEALTHY`. Valid values: `KMS_KEY_VALIDATION_ERROR` and
    # `ROLE_VALIDATION_ERROR`.
    member error_code : ::String, "errorCode"

    # The detailed error message that corresponds to the `errorCode`.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ConfigurationStatus, ConfigurationStatus,
    {Healthy, "HEALTHY", ""},
    {Unhealthy, "UNHEALTHY", ""},
  )

  class ConfirmTopicRuleDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token used to confirm ownership or access to the topic rule
    # confirmation URL.
    member confirmation_token : ::String, "confirmationToken", ignore_serialize: true, required: true, http: {location: :label, wire: "confirmationToken"}

    define_shape_methods
  end

  class ConfirmTopicRuleDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # A resource with the same name already exists.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  struct ConflictingResourceUpdateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A conflicting resource update exception. This exception is thrown when
  # two pending updates cause a conflict.
  class ConflictingResourceUpdateException < ServiceError
    json_error ConflictingResourceUpdateExceptionPayload, message: message, message_key: "message"
  end

  # Provides connectivity filter selections for the fleet indexing
  # configuration.
  class ConnectivityFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A list of fleet indexing APIs for which to enable socket information
    # retrieval. Currently, the only supported value is
    # `GET_THING_CONNECTIVITY_DATA`.
    member include_socket_information : ::Array((AWS::IoT::FleetIndexingApi | ::String)), "includeSocketInformation", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::FleetIndexingApi)

    define_shape_methods
  end

  class CreateAuditSuppressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member check_name : ::String, "checkName", required: true

    # **Required.**
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier", required: true

    # The epoch timestamp in seconds at which this suppression expires.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a suppression should exist indefinitely or not.
    member suppress_indefinitely : ::Bool, "suppressIndefinitely"

    # The description of the audit suppression.
    member description : ::String, "description"

    # **Required.**
    # Each audit supression must have a unique client request token. If you
    # try to create a new audit suppression with the same token as one that
    # already exists, an exception occurs. If you omit this value, Amazon
    # Web Services SDKs will automatically generate a unique client request.
    member client_request_token : ::String, "clientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateAuditSuppressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CreateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorizer name.
    member authorizer_name : ::String, "authorizerName", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerName"}

    # **Required.**
    # The ARN of the authorizer's Lambda function.
    member authorizer_function_arn : ::String, "authorizerFunctionArn", required: true

    # The name of the token key used to extract the token from the HTTP
    # headers.
    member token_key_name : ::String, "tokenKeyName"

    # The public keys used to verify the digital signature returned by your
    # custom authentication service.
    member token_signing_public_keys : ::Hash(::String, ::String), "tokenSigningPublicKeys"

    # The status of the create authorizer request.
    member status : (AWS::IoT::AuthorizerStatus | ::String), "status", converter: AWS::IoT::Converters::AuthorizerStatus

    # Metadata which can be used to manage the custom authorizer.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # Specifies whether IoT validates the token signature in an
    # authorization request.
    member signing_disabled : ::Bool, "signingDisabled"

    # When `true`, the result from the authorizer’s Lambda function is
    # cached for clients that use persistent HTTP connections. The results
    # are cached for the time 	 specified by the Lambda function in
    # `refreshAfterInSeconds`. This value does not affect authorization of
    # clients that use MQTT connections.
    #
    # The default value is `false`.
    member enable_caching_for_http : ::Bool, "enableCachingForHttp"

    define_shape_methods
  end

  class CreateAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer's name.
    member authorizer_name : ::String, "authorizerName"

    # The authorizer ARN.
    member authorizer_arn : ::String, "authorizerArn"

    define_shape_methods
  end

  class CreateBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name you wish to give to the billing group.
    member billing_group_name : ::String, "billingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "billingGroupName"}

    # The properties of the billing group.
    member billing_group_properties : AWS::IoT::BillingGroupProperties, "billingGroupProperties"

    # Metadata which can be used to manage the billing group.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name you gave to the billing group.
    member billing_group_name : ::String, "billingGroupName"

    # The ARN of the billing group.
    member billing_group_arn : ::String, "billingGroupArn"

    # The ID of the billing group.
    member billing_group_id : ::String, "billingGroupId"

    define_shape_methods
  end

  # The input for the CreateCertificateFromCsr operation.
  class CreateCertificateFromCsrRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate signing request (CSR).
    member certificate_signing_request : ::String, "certificateSigningRequest", required: true

    # Specifies whether the certificate is active.
    member set_as_active : ::Bool, "setAsActive", ignore_serialize: true, http: {location: :query, wire: "setAsActive"}

    define_shape_methods
  end

  # The output from the CreateCertificateFromCsr operation.
  class CreateCertificateFromCsrResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the certificate. You can use the ARN
    # as a principal for policy operations.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the certificate. Certificate management operations only take
    # a certificateId.
    member certificate_id : ::String, "certificateId"

    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem"

    define_shape_methods
  end

  class CreateCertificateProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateProviderName"}

    # **Required.**
    # The ARN of the Lambda function that defines the authentication logic.
    member lambda_function_arn : ::String, "lambdaFunctionArn", required: true

    # **Required.**
    # A list of the operations that the certificate provider will use to
    # generate certificates. Valid value: `CreateCertificateFromCsr`.
    member account_default_for_operations : ::Array((AWS::IoT::CertificateProviderOperation | ::String)), "accountDefaultForOperations", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::CertificateProviderOperation), required: true

    # A string that you can optionally pass in the
    # `CreateCertificateProvider` request to make sure the request is
    # idempotent.
    member client_token : ::String, "clientToken"

    # Metadata which can be used to manage the certificate provider.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCertificateProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName"

    # The ARN of the certificate provider.
    member certificate_provider_arn : ::String, "certificateProviderArn"

    define_shape_methods
  end

  class CreateCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the command. We recommend using UUID.
    # Alpha-numeric characters, hyphens, and underscores are valid for use
    # here.
    member command_id : ::String, "commandId", ignore_serialize: true, required: true, http: {location: :label, wire: "commandId"}

    # The namespace of the command. The MQTT reserved topics and validations
    # will be used for command executions according to the namespace
    # setting.
    member namespace : (AWS::IoT::CommandNamespace | ::String), "namespace", converter: AWS::IoT::Converters::CommandNamespace

    # The user-friendly name in the console for the command. This name
    # doesn't have to be unique. You can update the user-friendly name after
    # you define it.
    member display_name : ::String, "displayName"

    # A short text decription of the command.
    member description : ::String, "description"

    # The payload object for the static command.
    #
    # You can upload a static payload file from your local storage that
    # contains the instructions for the device to process. The payload file
    # can use any format. To make sure that the device correctly interprets
    # the payload, we recommend you to specify the payload content type.
    member payload : AWS::IoT::CommandPayload, "payload"

    # The payload template for the dynamic command.
    #
    # **Note:**
    #
    # This parameter is required for dynamic commands where the command
    # execution placeholders are supplied either from `mandatoryParameters`
    # or when `StartCommandExecution` is invoked.
    member payload_template : ::String, "payloadTemplate"

    # Configuration that determines how `payloadTemplate` is processed to
    # generate command execution payload.
    #
    # **Note:**
    #
    # This parameter is required for dynamic commands, along with
    # `payloadTemplate`, and `mandatoryParameters`.
    member preprocessor : AWS::IoT::CommandPreprocessor, "preprocessor"

    # A list of parameters that are used by `StartCommandExecution` API for
    # execution payload generation.
    member mandatory_parameters : ::Array(AWS::IoT::CommandParameter), "mandatoryParameters"

    # The IAM role that you must provide when using the `AWS-IoT-FleetWise`
    # namespace. The role grants IoT Device Management the permission to
    # access IoT FleetWise resources for generating the payload for the
    # command. This field is not supported when you use the `AWS-IoT`
    # namespace.
    member role_arn : ::String, "roleArn"

    # Name-value pairs that are used as metadata to manage a command.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the command.
    member command_id : ::String, "commandId"

    # The Amazon Resource Number (ARN) of the command. For example,
    # `arn:aws:iot:::command/`
    member command_arn : ::String, "commandArn"

    define_shape_methods
  end

  class CreateCustomMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom metric. This will be used in the metric report
    # submitted from the device/thing. The name can't begin with `aws:`. You
    # can't change the name after you define it.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    # The friendly name in the console for the custom metric. This name
    # doesn't have to be unique. Don't use this name as the metric
    # identifier in the device metric report. You can update the friendly
    # name after you define it.
    member display_name : ::String, "displayName"

    # **Required.**
    # The type of the custom metric.
    #
    # **Important:**
    #
    # The type `number` only takes a single metric value as an input, but
    # when you submit the metrics value in the DeviceMetrics report, you
    # must pass it as an array with a single value.
    member metric_type : (AWS::IoT::CustomMetricType | ::String), "metricType", converter: AWS::IoT::Converters::CustomMetricType, required: true

    # Metadata that can be used to manage the custom metric.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # **Required.**
    # Each custom metric must have a unique client request token. If you try
    # to create a new custom metric that already exists with a different
    # token, an exception occurs. If you omit this value, Amazon Web
    # Services SDKs will automatically generate a unique client request.
    member client_request_token : ::String, "clientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateCustomMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom metric to be used in the metric report.
    member metric_name : ::String, "metricName"

    # The Amazon Resource Number (ARN) of the custom metric. For example,
    # `arn:aws-partition:iot:region:accountId:custommetric/metricName`
    member metric_arn : ::String, "metricArn"

    define_shape_methods
  end

  class CreateDimensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the dimension. Choose something that describes
    # the type and value to make it easy to remember what it does.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # Specifies the type of dimension. Supported types: `TOPIC_FILTER.`
    member type_ : (AWS::IoT::DimensionType | ::String), "type", converter: AWS::IoT::Converters::DimensionType, required: true

    # **Required.**
    # Specifies the value or list of values for the dimension. For
    # `TOPIC_FILTER` dimensions, this is a pattern used to match the MQTT
    # topic (for example, "admin/#").
    member string_values : ::Array(::String), "stringValues", required: true

    # Metadata that can be used to manage the dimension.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # **Required.**
    # Each dimension must have a unique client request token. If you try to
    # create a new dimension with the same token as a dimension that already
    # exists, an exception occurs. If you omit this value, Amazon Web
    # Services SDKs will automatically generate a unique client request.
    member client_request_token : ::String, "clientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateDimensionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the dimension.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the created dimension.
    member arn : ::String, "arn"

    define_shape_methods
  end

  class CreateDomainConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain configuration. This value must be unique to a
    # region.
    member domain_configuration_name : ::String, "domainConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainConfigurationName"}

    # The name of the domain.
    member domain_name : ::String, "domainName"

    # The ARNs of the certificates that IoT passes to the device during the
    # TLS handshake. Currently you can specify only one certificate ARN.
    # This value is not required for Amazon Web Services-managed domains.
    member server_certificate_arns : ::Array(::String), "serverCertificateArns"

    # The certificate used to validate the server certificate and prove
    # domain name ownership. This certificate must be signed by a public
    # certificate authority. This value is not required for Amazon Web
    # Services-managed domains.
    member validation_certificate_arn : ::String, "validationCertificateArn"

    # An object that specifies the authorization service for a domain.
    member authorizer_config : AWS::IoT::AuthorizerConfig, "authorizerConfig"

    # The type of service delivered by the endpoint.
    #
    # **Note:**
    #
    # Amazon Web Services IoT Core currently supports only the `DATA`
    # service type.
    member service_type : (AWS::IoT::ServiceType | ::String), "serviceType", converter: AWS::IoT::Converters::ServiceType

    # Metadata which can be used to manage the domain configuration.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # An object that specifies the TLS configuration for a domain.
    member tls_config : AWS::IoT::TlsConfig, "tlsConfig"

    # The server certificate configuration.
    member server_certificate_config : AWS::IoT::ServerCertificateConfig, "serverCertificateConfig"

    # An enumerated string that speciﬁes the authentication type.
    #
    # - `CUSTOM_AUTH_X509` - Use custom authentication and authorization
    #   with additional details from the X.509 client certificate.
    #
    # - `CUSTOM_AUTH` - Use custom authentication and authorization. For
    #   more information, see [Custom authentication and
    #   authorization](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `AWS_X509` - Use X.509 client certificates without custom
    #   authentication and authorization. For more information, see [X.509
    #   client
    #   certificates](https://docs.aws.amazon.com/iot/latest/developerguide/x509-client-certs.html).
    #
    # - `AWS_SIGV4` - Use Amazon Web Services Signature Version 4. For more
    #   information, see [IAM users, groups, and
    #   roles](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify authentication type. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member authentication_type : (AWS::IoT::AuthenticationType | ::String), "authenticationType", converter: AWS::IoT::Converters::AuthenticationType

    # An enumerated string that speciﬁes the application-layer protocol.
    #
    # - `SECURE_MQTT` - MQTT over TLS.
    #
    # - `MQTT_WSS` - MQTT over WebSocket.
    #
    # - `HTTPS` - HTTP over TLS.
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify application_layer protocol. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member application_protocol : (AWS::IoT::ApplicationProtocol | ::String), "applicationProtocol", converter: AWS::IoT::Converters::ApplicationProtocol

    # An object that speciﬁes the client certificate conﬁguration for a
    # domain.
    member client_certificate_config : AWS::IoT::ClientCertificateConfig, "clientCertificateConfig"

    define_shape_methods
  end

  class CreateDomainConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain configuration.
    member domain_configuration_name : ::String, "domainConfigurationName"

    # The ARN of the domain configuration.
    member domain_configuration_arn : ::String, "domainConfigurationArn"

    define_shape_methods
  end

  class CreateDynamicThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dynamic thing group name to create.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # The dynamic thing group properties.
    member thing_group_properties : AWS::IoT::ThingGroupProperties, "thingGroupProperties"

    # The dynamic thing group index name.
    #
    # **Note:**
    #
    # Currently one index is supported: `AWS_Things`.
    member index_name : ::String, "indexName"

    # **Required.**
    # The dynamic thing group search query string.
    #
    # See [Query
    # Syntax](https://docs.aws.amazon.com/iot/latest/developerguide/query-syntax.html)
    # for information about query string syntax.
    member query_string : ::String, "queryString", required: true

    # The dynamic thing group query version.
    #
    # **Note:**
    #
    # Currently one query version is supported: "2017-09-30". If not
    # specified, the 				query version defaults to this value.
    member query_version : ::String, "queryVersion"

    # Metadata which can be used to manage the dynamic thing group.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateDynamicThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dynamic thing group name.
    member thing_group_name : ::String, "thingGroupName"

    # The dynamic thing group ARN.
    member thing_group_arn : ::String, "thingGroupArn"

    # The dynamic thing group ID.
    member thing_group_id : ::String, "thingGroupId"

    # The dynamic thing group index name.
    member index_name : ::String, "indexName"

    # The dynamic thing group search query string.
    member query_string : ::String, "queryString"

    # The dynamic thing group query version.
    member query_version : ::String, "queryVersion"

    define_shape_methods
  end

  class CreateFleetMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet metric to create.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    # **Required.**
    # The search query string.
    member query_string : ::String, "queryString", required: true

    # **Required.**
    # The type of the aggregation query.
    member aggregation_type : AWS::IoT::AggregationType, "aggregationType", required: true

    # **Required.**
    # The time in seconds between fleet metric emissions. Range [60(1 min),
    # 86400(1 day)] and must be multiple of 60.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The field to aggregate.
    member aggregation_field : ::String, "aggregationField", required: true

    # The fleet metric description.
    member description : ::String, "description"

    # The query version.
    member query_version : ::String, "queryVersion"

    # The name of the index to search.
    member index_name : ::String, "indexName"

    # Used to support unit transformation such as milliseconds to seconds.
    # The unit must be supported by [CW
    # metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html).
    # Default to null.
    member unit : (AWS::IoT::FleetMetricUnit | ::String), "unit", converter: AWS::IoT::Converters::FleetMetricUnit

    # Metadata, which can be used to manage the fleet metric.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateFleetMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the fleet metric to create.
    member metric_name : ::String, "metricName"

    # The Amazon Resource Name (ARN) of the new fleet metric.
    member metric_arn : ::String, "metricArn"

    define_shape_methods
  end

  class CreateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A job identifier which must be unique for your account. We recommend
    # using a UUID. Alpha-numeric characters, "-" and "_" are valid for use
    # here.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # A list of things and thing groups to which the job should be sent.
    member targets : ::Array(::String), "targets", required: true

    # An S3 link, or S3 object URL, to the job document. The link is an
    # Amazon S3 object URL and is required if you don't specify a value for
    # `document`.
    #
    # For example, `--document-source
    # https://s3.region-code.amazonaws.com/example-firmware/device-firmware.1.0`
    #
    # For more information, see [Methods for accessing a
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-bucket-intro.html).
    member document_source : ::String, "documentSource"

    # The job document. Required if you don't specify a value for
    # `documentSource`.
    member document : ::String, "document"

    # A short text description of the job.
    member description : ::String, "description"

    # Configuration information for pre-signed S3 URLs.
    member presigned_url_config : AWS::IoT::PresignedUrlConfig, "presignedUrlConfig"

    # Specifies whether the job will continue to run (CONTINUOUS), or will
    # be complete after all those things specified as targets have completed
    # the job (SNAPSHOT). If continuous, the job may also be run on a thing
    # when a change is detected in a target. For example, a job will run on
    # a thing when the thing is added to a target group, even after the job
    # was completed by all things originally in the group.
    #
    # **Note:**
    #
    # We recommend that you use continuous jobs instead of snapshot jobs for
    # dynamic thing group targets. By using continuous jobs, devices that
    # join the group receive the job execution even after the job has been
    # created.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection

    # Allows you to create a staged rollout of the job.
    member job_executions_rollout_config : AWS::IoT::JobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    # Allows you to create the criteria to abort a job.
    member abort_config : AWS::IoT::AbortConfig, "abortConfig"

    # Specifies the amount of time each device has to finish its execution
    # of the job. The timer is started when the job execution status is set
    # to `IN_PROGRESS`. If the job execution status is not set to another
    # terminal state before the time expires, it will be automatically set
    # to `TIMED_OUT`.
    member timeout_config : AWS::IoT::TimeoutConfig, "timeoutConfig"

    # Metadata which can be used to manage the job.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId"

    # The ARN of the job template used to create the job.
    member job_template_arn : ::String, "jobTemplateArn"

    # Allows you to create the criteria to retry a job.
    member job_executions_retry_config : AWS::IoT::JobExecutionsRetryConfig, "jobExecutionsRetryConfig"

    # Parameters of an Amazon Web Services managed template that you can
    # specify to create the job document.
    #
    # **Note:**
    #
    # `documentParameters` can only be used when creating jobs from Amazon
    # Web Services managed templates. This parameter can't be used with
    # custom job templates or to create jobs from them.
    member document_parameters : ::Hash(::String, ::String), "documentParameters"

    # The configuration that allows you to schedule a job for a future date
    # and time in addition to specifying the end behavior for each job
    # execution.
    member scheduling_config : AWS::IoT::SchedulingConfig, "schedulingConfig"

    # The package version Amazon Resource Names (ARNs) that are installed on
    # the device when the job successfully completes. The package version
    # must be in either the Published or Deprecated state when the job
    # deploys. For more information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    #
    # **Note:**The following Length Constraints relates to a single ARN. Up
    # to 25 package version ARNs are allowed.
    member destination_package_versions : ::Array(::String), "destinationPackageVersions"

    define_shape_methods
  end

  class CreateJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ARN.
    member job_arn : ::String, "jobArn"

    # The unique identifier you assigned to this job.
    member job_id : ::String, "jobId"

    # The job description.
    member description : ::String, "description"

    define_shape_methods
  end

  class CreateJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the job template. We recommend using a UUID.
    # Alpha-numeric characters, "-", and "_" are valid for use here.
    member job_template_id : ::String, "jobTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobTemplateId"}

    # The ARN of the job to use as the basis for the job template.
    member job_arn : ::String, "jobArn"

    # An S3 link, or S3 object URL, to the job document. The link is an
    # Amazon S3 object URL and is required if you don't specify a value for
    # `document`.
    #
    # For example, `--document-source
    # https://s3.region-code.amazonaws.com/example-firmware/device-firmware.1.0`
    #
    # For more information, see [Methods for accessing a
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/access-bucket-intro.html).
    member document_source : ::String, "documentSource"

    # The job document. Required if you don't specify a value for
    # `documentSource`.
    member document : ::String, "document"

    # **Required.**
    # A description of the job document.
    member description : ::String, "description", required: true

    member presigned_url_config : AWS::IoT::PresignedUrlConfig, "presignedUrlConfig"

    member job_executions_rollout_config : AWS::IoT::JobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    member abort_config : AWS::IoT::AbortConfig, "abortConfig"

    member timeout_config : AWS::IoT::TimeoutConfig, "timeoutConfig"

    # Metadata that can be used to manage the job template.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # Allows you to create the criteria to retry a job.
    member job_executions_retry_config : AWS::IoT::JobExecutionsRetryConfig, "jobExecutionsRetryConfig"

    # Allows you to configure an optional maintenance window for the rollout
    # of a job document to all devices in the target group for a job.
    member maintenance_windows : ::Array(AWS::IoT::MaintenanceWindow), "maintenanceWindows"

    # The package version Amazon Resource Names (ARNs) that are installed on
    # the device when the job successfully completes. The package version
    # must be in either the Published or Deprecated state when the job
    # deploys. For more information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    #
    # **Note:**The following Length Constraints relates to a single ARN. Up
    # to 25 package version ARNs are allowed.
    member destination_package_versions : ::Array(::String), "destinationPackageVersions"

    define_shape_methods
  end

  class CreateJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the job template.
    member job_template_arn : ::String, "jobTemplateArn"

    # The unique identifier of the job template.
    member job_template_id : ::String, "jobTemplateId"

    define_shape_methods
  end

  # The input for the CreateKeysAndCertificate operation.
  #
  # Requires permission to access the
  # [CreateKeysAndCertificateRequest](https://docs.aws.amazon.com/service-authorization/latest/reference/list_awsiot.html#awsiot-actions-as-permissions)
  # action.
  class CreateKeysAndCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether the certificate is active.
    member set_as_active : ::Bool, "setAsActive", ignore_serialize: true, http: {location: :query, wire: "setAsActive"}

    define_shape_methods
  end

  # The output of the CreateKeysAndCertificate operation.
  class CreateKeysAndCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the certificate. IoT issues a default subject name for the
    # certificate (for example, IoT Certificate).
    member certificate_id : ::String, "certificateId"

    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem"

    # The generated key pair.
    member key_pair : AWS::IoT::KeyPair, "keyPair"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_arn="
      @certificate_arn.inspect(io)
      io << ", certificate_id="
      @certificate_id.inspect(io)
      io << ", certificate_pem="
      @certificate_pem.inspect(io)
      io << ", key_pair="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateMitigationActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A friendly name for the action. Choose a friendly name that accurately
    # describes the action (for example, `EnableLoggingAction`).
    member action_name : ::String, "actionName", ignore_serialize: true, required: true, http: {location: :label, wire: "actionName"}

    # **Required.**
    # The ARN of the IAM role that is used to apply the mitigation action.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Defines the type of action and the parameters for that action.
    member action_params : AWS::IoT::MitigationActionParams, "actionParams", required: true

    # Metadata that can be used to manage the mitigation action.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateMitigationActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the new mitigation action.
    member action_arn : ::String, "actionArn"

    # A unique identifier for the new mitigation action.
    member action_id : ::String, "actionId"

    define_shape_methods
  end

  class CreateOTAUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the OTA update to be created.
    member ota_update_id : ::String, "otaUpdateId", ignore_serialize: true, required: true, http: {location: :label, wire: "otaUpdateId"}

    # The description of the OTA update.
    member description : ::String, "description"

    # **Required.**
    # The devices targeted to receive OTA updates.
    member targets : ::Array(::String), "targets", required: true

    # The protocol used to transfer the OTA update image. Valid values are
    # [HTTP], [MQTT], [HTTP, MQTT]. When both HTTP and MQTT are specified,
    # the target device can choose the protocol.
    member protocols : ::Array((AWS::IoT::Protocol | ::String)), "protocols", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::Protocol)

    # Specifies whether the update will continue to run (CONTINUOUS), or
    # will be complete after all the things specified as targets have
    # completed the update (SNAPSHOT). If continuous, the update may also be
    # run on a thing when a change is detected in a target. For example, an
    # update will run on a thing when the thing is added to a target group,
    # even after the update was completed by all things originally in the
    # group. Valid values: CONTINUOUS | SNAPSHOT.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection

    # Configuration for the rollout of OTA updates.
    member aws_job_executions_rollout_config : AWS::IoT::AwsJobExecutionsRolloutConfig, "awsJobExecutionsRolloutConfig"

    # Configuration information for pre-signed URLs.
    member aws_job_presigned_url_config : AWS::IoT::AwsJobPresignedUrlConfig, "awsJobPresignedUrlConfig"

    # The criteria that determine when and how a job abort takes place.
    member aws_job_abort_config : AWS::IoT::AwsJobAbortConfig, "awsJobAbortConfig"

    # Specifies the amount of time each device has to finish its execution
    # of the job. A timer is started when the job execution status is set to
    # `IN_PROGRESS`. If the job execution status is not set to another
    # terminal state before the timer expires, it will be automatically set
    # to `TIMED_OUT`.
    member aws_job_timeout_config : AWS::IoT::AwsJobTimeoutConfig, "awsJobTimeoutConfig"

    # **Required.**
    # The files to be streamed by the OTA update.
    member files : ::Array(AWS::IoT::OTAUpdateFile), "files", required: true

    # **Required.**
    # The IAM role that grants Amazon Web Services IoT Core access to the
    # Amazon S3, IoT jobs and Amazon Web Services Code Signing resources to
    # create an OTA update job.
    member role_arn : ::String, "roleArn", required: true

    # A list of additional OTA update parameters, which are name-value
    # pairs. They won't be sent to devices as a part of the Job document.
    member additional_parameters : ::Hash(::String, ::String), "additionalParameters"

    # Metadata which can be used to manage updates.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateOTAUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OTA update ID.
    member ota_update_id : ::String, "otaUpdateId"

    # The IoT job ID associated with the OTA update.
    member aws_iot_job_id : ::String, "awsIotJobId"

    # The OTA update ARN.
    member ota_update_arn : ::String, "otaUpdateArn"

    # The IoT job ARN associated with the OTA update.
    member aws_iot_job_arn : ::String, "awsIotJobArn"

    # The OTA update status.
    member ota_update_status : (AWS::IoT::OTAUpdateStatus | ::String), "otaUpdateStatus", converter: AWS::IoT::Converters::OTAUpdateStatus

    define_shape_methods
  end

  class CreatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # A summary of the package being created. This can be used to outline
    # the package's contents or purpose.
    member description : ::String, "description"

    # Metadata that can be used to manage the package.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the software package.
    member package_name : ::String, "packageName"

    # The Amazon Resource Name (ARN) for the package.
    member package_arn : ::String, "packageArn"

    # The package description.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", package_arn="
      @package_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the associated software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the new package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # A summary of the package version being created. This can be used to
    # outline the package's contents or purpose.
    member description : ::String, "description"

    # Metadata that can be used to define a package version’s
    # configuration. For example, the S3 file location, configuration
    # options that are being sent to the device or fleet.
    #
    # The combined size of all the attributes on a package version is
    # limited to 3KB.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The various build components created during the build process such as
    # libraries and configuration files that make up a software package
    # version.
    member artifact : AWS::IoT::PackageVersionArtifact, "artifact"

    # The inline job document associated with a software package version
    # used for a quick job deployment.
    member recipe : ::String, "recipe"

    # Metadata that can be used to manage the package version.
    member tags : ::Hash(::String, ::String), "tags"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", artifact="
      @artifact.inspect(io)
      io << ", recipe="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreatePackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the package.
    member package_version_arn : ::String, "packageVersionArn"

    # The name of the associated software package.
    member package_name : ::String, "packageName"

    # The name of the new package version.
    member version_name : ::String, "versionName"

    # The package version description.
    member description : ::String, "description"

    # Metadata that were added to the package version that can be used to
    # define a package version’s configuration.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The status of the package version. For more information, see [Package
    # version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    member status : (AWS::IoT::PackageVersionStatus | ::String), "status", converter: AWS::IoT::Converters::PackageVersionStatus

    # Error reason for a package version failure during creation or update.
    member error_reason : ::String, "errorReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_version_arn="
      @package_version_arn.inspect(io)
      io << ", package_name="
      @package_name.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", error_reason="
      @error_reason.inspect(io)
      io << ">"
    end
  end

  # The input for the CreatePolicy operation.
  class CreatePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The JSON document that describes the policy. **policyDocument** must
    # have a minimum length of 1, with a maximum length of 2048, excluding
    # whitespace.
    member policy_document : ::String, "policyDocument", required: true

    # Metadata which can be used to manage the policy.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  # The output from the CreatePolicy operation.
  class CreatePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy name.
    member policy_name : ::String, "policyName"

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    # The JSON document that describes the policy.
    member policy_document : ::String, "policyDocument"

    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId"

    define_shape_methods
  end

  # The input for the CreatePolicyVersion operation.
  class CreatePolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The JSON document that describes the policy. Minimum length of 1.
    # Maximum length of 2048, excluding whitespace.
    member policy_document : ::String, "policyDocument", required: true

    # Specifies whether the policy version is set as the default. When this
    # parameter is true, the new policy version becomes the operative
    # version (that is, the version that is in effect for the certificates
    # to which the policy is attached).
    member set_as_default : ::Bool, "setAsDefault", ignore_serialize: true, http: {location: :query, wire: "setAsDefault"}

    define_shape_methods
  end

  # The output of the CreatePolicyVersion operation.
  class CreatePolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    # The JSON document that describes the policy.
    member policy_document : ::String, "policyDocument"

    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId"

    # Specifies whether the policy version is the default.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    define_shape_methods
  end

  class CreateProvisioningClaimRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template to use.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    define_shape_methods
  end

  class CreateProvisioningClaimResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the certificate.
    member certificate_id : ::String, "certificateId"

    # The provisioning claim certificate.
    member certificate_pem : ::String, "certificatePem"

    # The provisioning claim key pair.
    member key_pair : AWS::IoT::KeyPair, "keyPair"

    # The provisioning claim expiration time.
    member expiration : ::Time, "expiration", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_id="
      @certificate_id.inspect(io)
      io << ", certificate_pem="
      @certificate_pem.inspect(io)
      io << ", key_pair="
      io << "[REDACTED]"
      io << ", expiration="
      @expiration.inspect(io)
      io << ">"
    end
  end

  class CreateProvisioningTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template.
    member template_name : ::String, "templateName", required: true

    # The description of the provisioning template.
    member description : ::String, "description"

    # **Required.**
    # The JSON formatted contents of the provisioning template.
    member template_body : ::String, "templateBody", required: true

    # True to enable the provisioning template, otherwise false.
    member enabled : ::Bool, "enabled"

    # **Required.**
    # The role ARN for the role associated with the provisioning template.
    # This IoT role grants permission to provision a device.
    member provisioning_role_arn : ::String, "provisioningRoleArn", required: true

    # Creates a pre-provisioning hook template. Only supports template of
    # type `FLEET_PROVISIONING`. For more information about provisioning
    # template types, see
    # [type](https://docs.aws.amazon.com/iot/latest/apireference/API_CreateProvisioningTemplate.html#iot-CreateProvisioningTemplate-request-type).
    member pre_provisioning_hook : AWS::IoT::ProvisioningHook, "preProvisioningHook"

    # Metadata which can be used to manage the provisioning template.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # The type you define in a provisioning template. You can create a
    # template with only one type. You can't change the template type after
    # its creation. The default value is `FLEET_PROVISIONING`. For more
    # information about provisioning template, see: [Provisioning
    # template](https://docs.aws.amazon.com/iot/latest/developerguide/provision-template.html).
    member type_ : (AWS::IoT::TemplateType | ::String), "type", converter: AWS::IoT::Converters::TemplateType

    define_shape_methods
  end

  class CreateProvisioningTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that identifies the provisioning template.
    member template_arn : ::String, "templateArn"

    # The name of the provisioning template.
    member template_name : ::String, "templateName"

    # The default version of the provisioning template.
    member default_version_id : ::Int32, "defaultVersionId"

    define_shape_methods
  end

  class CreateProvisioningTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # **Required.**
    # The JSON formatted contents of the provisioning template.
    member template_body : ::String, "templateBody", required: true

    # Sets a fleet provision template version as the default version.
    member set_as_default : ::Bool, "setAsDefault", ignore_serialize: true, http: {location: :query, wire: "setAsDefault"}

    define_shape_methods
  end

  class CreateProvisioningTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN that identifies the provisioning template.
    member template_arn : ::String, "templateArn"

    # The name of the provisioning template.
    member template_name : ::String, "templateName"

    # The version of the provisioning template.
    member version_id : ::Int32, "versionId"

    # True if the provisioning template version is the default version,
    # otherwise false.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    define_shape_methods
  end

  class CreateRoleAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role alias that points to a role ARN. This allows you to change
    # the role without having to update the device.
    member role_alias : ::String, "roleAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "roleAlias"}

    # **Required.**
    # The role ARN.
    member role_arn : ::String, "roleArn", required: true

    # How long (in seconds) the credentials will be valid. The default value
    # is 3,600 seconds.
    #
    # This value must be less than or equal to the maximum session duration
    # of the IAM role that the role alias references.
    member credential_duration_seconds : ::Int32, "credentialDurationSeconds"

    # Metadata which can be used to manage the role alias.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateRoleAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role alias.
    member role_alias : ::String, "roleAlias"

    # The role alias ARN.
    member role_alias_arn : ::String, "roleAliasArn"

    define_shape_methods
  end

  class CreateScheduledAuditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # How often the scheduled audit takes place, either `DAILY`, `WEEKLY`,
    # `BIWEEKLY` or `MONTHLY`. The start time of each audit is determined by
    # the system.
    member frequency : (AWS::IoT::AuditFrequency | ::String), "frequency", converter: AWS::IoT::Converters::AuditFrequency, required: true

    # The day of the month on which the scheduled audit takes place. This
    # can be "1" through "31" or "LAST". This field is required if the
    # "frequency" parameter is set to `MONTHLY`. If days 29 to 31 are
    # specified, and the month doesn't have that many days, the audit takes
    # place on the `LAST` day of the month.
    member day_of_month : ::String, "dayOfMonth"

    # The day of the week on which the scheduled audit takes place, either
    # `SUN`, `MON`, `TUE`, `WED`, `THU`, `FRI`, or `SAT`. This field is
    # required if the `frequency` parameter is set to `WEEKLY` or
    # `BIWEEKLY`.
    member day_of_week : (AWS::IoT::DayOfWeek | ::String), "dayOfWeek", converter: AWS::IoT::Converters::DayOfWeek

    # **Required.**
    # Which checks are performed during the scheduled audit. Checks must be
    # enabled for your account. (Use `DescribeAccountAuditConfiguration` to
    # see the list of all checks, including those that are enabled or use
    # `UpdateAccountAuditConfiguration` to select which checks are enabled.)
    member target_check_names : ::Array(::String), "targetCheckNames", required: true

    # **Required.**
    # The name you want to give to the scheduled audit. (Max. 128 chars)
    member scheduled_audit_name : ::String, "scheduledAuditName", ignore_serialize: true, required: true, http: {location: :label, wire: "scheduledAuditName"}

    # Metadata that can be used to manage the scheduled audit.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateScheduledAuditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the scheduled audit.
    member scheduled_audit_arn : ::String, "scheduledAuditArn"

    define_shape_methods
  end

  class CreateSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name you are giving to the security profile.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # A description of the security profile.
    member security_profile_description : ::String, "securityProfileDescription"

    # Specifies the behaviors that, when violated by a device (thing), cause
    # an alert.
    member behaviors : ::Array(AWS::IoT::Behavior), "behaviors"

    # Specifies the destinations to which alerts are sent. (Alerts are
    # always sent to the console.) Alerts are generated when a device
    # (thing) violates a behavior.
    member alert_targets : ::Hash((AWS::IoT::AlertTargetType | ::String), AWS::IoT::AlertTarget), "alertTargets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AlertTargetType, AWS::JSON::IdentityConverter(AWS::IoT::AlertTarget))

    # **Deprecated.** Use additionalMetricsToRetainV2.
    #
    # *Please use CreateSecurityProfileRequest$additionalMetricsToRetainV2
    # instead.*
    #
    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's `behaviors`, but it is
    # also retained for any metric specified here. Can be used with custom
    # metrics; cannot be used with dimensions.
    member additional_metrics_to_retain : ::Array(::String), "additionalMetricsToRetain"

    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's `behaviors`, but it is
    # also retained for any metric specified here. Can be used with custom
    # metrics; cannot be used with dimensions.
    member additional_metrics_to_retain_v2 : ::Array(AWS::IoT::MetricToRetain), "additionalMetricsToRetainV2"

    # Metadata that can be used to manage the security profile.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # Specifies the MQTT topic and role ARN required for metric export.
    member metrics_export_config : AWS::IoT::MetricsExportConfig, "metricsExportConfig"

    define_shape_methods
  end

  class CreateSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name you gave to the security profile.
    member security_profile_name : ::String, "securityProfileName"

    # The ARN of the security profile.
    member security_profile_arn : ::String, "securityProfileArn"

    define_shape_methods
  end

  class CreateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream ID.
    member stream_id : ::String, "streamId", ignore_serialize: true, required: true, http: {location: :label, wire: "streamId"}

    # A description of the stream.
    member description : ::String, "description"

    # **Required.**
    # The files to stream.
    member files : ::Array(AWS::IoT::StreamFile), "files", required: true

    # **Required.**
    # An IAM role that allows the IoT service principal to access your S3
    # files.
    member role_arn : ::String, "roleArn", required: true

    # Metadata which can be used to manage streams.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stream ID.
    member stream_id : ::String, "streamId"

    # The stream ARN.
    member stream_arn : ::String, "streamArn"

    # A description of the stream.
    member description : ::String, "description"

    # The version of the stream.
    member stream_version : ::Int32, "streamVersion"

    define_shape_methods
  end

  class CreateThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing group name to create.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # The name of the parent thing group.
    member parent_group_name : ::String, "parentGroupName"

    # The thing group properties.
    member thing_group_properties : AWS::IoT::ThingGroupProperties, "thingGroupProperties"

    # Metadata which can be used to manage the thing group.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  class CreateThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing group name.
    member thing_group_name : ::String, "thingGroupName"

    # The thing group ARN.
    member thing_group_arn : ::String, "thingGroupArn"

    # The thing group ID.
    member thing_group_id : ::String, "thingGroupId"

    define_shape_methods
  end

  # The input for the CreateThing operation.
  class CreateThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing to create.
    #
    # You can't change a thing's name after you create it. To change a
    # thing's name, you must create a 			new thing, give it the new name,
    # and then delete the old thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The name of the thing type associated with the new thing.
    member thing_type_name : ::String, "thingTypeName"

    # The attribute payload, which consists of up to three name/value pairs
    # in a JSON 			document. For example:
    #
    # `{\"attributes\":{\"string1\":\"string2\"}}`
    member attribute_payload : AWS::IoT::AttributePayload, "attributePayload"

    # The name of the billing group the thing will be added to.
    member billing_group_name : ::String, "billingGroupName"

    define_shape_methods
  end

  # The output of the CreateThing operation.
  class CreateThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the new thing.
    member thing_name : ::String, "thingName"

    # The ARN of the new thing.
    member thing_arn : ::String, "thingArn"

    # The thing ID.
    member thing_id : ::String, "thingId"

    define_shape_methods
  end

  # The input for the CreateThingType operation.
  class CreateThingTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingTypeName"}

    # The ThingTypeProperties for the thing type to create. It contains
    # information about 			the new thing type including a description, and a
    # list of searchable thing attribute 			names.
    member thing_type_properties : AWS::IoT::ThingTypeProperties, "thingTypeProperties"

    # Metadata which can be used to manage the thing type.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    define_shape_methods
  end

  # The output of the CreateThingType operation.
  class CreateThingTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName"

    # The Amazon Resource Name (ARN) of the thing type.
    member thing_type_arn : ::String, "thingTypeArn"

    # The thing type ID.
    member thing_type_id : ::String, "thingTypeId"

    define_shape_methods
  end

  class CreateTopicRuleDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The topic rule destination configuration.
    member destination_configuration : AWS::IoT::TopicRuleDestinationConfiguration, "destinationConfiguration", required: true

    define_shape_methods
  end

  class CreateTopicRuleDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic rule destination.
    member topic_rule_destination : AWS::IoT::TopicRuleDestination, "topicRuleDestination"

    define_shape_methods
  end

  # The input for the CreateTopicRule operation.
  class CreateTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    # **Required.**
    # The rule payload.
    member topic_rule_payload : AWS::IoT::TopicRulePayload, "topicRulePayload", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # Metadata which can be used to manage the topic rule.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: --tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::String, "tags", ignore_serialize: true, http: {location: :header, wire: "x-amz-tagging"}

    define_shape_methods
  end

  # Describes a custom method used to code sign a file.
  class CustomCodeSigning
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The signature for the file.
    member signature : AWS::IoT::CodeSigningSignature, "signature"

    # The certificate chain.
    member certificate_chain : AWS::IoT::CodeSigningCertificateChain, "certificateChain"

    # The hash algorithm used to code sign the file. You can use a string as
    # the algorithm name if the target over-the-air (OTA) update devices are
    # able to verify the signature that was generated using the same
    # signature algorithm. For example, FreeRTOS uses `SHA256` or `SHA1`, so
    # you can pass either of them based on which was used for generating the
    # signature.
    member hash_algorithm : ::String, "hashAlgorithm"

    # The signature algorithm used to code sign the file. You can use a
    # string as the algorithm name if the target over-the-air (OTA) update
    # devices are able to verify the signature that was generated using the
    # same signature algorithm. For example, FreeRTOS uses `ECDSA` or `RSA`,
    # so you can pass either of them based on which was used for generating
    # the signature.
    member signature_algorithm : ::String, "signatureAlgorithm"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::CustomMetricType, CustomMetricType,
    {StringList, "string-list", ""},
    {IpAddressList, "ip-address-list", ""},
    {NumberList, "number-list", ""},
    {Number, "number", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::DayOfWeek, DayOfWeek,
    {Sun, "SUN", ""},
    {Mon, "MON", ""},
    {Tue, "TUE", ""},
    {Wed, "WED", ""},
    {Thu, "THU", ""},
    {Fri, "FRI", ""},
    {Sat, "SAT", ""},
  )

  class DeleteAccountAuditConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If true, all scheduled audits are deleted.
    member delete_scheduled_audits : ::Bool, "deleteScheduledAudits", ignore_serialize: true, http: {location: :query, wire: "deleteScheduledAudits"}

    define_shape_methods
  end

  class DeleteAccountAuditConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAuditSuppressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member check_name : ::String, "checkName", required: true

    # **Required.**
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier", required: true

    define_shape_methods
  end

  class DeleteAuditSuppressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the authorizer to delete.
    member authorizer_name : ::String, "authorizerName", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerName"}

    define_shape_methods
  end

  class DeleteAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "billingGroupName"}

    # The expected version of the billing group. If the version of the
    # billing group does 			not match the expected version specified in the
    # request, the 				`DeleteBillingGroup` request is rejected with a
    # 				`VersionConflictException`.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  class DeleteBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Input for the DeleteCACertificate operation.
  class DeleteCACertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate to delete. (The last part of the certificate
    # ARN contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    define_shape_methods
  end

  # The output for the DeleteCACertificate operation.
  class DeleteCACertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCertificateProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateProviderName"}

    define_shape_methods
  end

  class DeleteCertificateProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeleteCertificate operation.
  class DeleteCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # Forces the deletion of a certificate if it is inactive and is not
    # attached to an IoT thing.
    member force_delete : ::Bool, "forceDelete", ignore_serialize: true, http: {location: :query, wire: "forceDelete"}

    define_shape_methods
  end

  class DeleteCommandExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the command execution that you want to delete
    # from your account.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    # **Required.**
    # The Amazon Resource Number (ARN) of the target device for which you
    # want to delete command executions.
    member target_arn : ::String, "targetArn", ignore_serialize: true, required: true, http: {location: :query, wire: "targetArn"}

    define_shape_methods
  end

  class DeleteCommandExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the command to be deleted.
    member command_id : ::String, "commandId", ignore_serialize: true, required: true, http: {location: :label, wire: "commandId"}

    define_shape_methods
  end

  class DeleteCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status code for the command deletion request. The status code is
    # in the 200 range for a successful request.
    #
    # - If the command hasn't been deprecated, or has been deprecated for a
    #   duration that is shorter than the maximum time out duration of 12
    #   hours, when calling the `DeleteCommand` request, the deletion will
    #   be scheduled and a 202 status code will be returned. While the
    #   command is being deleted, it will be in a `pendingDeletion` state.
    #   Once the time out duration has been reached, the command will be
    #   permanently removed from your account.
    # - If the command has been deprecated for a duration that is longer
    #   than the maximum time out duration of 12 hours, when calling the
    #   `DeleteCommand` request, the command will be deleted immediately and
    #   a 204 status code will be returned.
    member status_code : ::Int32, "statusCode", default: 0, ignore_serialize: true, http: {location: :status}

    define_shape_methods
  end

  struct DeleteConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't delete the resource because it is attached to one or more
  # resources.
  class DeleteConflictException < ServiceError
    json_error DeleteConflictExceptionPayload, message: message, message_key: "message"
  end

  class DeleteCustomMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom metric.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    define_shape_methods
  end

  class DeleteCustomMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDimensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the dimension that you want to delete.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DeleteDimensionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDomainConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain configuration to be deleted.
    member domain_configuration_name : ::String, "domainConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainConfigurationName"}

    define_shape_methods
  end

  class DeleteDomainConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDynamicThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dynamic thing group to delete.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # The expected version of the dynamic thing group to delete.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  class DeleteDynamicThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteFleetMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet metric to delete.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    # The expected version of the fleet metric to delete.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  class DeleteJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job whose execution on a particular device will be
    # deleted.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The name of the thing whose job execution will be deleted.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # **Required.**
    # The ID of the job execution to be deleted. The `executionNumber`
    # refers to the execution of a particular job on a particular device.
    #
    # Note that once a job execution is deleted, the `executionNumber` may
    # be reused by IoT, so be sure you get and use the correct value here.
    member execution_number : ::Int64, "executionNumber", ignore_serialize: true, required: true, http: {location: :label, wire: "executionNumber"}

    # (Optional) When true, you can delete a job execution which is
    # "IN_PROGRESS". Otherwise, you can only delete a job execution which is
    # in a terminal state ("SUCCEEDED", "FAILED", "REJECTED", "REMOVED" or
    # "CANCELED") or an exception will occur. The default is false.
    #
    # **Note:**
    #
    # Deleting a job execution which is "IN_PROGRESS", will cause the device
    # to be unable to access job information or update the job execution
    # status. Use caution and ensure that the device is able to recover to a
    # valid state.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    define_shape_methods
  end

  class DeleteJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job to be deleted.
    #
    # After a job deletion is completed, you may reuse this jobId when you
    # create a new job. However, this is not recommended, and you must
    # ensure that your devices are not using the jobId to refer to the
    # deleted job.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # (Optional) When true, you can delete a job which is "IN_PROGRESS".
    # Otherwise, you can only delete a job which is in a terminal state
    # ("COMPLETED" or "CANCELED") or an exception will occur. The default is
    # false.
    #
    # **Note:**
    #
    # Deleting a job which is "IN_PROGRESS", will cause a device which is
    # executing the job to be unable to access job information or update the
    # job execution status. Use caution and ensure that each device
    # executing a job which is deleted is able to recover to a valid state.
    member force : ::Bool, "force", ignore_serialize: true, http: {location: :query, wire: "force"}

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    define_shape_methods
  end

  class DeleteJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the job template to delete.
    member job_template_id : ::String, "jobTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobTemplateId"}

    define_shape_methods
  end

  class DeleteMitigationActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the mitigation action that you want to delete.
    member action_name : ::String, "actionName", ignore_serialize: true, required: true, http: {location: :label, wire: "actionName"}

    define_shape_methods
  end

  class DeleteMitigationActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOTAUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the OTA update to delete.
    member ota_update_id : ::String, "otaUpdateId", ignore_serialize: true, required: true, http: {location: :label, wire: "otaUpdateId"}

    # When true, the stream created by the OTAUpdate process is deleted when
    # the OTA update is deleted. Ignored if the stream specified in the
    # OTAUpdate is supplied by the user.
    member delete_stream : ::Bool, "deleteStream", ignore_serialize: true, http: {location: :query, wire: "deleteStream"}

    # When true, deletes the IoT job created by the OTAUpdate process even
    # if it is "IN_PROGRESS". Otherwise, if the job is not in a terminal
    # state ("COMPLETED" or "CANCELED") an exception will occur. The default
    # is false.
    member force_delete_aws_job : ::Bool, "forceDeleteAWSJob", ignore_serialize: true, http: {location: :query, wire: "forceDeleteAWSJob"}

    define_shape_methods
  end

  class DeleteOTAUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeletePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the associated software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the target package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeletePackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeletePolicy operation.
  class DeletePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy to delete.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    define_shape_methods
  end

  # The input for the DeletePolicyVersion operation.
  class DeletePolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "policyVersionId"}

    define_shape_methods
  end

  class DeleteProvisioningTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet provision template to delete.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    define_shape_methods
  end

  class DeleteProvisioningTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteProvisioningTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template version to delete.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # **Required.**
    # The provisioning template version ID to delete.
    member version_id : ::Int32, "versionId", ignore_serialize: true, required: true, http: {location: :label, wire: "versionId"}

    define_shape_methods
  end

  class DeleteProvisioningTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeleteRegistrationCode operation.
  class DeleteRegistrationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The output for the DeleteRegistrationCode operation.
  class DeleteRegistrationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRoleAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role alias to delete.
    member role_alias : ::String, "roleAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "roleAlias"}

    define_shape_methods
  end

  class DeleteRoleAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteScheduledAuditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scheduled audit you want to delete.
    member scheduled_audit_name : ::String, "scheduledAuditName", ignore_serialize: true, required: true, http: {location: :label, wire: "scheduledAuditName"}

    define_shape_methods
  end

  class DeleteScheduledAuditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security profile to be deleted.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # The expected version of the security profile. A new version is
    # generated whenever the security profile is updated. If you specify a
    # value that is different from the actual version, a
    # `VersionConflictException` is thrown.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  class DeleteSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream ID.
    member stream_id : ::String, "streamId", ignore_serialize: true, required: true, http: {location: :label, wire: "streamId"}

    define_shape_methods
  end

  class DeleteStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing group to delete.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # The expected version of the thing group to delete.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  class DeleteThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeleteThing operation.
  class DeleteThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing to delete.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The expected version of the thing record in the registry. If the
    # version of the 			record in the registry does not match the expected
    # version specified in the request, the 				`DeleteThing` request is
    # rejected with a 				`VersionConflictException`.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    define_shape_methods
  end

  # The output of the DeleteThing operation.
  class DeleteThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeleteThingType operation.
  class DeleteThingTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingTypeName"}

    define_shape_methods
  end

  # The output for the DeleteThingType operation.
  class DeleteThingTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTopicRuleDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the topic rule destination to delete.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class DeleteTopicRuleDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeleteTopicRule operation.
  class DeleteTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    define_shape_methods
  end

  class DeleteV2LoggingLevelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of resource for which you are configuring logging. Must be
    # `DEFAULT`, `THING_GROUP`, `CLIENT_ID`, `SOURCE_IP`, or `PRINCIPAL_ID`.
    member target_type : (AWS::IoT::LogTargetType | ::String), "targetType", converter: AWS::IoT::Converters::LogTargetType, ignore_serialize: true, required: true, http: {location: :query, wire: "targetType"}

    # **Required.**
    # The name of the resource for which you are configuring logging.
    member target_name : ::String, "targetName", ignore_serialize: true, required: true, http: {location: :query, wire: "targetName"}

    define_shape_methods
  end

  # Contains information that denied the authorization.
  class Denied
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information that implicitly denies the authorization. When a policy
    # doesn't explicitly deny or allow an action on a resource it is
    # considered an implicit deny.
    member implicit_deny : AWS::IoT::ImplicitDeny, "implicitDeny"

    # Information that explicitly denies the authorization.
    member explicit_deny : AWS::IoT::ExplicitDeny, "explicitDeny"

    define_shape_methods
  end

  # The input for the DeprecateThingType operation.
  class DeprecateThingTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing type to deprecate.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingTypeName"}

    # Whether to undeprecate a deprecated thing type. If **true**, the thing
    # type will not be deprecated anymore and you can 			associate it with
    # things.
    member undo_deprecate : ::Bool, "undoDeprecate"

    define_shape_methods
  end

  # The output for the DeprecateThingType operation.
  class DeprecateThingTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DescribeAccountAuditConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeAccountAuditConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the role that grants permission to IoT to access
    # information about your devices, policies, certificates, and other
    # items as required when performing an audit.
    #
    # On the first call to `UpdateAccountAuditConfiguration`, this parameter
    # is required.
    member role_arn : ::String, "roleArn"

    # Information about the targets to which audit notifications are sent
    # for this account.
    member audit_notification_target_configurations : ::Hash((AWS::IoT::AuditNotificationType | ::String), AWS::IoT::AuditNotificationTarget), "auditNotificationTargetConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AuditNotificationType, AWS::JSON::IdentityConverter(AWS::IoT::AuditNotificationTarget))

    # Which audit checks are enabled and disabled for this account.
    member audit_check_configurations : ::Hash(::String, AWS::IoT::AuditCheckConfiguration), "auditCheckConfigurations"

    define_shape_methods
  end

  class DescribeAuditFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for a single audit finding. You can use this
    # identifier to apply mitigation actions to the finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :label, wire: "findingId"}

    define_shape_methods
  end

  class DescribeAuditFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member finding : AWS::IoT::AuditFinding, "finding"

    define_shape_methods
  end

  class DescribeAuditMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the audit mitigation task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class DescribeAuditMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the task.
    member task_status : (AWS::IoT::AuditMitigationActionsTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditMitigationActionsTaskStatus

    # The date and time when the task was started.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the task was completed or canceled.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Aggregate counts of the results when the mitigation tasks were applied
    # to the findings for this audit mitigation actions task.
    member task_statistics : ::Hash(::String, AWS::IoT::TaskStatisticsForAuditCheck), "taskStatistics"

    # Identifies the findings to which the mitigation actions are applied.
    # This can be by audit checks, by audit task, or a set of findings.
    member target : AWS::IoT::AuditMitigationActionsTaskTarget, "target"

    # Specifies the mitigation actions that should be applied to specific
    # audit checks.
    member audit_check_to_actions_mapping : ::Hash(::String, ::Array(::String)), "auditCheckToActionsMapping"

    # Specifies the mitigation actions and their parameters that are applied
    # as part of this task.
    member actions_definition : ::Array(AWS::IoT::MitigationAction), "actionsDefinition"

    define_shape_methods
  end

  class DescribeAuditSuppressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member check_name : ::String, "checkName", required: true

    # **Required.**
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier", required: true

    define_shape_methods
  end

  class DescribeAuditSuppressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member check_name : ::String, "checkName"

    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier"

    # The epoch timestamp in seconds at which this suppression expires.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a suppression should exist indefinitely or not.
    member suppress_indefinitely : ::Bool, "suppressIndefinitely"

    # The description of the audit suppression.
    member description : ::String, "description"

    define_shape_methods
  end

  class DescribeAuditTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the audit whose information you want to get.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class DescribeAuditTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the audit: one of "IN_PROGRESS", "COMPLETED", "FAILED",
    # or "CANCELED".
    member task_status : (AWS::IoT::AuditTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditTaskStatus

    # The type of audit: "ON_DEMAND_AUDIT_TASK" or "SCHEDULED_AUDIT_TASK".
    member task_type : (AWS::IoT::AuditTaskType | ::String), "taskType", converter: AWS::IoT::Converters::AuditTaskType

    # The time the audit started.
    member task_start_time : ::Time, "taskStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Statistical information about the audit.
    member task_statistics : AWS::IoT::TaskStatistics, "taskStatistics"

    # The name of the scheduled audit (only if the audit was a scheduled
    # audit).
    member scheduled_audit_name : ::String, "scheduledAuditName"

    # Detailed information about each check performed during this audit.
    member audit_details : ::Hash(::String, AWS::IoT::AuditCheckDetails), "auditDetails"

    define_shape_methods
  end

  class DescribeAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the authorizer to describe.
    member authorizer_name : ::String, "authorizerName", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerName"}

    define_shape_methods
  end

  class DescribeAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer description.
    member authorizer_description : AWS::IoT::AuthorizerDescription, "authorizerDescription"

    define_shape_methods
  end

  class DescribeBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "billingGroupName"}

    define_shape_methods
  end

  class DescribeBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName"

    # The ID of the billing group.
    member billing_group_id : ::String, "billingGroupId"

    # The ARN of the billing group.
    member billing_group_arn : ::String, "billingGroupArn"

    # The version of the billing group.
    member version : ::Int64, "version", default: 0_i64

    # The properties of the billing group.
    member billing_group_properties : AWS::IoT::BillingGroupProperties, "billingGroupProperties"

    # Additional information about the billing group.
    member billing_group_metadata : AWS::IoT::BillingGroupMetadata, "billingGroupMetadata"

    define_shape_methods
  end

  # The input for the DescribeCACertificate operation.
  class DescribeCACertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CA certificate identifier.
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    define_shape_methods
  end

  # The output from the DescribeCACertificate operation.
  class DescribeCACertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CA certificate description.
    member certificate_description : AWS::IoT::CACertificateDescription, "certificateDescription"

    # Information about the registration configuration.
    member registration_config : AWS::IoT::RegistrationConfig, "registrationConfig"

    define_shape_methods
  end

  class DescribeCertificateProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateProviderName"}

    define_shape_methods
  end

  class DescribeCertificateProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName"

    # The ARN of the certificate provider.
    member certificate_provider_arn : ::String, "certificateProviderArn"

    # The Lambda function ARN that's associated with the certificate
    # provider.
    member lambda_function_arn : ::String, "lambdaFunctionArn"

    # A list of the operations that the certificate provider will use to
    # generate certificates. Valid value: `CreateCertificateFromCsr`.
    member account_default_for_operations : ::Array((AWS::IoT::CertificateProviderOperation | ::String)), "accountDefaultForOperations", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::CertificateProviderOperation)

    # The date-time string that indicates when the certificate provider was
    # created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date-time string that indicates when the certificate provider was
    # last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The input for the DescribeCertificate operation.
  class DescribeCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    define_shape_methods
  end

  # The output of the DescribeCertificate operation.
  class DescribeCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of the certificate.
    member certificate_description : AWS::IoT::CertificateDescription, "certificateDescription"

    define_shape_methods
  end

  class DescribeCustomMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom metric.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    define_shape_methods
  end

  class DescribeCustomMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom metric.
    member metric_name : ::String, "metricName"

    # The Amazon Resource Number (ARN) of the custom metric.
    member metric_arn : ::String, "metricArn"

    # The type of the custom metric.
    #
    # **Important:**
    #
    # The type `number` only takes a single metric value as an input, but
    # while submitting the metrics value in the DeviceMetrics report, it
    # must be passed as an array with a single value.
    member metric_type : (AWS::IoT::CustomMetricType | ::String), "metricType", converter: AWS::IoT::Converters::CustomMetricType

    # Field represents a friendly name in the console for the custom metric;
    # doesn't have to be unique. Don't use this name as the metric
    # identifier in the device metric report. Can be updated.
    member display_name : ::String, "displayName"

    # The creation date of the custom metric in milliseconds since epoch.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time the custom metric was last modified in milliseconds since
    # epoch.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeDefaultAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeDefaultAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default authorizer's description.
    member authorizer_description : AWS::IoT::AuthorizerDescription, "authorizerDescription"

    define_shape_methods
  end

  class DescribeDetectMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class DescribeDetectMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of a task.
    member task_summary : AWS::IoT::DetectMitigationActionsTaskSummary, "taskSummary"

    define_shape_methods
  end

  class DescribeDimensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the dimension.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    define_shape_methods
  end

  class DescribeDimensionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the dimension.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) for the dimension.
    member arn : ::String, "arn"

    # The type of the dimension.
    member type_ : (AWS::IoT::DimensionType | ::String), "type", converter: AWS::IoT::Converters::DimensionType

    # The value or list of values used to scope the dimension. For example,
    # for topic filters, this is the pattern used to match the MQTT topic
    # name.
    member string_values : ::Array(::String), "stringValues"

    # The date the dimension was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the dimension was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeDomainConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain configuration.
    member domain_configuration_name : ::String, "domainConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainConfigurationName"}

    define_shape_methods
  end

  class DescribeDomainConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain configuration.
    member domain_configuration_name : ::String, "domainConfigurationName"

    # The ARN of the domain configuration.
    member domain_configuration_arn : ::String, "domainConfigurationArn"

    # The name of the domain.
    member domain_name : ::String, "domainName"

    # A list containing summary information about the server certificate
    # included in the domain configuration.
    member server_certificates : ::Array(AWS::IoT::ServerCertificateSummary), "serverCertificates"

    # An object that specifies the authorization service for a domain.
    member authorizer_config : AWS::IoT::AuthorizerConfig, "authorizerConfig"

    # A Boolean value that specifies the current state of the domain
    # configuration.
    member domain_configuration_status : (AWS::IoT::DomainConfigurationStatus | ::String), "domainConfigurationStatus", converter: AWS::IoT::Converters::DomainConfigurationStatus

    # The type of service delivered by the endpoint.
    member service_type : (AWS::IoT::ServiceType | ::String), "serviceType", converter: AWS::IoT::Converters::ServiceType

    # The type of the domain.
    member domain_type : (AWS::IoT::DomainType | ::String), "domainType", converter: AWS::IoT::Converters::DomainType

    # The date and time the domain configuration's status was last changed.
    member last_status_change_date : ::Time, "lastStatusChangeDate", converter: AWS::JSON::EpochSecondsConverter

    # An object that specifies the TLS configuration for a domain.
    member tls_config : AWS::IoT::TlsConfig, "tlsConfig"

    # The server certificate configuration.
    member server_certificate_config : AWS::IoT::ServerCertificateConfig, "serverCertificateConfig"

    # An enumerated string that speciﬁes the authentication type.
    #
    # - `CUSTOM_AUTH_X509` - Use custom authentication and authorization
    #   with additional details from the X.509 client certificate.
    #
    # - `CUSTOM_AUTH` - Use custom authentication and authorization. For
    #   more information, see [Custom authentication and
    #   authorization](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `AWS_X509` - Use X.509 client certificates without custom
    #   authentication and authorization. For more information, see [X.509
    #   client
    #   certificates](https://docs.aws.amazon.com/iot/latest/developerguide/x509-client-certs.html).
    #
    # - `AWS_SIGV4` - Use Amazon Web Services Signature Version 4. For more
    #   information, see [IAM users, groups, and
    #   roles](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify authentication type. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member authentication_type : (AWS::IoT::AuthenticationType | ::String), "authenticationType", converter: AWS::IoT::Converters::AuthenticationType

    # An enumerated string that speciﬁes the application-layer protocol.
    #
    # - `SECURE_MQTT` - MQTT over TLS.
    #
    # - `MQTT_WSS` - MQTT over WebSocket.
    #
    # - `HTTPS` - HTTP over TLS.
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify application_layer protocol. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member application_protocol : (AWS::IoT::ApplicationProtocol | ::String), "applicationProtocol", converter: AWS::IoT::Converters::ApplicationProtocol

    # An object that speciﬁes the client certificate conﬁguration for a
    # domain.
    member client_certificate_config : AWS::IoT::ClientCertificateConfig, "clientCertificateConfig"

    define_shape_methods
  end

  class DescribeEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the KMS key.
    member encryption_type : (AWS::IoT::EncryptionType | ::String), "encryptionType", converter: AWS::IoT::Converters::EncryptionType

    # The ARN of the customer managed KMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The Amazon Resource Name (ARN) of the IAM role assumed by Amazon Web
    # Services IoT Core to call KMS on behalf of the customer.
    member kms_access_role_arn : ::String, "kmsAccessRoleArn"

    # The encryption configuration details that include the status
    # information of the KMS key and the KMS access role.
    member configuration_details : AWS::IoT::ConfigurationDetails, "configurationDetails"

    # The date when encryption configuration is last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The input for the DescribeEndpoint operation.
  class DescribeEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The endpoint type. Valid endpoint types include:
    #
    # - `iot:Data` - Returns a VeriSign signed data endpoint.
    #
    # - `iot:Data-ATS` - Returns an ATS signed data endpoint.
    #
    # - `iot:CredentialProvider` - Returns an IoT credentials provider API
    #   endpoint.
    #
    # - `iot:Jobs` - Returns an IoT device management Jobs API endpoint.
    #
    # We strongly recommend that customers use the newer `iot:Data-ATS`
    # endpoint type to avoid issues related to the widespread distrust of
    # Symantec certificate authorities. ATS Signed Certificates are more
    # secure and are trusted by most popular browsers.
    member endpoint_type : ::String, "endpointType", ignore_serialize: true, http: {location: :query, wire: "endpointType"}

    define_shape_methods
  end

  # The output from the DescribeEndpoint operation.
  class DescribeEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint. The format of the endpoint is as follows:
    # *identifier*.iot.*region*.amazonaws.com.
    member endpoint_address : ::String, "endpointAddress"

    define_shape_methods
  end

  class DescribeEventConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class DescribeEventConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The event configurations.
    member event_configurations : ::Hash((AWS::IoT::EventType | ::String), AWS::IoT::Configuration), "eventConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::EventType, AWS::JSON::IdentityConverter(AWS::IoT::Configuration))

    # The creation date of the event configuration.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the event configurations were last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeFleetMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet metric to describe.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    define_shape_methods
  end

  class DescribeFleetMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the fleet metric to describe.
    member metric_name : ::String, "metricName"

    # The search query string.
    member query_string : ::String, "queryString"

    # The type of the aggregation query.
    member aggregation_type : AWS::IoT::AggregationType, "aggregationType"

    # The time in seconds between fleet metric emissions. Range [60(1 min),
    # 86400(1 day)] and must be multiple of 60.
    member period : ::Int32, "period"

    # The field to aggregate.
    member aggregation_field : ::String, "aggregationField"

    # The fleet metric description.
    member description : ::String, "description"

    # The query version.
    member query_version : ::String, "queryVersion"

    # The name of the index to search.
    member index_name : ::String, "indexName"

    # The date when the fleet metric is created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the fleet metric is last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Used to support unit transformation such as milliseconds to seconds.
    # The unit must be supported by [CW
    # metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html).
    member unit : (AWS::IoT::FleetMetricUnit | ::String), "unit", converter: AWS::IoT::Converters::FleetMetricUnit

    # The version of the fleet metric.
    member version : ::Int64, "version", default: 0_i64

    # The ARN of the fleet metric to describe.
    member metric_arn : ::String, "metricArn"

    define_shape_methods
  end

  class DescribeIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The index name.
    member index_name : ::String, "indexName", ignore_serialize: true, required: true, http: {location: :label, wire: "indexName"}

    define_shape_methods
  end

  class DescribeIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The index name.
    member index_name : ::String, "indexName"

    # The index status.
    member index_status : (AWS::IoT::IndexStatus | ::String), "indexStatus", converter: AWS::IoT::Converters::IndexStatus

    # Contains a value that specifies the type of indexing performed. Valid
    # values are:
    #
    # - REGISTRY – Your thing index contains only registry data.
    # - REGISTRY_AND_SHADOW - Your thing index contains registry data and
    #   shadow data.
    # - REGISTRY_AND_CONNECTIVITY_STATUS - Your thing index contains
    #   registry data and thing connectivity status data.
    # - REGISTRY_AND_SHADOW_AND_CONNECTIVITY_STATUS - Your thing index
    #   contains registry data, shadow data, and thing connectivity status
    #   data.
    # - MULTI_INDEXING_MODE - Your thing index contains multiple data
    #   sources. For more information, see
    #   [GetIndexingConfiguration](https://docs.aws.amazon.com/iot/latest/apireference/API_GetIndexingConfiguration.html).
    member schema : ::String, "schema"

    define_shape_methods
  end

  class DescribeJobExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # **Required.**
    # The name of the thing on which the job execution is running.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # A string (consisting of the digits "0" through "9" which is used to
    # specify a particular job execution on a particular device.
    member execution_number : ::Int64, "executionNumber", ignore_serialize: true, http: {location: :query, wire: "executionNumber"}

    define_shape_methods
  end

  class DescribeJobExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the job execution.
    member execution : AWS::IoT::JobExecution, "execution"

    define_shape_methods
  end

  class DescribeJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # Provides a view of the job document before and after the substitution
    # parameters have been resolved with their exact values.
    member before_substitution : ::Bool, "beforeSubstitution", ignore_serialize: true, http: {location: :query, wire: "beforeSubstitution"}

    define_shape_methods
  end

  class DescribeJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An S3 link to the job document.
    member document_source : ::String, "documentSource"

    # Information about the job.
    member job : AWS::IoT::Job, "job"

    define_shape_methods
  end

  class DescribeJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the job template.
    member job_template_id : ::String, "jobTemplateId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobTemplateId"}

    define_shape_methods
  end

  class DescribeJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the job template.
    member job_template_arn : ::String, "jobTemplateArn"

    # The unique identifier of the job template.
    member job_template_id : ::String, "jobTemplateId"

    # A description of the job template.
    member description : ::String, "description"

    # An S3 link to the job document.
    member document_source : ::String, "documentSource"

    # The job document.
    member document : ::String, "document"

    # The time, in seconds since the epoch, when the job template was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    member presigned_url_config : AWS::IoT::PresignedUrlConfig, "presignedUrlConfig"

    member job_executions_rollout_config : AWS::IoT::JobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    member abort_config : AWS::IoT::AbortConfig, "abortConfig"

    member timeout_config : AWS::IoT::TimeoutConfig, "timeoutConfig"

    # The configuration that determines how many retries are allowed for
    # each failure type for a job.
    member job_executions_retry_config : AWS::IoT::JobExecutionsRetryConfig, "jobExecutionsRetryConfig"

    # Allows you to configure an optional maintenance window for the rollout
    # of a job document to all devices in the target group for a job.
    member maintenance_windows : ::Array(AWS::IoT::MaintenanceWindow), "maintenanceWindows"

    # The package version Amazon Resource Names (ARNs) that are installed on
    # the device when the job successfully completes. The package version
    # must be in either the Published or Deprecated state when the job
    # deploys. For more information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    #
    # **Note:**The following Length Constraints relates to a single ARN. Up
    # to 25 package version ARNs are allowed.
    member destination_package_versions : ::Array(::String), "destinationPackageVersions"

    define_shape_methods
  end

  class DescribeManagedJobTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique name of a managed job template, which is required.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # An optional parameter to specify version of a managed template. If not
    # specified, the pre-defined default version is returned.
    member template_version : ::String, "templateVersion", ignore_serialize: true, http: {location: :query, wire: "templateVersion"}

    define_shape_methods
  end

  class DescribeManagedJobTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique name of a managed template, such as `AWS-Reboot`.
    member template_name : ::String, "templateName"

    # The unique Amazon Resource Name (ARN) of the managed template.
    member template_arn : ::String, "templateArn"

    # The unique description of a managed template.
    member description : ::String, "description"

    # The version for a managed template.
    member template_version : ::String, "templateVersion"

    # A list of environments that are supported with the managed job
    # template.
    member environments : ::Array(::String), "environments"

    # A map of key-value pairs that you can use as guidance to specify the
    # inputs for creating a job from a managed template.
    #
    # **Note:**
    #
    # `documentParameters` can only be used when creating jobs from Amazon
    # Web Services managed templates. This parameter can't be used with
    # custom job templates or to create jobs from them.
    member document_parameters : ::Array(AWS::IoT::DocumentParameter), "documentParameters"

    # The document schema for a managed job template.
    member document : ::String, "document"

    define_shape_methods
  end

  class DescribeMitigationActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name that uniquely identifies the mitigation action.
    member action_name : ::String, "actionName", ignore_serialize: true, required: true, http: {location: :label, wire: "actionName"}

    define_shape_methods
  end

  class DescribeMitigationActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name that uniquely identifies the mitigation action.
    member action_name : ::String, "actionName"

    # The type of mitigation action.
    member action_type : (AWS::IoT::MitigationActionType | ::String), "actionType", converter: AWS::IoT::Converters::MitigationActionType

    # The ARN that identifies this migration action.
    member action_arn : ::String, "actionArn"

    # A unique identifier for this action.
    member action_id : ::String, "actionId"

    # The ARN of the IAM role used to apply this action.
    member role_arn : ::String, "roleArn"

    # Parameters that control how the mitigation action is applied, specific
    # to the type of mitigation action.
    member action_params : AWS::IoT::MitigationActionParams, "actionParams"

    # The date and time when the mitigation action was added to your Amazon
    # Web Services accounts.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the mitigation action was last changed.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribeProvisioningTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    define_shape_methods
  end

  class DescribeProvisioningTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the provisioning template.
    member template_arn : ::String, "templateArn"

    # The name of the provisioning template.
    member template_name : ::String, "templateName"

    # The description of the provisioning template.
    member description : ::String, "description"

    # The date when the provisioning template was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the provisioning template was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The default fleet template version ID.
    member default_version_id : ::Int32, "defaultVersionId"

    # The JSON formatted contents of the provisioning template.
    member template_body : ::String, "templateBody"

    # True if the provisioning template is enabled, otherwise false.
    member enabled : ::Bool, "enabled"

    # The ARN of the role associated with the provisioning template. This
    # IoT role grants permission to provision a device.
    member provisioning_role_arn : ::String, "provisioningRoleArn"

    # Gets information about a pre-provisioned hook.
    member pre_provisioning_hook : AWS::IoT::ProvisioningHook, "preProvisioningHook"

    # The type you define in a provisioning template. You can create a
    # template with only one type. You can't change the template type after
    # its creation. The default value is `FLEET_PROVISIONING`. For more
    # information about provisioning template, see: [Provisioning
    # template](https://docs.aws.amazon.com/iot/latest/developerguide/provision-template.html).
    member type_ : (AWS::IoT::TemplateType | ::String), "type", converter: AWS::IoT::Converters::TemplateType

    define_shape_methods
  end

  class DescribeProvisioningTemplateVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The template name.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # **Required.**
    # The provisioning template version ID.
    member version_id : ::Int32, "versionId", ignore_serialize: true, required: true, http: {location: :label, wire: "versionId"}

    define_shape_methods
  end

  class DescribeProvisioningTemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The provisioning template version ID.
    member version_id : ::Int32, "versionId"

    # The date when the provisioning template version was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The JSON formatted contents of the provisioning template version.
    member template_body : ::String, "templateBody"

    # True if the provisioning template version is the default version.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    define_shape_methods
  end

  class DescribeRoleAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role alias to describe.
    member role_alias : ::String, "roleAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "roleAlias"}

    define_shape_methods
  end

  class DescribeRoleAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role alias description.
    member role_alias_description : AWS::IoT::RoleAliasDescription, "roleAliasDescription"

    define_shape_methods
  end

  class DescribeScheduledAuditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the scheduled audit whose information you want to get.
    member scheduled_audit_name : ::String, "scheduledAuditName", ignore_serialize: true, required: true, http: {location: :label, wire: "scheduledAuditName"}

    define_shape_methods
  end

  class DescribeScheduledAuditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # How often the scheduled audit takes place, either one of `DAILY`,
    # `WEEKLY`, `BIWEEKLY`, or `MONTHLY`. The start time of each audit is
    # determined by the system.
    member frequency : (AWS::IoT::AuditFrequency | ::String), "frequency", converter: AWS::IoT::Converters::AuditFrequency

    # The day of the month on which the scheduled audit takes place. This is
    # will be `1` through `31` or `LAST`. If days `29`-`31` are specified,
    # and the month does not have that many days, the audit takes place on
    # the `LAST` day of the month.
    member day_of_month : ::String, "dayOfMonth"

    # The day of the week on which the scheduled audit takes place, either
    # one of `SUN`, `MON`, `TUE`, `WED`, `THU`, `FRI`, or `SAT`.
    member day_of_week : (AWS::IoT::DayOfWeek | ::String), "dayOfWeek", converter: AWS::IoT::Converters::DayOfWeek

    # Which checks are performed during the scheduled audit. Checks must be
    # enabled for your account. (Use `DescribeAccountAuditConfiguration` to
    # see the list of all checks, including those that are enabled or use
    # `UpdateAccountAuditConfiguration` to select which checks are enabled.)
    member target_check_names : ::Array(::String), "targetCheckNames"

    # The name of the scheduled audit.
    member scheduled_audit_name : ::String, "scheduledAuditName"

    # The ARN of the scheduled audit.
    member scheduled_audit_arn : ::String, "scheduledAuditArn"

    define_shape_methods
  end

  class DescribeSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security profile whose information you want to get.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    define_shape_methods
  end

  class DescribeSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security profile.
    member security_profile_name : ::String, "securityProfileName"

    # The ARN of the security profile.
    member security_profile_arn : ::String, "securityProfileArn"

    # A description of the security profile (associated with the security
    # profile when it was created or updated).
    member security_profile_description : ::String, "securityProfileDescription"

    # Specifies the behaviors that, when violated by a device (thing), cause
    # an alert.
    member behaviors : ::Array(AWS::IoT::Behavior), "behaviors"

    # Where the alerts are sent. (Alerts are always sent to the console.)
    member alert_targets : ::Hash((AWS::IoT::AlertTargetType | ::String), AWS::IoT::AlertTarget), "alertTargets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AlertTargetType, AWS::JSON::IdentityConverter(AWS::IoT::AlertTarget))

    # **Deprecated.** Use additionalMetricsToRetainV2.
    #
    # *Please use
    # DescribeSecurityProfileResponse$additionalMetricsToRetainV2 instead.*
    #
    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's `behaviors`, but it is
    # also retained for any metric specified here.
    member additional_metrics_to_retain : ::Array(::String), "additionalMetricsToRetain"

    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's behaviors, but it is
    # also retained for any metric specified here.
    member additional_metrics_to_retain_v2 : ::Array(AWS::IoT::MetricToRetain), "additionalMetricsToRetainV2"

    # The version of the security profile. A new version is generated
    # whenever the security profile is updated.
    member version : ::Int64, "version", default: 0_i64

    # The time the security profile was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time the security profile was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the MQTT topic and role ARN required for metric export.
    member metrics_export_config : AWS::IoT::MetricsExportConfig, "metricsExportConfig"

    define_shape_methods
  end

  class DescribeStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream ID.
    member stream_id : ::String, "streamId", ignore_serialize: true, required: true, http: {location: :label, wire: "streamId"}

    define_shape_methods
  end

  class DescribeStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the stream.
    member stream_info : AWS::IoT::StreamInfo, "streamInfo"

    define_shape_methods
  end

  class DescribeThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing group.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    define_shape_methods
  end

  class DescribeThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the thing group.
    member thing_group_name : ::String, "thingGroupName"

    # The thing group ID.
    member thing_group_id : ::String, "thingGroupId"

    # The thing group ARN.
    member thing_group_arn : ::String, "thingGroupArn"

    # The version of the thing group.
    member version : ::Int64, "version", default: 0_i64

    # The thing group properties.
    member thing_group_properties : AWS::IoT::ThingGroupProperties, "thingGroupProperties"

    # Thing group metadata.
    member thing_group_metadata : AWS::IoT::ThingGroupMetadata, "thingGroupMetadata"

    # The dynamic thing group index name.
    member index_name : ::String, "indexName"

    # The dynamic thing group search query string.
    member query_string : ::String, "queryString"

    # The dynamic thing group query version.
    member query_version : ::String, "queryVersion"

    # The dynamic thing group status.
    member status : (AWS::IoT::DynamicGroupStatus | ::String), "status", converter: AWS::IoT::Converters::DynamicGroupStatus

    define_shape_methods
  end

  class DescribeThingRegistrationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The task ID.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class DescribeThingRegistrationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The task ID.
    member task_id : ::String, "taskId"

    # The task creation date.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the task was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The task's template.
    member template_body : ::String, "templateBody"

    # The S3 bucket that contains the input file.
    member input_file_bucket : ::String, "inputFileBucket"

    # The input file key.
    member input_file_key : ::String, "inputFileKey"

    # The role ARN that grants access to the input file bucket.
    member role_arn : ::String, "roleArn"

    # The status of the bulk thing provisioning task.
    member status : (AWS::IoT::Status | ::String), "status", converter: AWS::IoT::Converters::Status

    # The message.
    member message : ::String, "message"

    # The number of things successfully provisioned.
    member success_count : ::Int32, "successCount", default: 0

    # The number of things that failed to be provisioned.
    member failure_count : ::Int32, "failureCount", default: 0

    # The progress of the bulk provisioning task expressed as a percentage.
    member percentage_progress : ::Int32, "percentageProgress", default: 0

    define_shape_methods
  end

  # The input for the DescribeThing operation.
  class DescribeThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    define_shape_methods
  end

  # The output from the DescribeThing operation.
  class DescribeThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default MQTT client ID. For a typical device, the thing name is
    # also used as the default MQTT client ID. 			Although we don’t
    # require a mapping between a thing's registry name and its use of MQTT
    # client IDs, certificates, or 			shadow state, we recommend that you
    # choose a thing name and use it as the MQTT client ID for the registry
    # and the Device Shadow service.
    #
    # This lets you better organize your IoT fleet without removing the
    # flexibility of the underlying device certificate model or shadows.
    member default_client_id : ::String, "defaultClientId"

    # The name of the thing.
    member thing_name : ::String, "thingName"

    # The ID of the thing to describe.
    member thing_id : ::String, "thingId"

    # The ARN of the thing to describe.
    member thing_arn : ::String, "thingArn"

    # The thing type name.
    member thing_type_name : ::String, "thingTypeName"

    # The thing attributes.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The current version of the thing record in the registry.
    #
    # **Note:**
    #
    # To avoid unintentional changes to the information in the registry, you
    # can pass 				the version information in the `expectedVersion`
    # parameter of the 					`UpdateThing` and `DeleteThing` calls.
    member version : ::Int64, "version", default: 0_i64

    # The name of the billing group the thing belongs to.
    member billing_group_name : ::String, "billingGroupName"

    define_shape_methods
  end

  # The input for the DescribeThingType operation.
  class DescribeThingTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingTypeName"}

    define_shape_methods
  end

  # The output for the DescribeThingType operation.
  class DescribeThingTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName"

    # The thing type ID.
    member thing_type_id : ::String, "thingTypeId"

    # The thing type ARN.
    member thing_type_arn : ::String, "thingTypeArn"

    # The ThingTypeProperties contains information about the thing type
    # including 			description, a list of searchable thing attribute names,
    # and MQTT5 configuration.
    member thing_type_properties : AWS::IoT::ThingTypeProperties, "thingTypeProperties"

    # The ThingTypeMetadata contains additional information about the thing
    # type 			including: creation date and time, a value indicating whether
    # the thing type is 			deprecated, and a date and time when it was
    # deprecated.
    member thing_type_metadata : AWS::IoT::ThingTypeMetadata, "thingTypeMetadata"

    define_shape_methods
  end

  # Describes the location of the updated firmware.
  class Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the location in S3 of the updated firmware.
    member s3_destination : AWS::IoT::S3Destination, "s3Destination"

    define_shape_methods
  end

  class DetachPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy to detach.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The target from which the policy will be detached.
    member target : ::String, "target", required: true

    define_shape_methods
  end

  # The input for the DetachPrincipalPolicy operation.
  class DetachPrincipalPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy to detach.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The principal.
    #
    # Valid principals are CertificateArn
    # (arn:aws:iot:*region*:*accountId*:cert/*certificateId*), thingGroupArn
    # (arn:aws:iot:*region*:*accountId*:thinggroup/*groupName*) and
    # CognitoId (*region*:*id*).
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-iot-principal"}

    define_shape_methods
  end

  class DetachSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The security profile that is detached.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # **Required.**
    # The ARN of the thing group from which the security profile is
    # detached.
    member security_profile_target_arn : ::String, "securityProfileTargetArn", ignore_serialize: true, required: true, http: {location: :query, wire: "securityProfileTargetArn"}

    define_shape_methods
  end

  class DetachSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DetachThingPrincipal operation.
  class DetachThingPrincipalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # **Required.**
    # If the principal is a certificate, this value must be ARN of the
    # certificate. If 			the principal is an Amazon Cognito identity, this
    # value must be the ID of the Amazon 			Cognito identity.
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-principal"}

    define_shape_methods
  end

  # The output from the DetachThingPrincipal operation.
  class DetachThingPrincipalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes which mitigation actions should be executed.
  class DetectMitigationActionExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task.
    member task_id : ::String, "taskId"

    # The unique identifier of the violation.
    member violation_id : ::String, "violationId"

    # The friendly name that uniquely identifies the mitigation action.
    member action_name : ::String, "actionName"

    # The name of the thing.
    member thing_name : ::String, "thingName"

    # The date a mitigation action was started.
    member execution_start_date : ::Time, "executionStartDate", converter: AWS::JSON::EpochSecondsConverter

    # The date a mitigation action ended.
    member execution_end_date : ::Time, "executionEndDate", converter: AWS::JSON::EpochSecondsConverter

    # The status of a mitigation action.
    member status : (AWS::IoT::DetectMitigationActionExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::DetectMitigationActionExecutionStatus

    # The error code of a mitigation action.
    member error_code : ::String, "errorCode"

    # The message of a mitigation action.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DetectMitigationActionExecutionStatus, DetectMitigationActionExecutionStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
    {Skipped, "SKIPPED", ""},
  )

  # The statistics of a mitigation action task.
  class DetectMitigationActionsTaskStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actions that were performed.
    member actions_executed : ::Int64, "actionsExecuted"

    # The actions that were skipped.
    member actions_skipped : ::Int64, "actionsSkipped"

    # The actions that failed.
    member actions_failed : ::Int64, "actionsFailed"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DetectMitigationActionsTaskStatus, DetectMitigationActionsTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Successful, "SUCCESSFUL", ""},
    {Failed, "FAILED", ""},
    {Canceled, "CANCELED", ""},
  )

  # The summary of the mitigation action tasks.
  class DetectMitigationActionsTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task.
    member task_id : ::String, "taskId"

    # The status of the task.
    member task_status : (AWS::IoT::DetectMitigationActionsTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::DetectMitigationActionsTaskStatus

    # The date the task started.
    member task_start_time : ::Time, "taskStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date the task ended.
    member task_end_time : ::Time, "taskEndTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the ML Detect findings to which the mitigation actions are
    # applied.
    member target : AWS::IoT::DetectMitigationActionsTaskTarget, "target"

    # Specifies the time period of which violation events occurred between.
    member violation_event_occurrence_range : AWS::IoT::ViolationEventOccurrenceRange, "violationEventOccurrenceRange"

    # Includes only active violations.
    member only_active_violations_included : ::Bool, "onlyActiveViolationsIncluded", default: false

    # Includes suppressed alerts.
    member suppressed_alerts_included : ::Bool, "suppressedAlertsIncluded", default: false

    # The definition of the actions.
    member actions_definition : ::Array(AWS::IoT::MitigationAction), "actionsDefinition"

    # The statistics of a mitigation action task.
    member task_statistics : AWS::IoT::DetectMitigationActionsTaskStatistics, "taskStatistics"

    define_shape_methods
  end

  # The target of a mitigation action task.
  class DetectMitigationActionsTaskTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifiers of the violations.
    member violation_ids : ::Array(::String), "violationIds"

    # The name of the security profile.
    member security_profile_name : ::String, "securityProfileName"

    # The name of the behavior.
    member behavior_name : ::String, "behaviorName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DeviceCertificateUpdateAction, DeviceCertificateUpdateAction,
    {Deactivate, "DEACTIVATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::DeviceDefenderIndexingMode, DeviceDefenderIndexingMode,
    {Off, "OFF", ""},
    {Violations, "VIOLATIONS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::DimensionType, DimensionType,
    {TopicFilter, "TOPIC_FILTER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::DimensionValueOperator, DimensionValueOperator,
    {In, "IN", ""},
    {NotIn, "NOT_IN", ""},
  )

  # The input for the DisableTopicRuleRequest operation.
  class DisableTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule to disable.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    define_shape_methods
  end

  class DisassociateSbomFromPackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the new package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateSbomFromPackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DisconnectReasonValue, DisconnectReasonValue,
    {AuthError, "AUTH_ERROR", ""},
    {ClientInitiatedDisconnect, "CLIENT_INITIATED_DISCONNECT", ""},
    {ClientError, "CLIENT_ERROR", ""},
    {ConnectionLost, "CONNECTION_LOST", ""},
    {DuplicateClientid, "DUPLICATE_CLIENTID", ""},
    {ForbiddenAccess, "FORBIDDEN_ACCESS", ""},
    {MqttKeepAliveTimeout, "MQTT_KEEP_ALIVE_TIMEOUT", ""},
    {ServerError, "SERVER_ERROR", ""},
    {ServerInitiatedDisconnect, "SERVER_INITIATED_DISCONNECT", ""},
    {ApiInitiatedDisconnect, "API_INITIATED_DISCONNECT", ""},
    {Throttled, "THROTTLED", ""},
    {WebsocketTtlExpiration, "WEBSOCKET_TTL_EXPIRATION", ""},
    {CustomauthTtlExpiration, "CUSTOMAUTH_TTL_EXPIRATION", ""},
    {Unknown, "UNKNOWN", ""},
    {None, "NONE", ""},
  )

  # A map of key-value pairs containing the patterns that need to be
  # replaced in a managed template job document schema. You can use the
  # description of each key as a guidance to specify the inputs during
  # runtime when creating a job.
  #
  # **Note:**
  #
  # `documentParameters` can only be used when creating jobs from Amazon Web
  # Services managed templates. This parameter can't be used with custom job
  # templates or to create jobs from them.
  class DocumentParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Key of the map field containing the patterns that need to be replaced
    # in a managed template job document schema.
    member key : ::String, "key"

    # Description of the map field containing the patterns that need to be
    # replaced in a managed template job document schema.
    member description : ::String, "description"

    # A regular expression of the patterns that need to be replaced in a
    # managed template job document schema.
    member regex : ::String, "regex"

    # An example illustrating a pattern that need to be replaced in a
    # managed template job document schema.
    member example : ::String, "example"

    # Specifies whether a pattern that needs to be replaced in a managed
    # template job document schema is optional or required.
    member optional : ::Bool, "optional", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DomainConfigurationStatus, DomainConfigurationStatus,
    {Enabled, "ENABLED", ""},
    {Disabled, "DISABLED", ""},
  )

  # The summary of a domain configuration. A domain configuration specifies
  # custom IoT-specific information about a domain. A domain configuration
  # can be associated with an Amazon Web Services-managed domain (for
  # example, dbc123defghijk.iot.us-west-2.amazonaws.com), a customer managed
  # domain, or a default endpoint.
  #
  # - Data
  # - Jobs
  # - CredentialProvider
  class DomainConfigurationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain configuration. This value must be unique to a
    # region.
    member domain_configuration_name : ::String, "domainConfigurationName"

    # The ARN of the domain configuration.
    member domain_configuration_arn : ::String, "domainConfigurationArn"

    # The type of service delivered by the endpoint.
    member service_type : (AWS::IoT::ServiceType | ::String), "serviceType", converter: AWS::IoT::Converters::ServiceType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DomainType, DomainType,
    {Endpoint, "ENDPOINT", ""},
    {AwsManaged, "AWS_MANAGED", ""},
    {CustomerManaged, "CUSTOMER_MANAGED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::DynamicGroupStatus, DynamicGroupStatus,
    {Active, "ACTIVE", ""},
    {Building, "BUILDING", ""},
    {Rebuilding, "REBUILDING", ""},
  )

  # Describes an action to write to a DynamoDB table.
  #
  # The `tableName`, `hashKeyField`, and `rangeKeyField` values must match
  # the values used when you created the table.
  #
  # The `hashKeyValue` and `rangeKeyvalue` fields use a substitution
  # template syntax. These templates provide data at runtime. The syntax is
  # as follows: ${*sql-expression*}.
  #
  # You can specify any valid expression in a WHERE or SELECT clause,
  # including JSON properties, comparisons, calculations, and functions. For
  # example, the following field uses the third level of the topic:
  #
  # `"hashKeyValue": "${topic(3)}"`
  #
  # The following field uses the timestamp:
  #
  # `"rangeKeyValue": "${timestamp()}"`
  class DynamoDBAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the DynamoDB table.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # The ARN of the IAM role that grants access to the DynamoDB table.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The hash key name.
    member hash_key_field : ::String, "hashKeyField", required: true

    # **Required.**
    # The hash key value.
    member hash_key_value : ::String, "hashKeyValue", required: true

    # The type of operation to be performed. This follows the substitution
    # template, so it can be `${operation}`, but the substitution must
    # result in one of the following: `INSERT`, `UPDATE`, or `DELETE`.
    member operation : ::String, "operation"

    # The hash key type. Valid values are "STRING" or "NUMBER"
    member hash_key_type : (AWS::IoT::DynamoKeyType | ::String), "hashKeyType", converter: AWS::IoT::Converters::DynamoKeyType

    # The range key name.
    member range_key_field : ::String, "rangeKeyField"

    # The range key value.
    member range_key_value : ::String, "rangeKeyValue"

    # The range key type. Valid values are "STRING" or "NUMBER"
    member range_key_type : (AWS::IoT::DynamoKeyType | ::String), "rangeKeyType", converter: AWS::IoT::Converters::DynamoKeyType

    # The action payload. This name can be customized.
    member payload_field : ::String, "payloadField"

    define_shape_methods
  end

  # Describes an action to write to a DynamoDB table.
  #
  # This DynamoDB action writes each attribute in the message payload into
  # it's own column in the DynamoDB table.
  class DynamoDBv2Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access to the DynamoDB table.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # Specifies the DynamoDB table to which the message data will be
    # written. For example:
    #
    # `{ "dynamoDBv2": { "roleArn": "aws:iam:12341251:my-role" "putItem": {
    # "tableName": "my-table" } } }`
    #
    # Each attribute in the message payload will be written to a separate
    # column in the DynamoDB database.
    member put_item : AWS::IoT::PutItemInput, "putItem", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::DynamoKeyType, DynamoKeyType,
    {String, "STRING", ""},
    {Number, "NUMBER", ""},
  )

  # The policy that has the effect on the authorization results.
  class EffectivePolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy name.
    member policy_name : ::String, "policyName"

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    # The IAM policy document.
    member policy_document : ::String, "policyDocument"

    define_shape_methods
  end

  # Describes an action that writes data to an Amazon OpenSearch Service
  # domain.
  #
  # **Note:**
  #
  # The `Elasticsearch` action can only be used by existing rule actions. To
  # create a new rule action or to update an existing rule action, use the
  # `OpenSearch` rule action instead. For more information, see
  # [OpenSearchAction](https://docs.aws.amazon.com/iot/latest/apireference/API_OpenSearchAction.html).
  class ElasticsearchAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role ARN that has access to OpenSearch.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The endpoint of your OpenSearch domain.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The index where you want to store your data.
    member index : ::String, "index", required: true

    # **Required.**
    # The type of document you are storing.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The unique identifier for the document you are storing.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # Parameters used when defining a mitigation action that enable Amazon Web
  # Services IoT Core logging.
  class EnableIoTLoggingParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the IAM role used for logging.
    member role_arn_for_logging : ::String, "roleArnForLogging", required: true

    # **Required.**
    # Specifies the type of information to be logged.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel, required: true

    define_shape_methods
  end

  # The input for the EnableTopicRuleRequest operation.
  class EnableTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the topic rule to enable.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::EncryptionType, EncryptionType,
    {CustomerManagedKmsKey, "CUSTOMER_MANAGED_KMS_KEY", ""},
    {AwsOwnedKmsKey, "AWS_OWNED_KMS_KEY", ""},
  )

  # Error information.
  class ErrorInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The error code.
    member code : ::String, "code"

    # The error message.
    member message : ::String, "message"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::EventType, EventType,
    {Thing, "THING", ""},
    {ThingGroup, "THING_GROUP", ""},
    {ThingType, "THING_TYPE", ""},
    {ThingGroupMembership, "THING_GROUP_MEMBERSHIP", ""},
    {ThingGroupHierarchy, "THING_GROUP_HIERARCHY", ""},
    {ThingTypeAssociation, "THING_TYPE_ASSOCIATION", ""},
    {Job, "JOB", ""},
    {JobExecution, "JOB_EXECUTION", ""},
    {Policy, "POLICY", ""},
    {Certificate, "CERTIFICATE", ""},
    {CaCertificate, "CA_CERTIFICATE", ""},
  )

  # Information that explicitly denies authorization.
  class ExplicitDeny
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policies that denied the authorization.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    define_shape_methods
  end

  # Allows you to create an exponential rate of rollout for a job.
  class ExponentialRolloutRate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The minimum number of things that will be notified of a pending job,
    # per minute at the start of job rollout. This parameter allows you to
    # define the initial rate of rollout.
    member base_rate_per_minute : ::Int32, "baseRatePerMinute", required: true

    # **Required.**
    # The exponential factor to increase the rate of rollout for a job.
    #
    # Amazon Web Services IoT Core supports up to one digit after the
    # decimal (for example, 1.5, but not 1.55).
    member increment_factor : ::Float64, "incrementFactor", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The criteria to initiate the increase in rate of rollout for a job.
    member rate_increase_criteria : AWS::IoT::RateIncreaseCriteria, "rateIncreaseCriteria", required: true

    define_shape_methods
  end

  # Describes the name and data type at a field.
  class Field
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the field.
    member name : ::String, "name"

    # The data type of the field.
    member type_ : (AWS::IoT::FieldType | ::String), "type", converter: AWS::IoT::Converters::FieldType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::FieldType, FieldType,
    {Number, "Number", ""},
    {String, "String", ""},
    {Boolean, "Boolean", ""},
  )

  # The location of the OTA update.
  class FileLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The stream that contains the OTA update.
    member stream : AWS::IoT::Stream, "stream"

    # The location of the updated firmware in S3.
    member s3_location : AWS::IoT::S3Location, "s3Location"

    define_shape_methods
  end

  # Describes an action that writes data to an Amazon Kinesis Firehose
  # stream.
  class FirehoseAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role that grants access to the Amazon Kinesis Firehose stream.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The delivery stream name.
    member delivery_stream_name : ::String, "deliveryStreamName", required: true

    # A character separator that will be used to separate records written to
    # the Firehose stream. Valid values are: '\n' (newline), '\t' (tab),
    # '\r\n' (Windows newline), ',' (comma).
    member separator : ::String, "separator"

    # Whether to deliver the Kinesis Data Firehose stream as a batch by
    # using
    # [`PutRecordBatch`](https://docs.aws.amazon.com/firehose/latest/APIReference/API_PutRecordBatch.html).
    # The default value is `false`.
    #
    # When `batchMode` is `true` and the rule's SQL statement evaluates to
    # an Array, each Array element forms one record in the
    # [`PutRecordBatch`](https://docs.aws.amazon.com/firehose/latest/APIReference/API_PutRecordBatch.html)
    # request. The resulting array can't have more than 500 records.
    member batch_mode : ::Bool, "batchMode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::FleetIndexingApi, FleetIndexingApi,
    {GetThingConnectivityData, "GET_THING_CONNECTIVITY_DATA", ""},
  )

  # The name and ARN of a fleet metric.
  class FleetMetricNameAndArn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The fleet metric name.
    member metric_name : ::String, "metricName"

    # The fleet metric ARN.
    member metric_arn : ::String, "metricArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::FleetMetricUnit, FleetMetricUnit,
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {Count, "Count", ""},
    {BytesSecond, "Bytes/Second", ""},
    {KilobytesSecond, "Kilobytes/Second", ""},
    {MegabytesSecond, "Megabytes/Second", ""},
    {GigabytesSecond, "Gigabytes/Second", ""},
    {TerabytesSecond, "Terabytes/Second", ""},
    {BitsSecond, "Bits/Second", ""},
    {KilobitsSecond, "Kilobits/Second", ""},
    {MegabitsSecond, "Megabits/Second", ""},
    {GigabitsSecond, "Gigabits/Second", ""},
    {TerabitsSecond, "Terabits/Second", ""},
    {CountSecond, "Count/Second", ""},
    {None, "None", ""},
  )

  # A geolocation target that you select to index. Each geolocation target
  # contains a `name` and `order` key-value pair that specifies the
  # geolocation target fields.
  class GeoLocationTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The `name` of the geolocation target field. If the target field is
    # part of a named shadow, you must select the named shadow using the
    # `namedShadow` filter.
    member name : ::String, "name"

    # The `order` of the geolocation target field. This field is optional.
    # The default value is `LatLon`.
    member order : (AWS::IoT::TargetFieldOrder | ::String), "order", converter: AWS::IoT::Converters::TargetFieldOrder

    define_shape_methods
  end

  class GetBehaviorModelTrainingSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the security profile.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, http: {location: :query, wire: "securityProfileName"}

    # The maximum number of results to return at one time. The default is
    # 10.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class GetBehaviorModelTrainingSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of all ML Detect behaviors and their model status for a given
    # Security Profile.
    member summaries : ::Array(AWS::IoT::BehaviorModelTrainingSummary), "summaries"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetBucketsAggregationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the index to search.
    member index_name : ::String, "indexName"

    # **Required.**
    # The search query string.
    member query_string : ::String, "queryString", required: true

    # **Required.**
    # The aggregation field.
    member aggregation_field : ::String, "aggregationField", required: true

    # The version of the query.
    member query_version : ::String, "queryVersion"

    # **Required.**
    # The basic control of the response shape and the bucket aggregation
    # type to perform.
    member buckets_aggregation_type : AWS::IoT::BucketsAggregationType, "bucketsAggregationType", required: true

    define_shape_methods
  end

  class GetBucketsAggregationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of things that fit the query string criteria.
    member total_count : ::Int32, "totalCount", default: 0

    # The main part of the response with a list of buckets. Each bucket
    # contains a `keyValue` and a `count`.
    #
    # `keyValue`: The aggregation field value counted for the particular
    # bucket.
    #
    # `count`: The number of documents that have that value.
    member buckets : ::Array(AWS::IoT::Bucket), "buckets"

    define_shape_methods
  end

  class GetCardinalityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the index to search.
    member index_name : ::String, "indexName"

    # **Required.**
    # The search query string.
    member query_string : ::String, "queryString", required: true

    # The field to aggregate.
    member aggregation_field : ::String, "aggregationField"

    # The query version.
    member query_version : ::String, "queryVersion"

    define_shape_methods
  end

  class GetCardinalityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approximate count of unique values that match the query.
    member cardinality : ::Int32, "cardinality", default: 0

    define_shape_methods
  end

  class GetCommandExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the command execution. This information is
    # returned as a response of the `StartCommandExecution` API request.
    member execution_id : ::String, "executionId", ignore_serialize: true, required: true, http: {location: :label, wire: "executionId"}

    # **Required.**
    # The Amazon Resource Number (ARN) of the device on which the command
    # execution is being performed.
    member target_arn : ::String, "targetArn", ignore_serialize: true, required: true, http: {location: :query, wire: "targetArn"}

    # Can be used to specify whether to include the result of the command
    # execution in the `GetCommandExecution` API response. Your device can
    # use this field to provide additional information about the command
    # execution. You only need to specify this field when using the
    # `AWS-IoT` namespace.
    member include_result : ::Bool, "includeResult", ignore_serialize: true, http: {location: :query, wire: "includeResult"}

    define_shape_methods
  end

  class GetCommandExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the command execution.
    member execution_id : ::String, "executionId"

    # The Amazon Resource Number (ARN) of the command. For example,
    # arn:aws:iot:::command/
    member command_arn : ::String, "commandArn"

    # The Amazon Resource Number (ARN) of the device on which the command
    # execution is being performed.
    member target_arn : ::String, "targetArn"

    # The status of the command execution. After your devices receive the
    # command and start performing the operations specified in the command,
    # it can use the `UpdateCommandExecution` MQTT API to update the status
    # information.
    member status : (AWS::IoT::CommandExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::CommandExecutionStatus

    # Your devices can use this parameter to provide additional context
    # about the status of a command execution using a reason code and
    # description.
    member status_reason : AWS::IoT::StatusReason, "statusReason"

    # The result value for the current state of the command execution. The
    # status provides information about the progress of the command
    # execution. The device can use the result field to share additional
    # details about the execution such as a return value of a remote
    # function call.
    #
    # **Note:**
    #
    # If you use the `AWS-IoT-FleetWise` namespace, then this field is not
    # applicable in the API response.
    member result : ::Hash(::String, AWS::IoT::CommandExecutionResult), "result"

    # The list of parameters that the `StartCommandExecution` API used when
    # performing the command on the device.
    member parameters : ::Hash(::String, AWS::IoT::CommandParameterValue), "parameters"

    # Specifies the amount of time in seconds that the device can take to
    # finish a command execution. A timer starts when the command execution
    # is created. If the command execution status is not set to another
    # terminal state before the timer expires, it will automatically update
    # to `TIMED_OUT`.
    member execution_timeout_seconds : ::Int64, "executionTimeoutSeconds"

    # The timestamp, when the command execution was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp, when the command execution was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp, when the command execution was started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp, when the command execution was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time to live (TTL) parameter that indicates the duration for which
    # executions will be retained in your account. The default value is six
    # months.
    member time_to_live : ::Time, "timeToLive", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the command for which you want to retrieve
    # information.
    member command_id : ::String, "commandId", ignore_serialize: true, required: true, http: {location: :label, wire: "commandId"}

    define_shape_methods
  end

  class GetCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the command.
    member command_id : ::String, "commandId"

    # The Amazon Resource Number (ARN) of the command. For example,
    # `arn:aws:iot:::command/`
    member command_arn : ::String, "commandArn"

    # The namespace of the command.
    member namespace : (AWS::IoT::CommandNamespace | ::String), "namespace", converter: AWS::IoT::Converters::CommandNamespace

    # The user-friendly name in the console for the command.
    member display_name : ::String, "displayName"

    # A short text description of the command.
    member description : ::String, "description"

    # A list of parameters for the command created.
    member mandatory_parameters : ::Array(AWS::IoT::CommandParameter), "mandatoryParameters"

    # The payload object that you provided for the command.
    member payload : AWS::IoT::CommandPayload, "payload"

    # The payload template for the dynamic command.
    member payload_template : ::String, "payloadTemplate"

    # Configuration that determines how `payloadTemplate` is processed to
    # generate command execution payload.
    member preprocessor : AWS::IoT::CommandPreprocessor, "preprocessor"

    # The IAM role that you provided when creating the command with
    # `AWS-IoT-FleetWise` as the namespace.
    member role_arn : ::String, "roleArn"

    # The timestamp, when the command was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp, when the command was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the command has been deprecated.
    member deprecated : ::Bool, "deprecated"

    # Indicates whether the command is being deleted.
    member pending_deletion : ::Bool, "pendingDeletion"

    define_shape_methods
  end

  class GetEffectivePoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The principal. Valid principals are CertificateArn
    # (arn:aws:iot:*region*:*accountId*:cert/*certificateId*), thingGroupArn
    # (arn:aws:iot:*region*:*accountId*:thinggroup/*groupName*) and
    # CognitoId (*region*:*id*).
    member principal : ::String, "principal"

    # The Cognito identity pool ID.
    member cognito_identity_pool_id : ::String, "cognitoIdentityPoolId"

    # The thing name.
    member thing_name : ::String, "thingName", ignore_serialize: true, http: {location: :query, wire: "thingName"}

    define_shape_methods
  end

  class GetEffectivePoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The effective policies.
    member effective_policies : ::Array(AWS::IoT::EffectivePolicy), "effectivePolicies"

    define_shape_methods
  end

  class GetIndexingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetIndexingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Thing indexing configuration.
    member thing_indexing_configuration : AWS::IoT::ThingIndexingConfiguration, "thingIndexingConfiguration"

    # The index configuration.
    member thing_group_indexing_configuration : AWS::IoT::ThingGroupIndexingConfiguration, "thingGroupIndexingConfiguration"

    define_shape_methods
  end

  class GetJobDocumentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # Provides a view of the job document before and after the substitution
    # parameters have been resolved with their exact values.
    member before_substitution : ::Bool, "beforeSubstitution", ignore_serialize: true, http: {location: :query, wire: "beforeSubstitution"}

    define_shape_methods
  end

  class GetJobDocumentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job document content.
    member document : ::String, "document"

    define_shape_methods
  end

  # The input for the GetLoggingOptions operation.
  class GetLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The output from the GetLoggingOptions operation.
  class GetLoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn"

    # The logging level.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel

    define_shape_methods
  end

  class GetOTAUpdateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The OTA update ID.
    member ota_update_id : ::String, "otaUpdateId", ignore_serialize: true, required: true, http: {location: :label, wire: "otaUpdateId"}

    define_shape_methods
  end

  class GetOTAUpdateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OTA update info.
    member ota_update_info : AWS::IoT::OTAUpdateInfo, "otaUpdateInfo"

    define_shape_methods
  end

  class GetPackageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  class GetPackageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version that is associated to a specific job.
    member version_update_by_jobs_config : AWS::IoT::VersionUpdateByJobsConfig, "versionUpdateByJobsConfig"

    define_shape_methods
  end

  class GetPackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    define_shape_methods
  end

  class GetPackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the software package.
    member package_name : ::String, "packageName"

    # The ARN for the package.
    member package_arn : ::String, "packageArn"

    # The package description.
    member description : ::String, "description"

    # The name of the default package version.
    member default_version_name : ::String, "defaultVersionName"

    # The date the package was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the package was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", package_arn="
      @package_arn.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", default_version_name="
      @default_version_name.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ">"
    end
  end

  class GetPackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the associated package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the target package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    define_shape_methods
  end

  class GetPackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the package version.
    member package_version_arn : ::String, "packageVersionArn"

    # The name of the software package.
    member package_name : ::String, "packageName"

    # The name of the package version.
    member version_name : ::String, "versionName"

    # The package version description.
    member description : ::String, "description"

    # Metadata that were added to the package version that can be used to
    # define a package version’s configuration.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The various components that make up a software package version.
    member artifact : AWS::IoT::PackageVersionArtifact, "artifact"

    # The status associated to the package version. For more information,
    # see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    member status : (AWS::IoT::PackageVersionStatus | ::String), "status", converter: AWS::IoT::Converters::PackageVersionStatus

    # Error reason for a package version failure during creation or update.
    member error_reason : ::String, "errorReason"

    # The date when the package version was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the package version was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The software bill of materials for a software package version.
    member sbom : AWS::IoT::Sbom, "sbom"

    # The status of the validation for a new software bill of materials
    # added to a software package version.
    member sbom_validation_status : (AWS::IoT::SbomValidationStatus | ::String), "sbomValidationStatus", converter: AWS::IoT::Converters::SbomValidationStatus

    # The inline job document associated with a software package version
    # used for a quick job deployment.
    member recipe : ::String, "recipe"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_version_arn="
      @package_version_arn.inspect(io)
      io << ", package_name="
      @package_name.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", artifact="
      @artifact.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", error_reason="
      @error_reason.inspect(io)
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", sbom="
      @sbom.inspect(io)
      io << ", sbom_validation_status="
      @sbom_validation_status.inspect(io)
      io << ", recipe="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPercentilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the index to search.
    member index_name : ::String, "indexName"

    # **Required.**
    # The search query string.
    member query_string : ::String, "queryString", required: true

    # The field to aggregate.
    member aggregation_field : ::String, "aggregationField"

    # The query version.
    member query_version : ::String, "queryVersion"

    # The percentile groups returned.
    member percents : ::Array(::Float64), "percents", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  class GetPercentilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentile values of the aggregated fields.
    member percentiles : ::Array(AWS::IoT::PercentPair), "percentiles"

    define_shape_methods
  end

  # The input for the GetPolicy operation.
  class GetPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    define_shape_methods
  end

  # The output from the GetPolicy operation.
  class GetPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy name.
    member policy_name : ::String, "policyName"

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    # The JSON document that describes the policy.
    member policy_document : ::String, "policyDocument"

    # The default policy version ID.
    member default_version_id : ::String, "defaultVersionId"

    # The date the policy was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the policy was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The generation ID of the policy.
    member generation_id : ::String, "generationId"

    define_shape_methods
  end

  # The input for the GetPolicyVersion operation.
  class GetPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the policy.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "policyVersionId"}

    define_shape_methods
  end

  # The output from the GetPolicyVersion operation.
  class GetPolicyVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    # The policy name.
    member policy_name : ::String, "policyName"

    # The JSON document that describes the policy.
    member policy_document : ::String, "policyDocument"

    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId"

    # Specifies whether the policy version is the default.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    # The date the policy was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the policy was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # The generation ID of the policy version.
    member generation_id : ::String, "generationId"

    define_shape_methods
  end

  # The input to the GetRegistrationCode operation.
  class GetRegistrationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    define_shape_methods
  end

  # The output from the GetRegistrationCode operation.
  class GetRegistrationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CA certificate registration code.
    member registration_code : ::String, "registrationCode"

    define_shape_methods
  end

  class GetStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the index to search. The default value is `AWS_Things`.
    member index_name : ::String, "indexName"

    # **Required.**
    # The query used to search. You can specify "*" for the query string to
    # get the count of all indexed things in your Amazon Web Services
    # account.
    member query_string : ::String, "queryString", required: true

    # The aggregation field name.
    member aggregation_field : ::String, "aggregationField"

    # The version of the query used to search.
    member query_version : ::String, "queryVersion"

    define_shape_methods
  end

  class GetStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The statistics returned by the Fleet Indexing service based on the
    # query and aggregation field.
    member statistics : AWS::IoT::Statistics, "statistics"

    define_shape_methods
  end

  class GetThingConnectivityDataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of your IoT thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # Specifies if socket information (sourcePort, targetPort, sourceIp,
    # targetIp, vpcEndpointId) should be included in the
    # GetThingConnectivityData response. Set to `true` to include socket
    # information. Set to `false` to omit socket information. By default,
    # this is set to `false`.
    member include_socket_information : ::Bool, "includeSocketInformation"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " thing_name="
      io << "[REDACTED]"
      io << ", include_socket_information="
      @include_socket_information.inspect(io)
      io << ">"
    end
  end

  class GetThingConnectivityDataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your IoT thing.
    member thing_name : ::String, "thingName"

    # A Boolean that indicates the connectivity status.
    member connected : ::Bool, "connected"

    # The timestamp of when the device connected or disconnected.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason that the client is disconnected.
    member disconnect_reason : (AWS::IoT::DisconnectReasonValue | ::String), "disconnectReason", converter: AWS::IoT::Converters::DisconnectReasonValue

    # The IP address of the client that initiated the connection.
    member source_ip : ::String, "sourceIp"

    # The client's source port.
    member source_port : ::Int32, "sourcePort"

    # The IP address of the Amazon Web Services IoT Core endpoint that the
    # client connected to.
    member target_ip : ::String, "targetIp"

    # The port number of the Amazon Web Services IoT Core endpoint that the
    # client connected to.
    member target_port : ::Int32, "targetPort"

    # The ID of the VPC endpoint. Present for clients connected to Amazon
    # Web Services IoT Core via a VPC endpoint.
    member vpc_endpoint_id : ::String, "vpcEndpointId"

    # The keep-alive interval in seconds that the client specified when
    # establishing the connection.
    member keep_alive_duration : ::Int32, "keepAliveDuration"

    # Indicates whether the client is using a clean session. Returns `true`
    # for clean sessions.
    member clean_session : ::Bool, "cleanSession"

    # The session expiry interval in seconds for the MQTT client connection.
    # This value indicates how long the session will remain active after the
    # client disconnects.
    member session_expiry : ::Int64, "sessionExpiry"

    # The unique identifier of the MQTT client.
    member client_id : ::String, "clientId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " thing_name="
      io << "[REDACTED]"
      io << ", connected="
      @connected.inspect(io)
      io << ", timestamp="
      @timestamp.inspect(io)
      io << ", disconnect_reason="
      @disconnect_reason.inspect(io)
      io << ", source_ip="
      io << "[REDACTED]"
      io << ", source_port="
      io << "[REDACTED]"
      io << ", target_ip="
      io << "[REDACTED]"
      io << ", target_port="
      io << "[REDACTED]"
      io << ", vpc_endpoint_id="
      io << "[REDACTED]"
      io << ", keep_alive_duration="
      @keep_alive_duration.inspect(io)
      io << ", clean_session="
      @clean_session.inspect(io)
      io << ", session_expiry="
      @session_expiry.inspect(io)
      io << ", client_id="
      @client_id.inspect(io)
      io << ">"
    end
  end

  class GetTopicRuleDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the topic rule destination.
    member arn : ::String, "arn", ignore_serialize: true, required: true, http: {location: :label, wire: "arn"}

    define_shape_methods
  end

  class GetTopicRuleDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic rule destination.
    member topic_rule_destination : AWS::IoT::TopicRuleDestination, "topicRuleDestination"

    define_shape_methods
  end

  # The input for the GetTopicRule operation.
  class GetTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    define_shape_methods
  end

  # The output from the GetTopicRule operation.
  class GetTopicRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ARN.
    member rule_arn : ::String, "ruleArn"

    # The rule.
    member rule : AWS::IoT::TopicRule, "rule"

    define_shape_methods
  end

  class GetV2LoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The flag is used to get all the event types and their respective
    # configuration that event-based logging supports.
    member verbose : ::Bool, "verbose", ignore_serialize: true, http: {location: :query, wire: "verbose"}

    define_shape_methods
  end

  class GetV2LoggingOptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IAM role ARN IoT uses to write to your CloudWatch logs.
    member role_arn : ::String, "roleArn"

    # The default log level.
    member default_log_level : (AWS::IoT::LogLevel | ::String), "defaultLogLevel", converter: AWS::IoT::Converters::LogLevel

    # Disables all logs.
    member disable_all_logs : ::Bool, "disableAllLogs", default: false

    # The list of event configurations that override account-level logging.
    member event_configurations : ::Array(AWS::IoT::LogEventConfiguration), "eventConfigurations"

    define_shape_methods
  end

  # The name and ARN of a group.
  class GroupNameAndArn
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The group name.
    member group_name : ::String, "groupName"

    # The group ARN.
    member group_arn : ::String, "groupArn"

    define_shape_methods
  end

  # Send data to an HTTPS endpoint.
  class HttpAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The endpoint URL. If substitution templates are used in the URL, you
    # must also specify a `confirmationUrl`. If this is a new destination, a
    # new `TopicRuleDestination` is created if possible.
    member url : ::String, "url", required: true

    # The URL to which IoT sends a confirmation message. The value of the
    # confirmation URL must be a prefix of the endpoint URL. If you do not
    # specify a confirmation URL IoT uses the endpoint URL as the
    # confirmation URL. If you use substitution templates in the
    # confirmationUrl, you must create and enable topic rule destinations
    # that match each possible value of the substitution template before
    # traffic is allowed to your endpoint URL.
    member confirmation_url : ::String, "confirmationUrl"

    # The HTTP headers to send with the message data.
    member headers : ::Array(AWS::IoT::HttpActionHeader), "headers"

    # The authentication method to use when sending data to an HTTPS
    # endpoint.
    member auth : AWS::IoT::HttpAuthorization, "auth"

    # Whether to process the HTTP action messages into a single request.
    # Value can be true or false.
    member enable_batching : ::Bool, "enableBatching"

    # The configuration settings for batching. For more information, see
    # [Batching HTTP action
    # messages](https://docs.aws.amazon.com/iot/latest/developerguide/http_batching.html).
    member batch_config : AWS::IoT::BatchConfig, "batchConfig"

    define_shape_methods
  end

  # The HTTP action header.
  class HttpActionHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The HTTP header key.
    member key : ::String, "key", required: true

    # **Required.**
    # The HTTP header value. Substitution templates are supported.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # The authorization method used to send messages.
  class HttpAuthorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Use Sig V4 authorization. For more information, see [Signature Version
    # 4 Signing
    # Process](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
    member sigv4 : AWS::IoT::SigV4Authorization, "sigv4"

    define_shape_methods
  end

  # Specifies the HTTP context to use for the test authorizer request.
  class HttpContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The header keys and values in an HTTP authorization request.
    member headers : ::Hash(::String, ::String), "headers"

    # The query string keys and values in an HTTP authorization request.
    member query_string : ::String, "queryString"

    define_shape_methods
  end

  # HTTP URL destination configuration used by the topic rule's HTTP action.
  class HttpUrlDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL IoT uses to confirm ownership of or access to the topic rule
    # destination URL.
    member confirmation_url : ::String, "confirmationUrl", required: true

    define_shape_methods
  end

  # HTTP URL destination properties.
  class HttpUrlDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL used to confirm the HTTP topic rule destination URL.
    member confirmation_url : ::String, "confirmationUrl"

    define_shape_methods
  end

  # Information about an HTTP URL destination.
  class HttpUrlDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL used to confirm ownership of or access to the HTTP topic rule
    # destination URL.
    member confirmation_url : ::String, "confirmationUrl"

    define_shape_methods
  end

  # Information that implicitly denies authorization. When policy doesn't
  # explicitly deny or allow an action on a resource it is considered an
  # implicit deny.
  class ImplicitDeny
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Policies that don't contain a matching allow or deny statement for the
    # specified action on the specified resource.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    define_shape_methods
  end

  struct IndexNotReadyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The index is not ready.
  class IndexNotReadyException < ServiceError
    json_error IndexNotReadyExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::IndexStatus, IndexStatus,
    {Active, "ACTIVE", ""},
    {Building, "BUILDING", ""},
    {Rebuilding, "REBUILDING", ""},
  )

  # Provides additional selections for named shadows and geolocation data.
  #
  # To add named shadows to your fleet indexing configuration, set
  # `namedShadowIndexingMode` to be ON and specify your shadow names in
  # `namedShadowNames` filter.
  #
  # To add geolocation data to your fleet indexing configuration:
  #
  # - If you store geolocation data in a class/unnamed shadow, set
  #   `thingIndexingMode` to be `REGISTRY_AND_SHADOW` and specify your
  #   geolocation data in `geoLocations` filter.
  # - If you store geolocation data in a named shadow, set
  #   `namedShadowIndexingMode` to be `ON`, add the shadow name in
  #   `namedShadowNames` filter, and specify your geolocation data in
  #   `geoLocations` filter. For more information, see [Managing fleet
  #   indexing](https://docs.aws.amazon.com/iot/latest/developerguide/managing-fleet-index.html).
  class IndexingFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The shadow names that you select to index. The default maximum number
    # of shadow names for indexing is 10. To increase the limit, see [Amazon
    # Web Services IoT Device Management
    # Quotas](https://docs.aws.amazon.com/general/latest/gr/iot_device_management.html#fleet-indexing-limits)
    # in the *Amazon Web Services General Reference*.
    member named_shadow_names : ::Array(::String), "namedShadowNames"

    # The list of geolocation targets that you select to index. The default
    # maximum number of geolocation targets for indexing is `1`. To increase
    # the limit, see [Amazon Web Services IoT Device Management
    # Quotas](https://docs.aws.amazon.com/general/latest/gr/iot_device_management.html#fleet-indexing-limits)
    # in the *Amazon Web Services General Reference*.
    member geo_locations : ::Array(AWS::IoT::GeoLocationTarget), "geoLocations"

    # Provides additional connectivity filter selections for the fleet
    # indexing configuration.
    member connectivity : AWS::IoT::ConnectivityFilter, "connectivity"

    define_shape_methods
  end

  # The InfluxDB rule action converts the message payload into InfluxDB line
  # protocol. It writes the result to a table in an InfluxDB database. The
  # database can be an Amazon Timestream for InfluxDB instance or a
  # self-managed InfluxDB cluster.
  #
  # The action connects to InfluxDB through an InfluxDB topic rule
  # destination, which must be in the `ENABLED` state before the action can
  # write data.
  class InfluxDBAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the InfluxDB topic rule destination that identifies the
    # InfluxDB instance to write to.
    member destination_arn : ::String, "destinationArn", required: true

    # **Required.**
    # The ARN of the role that grants permission to retrieve the InfluxDB
    # API token from Amazon Web Services Secrets Manager.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the InfluxDB database to write to. In InfluxDB 2, this is
    # the name of the bucket.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The name of the table to write the data point to. This is the
    # measurement name of the InfluxDB line protocol record.
    #
    # Accepts substitution templates.
    member table_name : ::String, "tableName", required: true

    # The name of the InfluxDB organization that owns the database.
    #
    # A write to an InfluxDB 2 instance fails if this value isn't set. This
    # value isn't used when the destination is an InfluxDB 3 instance.
    member organization : ::String, "organization"

    # The set of tags to write with each data point. Tags are the indexed
    # metadata of an InfluxDB data point.
    #
    # Tag names and tag values accept substitution templates. A tag name
    # can't use the `@{...}` per-element form. A tag name must resolve to
    # the same value for every element of an array payload.
    member tags : ::Hash(::String, ::String), "tags"

    # The precision of the timestamp written with each data point. Valid
    # values are `s` (seconds), `ms` (milliseconds), `us` (microseconds),
    # and `ns` (nanoseconds).
    #
    # If omitted, the topic rule action uses `ms`.
    member timestamp_unit : (AWS::IoT::InfluxDBTimestampUnit | ::String), "timestampUnit", converter: AWS::IoT::Converters::InfluxDBTimestampUnit

    # The batching configuration for the action. When present, IoT collects
    # data points from multiple messages and writes them to InfluxDB in a
    # single request.
    #
    # If omitted, each message is written to InfluxDB in its own request.
    member batch_config : AWS::IoT::InfluxDBBatchConfig, "batchConfig"

    define_shape_methods
  end

  # The batching configuration of an InfluxDB rule action. IoT closes a
  # batch and writes it to InfluxDB when the first of the configured limits
  # is reached.
  class InfluxDBBatchConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of data points to collect in a batch.
    #
    # If you don't specify a value, this limit doesn't apply. IoT then
    # closes each batch when another configured limit is reached.
    member max_batch_size : ::Int32, "maxBatchSize"

    # The maximum length of time, in milliseconds, to keep a batch open
    # before writing it to InfluxDB.
    #
    # If you don't specify a value, this limit doesn't apply. IoT then
    # closes each batch when another configured limit is reached.
    member max_batch_open_ms : ::Int32, "maxBatchOpenMs"

    # The maximum size of a batch, in bytes, before IoT writes it to
    # InfluxDB.
    #
    # If you don't specify a value, this limit doesn't apply. IoT then
    # closes each batch when another configured limit is reached.
    member max_batch_size_bytes : ::Int32, "maxBatchSizeBytes"

    # Specifies whether to collect data points from different topics into
    # the same batch.
    #
    # If omitted or `false`, IoT batches data points for each topic
    # separately.
    member batch_across_topics : ::Bool, "batchAcrossTopics", default: false

    define_shape_methods
  end

  # The configuration of an InfluxDB topic rule destination.
  class InfluxDBDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The URL of the InfluxDB instance to write to.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The major version of the InfluxDB instance. Valid values are `V2` and
    # `V3`.
    member influx_db_version : (AWS::IoT::InfluxDBVersion | ::String), "influxDBVersion", converter: AWS::IoT::Converters::InfluxDBVersion, required: true

    # **Required.**
    # The ARN or name of the Amazon Web Services Secrets Manager secret that
    # contains the InfluxDB API token.
    member secret_id : ::String, "secretId", required: true

    # The type of the secret that contains the InfluxDB API token. Valid
    # values are `SecretString` and `SecretBinary`.
    #
    # If omitted, IoT reads the secret as a string.
    member secret_type : (AWS::IoT::InfluxDBSecretType | ::String), "secretType", converter: AWS::IoT::Converters::InfluxDBSecretType

    # The key to read from the secret value when the secret contains a JSON
    # object. If omitted, IoT uses the entire secret value as the InfluxDB
    # API token.
    member secret_key : ::String, "secretKey"

    define_shape_methods
  end

  # The properties of an existing InfluxDB topic rule destination, as
  # returned by `CreateTopicRuleDestination` and `GetTopicRuleDestination`.
  class InfluxDBDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the InfluxDB instance that the destination writes to.
    member endpoint : ::String, "endpoint"

    # The major version of the InfluxDB instance. Valid values are `V2` and
    # `V3`.
    member influx_db_version : (AWS::IoT::InfluxDBVersion | ::String), "influxDBVersion", converter: AWS::IoT::Converters::InfluxDBVersion

    # The ARN or name of the Amazon Web Services Secrets Manager secret that
    # contains the InfluxDB API token.
    member secret_id : ::String, "secretId"

    # The type of the secret that contains the InfluxDB API token. Valid
    # values are `SecretString` and `SecretBinary`.
    member secret_type : (AWS::IoT::InfluxDBSecretType | ::String), "secretType", converter: AWS::IoT::Converters::InfluxDBSecretType

    # The key that is read from the secret value when the secret contains a
    # JSON object.
    member secret_key : ::String, "secretKey"

    define_shape_methods
  end

  # A summary of an InfluxDB topic rule destination, as returned by
  # `ListTopicRuleDestinations`. For the full set of destination properties,
  # see `InfluxDBDestinationProperties`.
  class InfluxDBDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The URL of the InfluxDB instance that the destination writes to.
    member endpoint : ::String, "endpoint"

    # The major version of the InfluxDB instance. Valid values are `V2` and
    # `V3`.
    member influx_db_version : (AWS::IoT::InfluxDBVersion | ::String), "influxDBVersion", converter: AWS::IoT::Converters::InfluxDBVersion

    # The ARN or name of the Amazon Web Services Secrets Manager secret that
    # contains the InfluxDB API token.
    member secret_id : ::String, "secretId"

    # The type of the secret that contains the InfluxDB API token. Valid
    # values are `SecretString` and `SecretBinary`.
    member secret_type : (AWS::IoT::InfluxDBSecretType | ::String), "secretType", converter: AWS::IoT::Converters::InfluxDBSecretType

    # The key that is read from the secret value when the secret contains a
    # JSON object.
    member secret_key : ::String, "secretKey"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::InfluxDBSecretType, InfluxDBSecretType,
    {SecretString, "SecretString", ""},
    {SecretBinary, "SecretBinary", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::InfluxDBTimestampUnit, InfluxDBTimestampUnit,
    {Seconds, "s", ""},
    {Milliseconds, "ms", ""},
    {Microseconds, "us", ""},
    {Nanoseconds, "ns", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::InfluxDBVersion, InfluxDBVersion,
    {V2, "V2", ""},
    {V3, "V3", ""},
  )

  struct InternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error has occurred.
  class InternalException < ServiceError
    json_error InternalExceptionPayload, message: message, message_key: "message"
  end

  struct InternalFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error has occurred.
  class InternalFailureException < ServiceError
    json_error InternalFailureExceptionPayload, message: message, message_key: "message"
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Internal error from the service that indicates an unexpected error or
  # that the service is unavailable.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidAggregationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The aggregation is invalid.
  class InvalidAggregationException < ServiceError
    json_error InvalidAggregationExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidQueryExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The query is invalid.
  class InvalidQueryException < ServiceError
    json_error InvalidQueryExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid.
  class InvalidRequestException < ServiceError
    json_error InvalidRequestExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidResponseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The response is invalid.
  class InvalidResponseException < ServiceError
    json_error InvalidResponseExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidStateTransitionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An attempt was made to change to an invalid state, for example by
  # deleting a job or a job execution which is "IN_PROGRESS" without setting
  # the `force` parameter.
  class InvalidStateTransitionException < ServiceError
    json_error InvalidStateTransitionExceptionPayload, message: message, message_key: "message"
  end

  # Sends message data to an IoT Analytics channel.
  class IotAnalyticsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # (deprecated) The ARN of the IoT Analytics channel to which message
    # data will be sent.
    member channel_arn : ::String, "channelArn"

    # The name of the IoT Analytics channel to which message data will be
    # sent.
    member channel_name : ::String, "channelName"

    # Whether to process the action as a batch. The default value is
    # `false`.
    #
    # When `batchMode` is `true` and the rule SQL statement evaluates to an
    # Array, each Array element is delivered as a separate message when
    # passed by
    # [`BatchPutMessage`](https://docs.aws.amazon.com/iotanalytics/latest/APIReference/API_BatchPutMessage.html)
    # to the IoT Analytics channel. The resulting array can't have more than
    # 100 messages.
    member batch_mode : ::Bool, "batchMode"

    # The ARN of the role which has a policy that grants IoT Analytics
    # permission to send message data via IoT Analytics
    # (iotanalytics:BatchPutMessage).
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # Sends an input to an IoT Events detector.
  class IotEventsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the IoT Events input.
    member input_name : ::String, "inputName", required: true

    # **Required.**
    # The ARN of the role that grants IoT permission to send an input to an
    # IoT Events detector. ("Action":"iotevents:BatchPutMessage").
    member role_arn : ::String, "roleArn", required: true

    # The ID of the message. The default `messageId` is a new UUID value.
    #
    # When `batchMode` is `true`, you can't specify a `messageId`--a new
    # UUID value will be assigned.
    #
    # Assign a value to this property to ensure that only one input
    # (message) with a given `messageId` will be processed by an IoT Events
    # detector.
    member message_id : ::String, "messageId"

    # Whether to process the event actions as a batch. The default value is
    # `false`.
    #
    # When `batchMode` is `true`, you can't specify a `messageId`.
    #
    # When `batchMode` is `true` and the rule SQL statement evaluates to an
    # Array, each Array element is treated as a separate message when it's
    # sent to IoT Events by calling
    # [`BatchPutMessage`](https://docs.aws.amazon.com/iotevents/latest/apireference/API_iotevents-data_BatchPutMessage.html).
    # The resulting array can't have more than 10 messages.
    member batch_mode : ::Bool, "batchMode"

    define_shape_methods
  end

  # Describes an action to send data from an MQTT message that triggered the
  # rule to IoT SiteWise asset properties.
  class IotSiteWiseAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of asset property value entries.
    member put_asset_property_value_entries : ::Array(AWS::IoT::PutAssetPropertyValueEntry), "putAssetPropertyValueEntries", required: true

    # **Required.**
    # The ARN of the role that grants IoT permission to send an asset
    # property value to IoT SiteWise. (`"Action":
    # "iotsitewise:BatchPutAssetPropertyValue"`). The trust policy can
    # restrict access to specific asset hierarchy paths.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # The certificate issuer indentifier.
  class IssuerCertificateIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The subject of the issuer certificate.
    member issuer_certificate_subject : ::String, "issuerCertificateSubject"

    # The issuer ID.
    member issuer_id : ::String, "issuerId"

    # The issuer certificate serial number.
    member issuer_certificate_serial_number : ::String, "issuerCertificateSerialNumber"

    define_shape_methods
  end

  # The `Job` object contains details about a job.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An ARN identifying the job with format
    # "arn:aws:iot:region:account:job/jobId".
    member job_arn : ::String, "jobArn"

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # Specifies whether the job will continue to run (CONTINUOUS), or will
    # be complete after all those things specified as targets have completed
    # the job (SNAPSHOT). If continuous, the job may also be run on a thing
    # when a change is detected in a target. For example, a job will run on
    # a device when the thing representing the device is added to a target
    # group, even after the job was completed by all things originally in
    # the group.
    #
    # **Note:**
    #
    # We recommend that you use continuous jobs instead of snapshot jobs for
    # dynamic thing group targets. By using continuous jobs, devices that
    # join the group receive the job execution even after the job has been
    # created.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection

    # The status of the job, one of `IN_PROGRESS`, `CANCELED`,
    # `DELETION_IN_PROGRESS` or `COMPLETED`.
    member status : (AWS::IoT::JobStatus | ::String), "status", converter: AWS::IoT::Converters::JobStatus

    # Will be `true` if the job was canceled with the optional `force`
    # parameter set to `true`.
    member force_canceled : ::Bool, "forceCanceled"

    # If the job was updated, provides the reason code for the update.
    member reason_code : ::String, "reasonCode"

    # If the job was updated, describes the reason for the update.
    member comment : ::String, "comment"

    # A list of IoT things and thing groups to which the job should be sent.
    member targets : ::Array(::String), "targets"

    # A short text description of the job.
    member description : ::String, "description"

    # Configuration for pre-signed S3 URLs.
    member presigned_url_config : AWS::IoT::PresignedUrlConfig, "presignedUrlConfig"

    # Allows you to create a staged rollout of a job.
    member job_executions_rollout_config : AWS::IoT::JobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    # Configuration for criteria to abort the job.
    member abort_config : AWS::IoT::AbortConfig, "abortConfig"

    # The time, in seconds since the epoch, when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job was completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # Details about the job process.
    member job_process_details : AWS::IoT::JobProcessDetails, "jobProcessDetails"

    # Specifies the amount of time each device has to finish its execution
    # of the job. A timer is started when the job execution status is set to
    # `IN_PROGRESS`. If the job execution status is not set to another
    # terminal state before the timer expires, it will be automatically set
    # to `TIMED_OUT`.
    member timeout_config : AWS::IoT::TimeoutConfig, "timeoutConfig"

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId"

    # The ARN of the job template used to create the job.
    member job_template_arn : ::String, "jobTemplateArn"

    # The configuration for the criteria to retry the job.
    member job_executions_retry_config : AWS::IoT::JobExecutionsRetryConfig, "jobExecutionsRetryConfig"

    # A key-value map that pairs the patterns that need to be replaced in a
    # managed template job document schema. You can use the description of
    # each key as a guidance to specify the inputs during runtime when
    # creating a job.
    #
    # **Note:**
    #
    # `documentParameters` can only be used when creating jobs from Amazon
    # Web Services managed templates. This parameter can't be used with
    # custom job templates or to create jobs from them.
    member document_parameters : ::Hash(::String, ::String), "documentParameters"

    # Indicates whether a job is concurrent. Will be true when a job is
    # rolling out new job executions or canceling previously created
    # executions, otherwise false.
    member is_concurrent : ::Bool, "isConcurrent"

    # The configuration that allows you to schedule a job for a future date
    # and time in addition to specifying the end behavior for each job
    # execution.
    member scheduling_config : AWS::IoT::SchedulingConfig, "schedulingConfig"

    # Displays the next seven maintenance window occurrences and their start
    # times.
    member scheduled_job_rollouts : ::Array(AWS::IoT::ScheduledJobRollout), "scheduledJobRollouts"

    # The package version Amazon Resource Names (ARNs) that are installed on
    # the device when the job successfully completes. The package version
    # must be in either the Published or Deprecated state when the job
    # deploys. For more information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).The
    # package version must be in either the Published or Deprecated state
    # when the job deploys. For more information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    #
    # **Note:**The following Length Constraints relates to a single ARN. Up
    # to 25 package version ARNs are allowed.
    member destination_package_versions : ::Array(::String), "destinationPackageVersions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::JobEndBehavior, JobEndBehavior,
    {StopRollout, "STOP_ROLLOUT", ""},
    {Cancel, "CANCEL", ""},
    {ForceCancel, "FORCE_CANCEL", ""},
  )

  # The job execution object represents the execution of a job on a
  # particular device.
  class JobExecution
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier you assigned to the job when it was created.
    member job_id : ::String, "jobId"

    # The status of the job execution (IN_PROGRESS, QUEUED, FAILED,
    # SUCCEEDED, TIMED_OUT, CANCELED, or REJECTED).
    member status : (AWS::IoT::JobExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::JobExecutionStatus

    # Will be `true` if the job execution was canceled with the optional
    # `force` parameter set to `true`.
    member force_canceled : ::Bool, "forceCanceled"

    # A collection of name/value pairs that describe the status of the job
    # execution.
    member status_details : AWS::IoT::JobExecutionStatusDetails, "statusDetails"

    # The ARN of the thing on which the job execution is running.
    member thing_arn : ::String, "thingArn"

    # The time, in seconds since the epoch, when the job execution was
    # queued.
    member queued_at : ::Time, "queuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job execution started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job execution was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A string (consisting of the digits "0" through "9") which identifies
    # this particular job execution on this particular device. It can be
    # used in commands which return or update job execution information.
    member execution_number : ::Int64, "executionNumber"

    # The version of the job execution. Job execution versions are
    # incremented each time they are updated by a device.
    member version_number : ::Int64, "versionNumber", default: 0_i64

    # The estimated number of seconds that remain before the job execution
    # status will be changed to `TIMED_OUT`. The timeout interval can be
    # anywhere between 1 minute and 7 days (1 to 10080 minutes). The actual
    # job execution timeout can occur up to 60 seconds later than the
    # estimated duration. This value will not be included if the job
    # execution has reached a terminal status.
    member approximate_seconds_before_timed_out : ::Int64, "approximateSecondsBeforeTimedOut"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::JobExecutionFailureType, JobExecutionFailureType,
    {Failed, "FAILED", ""},
    {Rejected, "REJECTED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::JobExecutionStatus, JobExecutionStatus,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {Rejected, "REJECTED", ""},
    {Removed, "REMOVED", ""},
    {Canceled, "CANCELED", ""},
  )

  # Details of the job execution status.
  class JobExecutionStatusDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job execution status.
    member details_map : ::Hash(::String, ::String), "detailsMap"

    define_shape_methods
  end

  # The job execution summary.
  class JobExecutionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the job execution.
    member status : (AWS::IoT::JobExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::JobExecutionStatus

    # The time, in seconds since the epoch, when the job execution was
    # queued.
    member queued_at : ::Time, "queuedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job execution started.
    member started_at : ::Time, "startedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job execution was last
    # updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # A string (consisting of the digits "0" through "9") which identifies
    # this particular job execution on this particular device. It can be
    # used later in commands which return or update job execution
    # information.
    member execution_number : ::Int64, "executionNumber"

    # The number that indicates how many retry attempts have been completed
    # for this job on this device.
    member retry_attempt : ::Int32, "retryAttempt"

    define_shape_methods
  end

  # Contains a summary of information about job executions for a specific
  # job.
  class JobExecutionSummaryForJob
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the thing on which the job execution is running.
    member thing_arn : ::String, "thingArn"

    # Contains a subset of information about a job execution.
    member job_execution_summary : AWS::IoT::JobExecutionSummary, "jobExecutionSummary"

    define_shape_methods
  end

  # The job execution summary for a thing.
  class JobExecutionSummaryForThing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # Contains a subset of information about a job execution.
    member job_execution_summary : AWS::IoT::JobExecutionSummary, "jobExecutionSummary"

    define_shape_methods
  end

  # The configuration that determines how many retries are allowed for each
  # failure type for a job.
  class JobExecutionsRetryConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of criteria that determines how many retries are allowed for
    # each failure type for a job.
    member criteria_list : ::Array(AWS::IoT::RetryCriteria), "criteriaList", required: true

    define_shape_methods
  end

  # Allows you to create a staged rollout of a job.
  class JobExecutionsRolloutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of things that will be notified of a pending job,
    # per minute. This parameter allows you to create a staged rollout.
    member maximum_per_minute : ::Int32, "maximumPerMinute"

    # The rate of increase for a job rollout. This parameter allows you to
    # define an exponential rate for a job rollout.
    member exponential_rate : AWS::IoT::ExponentialRolloutRate, "exponentialRate"

    define_shape_methods
  end

  # The job process details.
  class JobProcessDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The target devices to which the job execution is being rolled out.
    # This value will be null after the job execution has finished rolling
    # out to all the target devices.
    member processing_targets : ::Array(::String), "processingTargets"

    # The number of things that cancelled the job.
    member number_of_canceled_things : ::Int32, "numberOfCanceledThings"

    # The number of things which successfully completed the job.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    # The number of things that failed executing the job.
    member number_of_failed_things : ::Int32, "numberOfFailedThings"

    # The number of things that rejected the job.
    member number_of_rejected_things : ::Int32, "numberOfRejectedThings"

    # The number of things that are awaiting execution of the job.
    member number_of_queued_things : ::Int32, "numberOfQueuedThings"

    # The number of things currently executing the job.
    member number_of_in_progress_things : ::Int32, "numberOfInProgressThings"

    # The number of things that are no longer scheduled to execute the job
    # because they have been deleted or have been removed from the group
    # that was a target of the job.
    member number_of_removed_things : ::Int32, "numberOfRemovedThings"

    # The number of things whose job execution status is `TIMED_OUT`.
    member number_of_timed_out_things : ::Int32, "numberOfTimedOutThings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::JobStatus, JobStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Canceled, "CANCELED", ""},
    {Completed, "COMPLETED", ""},
    {DeletionInProgress, "DELETION_IN_PROGRESS", ""},
    {Scheduled, "SCHEDULED", ""},
  )

  # The job summary.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The job ARN.
    member job_arn : ::String, "jobArn"

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId"

    # The ID of the thing group.
    member thing_group_id : ::String, "thingGroupId"

    # Specifies whether the job will continue to run (CONTINUOUS), or will
    # be complete after all those things specified as targets have completed
    # the job (SNAPSHOT). If continuous, the job may also be run on a thing
    # when a change is detected in a target. For example, a job will run on
    # a thing when the thing is added to a target group, even after the job
    # was completed by all things originally in the group.
    #
    # **Note:**
    #
    # We recommend that you use continuous jobs instead of snapshot jobs for
    # dynamic thing group targets. By using continuous jobs, devices that
    # join the group receive the job execution even after the job has been
    # created.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection

    # The job summary status.
    member status : (AWS::IoT::JobStatus | ::String), "status", converter: AWS::IoT::Converters::JobStatus

    # The time, in seconds since the epoch, when the job was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The time, in seconds since the epoch, when the job completed.
    member completed_at : ::Time, "completedAt", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a job is concurrent. Will be true when a job is
    # rolling out new job executions or canceling previously created
    # executions, otherwise false.
    member is_concurrent : ::Bool, "isConcurrent"

    define_shape_methods
  end

  # An object that contains information about the job template.
  class JobTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the job template.
    member job_template_arn : ::String, "jobTemplateArn"

    # The unique identifier of the job template.
    member job_template_id : ::String, "jobTemplateId"

    # A description of the job template.
    member description : ::String, "description"

    # The time, in seconds since the epoch, when the job template was
    # created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Send messages to an Amazon Managed Streaming for Apache Kafka (Amazon
  # MSK) or self-managed Apache Kafka cluster.
  class KafkaAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of Kafka action's VPC `TopicRuleDestination`.
    member destination_arn : ::String, "destinationArn", required: true

    # **Required.**
    # The Kafka topic for messages to be sent to the Kafka broker.
    member topic : ::String, "topic", required: true

    # **Required.**
    # Properties of the Apache Kafka producer client.
    member client_properties : ::Hash(::String, ::String), "clientProperties", required: true

    # The Kafka message key.
    member key : ::String, "key"

    # The Kafka message partition.
    member partition : ::String, "partition"

    # The list of Kafka headers that you specify.
    member headers : ::Array(AWS::IoT::KafkaActionHeader), "headers"

    define_shape_methods
  end

  # Specifies a Kafka header using key-value pairs when you create a
  # Rule’s Kafka Action. You can use these headers to route data from IoT
  # clients to downstream Kafka clusters without modifying your message
  # payload.
  #
  # For more information about Rule's Kafka action, see [Apache
  # Kafka](https://docs.aws.amazon.com/iot/latest/developerguide/apache-kafka-rule-action.html).
  class KafkaActionHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the Kafka header.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the Kafka header.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Describes a key pair.
  class KeyPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The public key.
    member public_key : ::String, "PublicKey"

    # The private key.
    member private_key : ::String, "PrivateKey"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " public_key="
      @public_key.inspect(io)
      io << ", private_key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Describes an action to write data to an Amazon Kinesis stream.
  class KinesisAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access to the Amazon Kinesis
    # stream.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the Amazon Kinesis stream.
    member stream_name : ::String, "streamName", required: true

    # The partition key.
    member partition_key : ::String, "partitionKey"

    define_shape_methods
  end

  # Describes an action to invoke a Lambda function.
  class LambdaAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Lambda function.
    member function_arn : ::String, "functionArn", required: true

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # A limit has been exceeded.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListActiveViolationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the thing whose active violations are listed.
    member thing_name : ::String, "thingName", ignore_serialize: true, http: {location: :query, wire: "thingName"}

    # The name of the Device Defender security profile for which violations
    # are listed.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, http: {location: :query, wire: "securityProfileName"}

    # The criteria for a behavior.
    member behavior_criteria_type : (AWS::IoT::BehaviorCriteriaType | ::String), "behaviorCriteriaType", converter: AWS::IoT::Converters::BehaviorCriteriaType, ignore_serialize: true, http: {location: :query, wire: "behaviorCriteriaType"}

    # A list of all suppressed alerts.
    member list_suppressed_alerts : ::Bool, "listSuppressedAlerts", ignore_serialize: true, http: {location: :query, wire: "listSuppressedAlerts"}

    # The verification state of the violation (detect alarm).
    member verification_state : (AWS::IoT::VerificationState | ::String), "verificationState", converter: AWS::IoT::Converters::VerificationState, ignore_serialize: true, http: {location: :query, wire: "verificationState"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListActiveViolationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of active violations.
    member active_violations : ::Array(AWS::IoT::ActiveViolation), "activeViolations"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAttachedPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The group or principal for which the policies will be listed. Valid
    # principals are CertificateArn
    # (arn:aws:iot:*region*:*accountId*:cert/*certificateId*), thingGroupArn
    # (arn:aws:iot:*region*:*accountId*:thinggroup/*groupName*) and
    # CognitoId (*region*:*id*).
    member target : ::String, "target", ignore_serialize: true, required: true, http: {location: :label, wire: "target"}

    # When true, recursively list attached policies.
    member recursive : ::Bool, "recursive", ignore_serialize: true, http: {location: :query, wire: "recursive"}

    # The token to retrieve the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of results to be returned per request.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    define_shape_methods
  end

  class ListAttachedPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policies.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    # The token to retrieve the next set of results, or ``null`` if there
    # are no more results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListAuditFindingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A filter to limit results to the audit with the specified ID. You must
    # specify either the taskId or the startTime and endTime, but not both.
    member task_id : ::String, "taskId"

    # A filter to limit results to the findings for the specified audit
    # check.
    member check_name : ::String, "checkName"

    # Information identifying the noncompliant resource.
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier"

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    # A filter to limit results to those found after the specified time. You
    # must specify either the startTime and endTime or the taskId, but not
    # both.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # A filter to limit results to those found before the specified time.
    # You must specify either the startTime and endTime or the taskId, but
    # not both.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    # Boolean flag indicating whether only the suppressed findings or the
    # unsuppressed findings should be listed. If this parameter isn't
    # provided, the response will list both suppressed and unsuppressed
    # findings.
    member list_suppressed_findings : ::Bool, "listSuppressedFindings"

    define_shape_methods
  end

  class ListAuditFindingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The findings (results) of the audit.
    member findings : ::Array(AWS::IoT::AuditFinding), "findings"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAuditMitigationActionsExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specify this filter to limit results to actions for a specific audit
    # mitigation actions task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :query, wire: "taskId"}

    # Specify this filter to limit results to those with a specific status.
    member action_status : (AWS::IoT::AuditMitigationActionsExecutionStatus | ::String), "actionStatus", converter: AWS::IoT::Converters::AuditMitigationActionsExecutionStatus, ignore_serialize: true, http: {location: :query, wire: "actionStatus"}

    # **Required.**
    # Specify this filter to limit results to those that were applied to a
    # specific audit finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :query, wire: "findingId"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListAuditMitigationActionsExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of task execution results based on the input parameters. Details
    # include the mitigation action applied, start time, and task status.
    member actions_executions : ::Array(AWS::IoT::AuditMitigationActionExecutionMetadata), "actionsExecutions"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAuditMitigationActionsTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify this filter to limit results to tasks that were applied to
    # results for a specific audit.
    member audit_task_id : ::String, "auditTaskId", ignore_serialize: true, http: {location: :query, wire: "auditTaskId"}

    # Specify this filter to limit results to tasks that were applied to a
    # specific audit finding.
    member finding_id : ::String, "findingId", ignore_serialize: true, http: {location: :query, wire: "findingId"}

    # Specify this filter to limit results to tasks that are in a specific
    # state.
    member task_status : (AWS::IoT::AuditMitigationActionsTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditMitigationActionsTaskStatus, ignore_serialize: true, http: {location: :query, wire: "taskStatus"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # Specify this filter to limit results to tasks that began on or after a
    # specific date and time.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime"}

    # **Required.**
    # Specify this filter to limit results to tasks that were completed or
    # canceled on or before a specific date and time.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime"}

    define_shape_methods
  end

  class ListAuditMitigationActionsTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of audit mitigation tasks that matched the filter
    # criteria.
    member tasks : ::Array(AWS::IoT::AuditMitigationActionsTaskMetadata), "tasks"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAuditSuppressionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member check_name : ::String, "checkName"

    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier"

    # Determines whether suppressions are listed in ascending order by
    # expiration date or not. If parameter isn't provided,
    # `ascendingOrder=true`.
    member ascending_order : ::Bool, "ascendingOrder"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListAuditSuppressionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of audit suppressions.
    member suppressions : ::Array(AWS::IoT::AuditSuppression), "suppressions"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAuditTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The beginning of the time period. Audit information is retained for a
    # limited time (90 days). Requesting a start time prior to what is
    # retained results in an "InvalidRequestException".
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime"}

    # **Required.**
    # The end of the time period.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime"}

    # A filter to limit the output to the specified type of audit: can be
    # one of "ON_DEMAND_AUDIT_TASK" or "SCHEDULED__AUDIT_TASK".
    member task_type : (AWS::IoT::AuditTaskType | ::String), "taskType", converter: AWS::IoT::Converters::AuditTaskType, ignore_serialize: true, http: {location: :query, wire: "taskType"}

    # A filter to limit the output to audits with the specified completion
    # status: can be one of "IN_PROGRESS", "COMPLETED", "FAILED", or
    # "CANCELED".
    member task_status : (AWS::IoT::AuditTaskStatus | ::String), "taskStatus", converter: AWS::IoT::Converters::AuditTaskStatus, ignore_serialize: true, http: {location: :query, wire: "taskStatus"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListAuditTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The audits that were performed during the specified time period.
    member tasks : ::Array(AWS::IoT::AuditTaskMetadata), "tasks"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListAuthorizersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # A marker used to get the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Return the list of authorizers in ascending alphabetical order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    # The status of the list authorizers request.
    member status : (AWS::IoT::AuthorizerStatus | ::String), "status", converter: AWS::IoT::Converters::AuthorizerStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListAuthorizersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizers.
    member authorizers : ::Array(AWS::IoT::AuthorizerSummary), "authorizers"

    # A marker used to get the next set of results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListBillingGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # Limit the results to billing groups whose names have the given prefix.
    member name_prefix_filter : ::String, "namePrefixFilter", ignore_serialize: true, http: {location: :query, wire: "namePrefixFilter"}

    define_shape_methods
  end

  class ListBillingGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of billing groups.
    member billing_groups : ::Array(AWS::IoT::GroupNameAndArn), "billingGroups"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # Input for the ListCACertificates operation.
  class ListCACertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Determines the order of the results.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    # The name of the provisioning template.
    member template_name : ::String, "templateName", ignore_serialize: true, http: {location: :query, wire: "templateName"}

    define_shape_methods
  end

  # The output from the ListCACertificates operation.
  class ListCACertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CA certificates registered in your Amazon Web Services account.
    member certificates : ::Array(AWS::IoT::CACertificate), "certificates"

    # The current position within the list of CA certificates.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListCertificateProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results, or `null` if there are no more
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Returns the list of certificate providers in ascending alphabetical
    # order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  class ListCertificateProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of certificate providers in your Amazon Web Services account.
    member certificate_providers : ::Array(AWS::IoT::CertificateProviderSummary), "certificateProviders"

    # The token for the next set of results, or `null` if there are no more
    # results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input to the ListCertificatesByCA operation.
  class ListCertificatesByCARequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the CA certificate. This operation will list all registered
    # device certificate that were signed by this CA certificate.
    member ca_certificate_id : ::String, "caCertificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "caCertificateId"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Specifies the order for results. If True, the results are returned in
    # ascending order, based on the creation date.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output of the ListCertificatesByCA operation.
  class ListCertificatesByCAResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The device certificates signed by the specified CA certificate.
    member certificates : ::Array(AWS::IoT::Certificate), "certificates"

    # The marker for the next set of results, or null if there are no
    # additional results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  # The input for the ListCertificates operation.
  class ListCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Specifies the order for results. If True, the results are returned in
    # ascending order, based on the creation date.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output of the ListCertificates operation.
  class ListCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The descriptions of the certificates.
    member certificates : ::Array(AWS::IoT::Certificate), "certificates"

    # The marker for the next set of results, or null if there are no
    # additional results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListCommandExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise `null` to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The namespace of the command.
    member namespace : (AWS::IoT::CommandNamespace | ::String), "namespace", converter: AWS::IoT::Converters::CommandNamespace

    # List all command executions for the device that have a particular
    # status. For example, you can filter the list to display only command
    # executions that have failed or timed out.
    member status : (AWS::IoT::CommandExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::CommandExecutionStatus

    # Specify whether to list the command executions that were created in
    # the ascending or descending order. By default, the API returns all
    # commands in the descending order based on the start time or completion
    # time of the executions, that are determined by the `startTimeFilter`
    # and `completeTimeFilter` parameters.
    member sort_order : (AWS::IoT::SortOrder | ::String), "sortOrder", converter: AWS::IoT::Converters::SortOrder

    # List all command executions that started any time before or after the
    # date and time that you specify. The date and time uses the format
    # `yyyy-MM-dd'T'HH:mm`.
    member started_time_filter : AWS::IoT::TimeFilter, "startedTimeFilter"

    # List all command executions that completed any time before or after
    # the date and time that you specify. The date and time uses the format
    # `yyyy-MM-dd'T'HH:mm`.
    member completed_time_filter : AWS::IoT::TimeFilter, "completedTimeFilter"

    # The Amazon Resource Number (ARN) of the target device. You can use
    # this information to list all command executions for a particular
    # device.
    member target_arn : ::String, "targetArn"

    # The Amazon Resource Number (ARN) of the command. You can use this
    # information to list all command executions for a particular command.
    member command_arn : ::String, "commandArn"

    define_shape_methods
  end

  class ListCommandExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of command executions.
    member command_executions : ::Array(AWS::IoT::CommandExecutionSummary), "commandExecutions"

    # The token to use to get the next set of results, or `null` if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCommandsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in this operation. By default,
    # the API returns up to a maximum of 25 results. You can override this
    # default value to return up to a maximum of 100 results for this
    # operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise `null` to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The namespace of the command. By default, the API returns all commands
    # that have been created for both `AWS-IoT` and `AWS-IoT-FleetWise`
    # namespaces. You can override this default value if you want to return
    # all commands that have been created only for a specific namespace.
    member namespace : (AWS::IoT::CommandNamespace | ::String), "namespace", converter: AWS::IoT::Converters::CommandNamespace, ignore_serialize: true, http: {location: :query, wire: "namespace"}

    # A filter that can be used to display the list of commands that have a
    # specific command parameter name.
    member command_parameter_name : ::String, "commandParameterName", ignore_serialize: true, http: {location: :query, wire: "commandParameterName"}

    # Specify whether to list the commands that you have created in the
    # ascending or descending order. By default, the API returns all
    # commands in the descending order based on the time that they were
    # created.
    member sort_order : (AWS::IoT::SortOrder | ::String), "sortOrder", converter: AWS::IoT::Converters::SortOrder, ignore_serialize: true, http: {location: :query, wire: "sortOrder"}

    define_shape_methods
  end

  class ListCommandsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of commands.
    member commands : ::Array(AWS::IoT::CommandSummary), "commands"

    # The token to use to get the next set of results, or `null` if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListCustomMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListCustomMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom metric.
    member metric_names : ::Array(::String), "metricNames"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDetectMitigationActionsExecutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, http: {location: :query, wire: "taskId"}

    # The unique identifier of the violation.
    member violation_id : ::String, "violationId", ignore_serialize: true, http: {location: :query, wire: "violationId"}

    # The name of the thing whose mitigation actions are listed.
    member thing_name : ::String, "thingName", ignore_serialize: true, http: {location: :query, wire: "thingName"}

    # A filter to limit results to those found after the specified time. You
    # must specify either the startTime and endTime or the taskId, but not
    # both.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "startTime"}

    # The end of the time period for which ML Detect mitigation actions
    # executions are returned.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, http: {location: :query, wire: "endTime"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListDetectMitigationActionsExecutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of actions executions.
    member actions_executions : ::Array(AWS::IoT::DetectMitigationActionExecution), "actionsExecutions"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDetectMitigationActionsTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # **Required.**
    # A filter to limit results to those found after the specified time. You
    # must specify either the startTime and endTime or the taskId, but not
    # both.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime"}

    # **Required.**
    # The end of the time period for which ML Detect mitigation actions
    # tasks are returned.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime"}

    define_shape_methods
  end

  class ListDetectMitigationActionsTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The collection of ML Detect mitigation tasks that matched the filter
    # criteria.
    member tasks : ::Array(AWS::IoT::DetectMitigationActionsTaskSummary), "tasks"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDimensionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to retrieve at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDimensionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of the names of the defined dimensions. Use `DescribeDimension`
    # to get details for a dimension.
    member dimension_names : ::Array(::String), "dimensionNames"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDomainConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # The type of service delivered by the endpoint.
    member service_type : (AWS::IoT::ServiceType | ::String), "serviceType", converter: AWS::IoT::Converters::ServiceType, ignore_serialize: true, http: {location: :query, wire: "serviceType"}

    define_shape_methods
  end

  class ListDomainConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain summary information about the user's
    # domain configurations.
    member domain_configurations : ::Array(AWS::IoT::DomainConfigurationSummary), "domainConfigurations"

    # The marker for the next set of results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListFleetMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise `null` to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListFleetMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of fleet metrics objects.
    member fleet_metrics : ::Array(AWS::IoT::FleetMetricNameAndArn), "fleetMetrics"

    # The token for the next set of results. Will not be returned if the
    # operation has returned all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListIndicesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to get the next set of results, or `null` if there are
    # no additional results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIndicesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The index names.
    member index_names : ::Array(::String), "indexNames"

    # The token used to get the next set of results, or `null` if there are
    # no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobExecutionsForJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # The status of the job.
    member status : (AWS::IoT::JobExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::JobExecutionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListJobExecutionsForJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of job execution summaries.
    member execution_summaries : ::Array(AWS::IoT::JobExecutionSummaryForJob), "executionSummaries"

    # The token for the next set of results, or **null** if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobExecutionsForThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing name.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # An optional filter that lets you search for jobs that have the
    # specified status.
    member status : (AWS::IoT::JobExecutionStatus | ::String), "status", converter: AWS::IoT::Converters::JobExecutionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    # The maximum number of results to be returned per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The unique identifier you assigned to this job when it was created.
    member job_id : ::String, "jobId", ignore_serialize: true, http: {location: :query, wire: "jobId"}

    define_shape_methods
  end

  class ListJobExecutionsForThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of job execution summaries.
    member execution_summaries : ::Array(AWS::IoT::JobExecutionSummaryForThing), "executionSummaries"

    # The token for the next set of results, or **null** if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in the list.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to use to return the next set of results in the list.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListJobTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of objects that contain information about the job templates.
    member job_templates : ::Array(AWS::IoT::JobTemplateSummary), "jobTemplates"

    # The token for the next set of results, or **null** if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional filter that lets you search for jobs that have the
    # specified status.
    member status : (AWS::IoT::JobStatus | ::String), "status", converter: AWS::IoT::Converters::JobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Specifies whether the job will continue to run (CONTINUOUS), or will
    # be complete after all those things specified as targets have completed
    # the job (SNAPSHOT). If continuous, the job may also be run on a thing
    # when a change is detected in a target. For example, a job will run on
    # a thing when the thing is added to a target group, even after the job
    # was completed by all things originally in the group.
    #
    # **Note:**
    #
    # We recommend that you use continuous jobs instead of snapshot jobs for
    # dynamic thing group targets. By using continuous jobs, devices that
    # join the group receive the job execution even after the job has been
    # created.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection, ignore_serialize: true, http: {location: :query, wire: "targetSelection"}

    # The maximum number of results to return per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # A filter that limits the returned jobs to those for the specified
    # group.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, http: {location: :query, wire: "thingGroupName"}

    # A filter that limits the returned jobs to those for the specified
    # group.
    member thing_group_id : ::String, "thingGroupId", ignore_serialize: true, http: {location: :query, wire: "thingGroupId"}

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of jobs.
    member jobs : ::Array(AWS::IoT::JobSummary), "jobs"

    # The token for the next set of results, or **null** if there are no
    # additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListManagedJobTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An optional parameter for template name. If specified, only the
    # versions of the managed job templates that have the specified template
    # name will be returned.
    member template_name : ::String, "templateName", ignore_serialize: true, http: {location: :query, wire: "templateName"}

    # Maximum number of entries that can be returned.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListManagedJobTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of managed job templates that are returned.
    member managed_job_templates : ::Array(AWS::IoT::ManagedJobTemplateSummary), "managedJobTemplates"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMetricValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing for which security profile metric values are
    # returned.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :query, wire: "thingName"}

    # **Required.**
    # The name of the security profile metric for which values are returned.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :query, wire: "metricName"}

    # The dimension name.
    member dimension_name : ::String, "dimensionName", ignore_serialize: true, http: {location: :query, wire: "dimensionName"}

    # The dimension value operator.
    member dimension_value_operator : (AWS::IoT::DimensionValueOperator | ::String), "dimensionValueOperator", converter: AWS::IoT::Converters::DimensionValueOperator, ignore_serialize: true, http: {location: :query, wire: "dimensionValueOperator"}

    # **Required.**
    # The start of the time period for which metric values are returned.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime"}

    # **Required.**
    # The end of the time period for which metric values are returned.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMetricValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data the thing reports for the metric during the specified time
    # period.
    member metric_datum_list : ::Array(AWS::IoT::MetricDatum), "metricDatumList"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListMitigationActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specify a value to limit the result to mitigation actions with a
    # specific action type.
    member action_type : (AWS::IoT::MitigationActionType | ::String), "actionType", converter: AWS::IoT::Converters::MitigationActionType, ignore_serialize: true, http: {location: :query, wire: "actionType"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListMitigationActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A set of actions that matched the specified filter criteria.
    member action_identifiers : ::Array(AWS::IoT::MitigationActionIdentifier), "actionIdentifiers"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListOTAUpdatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The OTA update job status.
    member ota_update_status : (AWS::IoT::OTAUpdateStatus | ::String), "otaUpdateStatus", converter: AWS::IoT::Converters::OTAUpdateStatus, ignore_serialize: true, http: {location: :query, wire: "otaUpdateStatus"}

    define_shape_methods
  end

  class ListOTAUpdatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of OTA update jobs.
    member ota_updates : ::Array(AWS::IoT::OTAUpdateSummary), "otaUpdates"

    # A token to use to get the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input to the ListOutgoingCertificates operation.
  class ListOutgoingCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Specifies the order for results. If True, the results are returned in
    # ascending order, based on the creation date.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output from the ListOutgoingCertificates operation.
  class ListOutgoingCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificates that are being transferred but not yet accepted.
    member outgoing_certificates : ::Array(AWS::IoT::OutgoingCertificate), "outgoingCertificates"

    # The marker for the next set of results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListPackageVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # The status of the package version. For more information, see [Package
    # version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    member status : (AWS::IoT::PackageVersionStatus | ::String), "status", converter: AWS::IoT::Converters::PackageVersionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPackageVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the package versions associated to the package.
    member package_version_summaries : ::Array(AWS::IoT::PackageVersionSummary), "packageVersionSummaries"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPackagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results returned at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListPackagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The software package summary.
    member package_summaries : ::Array(AWS::IoT::PackageSummary), "packageSummaries"

    # The token for the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input for the ListPolicies operation.
  class ListPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # Specifies the order for results. If true, the results are returned in
    # ascending creation order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output from the ListPolicies operation.
  class ListPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The descriptions of the policies.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    # The marker for the next set of results, or null if there are no
    # additional results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  # The input for the ListPolicyPrincipals operation.
  class ListPolicyPrincipalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-iot-policy"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # Specifies the order for results. If true, the results are returned in
    # ascending creation order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output from the ListPolicyPrincipals operation.
  class ListPolicyPrincipalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The descriptions of the principals.
    member principals : ::Array(::String), "principals"

    # The marker for the next set of results, or null if there are no
    # additional results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  # The input for the ListPolicyVersions operation.
  class ListPolicyVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    define_shape_methods
  end

  # The output from the ListPolicyVersions operation.
  class ListPolicyVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy versions.
    member policy_versions : ::Array(AWS::IoT::PolicyVersion), "policyVersions"

    define_shape_methods
  end

  # The input for the ListPrincipalPolicies operation.
  class ListPrincipalPoliciesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The principal. Valid principals are CertificateArn
    # (arn:aws:iot:*region*:*accountId*:cert/*certificateId*), thingGroupArn
    # (arn:aws:iot:*region*:*accountId*:thinggroup/*groupName*) and
    # CognitoId (*region*:*id*).
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-iot-principal"}

    # The marker for the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The result page size.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # Specifies the order for results. If true, results are returned in
    # ascending creation order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  # The output from the ListPrincipalPolicies operation.
  class ListPrincipalPoliciesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policies.
    member policies : ::Array(AWS::IoT::Policy), "policies"

    # The marker for the next set of results, or null if there are no
    # additional results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  # The input for the ListPrincipalThings operation.
  class ListPrincipalThingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The principal.
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-principal"}

    define_shape_methods
  end

  # The output from the ListPrincipalThings operation.
  class ListPrincipalThingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The things.
    member things : ::Array(::String), "things"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPrincipalThingsV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 				value from a
    # previous response; otherwise **null** to receive 				the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The principal. A principal can be an X.509 certificate or an Amazon
    # Cognito ID.
    member principal : ::String, "principal", ignore_serialize: true, required: true, http: {location: :header, wire: "x-amzn-principal"}

    # The type of the relation you want to filter in the response. If no
    # value is provided in 			this field, the response will list all things,
    # including both the 				`EXCLUSIVE_THING` and `NON_EXCLUSIVE_THING`
    # attachment 			types.
    #
    # - `EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing, exclusively. The thing will be the only thing
    #   that’s attached to the principal.
    #
    # - `NON_EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing. Multiple things can be attached to the principal.
    member thing_principal_type : (AWS::IoT::ThingPrincipalType | ::String), "thingPrincipalType", converter: AWS::IoT::Converters::ThingPrincipalType, ignore_serialize: true, http: {location: :query, wire: "thingPrincipalType"}

    define_shape_methods
  end

  class ListPrincipalThingsV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `thingPrincipalObject` that represents the principal and the
    # type of relation it has with the thing.
    member principal_thing_objects : ::Array(AWS::IoT::PrincipalThingObject), "principalThingObjects"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProvisioningTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProvisioningTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of provisioning template versions.
    member versions : ::Array(AWS::IoT::ProvisioningTemplateVersionSummary), "versions"

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListProvisioningTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListProvisioningTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of provisioning templates
    member templates : ::Array(AWS::IoT::ProvisioningTemplateSummary), "templates"

    # A token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRelatedResourcesForAuditFindingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The finding Id.
    member finding_id : ::String, "findingId", ignore_serialize: true, required: true, http: {location: :query, wire: "findingId"}

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListRelatedResourcesForAuditFindingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The related resources.
    member related_resources : ::Array(AWS::IoT::RelatedResource), "relatedResources"

    # A token that can be used to retrieve the next set of results, or
    # `null` for the first API call.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRoleAliasesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    # A marker used to get the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # Return the list of role aliases in ascending alphabetical order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  class ListRoleAliasesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role aliases.
    member role_aliases : ::Array(::String), "roleAliases"

    # A marker used to get the next set of results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListSbomValidationResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the new software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the new package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # The end result of the
    member validation_result : (AWS::IoT::SbomValidationResult | ::String), "validationResult", converter: AWS::IoT::Converters::SbomValidationResult, ignore_serialize: true, http: {location: :query, wire: "validationResult"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token that can be used to retrieve the next set of results, or null
    # if there are no additional results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListSbomValidationResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A summary of the validation results for each software bill of
    # materials attached to a software package version.
    member validation_result_summaries : ::Array(AWS::IoT::SbomValidationResultSummary), "validationResultSummaries"

    # A token that can be used to retrieve the next set of results, or null
    # if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListScheduledAuditsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time. The default is
    # 25.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListScheduledAuditsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of scheduled audits.
    member scheduled_audits : ::Array(AWS::IoT::ScheduledAuditMetadata), "scheduledAudits"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityProfilesForTargetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # If true, return child groups too.
    member recursive : ::Bool, "recursive", ignore_serialize: true, http: {location: :query, wire: "recursive"}

    # **Required.**
    # The ARN of the target (thing group) whose attached security profiles
    # you want to get.
    member security_profile_target_arn : ::String, "securityProfileTargetArn", ignore_serialize: true, required: true, http: {location: :query, wire: "securityProfileTargetArn"}

    define_shape_methods
  end

  class ListSecurityProfilesForTargetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of security profiles and their associated targets.
    member security_profile_target_mappings : ::Array(AWS::IoT::SecurityProfileTargetMapping), "securityProfileTargetMappings"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListSecurityProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A filter to limit results to the security profiles that use the
    # defined dimension. Cannot be used with `metricName`
    member dimension_name : ::String, "dimensionName", ignore_serialize: true, http: {location: :query, wire: "dimensionName"}

    # The name of the custom metric. Cannot be used with `dimensionName`.
    member metric_name : ::String, "metricName", ignore_serialize: true, http: {location: :query, wire: "metricName"}

    define_shape_methods
  end

  class ListSecurityProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of security profile identifiers (names and ARNs).
    member security_profile_identifiers : ::Array(AWS::IoT::SecurityProfileIdentifier), "securityProfileIdentifiers"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListStreamsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at a time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A token used to get the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Set to true to return the list of streams in ascending order.
    member ascending_order : ::Bool, "ascendingOrder", ignore_serialize: true, http: {location: :query, wire: "isAscendingOrder"}

    define_shape_methods
  end

  class ListStreamsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of streams.
    member streams : ::Array(AWS::IoT::StreamSummary), "streams"

    # A token used to get the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of tags assigned to the resource.
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTargetsForPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # A marker used to get the next set of results.
    member marker : ::String, "marker", ignore_serialize: true, http: {location: :query, wire: "marker"}

    # The maximum number of results to return at one time.
    member page_size : ::Int32, "pageSize", ignore_serialize: true, http: {location: :query, wire: "pageSize"}

    define_shape_methods
  end

  class ListTargetsForPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy targets.
    member targets : ::Array(::String), "targets"

    # A marker used to get the next set of results.
    member next_marker : ::String, "nextMarker"

    define_shape_methods
  end

  class ListTargetsForSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The security profile.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTargetsForSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing groups to which the security profile is attached.
    member security_profile_targets : ::Array(AWS::IoT::SecurityProfileTarget), "securityProfileTargets"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingGroupsForThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing name.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListThingGroupsForThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing groups.
    member thing_groups : ::Array(AWS::IoT::GroupNameAndArn), "thingGroups"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # A filter that limits the results to those with the specified parent
    # group.
    member parent_group : ::String, "parentGroup", ignore_serialize: true, http: {location: :query, wire: "parentGroup"}

    # A filter that limits the results to those with the specified name
    # prefix.
    member name_prefix_filter : ::String, "namePrefixFilter", ignore_serialize: true, http: {location: :query, wire: "namePrefixFilter"}

    # If true, return child groups as well.
    member recursive : ::Bool, "recursive", ignore_serialize: true, http: {location: :query, wire: "recursive"}

    define_shape_methods
  end

  class ListThingGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing groups.
    member thing_groups : ::Array(AWS::IoT::GroupNameAndArn), "thingGroups"

    # The token to use to get the next set of results. Will not be returned
    # if operation has returned all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input for the ListThingPrincipal operation.
  class ListThingPrincipalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    define_shape_methods
  end

  # The output from the ListThingPrincipals operation.
  class ListThingPrincipalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The principals associated with the thing.
    member principals : ::Array(::String), "principals"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingPrincipalsV2Request
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 				value from a
    # previous response; otherwise **null** to receive 				the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The type of the relation you want to filter in the response. If no
    # value is provided in 			this field, the response will list all
    # principals, including both the 				`EXCLUSIVE_THING` and
    # `NON_EXCLUSIVE_THING` attachment 			types.
    #
    # - `EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing, exclusively. The thing will be the only thing
    #   that’s attached to the principal.
    #
    # - `NON_EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing. Multiple things can be attached to the principal.
    member thing_principal_type : (AWS::IoT::ThingPrincipalType | ::String), "thingPrincipalType", converter: AWS::IoT::Converters::ThingPrincipalType, ignore_serialize: true, http: {location: :query, wire: "thingPrincipalType"}

    define_shape_methods
  end

  class ListThingPrincipalsV2Response
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `thingPrincipalObject` that represents the principal and the
    # type of relation it has 				with the thing.
    member thing_principal_objects : ::Array(AWS::IoT::ThingPrincipalObject), "thingPrincipalObjects"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingRegistrationTaskReportsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The id of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # **Required.**
    # The type of task report.
    member report_type : (AWS::IoT::ReportType | ::String), "reportType", converter: AWS::IoT::Converters::ReportType, ignore_serialize: true, required: true, http: {location: :query, wire: "reportType"}

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 		the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListThingRegistrationTaskReportsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Links to the task resources.
    member resource_links : ::Array(::String), "resourceLinks"

    # The type of task report.
    member report_type : (AWS::IoT::ReportType | ::String), "reportType", converter: AWS::IoT::Converters::ReportType

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingRegistrationTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The status of the bulk thing provisioning task.
    member status : (AWS::IoT::Status | ::String), "status", converter: AWS::IoT::Converters::Status, ignore_serialize: true, http: {location: :query, wire: "status"}

    define_shape_methods
  end

  class ListThingRegistrationTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of bulk thing provisioning task IDs.
    member task_ids : ::Array(::String), "taskIds"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input for the ListThingTypes operation.
  class ListThingTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, http: {location: :query, wire: "thingTypeName"}

    define_shape_methods
  end

  # The output for the ListThingTypes operation.
  class ListThingTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing types.
    member thing_types : ::Array(AWS::IoT::ThingTypeDefinition), "thingTypes"

    # The token for the next set of results. Will not be returned if
    # operation has returned all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingsInBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "billingGroupName"}

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per request.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListThingsInBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of things in the billing group.
    member things : ::Array(::String), "things"

    # The token to use to get the next set of results. Will not be returned
    # if operation has returned all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListThingsInThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing group name.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # When true, list things in this thing group and in all child groups as
    # 			well.
    member recursive : ::Bool, "recursive", ignore_serialize: true, http: {location: :query, wire: "recursive"}

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListThingsInThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The things in the specified thing group.
    member things : ::Array(::String), "things"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input for the ListThings operation.
  class ListThingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # To retrieve the next set of results, the `nextToken` 			value from a
    # previous response; otherwise **null** to receive 			the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return in this operation.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The attribute name used to search for things.
    member attribute_name : ::String, "attributeName", ignore_serialize: true, http: {location: :query, wire: "attributeName"}

    # The attribute value used to search for things.
    member attribute_value : ::String, "attributeValue", ignore_serialize: true, http: {location: :query, wire: "attributeValue"}

    # The name of the thing type used to search for things.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, http: {location: :query, wire: "thingTypeName"}

    # When `true`, the action returns the thing resources with attribute
    # values that start with the `attributeValue` provided.
    #
    # When `false`, or not present, the action returns only the thing
    # 			resources with attribute values that match the entire
    # `attributeValue` 			provided.
    member use_prefix_attribute_value : ::Bool, "usePrefixAttributeValue", ignore_serialize: true, http: {location: :query, wire: "usePrefixAttributeValue"}

    define_shape_methods
  end

  # The output from the ListThings operation.
  class ListThingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The things.
    member things : ::Array(AWS::IoT::ThingAttribute), "things"

    # The token to use to get the next set of results. Will not be returned
    # if operation has returned all results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTopicRuleDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListTopicRuleDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about a topic rule destination.
    member destination_summaries : ::Array(AWS::IoT::TopicRuleDestinationSummary), "destinationSummaries"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The input for the ListTopicRules operation.
  class ListTopicRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The topic.
    member topic : ::String, "topic", ignore_serialize: true, http: {location: :query, wire: "topic"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Specifies whether the rule is disabled.
    member rule_disabled : ::Bool, "ruleDisabled", ignore_serialize: true, http: {location: :query, wire: "ruleDisabled"}

    define_shape_methods
  end

  # The output from the ListTopicRules operation.
  class ListTopicRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rules.
    member rules : ::Array(AWS::IoT::TopicRuleListItem), "rules"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListV2LoggingLevelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of resource for which you are configuring logging. Must be
    # `DEFAULT`, `THING_GROUP`, `CLIENT_ID`, `SOURCE_IP`, or `PRINCIPAL_ID`.
    member target_type : (AWS::IoT::LogTargetType | ::String), "targetType", converter: AWS::IoT::Converters::LogTargetType, ignore_serialize: true, http: {location: :query, wire: "targetType"}

    # To retrieve the next set of results, the `nextToken` value from a
    # previous response; otherwise **null** to receive the first set of
    # results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListV2LoggingLevelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logging configuration for a target.
    member log_target_configurations : ::Array(AWS::IoT::LogTargetConfiguration), "logTargetConfigurations"

    # The token to use to get the next set of results, or **null** if there
    # are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListViolationEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start time for the alerts to be listed.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "startTime"}

    # **Required.**
    # The end time for the alerts to be listed.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, ignore_serialize: true, required: true, http: {location: :query, wire: "endTime"}

    # A filter to limit results to those alerts caused by the specified
    # thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, http: {location: :query, wire: "thingName"}

    # A filter to limit results to those alerts generated by the specified
    # security profile.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, http: {location: :query, wire: "securityProfileName"}

    # The criteria for a behavior.
    member behavior_criteria_type : (AWS::IoT::BehaviorCriteriaType | ::String), "behaviorCriteriaType", converter: AWS::IoT::Converters::BehaviorCriteriaType, ignore_serialize: true, http: {location: :query, wire: "behaviorCriteriaType"}

    # A list of all suppressed alerts.
    member list_suppressed_alerts : ::Bool, "listSuppressedAlerts", ignore_serialize: true, http: {location: :query, wire: "listSuppressedAlerts"}

    # The verification state of the violation (detect alarm).
    member verification_state : (AWS::IoT::VerificationState | ::String), "verificationState", converter: AWS::IoT::Converters::VerificationState, ignore_serialize: true, http: {location: :query, wire: "verificationState"}

    # The token for the next set of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return at one time.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListViolationEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The security profile violation alerts issued for this account during
    # the given time period, potentially filtered by security profile,
    # behavior violated, or thing (device) violating.
    member violation_events : ::Array(AWS::IoT::ViolationEvent), "violationEvents"

    # A token that can be used to retrieve the next set of results, or
    # `null` if there are no additional results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The Amazon Location rule action sends device location updates from an
  # MQTT message to an Amazon Location tracker resource.
  class LocationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role that grants permission to write to the Amazon Location
    # resource.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the tracker resource in Amazon Location in which the
    # location is updated.
    member tracker_name : ::String, "trackerName", required: true

    # **Required.**
    # The unique ID of the device providing the location data.
    member device_id : ::String, "deviceId", required: true

    # **Required.**
    # A string that evaluates to a double value that represents the latitude
    # of the device's location.
    member latitude : ::String, "latitude", required: true

    # **Required.**
    # A string that evaluates to a double value that represents the
    # longitude of the device's location.
    member longitude : ::String, "longitude", required: true

    # The time that the location data was sampled. The default value is the
    # time the MQTT message was processed.
    member timestamp : AWS::IoT::LocationTimestamp, "timestamp"

    define_shape_methods
  end

  # Describes how to interpret an application-defined timestamp value from
  # an MQTT message payload and the precision of that value.
  class LocationTimestamp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An expression that returns a long epoch time value.
    member value : ::String, "value", required: true

    # The precision of the timestamp value that results from the expression
    # described in `value`.
    #
    # Valid values: `SECONDS` | `MILLISECONDS` | `MICROSECONDS` |
    # `NANOSECONDS`. The default is `MILLISECONDS`.
    member unit : ::String, "unit"

    define_shape_methods
  end

  # Configuration for event-based logging that specifies which event types
  # to log and their logging settings. Used for account-level logging
  # overrides.
  class LogEventConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of event to log. These include event types like Connect,
    # Publish, and Disconnect.
    member event_type : ::String, "eventType", required: true

    # The logging level for the specified event type. Determines the
    # verbosity of log messages generated for this event type.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel

    # CloudWatch Log Group for event-based logging. Specifies where log
    # events should be sent. The log destination for event-based logging
    # overrides default Log Group for the specified event type and applies
    # to all resources associated with that event.
    member log_destination : ::String, "logDestination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::LogLevel, LogLevel,
    {Debug, "DEBUG", ""},
    {Info, "INFO", ""},
    {Error, "ERROR", ""},
    {Warn, "WARN", ""},
    {Disabled, "DISABLED", ""},
  )

  # A log target.
  class LogTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The target type.
    member target_type : (AWS::IoT::LogTargetType | ::String), "targetType", converter: AWS::IoT::Converters::LogTargetType, required: true

    # The target name.
    member target_name : ::String, "targetName"

    define_shape_methods
  end

  # The target configuration.
  class LogTargetConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A log target
    member log_target : AWS::IoT::LogTarget, "logTarget"

    # The logging level.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::LogTargetType, LogTargetType,
    {Default, "DEFAULT", ""},
    {ThingGroup, "THING_GROUP", ""},
    {ClientId, "CLIENT_ID", ""},
    {SourceIp, "SOURCE_IP", ""},
    {PrincipalId, "PRINCIPAL_ID", ""},
  )

  # Describes the logging options payload.
  class LoggingOptionsPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn", required: true

    # The log level.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel

    define_shape_methods
  end

  # The configuration of an ML Detect Security Profile.
  class MachineLearningDetectionConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The sensitivity of anomalous behavior evaluation. Can be `Low`,
    # `Medium`, or `High`.
    member confidence_level : (AWS::IoT::ConfidenceLevel | ::String), "confidenceLevel", converter: AWS::IoT::Converters::ConfidenceLevel, required: true

    define_shape_methods
  end

  # An optional configuration within the `SchedulingConfig` to setup a
  # recurring maintenance window with a predetermined start time and
  # duration for the rollout of a job document to all devices in a target
  # group for a job.
  class MaintenanceWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Displays the start time of the next maintenance window.
    member start_time : ::String, "startTime", required: true

    # **Required.**
    # Displays the duration of the next maintenance window.
    member duration_in_minutes : ::Int32, "durationInMinutes", required: true

    define_shape_methods
  end

  struct MalformedPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The policy documentation is not valid.
  class MalformedPolicyException < ServiceError
    json_error MalformedPolicyExceptionPayload, message: message, message_key: "message"
  end

  # An object that contains information about the managed template.
  class ManagedJobTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for a managed template.
    member template_arn : ::String, "templateArn"

    # The unique Name for a managed template.
    member template_name : ::String, "templateName"

    # The description for a managed template.
    member description : ::String, "description"

    # A list of environments that are supported with the managed job
    # template.
    member environments : ::Array(::String), "environments"

    # The version for a managed template.
    member template_version : ::String, "templateVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::MessageFormat, MessageFormat,
    {Raw, "RAW", ""},
    {Json, "JSON", ""},
  )

  # A metric.
  class MetricDatum
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The time the metric value was reported.
    member timestamp : ::Time, "timestamp", converter: AWS::JSON::EpochSecondsConverter

    # The value reported for the metric.
    member value : AWS::IoT::MetricValue, "value"

    define_shape_methods
  end

  # The dimension of a metric.
  class MetricDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the dimension.
    member dimension_name : ::String, "dimensionName", required: true

    # Defines how the `dimensionValues` of a dimension are interpreted. For
    # example, for dimension type TOPIC_FILTER, the `IN` operator, a message
    # will be counted only if its topic matches one of the topic filters.
    # With `NOT_IN` operator, a message will be counted only if it doesn't
    # match any of the topic filters. The operator is optional: if it's not
    # provided (is `null`), it will be interpreted as `IN`.
    member operator : (AWS::IoT::DimensionValueOperator | ::String), "operator", converter: AWS::IoT::Converters::DimensionValueOperator

    define_shape_methods
  end

  # The metric you want to retain. Dimensions are optional.
  class MetricToRetain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # What is measured by the behavior.
    member metric : ::String, "metric", required: true

    # The dimension of a metric. This can't be used with custom metrics.
    member metric_dimension : AWS::IoT::MetricDimension, "metricDimension"

    # The value indicates exporting metrics related to the `MetricToRetain`
    # when it's true.
    member export_metric : ::Bool, "exportMetric"

    define_shape_methods
  end

  # The value to be compared with the `metric`.
  class MetricValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # If the `comparisonOperator` calls for a numeric value, use this to
    # specify that numeric value to be compared with the `metric`.
    member count : ::Int64, "count"

    # If the `comparisonOperator` calls for a set of CIDRs, use this to
    # specify that set to be compared with the `metric`.
    member cidrs : ::Array(::String), "cidrs"

    # If the `comparisonOperator` calls for a set of ports, use this to
    # specify that set to be compared with the `metric`.
    member ports : ::Array(::Int32), "ports"

    # The numeral value of a metric.
    member number : ::Float64, "number", converter: AWS::JSON::Float64Converter

    # The numeral values of a metric.
    member numbers : ::Array(::Float64), "numbers", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The string values of a metric.
    member strings : ::Array(::String), "strings"

    define_shape_methods
  end

  # Set configurations for metrics export.
  class MetricsExportConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The MQTT topic that Device Defender Detect should publish messages to
    # for metrics export.
    member mqtt_topic : ::String, "mqttTopic", required: true

    # **Required.**
    # This role ARN has permission to publish MQTT messages, after which
    # Device Defender Detect can assume the role and publish messages on
    # your behalf.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Describes which changes should be applied as part of a mitigation
  # action.
  class MitigationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A user-friendly name for the mitigation action.
    member name : ::String, "name"

    # A unique identifier for the mitigation action.
    member id : ::String, "id"

    # The IAM role ARN used to apply this mitigation action.
    member role_arn : ::String, "roleArn"

    # The set of parameters for this mitigation action. The parameters vary,
    # depending on the kind of action you apply.
    member action_params : AWS::IoT::MitigationActionParams, "actionParams"

    define_shape_methods
  end

  # Information that identifies a mitigation action. This information is
  # returned by ListMitigationActions.
  class MitigationActionIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The friendly name of the mitigation action.
    member action_name : ::String, "actionName"

    # The IAM role ARN used to apply this mitigation action.
    member action_arn : ::String, "actionArn"

    # The date when this mitigation action was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The set of parameters for this mitigation action. You can specify only
  # one type of parameter (in other words, you can apply only one action for
  # each defined mitigation action).
  class MitigationActionParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Parameters to define a mitigation action that changes the state of the
    # device certificate to inactive.
    member update_device_certificate_params : AWS::IoT::UpdateDeviceCertificateParams, "updateDeviceCertificateParams"

    # Parameters to define a mitigation action that changes the state of the
    # CA certificate to inactive.
    member update_ca_certificate_params : AWS::IoT::UpdateCACertificateParams, "updateCACertificateParams"

    # Parameters to define a mitigation action that moves devices associated
    # with a certificate to one or more specified thing groups, typically
    # for quarantine.
    member add_things_to_thing_group_params : AWS::IoT::AddThingsToThingGroupParams, "addThingsToThingGroupParams"

    # Parameters to define a mitigation action that adds a blank policy to
    # restrict permissions.
    member replace_default_policy_version_params : AWS::IoT::ReplaceDefaultPolicyVersionParams, "replaceDefaultPolicyVersionParams"

    # Parameters to define a mitigation action that enables Amazon Web
    # Services IoT Core logging at a specified level of detail.
    member enable_io_t_logging_params : AWS::IoT::EnableIoTLoggingParams, "enableIoTLoggingParams"

    # Parameters to define a mitigation action that publishes findings to
    # Amazon Simple Notification Service (Amazon SNS. You can implement your
    # own custom actions in response to the Amazon SNS messages.
    member publish_finding_to_sns_params : AWS::IoT::PublishFindingToSnsParams, "publishFindingToSnsParams"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::MitigationActionType, MitigationActionType,
    {UpdateDeviceCertificate, "UPDATE_DEVICE_CERTIFICATE", ""},
    {UpdateCaCertificate, "UPDATE_CA_CERTIFICATE", ""},
    {AddThingsToThingGroup, "ADD_THINGS_TO_THING_GROUP", ""},
    {ReplaceDefaultPolicyVersion, "REPLACE_DEFAULT_POLICY_VERSION", ""},
    {EnableIotLogging, "ENABLE_IOT_LOGGING", ""},
    {PublishFindingToSns, "PUBLISH_FINDING_TO_SNS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::ModelStatus, ModelStatus,
    {PendingBuild, "PENDING_BUILD", ""},
    {Active, "ACTIVE", ""},
    {Expired, "EXPIRED", ""},
  )

  # The configuration to add user-defined properties to enrich MQTT 5
  # messages.
  class Mqtt5Configuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An object that represents the propagating thing attributes and the
    # connection attributes.
    member propagating_attributes : ::Array(AWS::IoT::PropagatingAttribute), "propagatingAttributes"

    define_shape_methods
  end

  # Specifies the MQTT context to use for the test authorizer request
  class MqttContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value of the `username` key in an MQTT authorization request.
    member username : ::String, "username"

    # The value of the `password` key in an MQTT authorization request.
    member password : ::Bytes, "password", converter: AWS::JSON::Base64Converter

    # The value of the `clientId` key in an MQTT authorization request.
    member client_id : ::String, "clientId"

    define_shape_methods
  end

  # Specifies MQTT Version 5.0 headers information. For more information,
  # see
  # [MQTT](https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html)
  # from Amazon Web Services IoT Core Developer Guide.
  class MqttHeaders
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An `Enum` string value that indicates whether the payload is formatted
    # as UTF-8.
    #
    # Valid values are `UNSPECIFIED_BYTES` and `UTF8_DATA`.
    #
    # For more information, see [Payload Format
    # Indicator](https://docs.oasis-open.org/mqtt/mqtt/v5.0/os/mqtt-v5.0-os.html#_Toc3901111)
    # from the MQTT Version 5.0 specification.
    #
    # Supports [substitution
    # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
    member payload_format_indicator : ::String, "payloadFormatIndicator"

    # A UTF-8 encoded string that describes the content of the publishing
    # message.
    #
    # For more information, see [Content
    # Type](https://docs.oasis-open.org/mqtt/mqtt/v5.0/os/mqtt-v5.0-os.html#_Toc3901118)
    # from the MQTT Version 5.0 specification.
    #
    # Supports [substitution
    # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
    member content_type : ::String, "contentType"

    # A UTF-8 encoded string that's used as the topic name for a response
    # message. The response topic is used to describe the topic which the
    # receiver should publish to as part of the request-response flow. The
    # topic must not contain wildcard characters.
    #
    # For more information, see [Response
    # Topic](https://docs.oasis-open.org/mqtt/mqtt/v5.0/os/mqtt-v5.0-os.html#_Toc3901114)
    # from the MQTT Version 5.0 specification.
    #
    # Supports [substitution
    # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
    member response_topic : ::String, "responseTopic"

    # The base64-encoded binary data used by the sender of the request
    # message to identify which request the response message is for when
    # it's received.
    #
    # For more information, see [Correlation
    # Data](https://docs.oasis-open.org/mqtt/mqtt/v5.0/os/mqtt-v5.0-os.html#_Toc3901115)
    # from the MQTT Version 5.0 specification.
    #
    # **Note:**
    #
    # This binary data must be based64-encoded.
    #
    # Supports [substitution
    # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
    member correlation_data : ::String, "correlationData"

    # A user-defined integer value that will persist a message at the
    # message broker for a specified amount of time to ensure that the
    # message will expire if it's no longer relevant to the subscriber. The
    # value of `messageExpiry` represents the number of seconds before it
    # expires. For more information about the limits of `messageExpiry`, see
    # [Amazon Web Services IoT Core message broker and protocol limits and
    # quotas](https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html)
    # from the Amazon Web Services Reference Guide.
    #
    # Supports [substitution
    # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
    member message_expiry : ::String, "messageExpiry"

    # An array of key-value pairs that you define in the MQTT5 header.
    member user_properties : ::Array(AWS::IoT::UserProperty), "userProperties"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::NamedShadowIndexingMode, NamedShadowIndexingMode,
    {Off, "OFF", ""},
    {On, "ON", ""},
  )

  # Information about the resource that was noncompliant with the audit
  # check.
  class NonCompliantResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the noncompliant resource.
    member resource_type : (AWS::IoT::ResourceType | ::String), "resourceType", converter: AWS::IoT::Converters::ResourceType

    # Information that identifies the noncompliant resource.
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier"

    # Other information about the noncompliant resource.
    member additional_info : ::Hash(::String, ::String), "additionalInfo"

    define_shape_methods
  end

  struct NotConfiguredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource is not configured.
  class NotConfiguredException < ServiceError
    json_error NotConfiguredExceptionPayload, message: message, message_key: "message"
  end

  # Describes a file to be associated with an OTA update.
  class OTAUpdateFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the file.
    member file_name : ::String, "fileName"

    # An integer value you can include in the job document to allow your
    # devices to identify the type of file received from the cloud.
    member file_type : ::Int32, "fileType"

    # The file version.
    member file_version : ::String, "fileVersion"

    # The location of the updated firmware.
    member file_location : AWS::IoT::FileLocation, "fileLocation"

    # The code signing method of the file.
    member code_signing : AWS::IoT::CodeSigning, "codeSigning"

    # A list of name-attribute pairs. They won't be sent to devices as a
    # part of the Job document.
    member attributes : ::Hash(::String, ::String), "attributes"

    define_shape_methods
  end

  # Information about an OTA update.
  class OTAUpdateInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OTA update ID.
    member ota_update_id : ::String, "otaUpdateId"

    # The OTA update ARN.
    member ota_update_arn : ::String, "otaUpdateArn"

    # The date when the OTA update was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the OTA update was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # A description of the OTA update.
    member description : ::String, "description"

    # The targets of the OTA update.
    member targets : ::Array(::String), "targets"

    # The protocol used to transfer the OTA update image. Valid values are
    # [HTTP], [MQTT], [HTTP, MQTT]. When both HTTP and MQTT are specified,
    # the target device can choose the protocol.
    member protocols : ::Array((AWS::IoT::Protocol | ::String)), "protocols", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::Protocol)

    # Configuration for the rollout of OTA updates.
    member aws_job_executions_rollout_config : AWS::IoT::AwsJobExecutionsRolloutConfig, "awsJobExecutionsRolloutConfig"

    # Configuration information for pre-signed URLs. Valid when `protocols`
    # contains HTTP.
    member aws_job_presigned_url_config : AWS::IoT::AwsJobPresignedUrlConfig, "awsJobPresignedUrlConfig"

    # Specifies whether the OTA update will continue to run (CONTINUOUS), or
    # will be complete after all those things specified as targets have
    # completed the OTA update (SNAPSHOT). If continuous, the OTA update may
    # also be run on a thing when a change is detected in a target. For
    # example, an OTA update will run on a thing when the thing is added to
    # a target group, even after the OTA update was completed by all things
    # originally in the group.
    member target_selection : (AWS::IoT::TargetSelection | ::String), "targetSelection", converter: AWS::IoT::Converters::TargetSelection

    # A list of files associated with the OTA update.
    member ota_update_files : ::Array(AWS::IoT::OTAUpdateFile), "otaUpdateFiles"

    # The status of the OTA update.
    member ota_update_status : (AWS::IoT::OTAUpdateStatus | ::String), "otaUpdateStatus", converter: AWS::IoT::Converters::OTAUpdateStatus

    # The IoT job ID associated with the OTA update.
    member aws_iot_job_id : ::String, "awsIotJobId"

    # The IoT job ARN associated with the OTA update.
    member aws_iot_job_arn : ::String, "awsIotJobArn"

    # Error information associated with the OTA update.
    member error_info : AWS::IoT::ErrorInfo, "errorInfo"

    # A collection of name/value pairs
    member additional_parameters : ::Hash(::String, ::String), "additionalParameters"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::OTAUpdateStatus, OTAUpdateStatus,
    {CreatePending, "CREATE_PENDING", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # An OTA update summary.
  class OTAUpdateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OTA update ID.
    member ota_update_id : ::String, "otaUpdateId"

    # The OTA update ARN.
    member ota_update_arn : ::String, "otaUpdateArn"

    # The date when the OTA update was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes an action that writes data to an Amazon OpenSearch Service
  # domain.
  class OpenSearchAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IAM role ARN that has access to OpenSearch.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The endpoint of your OpenSearch domain.
    member endpoint : ::String, "endpoint", required: true

    # **Required.**
    # The OpenSearch index where you want to store your data.
    member index : ::String, "index", required: true

    # **Required.**
    # The type of document you are storing.
    member type_ : ::String, "type", required: true

    # **Required.**
    # The unique identifier for the document you are storing.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  # A certificate that has been transferred but not yet accepted.
  class OutgoingCertificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # The certificate ID.
    member certificate_id : ::String, "certificateId"

    # The Amazon Web Services account to which the transfer was made.
    member transferred_to : ::String, "transferredTo"

    # The date the transfer was initiated.
    member transfer_date : ::Time, "transferDate", converter: AWS::JSON::EpochSecondsConverter

    # The transfer message.
    member transfer_message : ::String, "transferMessage"

    # The certificate creation date.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::OutputFormat, OutputFormat,
    {Json, "JSON", ""},
    {Cbor, "CBOR", ""},
  )

  # A summary of information about a software package.
  class PackageSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name for the target software package.
    member package_name : ::String, "packageName"

    # The name of the default package version.
    member default_version_name : ::String, "defaultVersionName"

    # The date that the package was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the package was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::PackageVersionAction, PackageVersionAction,
    {Publish, "PUBLISH", ""},
    {Deprecate, "DEPRECATE", ""},
  )

  # A specific package version artifact associated with a software package
  # version.
  class PackageVersionArtifact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member s3_location : AWS::IoT::S3Location, "s3Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::PackageVersionStatus, PackageVersionStatus,
    {Draft, "DRAFT", ""},
    {Published, "PUBLISHED", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # A summary of information about a package version.
  class PackageVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the associated software package.
    member package_name : ::String, "packageName"

    # The name of the target package version.
    member version_name : ::String, "versionName"

    # The status of the package version. For more information, see [Package
    # version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    member status : (AWS::IoT::PackageVersionStatus | ::String), "status", converter: AWS::IoT::Converters::PackageVersionStatus

    # The date that the package version was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date that the package version was last updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes the percentile and percentile value.
  class PercentPair
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The percentile.
    member percent : ::Float64, "percent", default: 0.0, converter: AWS::JSON::Float64Converter

    # The value of the percentile.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes an IoT policy.
  class Policy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy name.
    member policy_name : ::String, "policyName"

    # The policy ARN.
    member policy_arn : ::String, "policyArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::PolicyTemplateName, PolicyTemplateName,
    {BlankPolicy, "BLANK_POLICY", ""},
  )

  # Describes a policy version.
  class PolicyVersion
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy version ID.
    member version_id : ::String, "versionId"

    # Specifies whether the policy version is the default.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    # The date and time the policy was created.
    member create_date : ::Time, "createDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the version of the policy associated with the
  # resource.
  class PolicyVersionIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the policy.
    member policy_name : ::String, "policyName"

    # The ID of the version of the policy associated with the resource.
    member policy_version_id : ::String, "policyVersionId"

    define_shape_methods
  end

  # Configuration for pre-signed S3 URLs.
  class PresignedUrlConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of an IAM role that grants permission to download files from
    # the S3 bucket where the job data/updates are stored. The role must
    # also grant permission for IoT to download the files.
    #
    # **Important:**
    #
    # For information about addressing the confused deputy problem, see
    # [cross-service confused deputy
    # prevention](https://docs.aws.amazon.com/iot/latest/developerguide/cross-service-confused-deputy-prevention.html)
    # in the *Amazon Web Services IoT Core developer guide*.
    member role_arn : ::String, "roleArn"

    # How long (in seconds) pre-signed URLs are valid. Valid values are 60 -
    # 3600, the default value is 3600 seconds. Pre-signed URLs are generated
    # when Jobs receives an MQTT request for the job document.
    member expires_in_sec : ::Int64, "expiresInSec"

    define_shape_methods
  end

  # An object that represents the thing and the type of relation it has with
  # the principal.
  class PrincipalThingObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the thing.
    member thing_name : ::String, "thingName", required: true

    # The type of the relation you want to specify when you attach a
    # principal to a thing. 				The value defaults to `NON_EXCLUSIVE_THING`.
    #
    # - `EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing, exclusively. The thing will be the only thing
    #   that’s attached to the principal.
    #
    # - `NON_EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing. Multiple things can be attached to the principal.
    member thing_principal_type : (AWS::IoT::ThingPrincipalType | ::String), "thingPrincipalType", converter: AWS::IoT::Converters::ThingPrincipalType

    define_shape_methods
  end

  # An object that represents the connection attribute, thing attribute, and
  # the user property key.
  class PropagatingAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The key of the user property key-value pair.
    member user_property_key : ::String, "userPropertyKey"

    # The user-defined thing attribute that is propagating for MQTT 5
    # message enrichment.
    member thing_attribute : ::String, "thingAttribute"

    # The attribute associated with the connection between a device and
    # Amazon Web Services IoT Core.
    member connection_attribute : ::String, "connectionAttribute"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::Protocol, Protocol,
    {Mqtt, "MQTT", ""},
    {Http, "HTTP", ""},
  )

  # Structure that contains `payloadVersion` and `targetArn`.
  class ProvisioningHook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the target function.
    #
    # *Note:* Only Lambda functions are currently supported.
    member target_arn : ::String, "targetArn", required: true

    # The payload that was sent to the target function.
    #
    # *Note:* Only Lambda functions are currently supported.
    member payload_version : ::String, "payloadVersion"

    define_shape_methods
  end

  # A summary of information about a provisioning template.
  class ProvisioningTemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the provisioning template.
    member template_arn : ::String, "templateArn"

    # The name of the provisioning template.
    member template_name : ::String, "templateName"

    # The description of the provisioning template.
    member description : ::String, "description"

    # The date when the provisioning template summary was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date when the provisioning template summary was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # True if the fleet provision template is enabled, otherwise false.
    member enabled : ::Bool, "enabled"

    # The type you define in a provisioning template. You can create a
    # template with only one type. You can't change the template type after
    # its creation. The default value is `FLEET_PROVISIONING`. For more
    # information about provisioning template, see: [Provisioning
    # template](https://docs.aws.amazon.com/iot/latest/developerguide/provision-template.html).
    member type_ : (AWS::IoT::TemplateType | ::String), "type", converter: AWS::IoT::Converters::TemplateType

    define_shape_methods
  end

  # A summary of information about a fleet provision template version.
  class ProvisioningTemplateVersionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the fleet provisioning template version.
    member version_id : ::Int32, "versionId"

    # The date when the provisioning template version was created
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # True if the provisioning template version is the default version,
    # otherwise false.
    member is_default_version : ::Bool, "isDefaultVersion", default: false

    define_shape_methods
  end

  # Parameters to define a mitigation action that publishes findings to
  # Amazon SNS. You can implement your own custom actions in response to the
  # Amazon SNS messages.
  class PublishFindingToSnsParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the topic to which you want to publish the findings.
    member topic_arn : ::String, "topicArn", required: true

    define_shape_methods
  end

  # An asset property value entry containing the following information.
  class PutAssetPropertyValueEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of property values to insert that each contain timestamp,
    # quality, and value (TQV) information.
    member property_values : ::Array(AWS::IoT::AssetPropertyValue), "propertyValues", required: true

    # Optional. A unique identifier for this entry that you can define to
    # better track which message caused an error in case of failure. Accepts
    # substitution templates. Defaults to a new UUID.
    member entry_id : ::String, "entryId"

    # The ID of the IoT SiteWise asset. You must specify either a
    # `propertyAlias` or both an `aliasId` and a `propertyId`. Accepts
    # substitution templates.
    member asset_id : ::String, "assetId"

    # The ID of the asset's property. You must specify either a
    # `propertyAlias` or both an `aliasId` and a `propertyId`. Accepts
    # substitution templates.
    member property_id : ::String, "propertyId"

    # The name of the property alias associated with your asset property.
    # You must specify either a `propertyAlias` or both an `aliasId` and a
    # `propertyId`. Accepts substitution templates.
    member property_alias : ::String, "propertyAlias"

    define_shape_methods
  end

  # The input for the DynamoActionVS action that specifies the DynamoDB
  # table to which the message data will be written.
  class PutItemInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The table where the message data will be written.
    member table_name : ::String, "tableName", required: true

    define_shape_methods
  end

  class PutVerificationStateOnViolationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The violation ID.
    member violation_id : ::String, "violationId", ignore_serialize: true, required: true, http: {location: :label, wire: "violationId"}

    # **Required.**
    # The verification state of the violation.
    member verification_state : (AWS::IoT::VerificationState | ::String), "verificationState", converter: AWS::IoT::Converters::VerificationState, required: true

    # The description of the verification state of the violation (detect
    # alarm).
    member verification_state_description : ::String, "verificationStateDescription"

    define_shape_methods
  end

  class PutVerificationStateOnViolationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Allows you to define a criteria to initiate the increase in rate of
  # rollout for a job.
  class RateIncreaseCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The threshold for number of notified things that will initiate the
    # increase in rate of rollout.
    member number_of_notified_things : ::Int32, "numberOfNotifiedThings"

    # The threshold for number of succeeded things that will initiate the
    # increase in rate of rollout.
    member number_of_succeeded_things : ::Int32, "numberOfSucceededThings"

    define_shape_methods
  end

  # The input to the RegisterCACertificate operation.
  class RegisterCACertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CA certificate.
    member ca_certificate : ::String, "caCertificate", required: true

    # The private key verification certificate. If `certificateMode` is
    # `SNI_ONLY`, the `verificationCertificate` field must be empty. If
    # `certificateMode` is `DEFAULT` or not provided, the
    # `verificationCertificate` field must not be empty.
    member verification_certificate : ::String, "verificationCertificate"

    # A boolean value that specifies if the CA certificate is set to active.
    #
    # Valid values: `ACTIVE | INACTIVE`
    member set_as_active : ::Bool, "setAsActive", ignore_serialize: true, http: {location: :query, wire: "setAsActive"}

    # Allows this CA certificate to be used for auto registration of device
    # certificates.
    member allow_auto_registration : ::Bool, "allowAutoRegistration", ignore_serialize: true, http: {location: :query, wire: "allowAutoRegistration"}

    # Information about the registration configuration.
    member registration_config : AWS::IoT::RegistrationConfig, "registrationConfig"

    # Metadata which can be used to manage the CA certificate.
    #
    # **Note:**
    #
    # For URI Request parameters use format: ...key1=value1&key2=value2...
    #
    # For the CLI command-line parameter use format: &&tags
    # "key1=value1&key2=value2..."
    #
    # For the cli-input-json file use format: "tags":
    # "key1=value1&key2=value2..."
    member tags : ::Array(AWS::IoT::Tag), "tags"

    # Describes the certificate mode in which the Certificate Authority (CA)
    # will be registered. If the `verificationCertificate` field is not
    # provided, set `certificateMode` to be `SNI_ONLY`. If the
    # `verificationCertificate` field is provided, set `certificateMode` to
    # be `DEFAULT`. When `certificateMode` is not provided, it defaults to
    # `DEFAULT`. All the device certificates that are registered using this
    # CA will be registered in the same certificate mode as the CA. For more
    # information about certificate mode for device certificates, see
    # [certificate
    # mode](https://docs.aws.amazon.com/iot/latest/apireference/API_CertificateDescription.html#iot-Type-CertificateDescription-certificateMode).
    member certificate_mode : (AWS::IoT::CertificateMode | ::String), "certificateMode", converter: AWS::IoT::Converters::CertificateMode

    define_shape_methods
  end

  # The output from the RegisterCACertificateResponse operation.
  class RegisterCACertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The CA certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # The CA certificate identifier.
    member certificate_id : ::String, "certificateId"

    define_shape_methods
  end

  # The input to the RegisterCertificate operation.
  class RegisterCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem", required: true

    # The CA certificate used to sign the device certificate being
    # registered.
    member ca_certificate_pem : ::String, "caCertificatePem"

    # **Deprecated.**
    #
    # A boolean value that specifies if the certificate is set to active.
    #
    # Valid values: `ACTIVE | INACTIVE`
    member set_as_active : ::Bool, "setAsActive", ignore_serialize: true, http: {location: :query, wire: "setAsActive"}

    # The status of the register certificate request. Valid values that you
    # can use include `ACTIVE`, `INACTIVE`, and `REVOKED`.
    member status : (AWS::IoT::CertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CertificateStatus

    define_shape_methods
  end

  # The output from the RegisterCertificate operation.
  class RegisterCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # The certificate identifier.
    member certificate_id : ::String, "certificateId"

    define_shape_methods
  end

  class RegisterCertificateWithoutCARequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem", required: true

    # The status of the register certificate request.
    member status : (AWS::IoT::CertificateStatus | ::String), "status", converter: AWS::IoT::Converters::CertificateStatus

    define_shape_methods
  end

  class RegisterCertificateWithoutCAResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the registered certificate.
    member certificate_arn : ::String, "certificateArn"

    # The ID of the registered certificate. (The last part of the
    # certificate ARN contains the certificate ID.
    member certificate_id : ::String, "certificateId"

    define_shape_methods
  end

  class RegisterThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The provisioning template. See [Provisioning Devices That Have Device
    # Certificates](https://docs.aws.amazon.com/iot/latest/developerguide/provision-w-cert.html)
    # for more information.
    member template_body : ::String, "templateBody", required: true

    # The parameters for provisioning a thing. See [Provisioning
    # Templates](https://docs.aws.amazon.com/iot/latest/developerguide/provision-template.html)
    # for more information.
    member parameters : ::Hash(::String, ::String), "parameters"

    define_shape_methods
  end

  class RegisterThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The certificate data, in PEM format.
    member certificate_pem : ::String, "certificatePem"

    # ARNs for the generated resources.
    member resource_arns : ::Hash(::String, ::String), "resourceArns"

    define_shape_methods
  end

  struct RegistrationCodeValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Additional information about the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The registration code is invalid.
  class RegistrationCodeValidationException < ServiceError
    json_error RegistrationCodeValidationExceptionPayload, message: message, message_key: "message"
  end

  # The registration configuration.
  class RegistrationConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The template body.
    member template_body : ::String, "templateBody"

    # The ARN of the role.
    member role_arn : ::String, "roleArn"

    # The name of the provisioning template.
    member template_name : ::String, "templateName"

    define_shape_methods
  end

  # The input for the RejectCertificateTransfer operation.
  class RejectCertificateTransferRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # The reason the certificate transfer was rejected.
    member reject_reason : ::String, "rejectReason"

    define_shape_methods
  end

  # Information about a related resource.
  class RelatedResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource.
    member resource_type : (AWS::IoT::ResourceType | ::String), "resourceType", converter: AWS::IoT::Converters::ResourceType

    # Information that identifies the resource.
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier"

    # Other information about the resource.
    member additional_info : ::Hash(::String, ::String), "additionalInfo"

    define_shape_methods
  end

  class RemoveThingFromBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName"

    # The ARN of the billing group.
    member billing_group_arn : ::String, "billingGroupArn"

    # The name of the thing to be removed from the billing group.
    member thing_name : ::String, "thingName"

    # The ARN of the thing to be removed from the billing group.
    member thing_arn : ::String, "thingArn"

    define_shape_methods
  end

  class RemoveThingFromBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class RemoveThingFromThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The group name.
    member thing_group_name : ::String, "thingGroupName"

    # The group ARN.
    member thing_group_arn : ::String, "thingGroupArn"

    # The name of the thing to remove from the group.
    member thing_name : ::String, "thingName"

    # The ARN of the thing to remove from the group.
    member thing_arn : ::String, "thingArn"

    define_shape_methods
  end

  class RemoveThingFromThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Parameters to define a mitigation action that adds a blank policy to
  # restrict permissions.
  class ReplaceDefaultPolicyVersionParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the template to be applied. The only supported value is
    # `BLANK_POLICY`.
    member template_name : (AWS::IoT::PolicyTemplateName | ::String), "templateName", converter: AWS::IoT::Converters::PolicyTemplateName, required: true

    define_shape_methods
  end

  # The input for the ReplaceTopicRule operation.
  class ReplaceTopicRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the rule.
    member rule_name : ::String, "ruleName", ignore_serialize: true, required: true, http: {location: :label, wire: "ruleName"}

    # **Required.**
    # The rule payload.
    member topic_rule_payload : AWS::IoT::TopicRulePayload, "topicRulePayload", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ReportType, ReportType,
    {Errors, "ERRORS", ""},
    {Results, "RESULTS", ""},
  )

  # Describes an action to republish to another topic.
  class RepublishAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of the MQTT topic.
    member topic : ::String, "topic", required: true

    # The Quality of Service (QoS) level to use when republishing messages.
    # The default value is 0.
    member qos : ::Int32, "qos"

    # MQTT Version 5.0 headers information. For more information, see
    # [MQTT](https://docs.aws.amazon.com/iot/latest/developerguide/mqtt.html)
    # from the Amazon Web Services IoT Core Developer Guide.
    member headers : AWS::IoT::MqttHeaders, "headers"

    define_shape_methods
  end

  struct ResourceAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    # The ID of the resource that caused the exception.
    member resource_id : ::String, "resourceId"

    # The ARN of the resource that caused the exception.
    member resource_arn : ::String, "resourceArn"

    define_shape_methods
  end

  # The resource already exists.
  class ResourceAlreadyExistsException < ServiceError
    json_error ResourceAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # Information that identifies the noncompliant resource.
  class ResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the certificate attached to the resource.
    member device_certificate_id : ::String, "deviceCertificateId"

    # The ID of the CA certificate used to authorize the certificate.
    member ca_certificate_id : ::String, "caCertificateId"

    # The ID of the Amazon Cognito identity pool.
    member cognito_identity_pool_id : ::String, "cognitoIdentityPoolId"

    # The client ID.
    member client_id : ::String, "clientId"

    # The version of the policy associated with the resource.
    member policy_version_identifier : AWS::IoT::PolicyVersionIdentifier, "policyVersionIdentifier"

    # The account with which the resource is associated.
    member account : ::String, "account"

    # The ARN of the IAM role that has overly permissive actions.
    member iam_role_arn : ::String, "iamRoleArn"

    # The ARN of the role alias that has overly permissive actions.
    member role_alias_arn : ::String, "roleAliasArn"

    # The issuer certificate identifier.
    member issuer_certificate_identifier : AWS::IoT::IssuerCertificateIdentifier, "issuerCertificateIdentifier"

    # The ARN of the identified device certificate.
    member device_certificate_arn : ::String, "deviceCertificateArn"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified resource does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceRegistrationFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The resource registration failed.
  class ResourceRegistrationFailureException < ServiceError
    json_error ResourceRegistrationFailureExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ResourceType, ResourceType,
    {DeviceCertificate, "DEVICE_CERTIFICATE", ""},
    {CaCertificate, "CA_CERTIFICATE", ""},
    {IotPolicy, "IOT_POLICY", ""},
    {CognitoIdentityPool, "COGNITO_IDENTITY_POOL", ""},
    {ClientId, "CLIENT_ID", ""},
    {AccountSettings, "ACCOUNT_SETTINGS", ""},
    {RoleAlias, "ROLE_ALIAS", ""},
    {IamRole, "IAM_ROLE", ""},
    {IssuerCertificate, "ISSUER_CERTIFICATE", ""},
  )

  # The criteria that determines how many retries are allowed for each
  # failure type for a job.
  class RetryCriteria
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of job execution failures that can initiate a job retry.
    member failure_type : (AWS::IoT::RetryableFailureType | ::String), "failureType", converter: AWS::IoT::Converters::RetryableFailureType, required: true

    # **Required.**
    # The number of retries allowed for a failure type for the job.
    member number_of_retries : ::Int32, "numberOfRetries", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::RetryableFailureType, RetryableFailureType,
    {Failed, "FAILED", ""},
    {TimedOut, "TIMED_OUT", ""},
    {All, "ALL", ""},
  )

  # Role alias description.
  class RoleAliasDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role alias.
    member role_alias : ::String, "roleAlias"

    # The ARN of the role alias.
    member role_alias_arn : ::String, "roleAliasArn"

    # The role ARN.
    member role_arn : ::String, "roleArn"

    # The role alias owner.
    member owner : ::String, "owner"

    # The number of seconds for which the credential is valid.
    member credential_duration_seconds : ::Int32, "credentialDurationSeconds"

    # The UNIX timestamp of when the role alias was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The UNIX timestamp of when the role alias was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes an action to write data to an Amazon S3 bucket.
  class S3Action
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The Amazon S3 bucket.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The object key. For more information, see [Actions, resources, and
    # condition keys for Amazon
    # S3](https://docs.aws.amazon.com/AmazonS3/latest/dev/list_amazons3.html).
    member key : ::String, "key", required: true

    # The Amazon S3 canned ACL that controls access to the object identified
    # by the object key. For more information, see [S3 canned
    # ACLs](https://docs.aws.amazon.com/AmazonS3/latest/dev/acl-overview.html#canned-acl).
    member canned_acl : (AWS::IoT::CannedAccessControlList | ::String), "cannedAcl", converter: AWS::IoT::Converters::CannedAccessControlList

    define_shape_methods
  end

  # Describes the location of updated firmware in S3.
  class S3Destination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 bucket that contains the updated firmware.
    member bucket : ::String, "bucket"

    # The S3 prefix.
    member prefix : ::String, "prefix"

    define_shape_methods
  end

  # The S3 location.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 bucket.
    member bucket : ::String, "bucket"

    # The S3 key.
    member key : ::String, "key"

    # The S3 bucket version.
    member version : ::String, "version"

    define_shape_methods
  end

  # Describes an action to write a message to a Salesforce IoT Cloud Input
  # Stream.
  class SalesforceAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The token used to authenticate access to the Salesforce IoT Cloud
    # Input Stream. The token is available from the Salesforce IoT Cloud
    # platform after creation of the Input Stream.
    member token : ::String, "token", required: true

    # **Required.**
    # The URL exposed by the Salesforce IoT Cloud Input Stream. The URL is
    # available from the Salesforce IoT Cloud platform after creation of the
    # Input Stream.
    member url : ::String, "url", required: true

    define_shape_methods
  end

  # A specific software bill of matrerials associated with a software
  # package version.
  class Sbom
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member s3_location : AWS::IoT::S3Location, "s3Location"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::SbomValidationErrorCode, SbomValidationErrorCode,
    {IncompatibleFormat, "INCOMPATIBLE_FORMAT", ""},
    {FileSizeLimitExceeded, "FILE_SIZE_LIMIT_EXCEEDED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::SbomValidationResult, SbomValidationResult,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # A summary of the validation results for a specific software bill of
  # materials (SBOM) attached to a software package version.
  class SbomValidationResultSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the SBOM file.
    member file_name : ::String, "fileName"

    # The end result of the SBOM validation.
    member validation_result : (AWS::IoT::SbomValidationResult | ::String), "validationResult", converter: AWS::IoT::Converters::SbomValidationResult

    # The `errorCode` representing the validation failure error if the SBOM
    # validation failed.
    member error_code : (AWS::IoT::SbomValidationErrorCode | ::String), "errorCode", converter: AWS::IoT::Converters::SbomValidationErrorCode

    # The `errorMessage` representing the validation failure error if the
    # SBOM validation failed.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::SbomValidationStatus, SbomValidationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Information about the scheduled audit.
  class ScheduledAuditMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the scheduled audit.
    member scheduled_audit_name : ::String, "scheduledAuditName"

    # The ARN of the scheduled audit.
    member scheduled_audit_arn : ::String, "scheduledAuditArn"

    # How often the scheduled audit occurs.
    member frequency : (AWS::IoT::AuditFrequency | ::String), "frequency", converter: AWS::IoT::Converters::AuditFrequency

    # The day of the month on which the scheduled audit is run (if the
    # `frequency` is "MONTHLY"). If days 29-31 are specified, and the month
    # does not have that many days, the audit takes place on the "LAST" day
    # of the month.
    member day_of_month : ::String, "dayOfMonth"

    # The day of the week on which the scheduled audit is run (if the
    # `frequency` is "WEEKLY" or "BIWEEKLY").
    member day_of_week : (AWS::IoT::DayOfWeek | ::String), "dayOfWeek", converter: AWS::IoT::Converters::DayOfWeek

    define_shape_methods
  end

  # Displays the next seven maintenance window occurrences and their start
  # times.
  class ScheduledJobRollout
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Displays the start times of the next seven maintenance window
    # occurrences.
    member start_time : ::String, "startTime"

    define_shape_methods
  end

  # Specifies the date and time that a job will begin the rollout of the job
  # document to all devices in the target group. Additionally, you can
  # specify the end behavior for each job execution when it reaches the
  # scheduled end time.
  class SchedulingConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The time a job will begin rollout of the job document to all devices
    # in the target group for a job. The `startTime` can be scheduled up to
    # a year in advance and must be scheduled a minimum of thirty minutes
    # from the current time. The date and time format for the `startTime` is
    # YYYY-MM-DD for the date and HH:MM for the time.
    #
    # For more information on the syntax for `startTime` when using an API
    # command or the Command Line Interface, see
    # [Timestamp](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp).
    member start_time : ::String, "startTime"

    # The time a job will stop rollout of the job document to all devices in
    # the target group for a job. The `endTime` must take place no later
    # than two years from the current time and be scheduled a minimum of
    # thirty minutes from the current time. The minimum duration between
    # `startTime` and `endTime` is thirty minutes. The maximum duration
    # between `startTime` and `endTime` is two years. The date and time
    # format for the `endTime` is YYYY-MM-DD for the date and HH:MM for the
    # time.
    #
    # For more information on the syntax for `endTime` when using an API
    # command or the Command Line Interface, see
    # [Timestamp](https://docs.aws.amazon.com/cli/latest/userguide/cli-usage-parameters-types.html#parameter-type-timestamp).
    member end_time : ::String, "endTime"

    # Specifies the end behavior for all job executions after a job reaches
    # the selected `endTime`. If `endTime` is not selected when creating the
    # job, then `endBehavior` does not apply.
    member end_behavior : (AWS::IoT::JobEndBehavior | ::String), "endBehavior", converter: AWS::IoT::Converters::JobEndBehavior

    # An optional configuration within the `SchedulingConfig` to setup a
    # recurring maintenance window with a predetermined start time and
    # duration for the rollout of a job document to all devices in a target
    # group for a job.
    member maintenance_windows : ::Array(AWS::IoT::MaintenanceWindow), "maintenanceWindows"

    define_shape_methods
  end

  class SearchIndexRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The search index name.
    member index_name : ::String, "indexName"

    # **Required.**
    # The search query string. For more information about the search query
    # syntax, see [Query
    # syntax](https://docs.aws.amazon.com/iot/latest/developerguide/query-syntax.html).
    member query_string : ::String, "queryString", required: true

    # The token used to get the next set of results, or `null` if there are
    # no additional results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page at one time. This
    # maximum number cannot exceed 100. The response might contain fewer
    # results but will never contain more. You can use
    # [`nextToken`](https://docs.aws.amazon.com/iot/latest/apireference/API_SearchIndex.html#iot-SearchIndex-request-nextToken)
    # to retrieve the next set of results until `nextToken` returns `NULL`.
    member max_results : ::Int32, "maxResults"

    # The query version.
    member query_version : ::String, "queryVersion"

    define_shape_methods
  end

  class SearchIndexResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token used to get the next set of results, or `null` if there are
    # no additional results.
    member next_token : ::String, "nextToken"

    # The things that match the search query.
    member things : ::Array(AWS::IoT::ThingDocument), "things"

    # The thing groups that match the search query.
    member thing_groups : ::Array(AWS::IoT::ThingGroupDocument), "thingGroups"

    define_shape_methods
  end

  # Identifying information for a Device Defender security profile.
  class SecurityProfileIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name you've given to the security profile.
    member name : ::String, "name", required: true

    # **Required.**
    # The ARN of the security profile.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # A target to which an alert is sent when a security profile behavior is
  # violated.
  class SecurityProfileTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the security profile.
    member arn : ::String, "arn", required: true

    define_shape_methods
  end

  # Information about a security profile and the target associated with it.
  class SecurityProfileTargetMapping
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information that identifies the security profile.
    member security_profile_identifier : AWS::IoT::SecurityProfileIdentifier, "securityProfileIdentifier"

    # Information about the target (thing group) associated with the
    # security profile.
    member target : AWS::IoT::SecurityProfileTarget, "target"

    define_shape_methods
  end

  # The server certificate configuration.
  class ServerCertificateConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A Boolean value that indicates whether Online Certificate Status
    # Protocol (OCSP) server certificate check is enabled or not.
    #
    # For more information, see [Server certificate configuration for OCSP
    # stapling](https://docs.aws.amazon.com/iot/latest/developerguide/iot-custom-endpoints-cert-config.html)
    # from Amazon Web Services IoT Core Developer Guide.
    member enable_ocsp_check : ::Bool, "enableOCSPCheck"

    # The Amazon Resource Name (ARN) for a Lambda function that acts as a
    # Request for Comments (RFC) 6960-compliant Online Certificate Status
    # Protocol (OCSP) responder, supporting basic OCSP responses. The Lambda
    # function accepts a base64-encoding of the OCSP request in the
    # Distinguished Encoding Rules (DER) format. The Lambda function's
    # response is also a base64-encoded OCSP response in the DER format. The
    # response size must not exceed 4 kilobytes (KiB). The Lambda function
    # must be in the same Amazon Web Services account and region as the
    # domain configuration. For more information, see [Configuring server
    # certificate OCSP for private endpoints in Amazon Web Services IoT
    # Core](https://docs.aws.amazon.com/iot/latest/developerguide/iot-custom-endpoints-cert-config.html#iot-custom-endpoints-cert-config-ocsp-private-endpoint.html)
    # from the Amazon Web Services IoT Core developer guide.
    member ocsp_lambda_arn : ::String, "ocspLambdaArn"

    # The Amazon Resource Name (ARN) for an X.509 certificate stored in
    # Amazon Web Services Certificate Manager (ACM). If provided, Amazon Web
    # Services IoT Core will use this certificate to validate the signature
    # of the received OCSP response. The OCSP responder must sign responses
    # using either this authorized responder certificate or the issuing
    # certificate, depending on whether the ARN is provided or not. The
    # certificate must be in the same Amazon Web Services account and region
    # as the domain configuration.
    member ocsp_authorized_responder_arn : ::String, "ocspAuthorizedResponderArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ServerCertificateStatus, ServerCertificateStatus,
    {Invalid, "INVALID", ""},
    {Valid, "VALID", ""},
  )

  # An object that contains information about a server certificate.
  class ServerCertificateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the server certificate.
    member server_certificate_arn : ::String, "serverCertificateArn"

    # The status of the server certificate.
    member server_certificate_status : (AWS::IoT::ServerCertificateStatus | ::String), "serverCertificateStatus", converter: AWS::IoT::Converters::ServerCertificateStatus

    # Details that explain the status of the server certificate.
    member server_certificate_status_detail : ::String, "serverCertificateStatusDetail"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ServiceType, ServiceType,
    {Data, "DATA", ""},
    {CredentialProvider, "CREDENTIAL_PROVIDER", ""},
    {Jobs, "JOBS", ""},
  )

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The service is temporarily unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "message"
  end

  class SetDefaultAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorizer name.
    member authorizer_name : ::String, "authorizerName", required: true

    define_shape_methods
  end

  class SetDefaultAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer name.
    member authorizer_name : ::String, "authorizerName"

    # The authorizer ARN.
    member authorizer_arn : ::String, "authorizerArn"

    define_shape_methods
  end

  # The input for the SetDefaultPolicyVersion operation.
  class SetDefaultPolicyVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The policy name.
    member policy_name : ::String, "policyName", ignore_serialize: true, required: true, http: {location: :label, wire: "policyName"}

    # **Required.**
    # The policy version ID.
    member policy_version_id : ::String, "policyVersionId", ignore_serialize: true, required: true, http: {location: :label, wire: "policyVersionId"}

    define_shape_methods
  end

  # The input for the SetLoggingOptions operation.
  class SetLoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logging options payload.
    member logging_options_payload : AWS::IoT::LoggingOptionsPayload, "loggingOptionsPayload", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class SetV2LoggingLevelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The log target.
    member log_target : AWS::IoT::LogTarget, "logTarget", required: true

    # **Required.**
    # The log level.
    member log_level : (AWS::IoT::LogLevel | ::String), "logLevel", converter: AWS::IoT::Converters::LogLevel, required: true

    define_shape_methods
  end

  class SetV2LoggingOptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ARN of the role that allows IoT to write to Cloudwatch logs.
    member role_arn : ::String, "roleArn"

    # The default logging level.
    member default_log_level : (AWS::IoT::LogLevel | ::String), "defaultLogLevel", converter: AWS::IoT::Converters::LogLevel

    # If true all logs are disabled. The default is false.
    member disable_all_logs : ::Bool, "disableAllLogs"

    # The list of event configurations that override account-level logging.
    member event_configurations : ::Array(AWS::IoT::LogEventConfiguration), "eventConfigurations"

    define_shape_methods
  end

  # For more information, see [Signature Version 4 signing
  # process](https://docs.aws.amazon.com/general/latest/gr/signature-version-4.html).
  class SigV4Authorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The signing region.
    member signing_region : ::String, "signingRegion", required: true

    # **Required.**
    # The service name to use while signing with Sig V4.
    member service_name : ::String, "serviceName", required: true

    # **Required.**
    # The ARN of the signing role.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  # Describes the code-signing profile.
  class SigningProfileParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Certificate ARN.
    member certificate_arn : ::String, "certificateArn"

    # The hardware platform of your device.
    member platform : ::String, "platform"

    # The location of the code-signing certificate on your device.
    member certificate_path_on_device : ::String, "certificatePathOnDevice"

    define_shape_methods
  end

  # Describes an action to publish to an Amazon SNS topic.
  class SnsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the SNS topic.
    member target_arn : ::String, "targetArn", required: true

    # **Required.**
    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn", required: true

    # (Optional) The message format of the message to publish. Accepted
    # values are "JSON" and "RAW". The default value of the attribute is
    # "RAW". SNS uses this setting to determine if the payload should be
    # parsed and relevant platform-specific bits of the payload should be
    # extracted. To read more about SNS message formats, see
    # [https://docs.aws.amazon.com/sns/latest/dg/json-formats.html](https://docs.aws.amazon.com/sns/latest/dg/json-formats.html)
    # refer to their official documentation.
    member message_format : (AWS::IoT::MessageFormat | ::String), "messageFormat", converter: AWS::IoT::Converters::MessageFormat

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  struct SqlParseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The Rule-SQL expression can't be parsed correctly.
  class SqlParseException < ServiceError
    json_error SqlParseExceptionPayload, message: message, message_key: "message"
  end

  # Describes an action to publish data to an Amazon SQS queue.
  class SqsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IAM role that grants access.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The URL of the Amazon SQS queue.
    member queue_url : ::String, "queueUrl", required: true

    # Specifies whether to use Base64 encoding.
    member use_base64 : ::Bool, "useBase64"

    define_shape_methods
  end

  class StartAuditMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the task. You can use this identifier to check
    # the status of the task or to cancel it.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # **Required.**
    # Specifies the audit findings to which the mitigation actions are
    # applied. You can apply them to a type of audit check, to all findings
    # from an audit, or to a specific set of findings.
    member target : AWS::IoT::AuditMitigationActionsTaskTarget, "target", required: true

    # **Required.**
    # For an audit check, specifies which mitigation actions to apply. Those
    # actions must be defined in your Amazon Web Services accounts.
    member audit_check_to_actions_mapping : ::Hash(::String, ::Array(::String)), "auditCheckToActionsMapping", required: true

    # **Required.**
    # Each audit mitigation task must have a unique client request token. If
    # you try to start a new task with the same token as a task that already
    # exists, an exception occurs. If you omit this value, a unique client
    # request token is generated automatically.
    member client_request_token : ::String, "clientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartAuditMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the audit mitigation task. This matches the
    # `taskId` that you specified in the request.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  class StartDetectMitigationActionsTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    # **Required.**
    # Specifies the ML Detect findings to which the mitigation actions are
    # applied.
    member target : AWS::IoT::DetectMitigationActionsTaskTarget, "target", required: true

    # **Required.**
    # The actions to be performed when a device has unexpected behavior.
    member actions : ::Array(::String), "actions", required: true

    # Specifies the time period of which violation events occurred between.
    member violation_event_occurrence_range : AWS::IoT::ViolationEventOccurrenceRange, "violationEventOccurrenceRange"

    # Specifies to list only active violations.
    member include_only_active_violations : ::Bool, "includeOnlyActiveViolations"

    # Specifies to include suppressed alerts.
    member include_suppressed_alerts : ::Bool, "includeSuppressedAlerts"

    # **Required.**
    # Each mitigation action task must have a unique client request token.
    # If you try to create a new task with the same token as a task that
    # already exists, an exception occurs. If you omit this value, Amazon
    # Web Services SDKs will automatically generate a unique client request.
    member client_request_token : ::String, "clientRequestToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_request_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartDetectMitigationActionsTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  class StartOnDemandAuditTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Which checks are performed during the audit. The checks you specify
    # must be enabled for your account or an exception occurs. Use
    # `DescribeAccountAuditConfiguration` to see the list of all checks,
    # including those that are enabled or `UpdateAccountAuditConfiguration`
    # to select which checks are enabled.
    member target_check_names : ::Array(::String), "targetCheckNames", required: true

    define_shape_methods
  end

  class StartOnDemandAuditTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the on-demand audit you started.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  # Information required to start a signing job.
  class StartSigningJobParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Describes the code-signing profile.
    member signing_profile_parameter : AWS::IoT::SigningProfileParameter, "signingProfileParameter"

    # The code-signing profile name.
    member signing_profile_name : ::String, "signingProfileName"

    # The location to write the code-signed file.
    member destination : AWS::IoT::Destination, "destination"

    define_shape_methods
  end

  class StartThingRegistrationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The provisioning template.
    member template_body : ::String, "templateBody", required: true

    # **Required.**
    # The S3 bucket that contains the input file.
    member input_file_bucket : ::String, "inputFileBucket", required: true

    # **Required.**
    # The name of input file within the S3 bucket. This file contains a
    # newline delimited 			JSON file. Each line contains the parameter
    # values to provision one device 			(thing).
    member input_file_key : ::String, "inputFileKey", required: true

    # **Required.**
    # The IAM role ARN that grants permission the input file.
    member role_arn : ::String, "roleArn", required: true

    define_shape_methods
  end

  class StartThingRegistrationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The bulk thing provisioning task ID.
    member task_id : ::String, "taskId"

    define_shape_methods
  end

  # A statistical ranking (percentile) that indicates a threshold value by
  # which a behavior is determined to be in compliance or in violation of
  # the behavior.
  class StatisticalThreshold
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The percentile that resolves to a threshold value by which compliance
    # with a behavior is determined. Metrics are collected over the
    # specified period (`durationSeconds`) from all reporting devices in
    # your account and statistical ranks are calculated. Then, the
    # measurements from a device are collected over the same period. If the
    # accumulated measurements from the device fall above or below
    # (`comparisonOperator`) the value associated with the percentile
    # specified, then the device is considered to be in compliance with the
    # behavior, otherwise a violation occurs.
    member statistic : ::String, "statistic"

    define_shape_methods
  end

  # A map of key-value pairs for all supported statistics. For issues with
  # missing or unexpected values for this API, consult [Fleet indexing
  # troubleshooting
  # guide](https://docs.aws.amazon.com/iot/latest/developerguide/fleet-indexing-troubleshooting.html).
  class Statistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The count of things that match the query string criteria and contain a
    # valid aggregation field value.
    member count : ::Int32, "count", default: 0

    # The average of the aggregated field values.
    member average : ::Float64, "average", converter: AWS::JSON::Float64Converter

    # The sum of the aggregated field values.
    member sum : ::Float64, "sum", converter: AWS::JSON::Float64Converter

    # The minimum aggregated field value.
    member minimum : ::Float64, "minimum", converter: AWS::JSON::Float64Converter

    # The maximum aggregated field value.
    member maximum : ::Float64, "maximum", converter: AWS::JSON::Float64Converter

    # The sum of the squares of the aggregated field values.
    member sum_of_squares : ::Float64, "sumOfSquares", converter: AWS::JSON::Float64Converter

    # The variance of the aggregated field values.
    member variance : ::Float64, "variance", converter: AWS::JSON::Float64Converter

    # The standard deviation of the aggregated field values.
    member std_deviation : ::Float64, "stdDeviation", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::Status, Status,
    {InProgress, "InProgress", ""},
    {Completed, "Completed", ""},
    {Failed, "Failed", ""},
    {Cancelled, "Cancelled", ""},
    {Cancelling, "Cancelling", ""},
  )

  # Provide additional context about the status of a command execution using
  # a reason code and description.
  class StatusReason
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A code that provides additional context for the command execution
    # status.
    member reason_code : ::String, "reasonCode", required: true

    # A literal string for devices to optionally provide additional
    # information about the reason code for a command execution status.
    member reason_description : ::String, "reasonDescription"

    define_shape_methods
  end

  # Starts execution of a Step Functions state machine.
  class StepFunctionsAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Step Functions state machine whose execution will be
    # started.
    member state_machine_name : ::String, "stateMachineName", required: true

    # **Required.**
    # The ARN of the role that grants IoT permission to start execution of a
    # state machine ("Action":"states:StartExecution").
    member role_arn : ::String, "roleArn", required: true

    # (Optional) A name will be given to the state machine execution
    # consisting of this prefix followed by a UUID. Step Functions
    # automatically creates a unique name for each state machine execution
    # if one is not provided.
    member execution_name_prefix : ::String, "executionNamePrefix"

    define_shape_methods
  end

  class StopThingRegistrationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bulk thing provisioning task ID.
    member task_id : ::String, "taskId", ignore_serialize: true, required: true, http: {location: :label, wire: "taskId"}

    define_shape_methods
  end

  class StopThingRegistrationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a group of files that can be streamed.
  class Stream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The stream ID.
    member stream_id : ::String, "streamId"

    # The ID of a file associated with a stream.
    member file_id : ::Int32, "fileId"

    define_shape_methods
  end

  # Represents a file to stream.
  class StreamFile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The file ID.
    member file_id : ::Int32, "fileId"

    # The location of the file in S3.
    member s3_location : AWS::IoT::S3Location, "s3Location"

    define_shape_methods
  end

  # Information about a stream.
  class StreamInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stream ID.
    member stream_id : ::String, "streamId"

    # The stream ARN.
    member stream_arn : ::String, "streamArn"

    # The stream version.
    member stream_version : ::Int32, "streamVersion"

    # The description of the stream.
    member description : ::String, "description"

    # The files to stream.
    member files : ::Array(AWS::IoT::StreamFile), "files"

    # The date when the stream was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date when the stream was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An IAM role IoT assumes to access your S3 files.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # A summary of a stream.
  class StreamSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stream ID.
    member stream_id : ::String, "streamId"

    # The stream ARN.
    member stream_arn : ::String, "streamArn"

    # The stream version.
    member stream_version : ::Int32, "streamVersion"

    # A description of the stream.
    member description : ::String, "description"

    define_shape_methods
  end

  # A set of key/value pairs that are used to manage the resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag's key.
    member key : ::String, "Key", required: true

    # The tag's value.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The new or modified tags for the resource.
    member tags : ::Array(AWS::IoT::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::TargetFieldOrder, TargetFieldOrder,
    {LatLon, "LatLon", ""},
    {LonLat, "LonLat", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::IoT::TargetSelection, TargetSelection,
    {Continuous, "CONTINUOUS", ""},
    {Snapshot, "SNAPSHOT", ""},
  )

  struct TaskAlreadyExistsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # This exception occurs if you attempt to start a task with the same
  # task-id as an existing task but with a different clientRequestToken.
  class TaskAlreadyExistsException < ServiceError
    json_error TaskAlreadyExistsExceptionPayload, message: message, message_key: "message"
  end

  # Statistics for the checks performed during the audit.
  class TaskStatistics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of checks in this audit.
    member total_checks : ::Int32, "totalChecks"

    # The number of checks in progress.
    member in_progress_checks : ::Int32, "inProgressChecks"

    # The number of checks waiting for data collection.
    member waiting_for_data_collection_checks : ::Int32, "waitingForDataCollectionChecks"

    # The number of checks that found compliant resources.
    member compliant_checks : ::Int32, "compliantChecks"

    # The number of checks that found noncompliant resources.
    member non_compliant_checks : ::Int32, "nonCompliantChecks"

    # The number of checks.
    member failed_checks : ::Int32, "failedChecks"

    # The number of checks that did not run because the audit was canceled.
    member canceled_checks : ::Int32, "canceledChecks"

    define_shape_methods
  end

  # Provides summary counts of how many tasks for findings are in a
  # particular state. This information is included in the response from
  # DescribeAuditMitigationActionsTask.
  class TaskStatisticsForAuditCheck
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of findings to which a task is being applied.
    member total_findings_count : ::Int64, "totalFindingsCount"

    # The number of findings for which at least one of the actions failed
    # when applied.
    member failed_findings_count : ::Int64, "failedFindingsCount"

    # The number of findings for which all mitigation actions succeeded when
    # applied.
    member succeeded_findings_count : ::Int64, "succeededFindingsCount"

    # The number of findings skipped because of filter conditions provided
    # in the parameters to the command.
    member skipped_findings_count : ::Int64, "skippedFindingsCount"

    # The number of findings to which the mitigation action task was
    # canceled when applied.
    member canceled_findings_count : ::Int64, "canceledFindingsCount"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::TemplateType, TemplateType,
    {FleetProvisioning, "FLEET_PROVISIONING", ""},
    {Jitp, "JITP", ""},
  )

  # Performs an aggregation that will return a list of buckets. The list of
  # buckets is a ranked list of the number of occurrences of an aggregation
  # field value.
  class TermsAggregation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of buckets to return in the response. Default to 10.
    member max_buckets : ::Int32, "maxBuckets"

    define_shape_methods
  end

  class TestAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The principal. Valid principals are CertificateArn
    # (arn:aws:iot:*region*:*accountId*:cert/*certificateId*) and CognitoId
    # (*region*:*id*).
    member principal : ::String, "principal"

    # The Cognito identity pool ID.
    member cognito_identity_pool_id : ::String, "cognitoIdentityPoolId"

    # **Required.**
    # A list of authorization info objects. Simulating authorization will
    # create a response for each `authInfo` object in the list.
    member auth_infos : ::Array(AWS::IoT::AuthInfo), "authInfos", required: true

    # The MQTT client ID.
    member client_id : ::String, "clientId", ignore_serialize: true, http: {location: :query, wire: "clientId"}

    # When testing custom authorization, the policies specified here are
    # treated as if they are attached to the principal being authorized.
    member policy_names_to_add : ::Array(::String), "policyNamesToAdd"

    # When testing custom authorization, the policies specified here are
    # treated as if they are not attached to the principal being authorized.
    member policy_names_to_skip : ::Array(::String), "policyNamesToSkip"

    define_shape_methods
  end

  class TestAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authentication results.
    member auth_results : ::Array(AWS::IoT::AuthResult), "authResults"

    define_shape_methods
  end

  class TestInvokeAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The custom authorizer name.
    member authorizer_name : ::String, "authorizerName", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerName"}

    # The token returned by your custom authentication service.
    member token : ::String, "token"

    # The signature made with the token and your custom authentication
    # service's private key. This value must be Base-64-encoded.
    member token_signature : ::String, "tokenSignature"

    # Specifies a test HTTP authorization request.
    member http_context : AWS::IoT::HttpContext, "httpContext"

    # Specifies a test MQTT authorization request.
    member mqtt_context : AWS::IoT::MqttContext, "mqttContext"

    # Specifies a test TLS authorization request.
    member tls_context : AWS::IoT::TlsContext, "tlsContext"

    define_shape_methods
  end

  class TestInvokeAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if the token is authenticated, otherwise false.
    member is_authenticated : ::Bool, "isAuthenticated"

    # The principal ID.
    member principal_id : ::String, "principalId"

    # IAM policy documents.
    member policy_documents : ::Array(::String), "policyDocuments"

    # The number of seconds after which the temporary credentials are
    # refreshed.
    member refresh_after_in_seconds : ::Int32, "refreshAfterInSeconds"

    # The number of seconds after which the connection is terminated.
    member disconnect_after_in_seconds : ::Int32, "disconnectAfterInSeconds"

    define_shape_methods
  end

  # The properties of the thing, including thing name, thing type name, and
  # a list of thing 			attributes.
  class ThingAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the thing.
    member thing_name : ::String, "thingName"

    # The name of the thing type, if the thing has been associated with a
    # type.
    member thing_type_name : ::String, "thingTypeName"

    # The thing ARN.
    member thing_arn : ::String, "thingArn"

    # A list of thing attributes which are name-value pairs.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The version of the thing record in the registry.
    member version : ::Int64, "version", default: 0_i64

    define_shape_methods
  end

  # The connectivity status of the thing.
  class ThingConnectivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if the thing is connected to the Amazon Web Services IoT Core
    # service; false if it is not connected.
    member connected : ::Bool, "connected"

    # The epoch time (in milliseconds) when the thing last connected or
    # disconnected.
    member timestamp : ::Int64, "timestamp"

    # The reason that the client is disconnected.
    member disconnect_reason : ::String, "disconnectReason"

    # The keep-alive interval in seconds that the client specified when
    # establishing the connection.
    member keep_alive_duration : ::Int32, "keepAliveDuration"

    # Indicates whether the client is using a clean session. Returns `true`
    # for clean sessions.
    member clean_session : ::Bool, "cleanSession"

    # The session expiry interval in seconds for the MQTT client connection.
    # This value indicates how long the session will remain active after the
    # client disconnects.
    member session_expiry : ::Int64, "sessionExpiry"

    # The unique identifier of the MQTT client.
    member client_id : ::String, "clientId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ThingConnectivityIndexingMode, ThingConnectivityIndexingMode,
    {Off, "OFF", ""},
    {Status, "STATUS", ""},
  )

  # The thing search index document.
  class ThingDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing name.
    member thing_name : ::String, "thingName"

    # The thing ID.
    member thing_id : ::String, "thingId"

    # The thing type name.
    member thing_type_name : ::String, "thingTypeName"

    # Thing group and billing group names.
    member thing_group_names : ::Array(::String), "thingGroupNames"

    # The attributes.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The unnamed shadow and named shadow.
    #
    # For more information about shadows, see [IoT Device Shadow
    # service.](https://docs.aws.amazon.com/iot/latest/developerguide/iot-device-shadows.html)
    member shadow : ::String, "shadow"

    # Contains Device Defender data.
    #
    # For more information about Device Defender, see [Device
    # Defender](https://docs.aws.amazon.com/iot/latest/developerguide/device-defender.html).
    member device_defender : ::String, "deviceDefender"

    # Indicates whether the thing is connected to the Amazon Web Services
    # IoT Core service.
    member connectivity : AWS::IoT::ThingConnectivity, "connectivity"

    define_shape_methods
  end

  # The thing group search index document.
  class ThingGroupDocument
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The thing group name.
    member thing_group_name : ::String, "thingGroupName"

    # The thing group ID.
    member thing_group_id : ::String, "thingGroupId"

    # The thing group description.
    member thing_group_description : ::String, "thingGroupDescription"

    # The thing group attributes.
    member attributes : ::Hash(::String, ::String), "attributes"

    # Parent group names.
    member parent_group_names : ::Array(::String), "parentGroupNames"

    define_shape_methods
  end

  # Thing group indexing configuration.
  class ThingGroupIndexingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Thing group indexing mode.
    member thing_group_indexing_mode : (AWS::IoT::ThingGroupIndexingMode | ::String), "thingGroupIndexingMode", converter: AWS::IoT::Converters::ThingGroupIndexingMode, required: true

    # Contains fields that are indexed and whose types are already known by
    # the Fleet Indexing service. This is an optional field. For more
    # information, see [Managed
    # fields](https://docs.aws.amazon.com/iot/latest/developerguide/managing-fleet-index.html#managed-field)
    # in the *Amazon Web Services IoT Core Developer Guide*.
    #
    # **Note:**
    #
    # You can't modify managed fields by updating fleet indexing
    # configuration.
    member managed_fields : ::Array(AWS::IoT::Field), "managedFields"

    # A list of thing group fields to index. This list cannot contain any
    # managed fields. Use the GetIndexingConfiguration API to get a list of
    # managed fields.
    #
    # Contains custom field names and their data type.
    member custom_fields : ::Array(AWS::IoT::Field), "customFields"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ThingGroupIndexingMode, ThingGroupIndexingMode,
    {Off, "OFF", ""},
    {On, "ON", ""},
  )

  # Thing group metadata.
  class ThingGroupMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The parent thing group name.
    member parent_group_name : ::String, "parentGroupName"

    # The root parent thing group.
    member root_to_parent_thing_groups : ::Array(AWS::IoT::GroupNameAndArn), "rootToParentThingGroups"

    # The UNIX timestamp of when the thing group was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Thing group properties.
  class ThingGroupProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The thing group description.
    member thing_group_description : ::String, "thingGroupDescription"

    # The thing group attributes in JSON format.
    member attribute_payload : AWS::IoT::AttributePayload, "attributePayload"

    define_shape_methods
  end

  # The thing indexing configuration. For more information, see [Managing
  # Thing
  # Indexing](https://docs.aws.amazon.com/iot/latest/developerguide/managing-index.html).
  class ThingIndexingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Thing indexing mode. Valid values are:
    #
    # - REGISTRY – Your thing index contains registry data only.
    # - REGISTRY_AND_SHADOW - Your thing index contains registry and shadow
    #   data.
    # - OFF - Thing indexing is disabled.
    member thing_indexing_mode : (AWS::IoT::ThingIndexingMode | ::String), "thingIndexingMode", converter: AWS::IoT::Converters::ThingIndexingMode, required: true

    # Thing connectivity indexing mode. Valid values are:
    #
    # - STATUS – Your thing index contains connectivity status. To enable
    #   thing connectivity indexing, *thingIndexMode* must not be set to
    #   OFF.
    # - OFF - Thing connectivity status indexing is disabled.
    member thing_connectivity_indexing_mode : (AWS::IoT::ThingConnectivityIndexingMode | ::String), "thingConnectivityIndexingMode", converter: AWS::IoT::Converters::ThingConnectivityIndexingMode

    # Device Defender indexing mode. Valid values are:
    #
    # - VIOLATIONS – Your thing index contains Device Defender violations.
    #   To enable Device Defender indexing, *deviceDefenderIndexingMode*
    #   must not be set to OFF.
    # - OFF - Device Defender indexing is disabled.
    #
    # For more information about Device Defender violations, see [Device
    # Defender
    # Detect.](https://docs.aws.amazon.com/iot/latest/developerguide/device-defender-detect.html)
    member device_defender_indexing_mode : (AWS::IoT::DeviceDefenderIndexingMode | ::String), "deviceDefenderIndexingMode", converter: AWS::IoT::Converters::DeviceDefenderIndexingMode

    # Named shadow indexing mode. Valid values are:
    #
    # - ON – Your thing index contains named shadow. To enable thing named
    #   shadow indexing, *namedShadowIndexingMode* must not be set to OFF.
    # - OFF - Named shadow indexing is disabled.
    #
    # For more information about Shadows, see [IoT Device Shadow
    # service.](https://docs.aws.amazon.com/iot/latest/developerguide/iot-device-shadows.html)
    member named_shadow_indexing_mode : (AWS::IoT::NamedShadowIndexingMode | ::String), "namedShadowIndexingMode", converter: AWS::IoT::Converters::NamedShadowIndexingMode

    # Contains fields that are indexed and whose types are already known by
    # the Fleet Indexing service. This is an optional field. For more
    # information, see [Managed
    # fields](https://docs.aws.amazon.com/iot/latest/developerguide/managing-fleet-index.html#managed-field)
    # in the *Amazon Web Services IoT Core Developer Guide*.
    #
    # **Note:**
    #
    # You can't modify managed fields by updating fleet indexing
    # configuration.
    member managed_fields : ::Array(AWS::IoT::Field), "managedFields"

    # Contains custom field names and their data type.
    member custom_fields : ::Array(AWS::IoT::Field), "customFields"

    # Provides additional selections for named shadows and geolocation data.
    #
    # To add named shadows to your fleet indexing configuration, set
    # `namedShadowIndexingMode` to be ON and specify your shadow names in
    # `namedShadowNames` filter.
    #
    # To add geolocation data to your fleet indexing configuration:
    #
    # - If you store geolocation data in a class/unnamed shadow, set
    #   `thingIndexingMode` to be `REGISTRY_AND_SHADOW` and specify your
    #   geolocation data in `geoLocations` filter.
    # - If you store geolocation data in a named shadow, set
    #   `namedShadowIndexingMode` to be `ON`, add the shadow name in
    #   `namedShadowNames` filter, and specify your geolocation data in
    #   `geoLocations` filter. For more information, see [Managing fleet
    #   indexing](https://docs.aws.amazon.com/iot/latest/developerguide/managing-fleet-index.html).
    member filter : AWS::IoT::IndexingFilter, "filter"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ThingIndexingMode, ThingIndexingMode,
    {Off, "OFF", ""},
    {Registry, "REGISTRY", ""},
    {RegistryAndShadow, "REGISTRY_AND_SHADOW", ""},
  )

  # An object that represents the principal and the type of relation it has
  # with the thing.
  class ThingPrincipalObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The principal of the thing principal object.
    member principal : ::String, "principal", required: true

    # The type of the relation you want to specify when you attach a
    # principal to a thing. 				The value defaults to `NON_EXCLUSIVE_THING`.
    #
    # - `EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing, exclusively. The thing will be the only thing
    #   that’s attached to the principal.
    #
    # - `NON_EXCLUSIVE_THING` - Attaches the specified principal to the
    #   specified thing. Multiple things can be attached to the principal.
    member thing_principal_type : (AWS::IoT::ThingPrincipalType | ::String), "thingPrincipalType", converter: AWS::IoT::Converters::ThingPrincipalType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ThingPrincipalType, ThingPrincipalType,
    {ExclusiveThing, "EXCLUSIVE_THING", ""},
    {NonExclusiveThing, "NON_EXCLUSIVE_THING", ""},
  )

  # The definition of the thing type, including thing type name and
  # description.
  class ThingTypeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName"

    # The thing type ARN.
    member thing_type_arn : ::String, "thingTypeArn"

    # The ThingTypeProperties for the thing type.
    member thing_type_properties : AWS::IoT::ThingTypeProperties, "thingTypeProperties"

    # The ThingTypeMetadata contains additional information about the thing
    # type including: creation date and 			time, a value indicating whether
    # the thing type is deprecated, and a date and time when it was
    # 			deprecated.
    member thing_type_metadata : AWS::IoT::ThingTypeMetadata, "thingTypeMetadata"

    define_shape_methods
  end

  # The ThingTypeMetadata contains additional information about the thing
  # type including: creation date and 			time, a value indicating whether
  # the thing type is deprecated, and a date and time when time was
  # 			deprecated.
  class ThingTypeMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether the thing type is deprecated. If **true**, no new things could
    # be 			associated with this type.
    member deprecated : ::Bool, "deprecated", default: false

    # The date and time when the thing type was deprecated.
    member deprecation_date : ::Time, "deprecationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the thing type was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The ThingTypeProperties contains information about the thing type
  # including: a thing type description, 			and a list of searchable thing
  # attribute names.
  class ThingTypeProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The description of the thing type.
    member thing_type_description : ::String, "thingTypeDescription"

    # A list of searchable thing attribute names.
    member searchable_attributes : ::Array(::String), "searchableAttributes"

    # The configuration to add user-defined properties to enrich MQTT 5
    # messages.
    member mqtt5_configuration : AWS::IoT::Mqtt5Configuration, "mqtt5Configuration"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The rate exceeds the limit.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # A filter that can be used to list command executions for a device that
  # started or completed before or after a particular date and time.
  class TimeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Filter to display command executions that started or completed only
    # after a particular date and time.
    member after : ::String, "after"

    # Filter to display command executions that started or completed only
    # before a particular date and time.
    member before : ::String, "before"

    define_shape_methods
  end

  # Specifies the amount of time each device has to finish its execution of
  # the job. A timer is started when the job execution status is set to
  # `IN_PROGRESS`. If the job execution status is not set to another
  # terminal state before the timer expires, it will be automatically set to
  # `TIMED_OUT`.
  class TimeoutConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the amount of time, in minutes, this device has to finish
    # execution of this job. The timeout interval can be anywhere between 1
    # minute and 7 days (1 to 10080 minutes). The in progress timer can't be
    # updated and will apply to all job executions for the job. Whenever a
    # job execution remains in the IN_PROGRESS status for longer than this
    # interval, the job execution will fail and switch to the terminal
    # `TIMED_OUT` status.
    member in_progress_timeout_in_minutes : ::Int64, "inProgressTimeoutInMinutes"

    define_shape_methods
  end

  # The Timestream rule action writes attributes (measures) from an MQTT
  # message into an Amazon Timestream table. For more information, see the
  # [Timestream](https://docs.aws.amazon.com/iot/latest/developerguide/timestream-rule-action.html)
  # topic rule action documentation.
  class TimestreamAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the role that grants permission to write to the Amazon
    # Timestream database table.
    member role_arn : ::String, "roleArn", required: true

    # **Required.**
    # The name of an Amazon Timestream database.
    member database_name : ::String, "databaseName", required: true

    # **Required.**
    # The name of the database table into which to write the measure
    # records.
    member table_name : ::String, "tableName", required: true

    # **Required.**
    # Metadata attributes of the time series that are written in each
    # measure record.
    member dimensions : ::Array(AWS::IoT::TimestreamDimension), "dimensions", required: true

    # Specifies an application-defined value to replace the default value
    # assigned to the Timestream record's timestamp in the `time` column.
    #
    # You can use this property to specify the value and the precision of
    # the Timestream record's timestamp. You can specify a value from the
    # message payload or a value computed by a substitution template.
    #
    # If omitted, the topic rule action assigns the timestamp, in
    # milliseconds, at the time it processed the rule.
    member timestamp : AWS::IoT::TimestreamTimestamp, "timestamp"

    define_shape_methods
  end

  # Metadata attributes of the time series that are written in each measure
  # record.
  class TimestreamDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The metadata dimension name. This is the name of the column in the
    # Amazon Timestream database table record.
    #
    # Dimensions cannot be named: `measure_name`, `measure_value`, or
    # `time`. These names are reserved. Dimension names cannot start with
    # `ts_` or `measure_value` and they cannot contain the colon (`:`)
    # character.
    member name : ::String, "name", required: true

    # **Required.**
    # The value to write in this column of the database record.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  # Describes how to interpret an application-defined timestamp value from
  # an MQTT message payload and the precision of that value.
  class TimestreamTimestamp
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An expression that returns a long epoch time value.
    member value : ::String, "value", required: true

    # **Required.**
    # The precision of the timestamp value that results from the expression
    # described in `value`.
    #
    # Valid values: `SECONDS` | `MILLISECONDS` | `MICROSECONDS` |
    # `NANOSECONDS`. The default is `MILLISECONDS`.
    member unit : ::String, "unit", required: true

    define_shape_methods
  end

  # An object that specifies the TLS configuration for a domain.
  class TlsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The security policy for a domain configuration. For more information,
    # see [Security
    # policies](https://docs.aws.amazon.com/iot/latest/developerguide/transport-security.html#tls-policy-table)
    # in the *Amazon Web Services IoT Core developer guide*.
    member security_policy : ::String, "securityPolicy"

    define_shape_methods
  end

  # Specifies the TLS context to use for the test authorizer request.
  class TlsContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The value of the `serverName` key in a TLS authorization request.
    member server_name : ::String, "serverName"

    define_shape_methods
  end

  # Describes a rule.
  class TopicRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the rule.
    member rule_name : ::String, "ruleName"

    # The SQL statement used to query the topic. When using a SQL query with
    # multiple lines, be sure to escape the newline characters.
    member sql : ::String, "sql"

    # The description of the rule.
    member description : ::String, "description"

    # The date and time the rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The actions associated with the rule.
    member actions : ::Array(AWS::IoT::Action), "actions"

    # Specifies whether the rule is disabled.
    member rule_disabled : ::Bool, "ruleDisabled"

    # The version of the SQL rules engine to use when evaluating the rule.
    member aws_iot_sql_version : ::String, "awsIotSqlVersion"

    # The action to perform when an error occurs.
    member error_action : AWS::IoT::Action, "errorAction"

    define_shape_methods
  end

  # A topic rule destination.
  class TopicRuleDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic rule destination URL.
    member arn : ::String, "arn"

    # The status of the topic rule destination. Valid values are:
    #
    # IN_PROGRESS
    #
    # A topic rule destination was created but has not been confirmed. You
    # can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    #
    # ENABLED
    #
    # Confirmation was completed, and traffic to this destination is
    # allowed. You can set `status` to `DISABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # DISABLED
    #
    # Confirmation was completed, and traffic to this destination is not
    # allowed. You can set `status` to `ENABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # ERROR
    #
    # Confirmation could not be completed, for example if the confirmation
    # timed out. You can call `GetTopicRuleDestination` for details about
    # the error. You can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    member status : (AWS::IoT::TopicRuleDestinationStatus | ::String), "status", converter: AWS::IoT::Converters::TopicRuleDestinationStatus

    # The date and time when the topic rule destination was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the topic rule destination was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # Additional details or reason why the topic rule destination is in the
    # current status.
    member status_reason : ::String, "statusReason"

    # Properties of the HTTP URL.
    member http_url_properties : AWS::IoT::HttpUrlDestinationProperties, "httpUrlProperties"

    # Properties of the virtual private cloud (VPC) connection.
    member vpc_properties : AWS::IoT::VpcDestinationProperties, "vpcProperties"

    # The properties of an InfluxDB topic rule destination, as returned by
    # `CreateTopicRuleDestination` and `GetTopicRuleDestination`.
    member influx_db_properties : AWS::IoT::InfluxDBDestinationProperties, "influxDBProperties"

    define_shape_methods
  end

  # Configuration of the topic rule destination.
  class TopicRuleDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration of the HTTP URL.
    member http_url_configuration : AWS::IoT::HttpUrlDestinationConfiguration, "httpUrlConfiguration"

    # Configuration of the virtual private cloud (VPC) connection.
    member vpc_configuration : AWS::IoT::VpcDestinationConfiguration, "vpcConfiguration"

    # The configuration of an InfluxDB topic rule destination, which you
    # specify when you call `CreateTopicRuleDestination`.
    member influx_db_configuration : AWS::IoT::InfluxDBDestinationConfiguration, "influxDBConfiguration"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::TopicRuleDestinationStatus, TopicRuleDestinationStatus,
    {Enabled, "ENABLED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Disabled, "DISABLED", ""},
    {Error, "ERROR", ""},
    {Deleting, "DELETING", ""},
  )

  # Information about the topic rule destination.
  class TopicRuleDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The topic rule destination ARN.
    member arn : ::String, "arn"

    # The status of the topic rule destination. Valid values are:
    #
    # IN_PROGRESS
    #
    # A topic rule destination was created but has not been confirmed. You
    # can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    #
    # ENABLED
    #
    # Confirmation was completed, and traffic to this destination is
    # allowed. You can set `status` to `DISABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # DISABLED
    #
    # Confirmation was completed, and traffic to this destination is not
    # allowed. You can set `status` to `ENABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # ERROR
    #
    # Confirmation could not be completed, for example if the confirmation
    # timed out. You can call `GetTopicRuleDestination` for details about
    # the error. You can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    member status : (AWS::IoT::TopicRuleDestinationStatus | ::String), "status", converter: AWS::IoT::Converters::TopicRuleDestinationStatus

    # The date and time when the topic rule destination was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the topic rule destination was last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    # The reason the topic rule destination is in the current status.
    member status_reason : ::String, "statusReason"

    # Information about the HTTP URL.
    member http_url_summary : AWS::IoT::HttpUrlDestinationSummary, "httpUrlSummary"

    # Information about the virtual private cloud (VPC) connection.
    member vpc_destination_summary : AWS::IoT::VpcDestinationSummary, "vpcDestinationSummary"

    # A summary of an InfluxDB topic rule destination, as returned by
    # `ListTopicRuleDestinations`.
    member influx_db_summary : AWS::IoT::InfluxDBDestinationSummary, "influxDBSummary"

    define_shape_methods
  end

  # Describes a rule.
  class TopicRuleListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The rule ARN.
    member rule_arn : ::String, "ruleArn"

    # The name of the rule.
    member rule_name : ::String, "ruleName"

    # The pattern for the topic names that apply.
    member topic_pattern : ::String, "topicPattern"

    # The date and time the rule was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether the rule is disabled.
    member rule_disabled : ::Bool, "ruleDisabled"

    define_shape_methods
  end

  # Describes a rule.
  class TopicRulePayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SQL statement used to query the topic. For more information, see
    # [IoT SQL
    # Reference](https://docs.aws.amazon.com/iot/latest/developerguide/iot-sql-reference.html)
    # in the *IoT Developer Guide*.
    member sql : ::String, "sql", required: true

    # **Required.**
    # The actions associated with the rule.
    member actions : ::Array(AWS::IoT::Action), "actions", required: true

    # The description of the rule.
    member description : ::String, "description"

    # Specifies whether the rule is disabled.
    member rule_disabled : ::Bool, "ruleDisabled"

    # The version of the SQL rules engine to use when evaluating the rule.
    member aws_iot_sql_version : ::String, "awsIotSqlVersion"

    # The action to take when an error occurs.
    member error_action : AWS::IoT::Action, "errorAction"

    define_shape_methods
  end

  struct TransferAlreadyCompletedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't revert the certificate transfer because the transfer is
  # already complete.
  class TransferAlreadyCompletedException < ServiceError
    json_error TransferAlreadyCompletedExceptionPayload, message: message, message_key: "message"
  end

  # The input for the TransferCertificate operation.
  class TransferCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # **Required.**
    # The Amazon Web Services account.
    member target_aws_account : ::String, "targetAwsAccount", ignore_serialize: true, required: true, http: {location: :query, wire: "targetAwsAccount"}

    # The transfer message.
    member transfer_message : ::String, "transferMessage"

    define_shape_methods
  end

  # The output from the TransferCertificate operation.
  class TransferCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the certificate.
    member transferred_certificate_arn : ::String, "transferredCertificateArn"

    define_shape_methods
  end

  struct TransferConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You can't transfer the certificate because authorization policies are
  # still attached.
  class TransferConflictException < ServiceError
    json_error TransferConflictExceptionPayload, message: message, message_key: "message"
  end

  # Data used to transfer a certificate to an Amazon Web Services account.
  class TransferData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The transfer message.
    member transfer_message : ::String, "transferMessage"

    # The reason why the transfer was rejected.
    member reject_reason : ::String, "rejectReason"

    # The date the transfer took place.
    member transfer_date : ::Time, "transferDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the transfer was accepted.
    member accept_date : ::Time, "acceptDate", converter: AWS::JSON::EpochSecondsConverter

    # The date the transfer was rejected.
    member reject_date : ::Time, "rejectDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct UnauthorizedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to perform this operation.
  class UnauthorizedException < ServiceError
    json_error UnauthorizedExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # A list of the keys of the tags to be removed from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAccountAuditConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Amazon Resource Name (ARN) of the role that grants permission to
    # IoT to access information about your devices, policies, certificates,
    # and other items as required when performing an audit.
    member role_arn : ::String, "roleArn"

    # Information about the targets to which audit notifications are sent.
    member audit_notification_target_configurations : ::Hash((AWS::IoT::AuditNotificationType | ::String), AWS::IoT::AuditNotificationTarget), "auditNotificationTargetConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AuditNotificationType, AWS::JSON::IdentityConverter(AWS::IoT::AuditNotificationTarget))

    # Specifies which audit checks are enabled and disabled for this
    # account. Use `DescribeAccountAuditConfiguration` to see the list of
    # all checks, including those that are currently enabled.
    #
    # Some data collection might start immediately when certain checks are
    # enabled. When a check is disabled, any data collected so far in
    # relation to the check is deleted.
    #
    # You cannot disable a check if it's used by any scheduled audit. You
    # must first delete the check from the scheduled audit or delete the
    # scheduled audit itself.
    #
    # On the first call to `UpdateAccountAuditConfiguration`, this parameter
    # is required and must specify at least one enabled check.
    member audit_check_configurations : ::Hash(::String, AWS::IoT::AuditCheckConfiguration), "auditCheckConfigurations"

    define_shape_methods
  end

  class UpdateAccountAuditConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAuditSuppressionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member check_name : ::String, "checkName", required: true

    # **Required.**
    member resource_identifier : AWS::IoT::ResourceIdentifier, "resourceIdentifier", required: true

    # The expiration date (epoch timestamp in seconds) that you want the
    # suppression to adhere to.
    member expiration_date : ::Time, "expirationDate", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether a suppression should exist indefinitely or not.
    member suppress_indefinitely : ::Bool, "suppressIndefinitely"

    # The description of the audit suppression.
    member description : ::String, "description"

    define_shape_methods
  end

  class UpdateAuditSuppressionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAuthorizerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The authorizer name.
    member authorizer_name : ::String, "authorizerName", ignore_serialize: true, required: true, http: {location: :label, wire: "authorizerName"}

    # The ARN of the authorizer's Lambda function.
    member authorizer_function_arn : ::String, "authorizerFunctionArn"

    # The key used to extract the token from the HTTP headers.
    member token_key_name : ::String, "tokenKeyName"

    # The public keys used to verify the token signature.
    member token_signing_public_keys : ::Hash(::String, ::String), "tokenSigningPublicKeys"

    # The status of the update authorizer request.
    member status : (AWS::IoT::AuthorizerStatus | ::String), "status", converter: AWS::IoT::Converters::AuthorizerStatus

    # When `true`, the result from the authorizer’s Lambda function is
    # cached for the time specified in `refreshAfterInSeconds`. The cached
    # result is used while the device reuses the same HTTP connection.
    member enable_caching_for_http : ::Bool, "enableCachingForHttp"

    define_shape_methods
  end

  class UpdateAuthorizerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The authorizer name.
    member authorizer_name : ::String, "authorizerName"

    # The authorizer ARN.
    member authorizer_arn : ::String, "authorizerArn"

    define_shape_methods
  end

  class UpdateBillingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the billing group.
    member billing_group_name : ::String, "billingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "billingGroupName"}

    # **Required.**
    # The properties of the billing group.
    member billing_group_properties : AWS::IoT::BillingGroupProperties, "billingGroupProperties", required: true

    # The expected version of the billing group. If the version of the
    # billing group does 			not match the expected version specified in the
    # request, the 				`UpdateBillingGroup` request is rejected with a
    # 				`VersionConflictException`.
    member expected_version : ::Int64, "expectedVersion"

    define_shape_methods
  end

  class UpdateBillingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The latest version of the billing group.
    member version : ::Int64, "version", default: 0_i64

    define_shape_methods
  end

  # Parameters to define a mitigation action that changes the state of the
  # CA certificate to inactive.
  class UpdateCACertificateParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action that you want to apply to the CA certificate. The only
    # supported value is `DEACTIVATE`.
    member action : (AWS::IoT::CACertificateUpdateAction | ::String), "action", converter: AWS::IoT::Converters::CACertificateUpdateAction, required: true

    define_shape_methods
  end

  # The input to the UpdateCACertificate operation.
  class UpdateCACertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The CA certificate identifier.
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # The updated status of the CA certificate.
    #
    # **Note:** The status value REGISTER_INACTIVE is deprecated and should
    # not be used.
    member new_status : (AWS::IoT::CACertificateStatus | ::String), "newStatus", converter: AWS::IoT::Converters::CACertificateStatus, ignore_serialize: true, http: {location: :query, wire: "newStatus"}

    # The new value for the auto registration status. Valid values are:
    # "ENABLE" or "DISABLE".
    member new_auto_registration_status : (AWS::IoT::AutoRegistrationStatus | ::String), "newAutoRegistrationStatus", converter: AWS::IoT::Converters::AutoRegistrationStatus, ignore_serialize: true, http: {location: :query, wire: "newAutoRegistrationStatus"}

    # Information about the registration configuration.
    member registration_config : AWS::IoT::RegistrationConfig, "registrationConfig"

    # If true, removes auto registration.
    member remove_auto_registration : ::Bool, "removeAutoRegistration"

    define_shape_methods
  end

  class UpdateCertificateProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateProviderName"}

    # The Lambda function ARN that's associated with the certificate
    # provider.
    member lambda_function_arn : ::String, "lambdaFunctionArn"

    # A list of the operations that the certificate provider will use to
    # generate certificates. Valid value: `CreateCertificateFromCsr`.
    member account_default_for_operations : ::Array((AWS::IoT::CertificateProviderOperation | ::String)), "accountDefaultForOperations", converter: ::JSON::ArrayConverter(AWS::IoT::Converters::CertificateProviderOperation)

    define_shape_methods
  end

  class UpdateCertificateProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the certificate provider.
    member certificate_provider_name : ::String, "certificateProviderName"

    # The ARN of the certificate provider.
    member certificate_provider_arn : ::String, "certificateProviderArn"

    define_shape_methods
  end

  # The input for the UpdateCertificate operation.
  class UpdateCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the certificate. (The last part of the certificate ARN
    # contains the certificate ID.)
    member certificate_id : ::String, "certificateId", ignore_serialize: true, required: true, http: {location: :label, wire: "certificateId"}

    # **Required.**
    # The new status.
    #
    # **Note:** Setting the status to PENDING_TRANSFER or PENDING_ACTIVATION
    # will result in an exception being thrown. PENDING_TRANSFER and
    # PENDING_ACTIVATION are statuses used internally by IoT. They are not
    # intended for developer use.
    #
    # **Note:** The status value REGISTER_INACTIVE is deprecated and should
    # not be used.
    member new_status : (AWS::IoT::CertificateStatus | ::String), "newStatus", converter: AWS::IoT::Converters::CertificateStatus, ignore_serialize: true, required: true, http: {location: :query, wire: "newStatus"}

    define_shape_methods
  end

  class UpdateCommandRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the command to be updated.
    member command_id : ::String, "commandId", ignore_serialize: true, required: true, http: {location: :label, wire: "commandId"}

    # The new user-friendly name to use in the console for the command.
    member display_name : ::String, "displayName"

    # A short text description of the command.
    member description : ::String, "description"

    # A boolean that you can use to specify whether to deprecate a command.
    member deprecated : ::Bool, "deprecated"

    define_shape_methods
  end

  class UpdateCommandResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the command.
    member command_id : ::String, "commandId"

    # The updated user-friendly display name in the console for the command.
    member display_name : ::String, "displayName"

    # The updated text description of the command.
    member description : ::String, "description"

    # The boolean that indicates whether the command was deprecated.
    member deprecated : ::Bool, "deprecated"

    # The date and time (epoch timestamp in seconds) when the command was
    # last updated.
    member last_updated_at : ::Time, "lastUpdatedAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateCustomMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the custom metric. Cannot be updated.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    # **Required.**
    # Field represents a friendly name in the console for the custom metric,
    # it doesn't have to be unique. Don't use this name as the metric
    # identifier in the device metric report. Can be updated.
    member display_name : ::String, "displayName", required: true

    define_shape_methods
  end

  class UpdateCustomMetricResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the custom metric.
    member metric_name : ::String, "metricName"

    # The Amazon Resource Number (ARN) of the custom metric.
    member metric_arn : ::String, "metricArn"

    # The type of the custom metric.
    #
    # **Important:**
    #
    # The type `number` only takes a single metric value as an input, but
    # while submitting the metrics value in the DeviceMetrics report, it
    # must be passed as an array with a single value.
    member metric_type : (AWS::IoT::CustomMetricType | ::String), "metricType", converter: AWS::IoT::Converters::CustomMetricType

    # A friendly name in the console for the custom metric
    member display_name : ::String, "displayName"

    # The creation date of the custom metric in milliseconds since epoch.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time the custom metric was last modified in milliseconds since
    # epoch.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Parameters to define a mitigation action that changes the state of the
  # device certificate to inactive.
  class UpdateDeviceCertificateParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The action that you want to apply to the device certificate. The only
    # supported value is `DEACTIVATE`.
    member action : (AWS::IoT::DeviceCertificateUpdateAction | ::String), "action", converter: AWS::IoT::Converters::DeviceCertificateUpdateAction, required: true

    define_shape_methods
  end

  class UpdateDimensionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A unique identifier for the dimension. Choose something that describes
    # the type and value to make it easy to remember what it does.
    member name : ::String, "name", ignore_serialize: true, required: true, http: {location: :label, wire: "name"}

    # **Required.**
    # Specifies the value or list of values for the dimension. For
    # `TOPIC_FILTER` dimensions, this is a pattern used to match the MQTT
    # topic (for example, "admin/#").
    member string_values : ::Array(::String), "stringValues", required: true

    define_shape_methods
  end

  class UpdateDimensionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for the dimension.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN)of the created dimension.
    member arn : ::String, "arn"

    # The type of the dimension.
    member type_ : (AWS::IoT::DimensionType | ::String), "type", converter: AWS::IoT::Converters::DimensionType

    # The value or list of values used to scope the dimension. For example,
    # for topic filters, this is the pattern used to match the MQTT topic
    # name.
    member string_values : ::Array(::String), "stringValues"

    # The date and time, in milliseconds since epoch, when the dimension was
    # initially created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The date and time, in milliseconds since epoch, when the dimension was
    # most recently updated.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateDomainConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the domain configuration to be updated.
    member domain_configuration_name : ::String, "domainConfigurationName", ignore_serialize: true, required: true, http: {location: :label, wire: "domainConfigurationName"}

    # An object that specifies the authorization service for a domain.
    member authorizer_config : AWS::IoT::AuthorizerConfig, "authorizerConfig"

    # The status to which the domain configuration should be updated.
    member domain_configuration_status : (AWS::IoT::DomainConfigurationStatus | ::String), "domainConfigurationStatus", converter: AWS::IoT::Converters::DomainConfigurationStatus

    # Removes the authorization configuration from a domain.
    member remove_authorizer_config : ::Bool, "removeAuthorizerConfig"

    # An object that specifies the TLS configuration for a domain.
    member tls_config : AWS::IoT::TlsConfig, "tlsConfig"

    # The server certificate configuration.
    member server_certificate_config : AWS::IoT::ServerCertificateConfig, "serverCertificateConfig"

    # An enumerated string that speciﬁes the authentication type.
    #
    # - `CUSTOM_AUTH_X509` - Use custom authentication and authorization
    #   with additional details from the X.509 client certificate.
    #
    # - `CUSTOM_AUTH` - Use custom authentication and authorization. For
    #   more information, see [Custom authentication and
    #   authorization](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `AWS_X509` - Use X.509 client certificates without custom
    #   authentication and authorization. For more information, see [X.509
    #   client
    #   certificates](https://docs.aws.amazon.com/iot/latest/developerguide/x509-client-certs.html).
    #
    # - `AWS_SIGV4` - Use Amazon Web Services Signature Version 4. For more
    #   information, see [IAM users, groups, and
    #   roles](https://docs.aws.amazon.com/iot/latest/developerguide/custom-authentication.html).
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify authentication type. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member authentication_type : (AWS::IoT::AuthenticationType | ::String), "authenticationType", converter: AWS::IoT::Converters::AuthenticationType

    # An enumerated string that speciﬁes the application-layer protocol.
    #
    # - `SECURE_MQTT` - MQTT over TLS.
    #
    # - `MQTT_WSS` - MQTT over WebSocket.
    #
    # - `HTTPS` - HTTP over TLS.
    #
    # - `DEFAULT` - Use a combination of port and Application Layer Protocol
    #   Negotiation (ALPN) to specify application_layer protocol. For more
    #   information, see [Device communication
    #   protocols](https://docs.aws.amazon.com/iot/latest/developerguide/protocols.html).
    member application_protocol : (AWS::IoT::ApplicationProtocol | ::String), "applicationProtocol", converter: AWS::IoT::Converters::ApplicationProtocol

    # An object that speciﬁes the client certificate conﬁguration for a
    # domain.
    member client_certificate_config : AWS::IoT::ClientCertificateConfig, "clientCertificateConfig"

    define_shape_methods
  end

  class UpdateDomainConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the domain configuration that was updated.
    member domain_configuration_name : ::String, "domainConfigurationName"

    # The ARN of the domain configuration that was updated.
    member domain_configuration_arn : ::String, "domainConfigurationArn"

    define_shape_methods
  end

  class UpdateDynamicThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the dynamic thing group to update.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # **Required.**
    # The dynamic thing group properties to update.
    member thing_group_properties : AWS::IoT::ThingGroupProperties, "thingGroupProperties", required: true

    # The expected version of the dynamic thing group to update.
    member expected_version : ::Int64, "expectedVersion"

    # The dynamic thing group index to update.
    #
    # **Note:**
    #
    # Currently one index is supported: `AWS_Things`.
    member index_name : ::String, "indexName"

    # The dynamic thing group search query string to update.
    member query_string : ::String, "queryString"

    # The dynamic thing group query version to update.
    #
    # **Note:**
    #
    # Currently one query version is supported: "2017-09-30". If not
    # specified, the 				query version defaults to this value.
    member query_version : ::String, "queryVersion"

    define_shape_methods
  end

  class UpdateDynamicThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dynamic thing group version.
    member version : ::Int64, "version", default: 0_i64

    define_shape_methods
  end

  class UpdateEncryptionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The type of the KMS key.
    member encryption_type : (AWS::IoT::EncryptionType | ::String), "encryptionType", converter: AWS::IoT::Converters::EncryptionType, required: true

    # The ARN of the customer managedKMS key.
    member kms_key_arn : ::String, "kmsKeyArn"

    # The Amazon Resource Name (ARN) of the IAM role assumed by Amazon Web
    # Services IoT Core to call KMS on behalf of the customer.
    member kms_access_role_arn : ::String, "kmsAccessRoleArn"

    define_shape_methods
  end

  class UpdateEncryptionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The new event configuration values.
    member event_configurations : ::Hash((AWS::IoT::EventType | ::String), AWS::IoT::Configuration), "eventConfigurations", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::EventType, AWS::JSON::IdentityConverter(AWS::IoT::Configuration))

    define_shape_methods
  end

  class UpdateEventConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateFleetMetricRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the fleet metric to update.
    member metric_name : ::String, "metricName", ignore_serialize: true, required: true, http: {location: :label, wire: "metricName"}

    # The search query string.
    member query_string : ::String, "queryString"

    # The type of the aggregation query.
    member aggregation_type : AWS::IoT::AggregationType, "aggregationType"

    # The time in seconds between fleet metric emissions. Range [60(1 min),
    # 86400(1 day)] and must be multiple of 60.
    member period : ::Int32, "period"

    # The field to aggregate.
    member aggregation_field : ::String, "aggregationField"

    # The description of the fleet metric.
    member description : ::String, "description"

    # The version of the query.
    member query_version : ::String, "queryVersion"

    # **Required.**
    # The name of the index to search.
    member index_name : ::String, "indexName", required: true

    # Used to support unit transformation such as milliseconds to seconds.
    # The unit must be supported by [CW
    # metric](https://docs.aws.amazon.com/AmazonCloudWatch/latest/APIReference/API_MetricDatum.html).
    member unit : (AWS::IoT::FleetMetricUnit | ::String), "unit", converter: AWS::IoT::Converters::FleetMetricUnit

    # The expected version of the fleet metric record in the registry.
    member expected_version : ::Int64, "expectedVersion"

    define_shape_methods
  end

  class UpdateIndexingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Thing indexing configuration.
    member thing_indexing_configuration : AWS::IoT::ThingIndexingConfiguration, "thingIndexingConfiguration"

    # Thing group indexing configuration.
    member thing_group_indexing_configuration : AWS::IoT::ThingGroupIndexingConfiguration, "thingGroupIndexingConfiguration"

    define_shape_methods
  end

  class UpdateIndexingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the job to be updated.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    # A short text description of the job.
    member description : ::String, "description"

    # Configuration information for pre-signed S3 URLs.
    member presigned_url_config : AWS::IoT::PresignedUrlConfig, "presignedUrlConfig"

    # Allows you to create a staged rollout of the job.
    member job_executions_rollout_config : AWS::IoT::JobExecutionsRolloutConfig, "jobExecutionsRolloutConfig"

    # Allows you to create criteria to abort a job.
    member abort_config : AWS::IoT::AbortConfig, "abortConfig"

    # Specifies the amount of time each device has to finish its execution
    # of the job. The timer is started when the job execution status is set
    # to `IN_PROGRESS`. If the job execution status is not set to another
    # terminal state before the time expires, it will be automatically set
    # to `TIMED_OUT`.
    member timeout_config : AWS::IoT::TimeoutConfig, "timeoutConfig"

    # The namespace used to indicate that a job is a customer-managed job.
    #
    # When you specify a value for this parameter, Amazon Web Services IoT
    # Core sends jobs notifications to MQTT topics that contain the value in
    # the following format.
    #
    # `$aws/things/THING_NAME/jobs/JOB_ID/notify-namespace-NAMESPACE_ID/`
    #
    # **Note:**
    #
    # The `namespaceId` feature is only supported by IoT Greengrass at this
    # time. For more information, see [Setting up IoT Greengrass core
    # devices.](https://docs.aws.amazon.com/greengrass/v2/developerguide/setting-up.html)
    member namespace_id : ::String, "namespaceId", ignore_serialize: true, http: {location: :query, wire: "namespaceId"}

    # Allows you to create the criteria to retry a job.
    member job_executions_retry_config : AWS::IoT::JobExecutionsRetryConfig, "jobExecutionsRetryConfig"

    define_shape_methods
  end

  class UpdateMitigationActionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The friendly name for the mitigation action. You cannot change the
    # name by using `UpdateMitigationAction`. Instead, you must delete and
    # recreate the mitigation action with the new name.
    member action_name : ::String, "actionName", ignore_serialize: true, required: true, http: {location: :label, wire: "actionName"}

    # The ARN of the IAM role that is used to apply the mitigation action.
    member role_arn : ::String, "roleArn"

    # Defines the type of action and the parameters for that action.
    member action_params : AWS::IoT::MitigationActionParams, "actionParams"

    define_shape_methods
  end

  class UpdateMitigationActionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN for the new mitigation action.
    member action_arn : ::String, "actionArn"

    # A unique identifier for the mitigation action.
    member action_id : ::String, "actionId"

    define_shape_methods
  end

  class UpdatePackageConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Configuration to manage job's package version reporting. This updates
    # the thing's reserved named shadow that the job targets.
    member version_update_by_jobs_config : AWS::IoT::VersionUpdateByJobsConfig, "versionUpdateByJobsConfig"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdatePackageConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePackageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the target software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # The package description.
    member description : ::String, "description"

    # The name of the default package version.
    #
    # **Note:** You cannot name a `defaultVersion` and set
    # `unsetDefaultVersion` equal to `true` at the same time.
    member default_version_name : ::String, "defaultVersionName"

    # Indicates whether you want to remove the named default package version
    # from the software package. Set as `true` to remove the default package
    # version.
    #
    # **Note:** You cannot name a `defaultVersion` and set
    # `unsetDefaultVersion` equal to `true` at the same time.
    member unset_default_version : ::Bool, "unsetDefaultVersion"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", default_version_name="
      @default_version_name.inspect(io)
      io << ", unset_default_version="
      @unset_default_version.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdatePackageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdatePackageVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the associated software package.
    member package_name : ::String, "packageName", ignore_serialize: true, required: true, http: {location: :label, wire: "packageName"}

    # **Required.**
    # The name of the target package version.
    member version_name : ::String, "versionName", ignore_serialize: true, required: true, http: {location: :label, wire: "versionName"}

    # The package version description.
    member description : ::String, "description"

    # Metadata that can be used to define a package version’s
    # configuration. For example, the Amazon S3 file location, configuration
    # options that are being sent to the device or fleet.
    #
    # **Note:** Attributes can be updated only when the package version is
    # in a draft state.
    #
    # The combined size of all the attributes on a package version is
    # limited to 3KB.
    member attributes : ::Hash(::String, ::String), "attributes"

    # The various components that make up a software package version.
    member artifact : AWS::IoT::PackageVersionArtifact, "artifact"

    # The status that the package version should be assigned. For more
    # information, see [Package version
    # lifecycle](https://docs.aws.amazon.com/iot/latest/developerguide/preparing-to-use-software-package-catalog.html#package-version-lifecycle).
    member action : (AWS::IoT::PackageVersionAction | ::String), "action", converter: AWS::IoT::Converters::PackageVersionAction

    # The inline job document associated with a software package version
    # used for a quick job deployment.
    member recipe : ::String, "recipe"

    # A unique case-sensitive identifier that you can provide to ensure the
    # idempotency of the request. Don't reuse this client token if a new
    # idempotent request is required.
    member client_token : ::String, "clientToken", ignore_serialize: true, http: {location: :query, wire: "clientToken"}

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " package_name="
      @package_name.inspect(io)
      io << ", version_name="
      @version_name.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", attributes="
      io << "[REDACTED]"
      io << ", artifact="
      @artifact.inspect(io)
      io << ", action="
      @action.inspect(io)
      io << ", recipe="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdatePackageVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateProvisioningTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the provisioning template.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :label, wire: "templateName"}

    # The description of the provisioning template.
    member description : ::String, "description"

    # True to enable the provisioning template, otherwise false.
    member enabled : ::Bool, "enabled"

    # The ID of the default provisioning template version.
    member default_version_id : ::Int32, "defaultVersionId"

    # The ARN of the role associated with the provisioning template. This
    # IoT role grants permission to provision a device.
    member provisioning_role_arn : ::String, "provisioningRoleArn"

    # Updates the pre-provisioning hook template. Only supports template of
    # type `FLEET_PROVISIONING`. For more information about provisioning
    # template types, see
    # [type](https://docs.aws.amazon.com/iot/latest/apireference/API_CreateProvisioningTemplate.html#iot-CreateProvisioningTemplate-request-type).
    member pre_provisioning_hook : AWS::IoT::ProvisioningHook, "preProvisioningHook"

    # Removes pre-provisioning hook template.
    member remove_pre_provisioning_hook : ::Bool, "removePreProvisioningHook"

    define_shape_methods
  end

  class UpdateProvisioningTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRoleAliasRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The role alias to update.
    member role_alias : ::String, "roleAlias", ignore_serialize: true, required: true, http: {location: :label, wire: "roleAlias"}

    # The role ARN.
    member role_arn : ::String, "roleArn"

    # The number of seconds the credential will be valid.
    #
    # This value must be less than or equal to the maximum session duration
    # of the IAM role that the role alias references.
    member credential_duration_seconds : ::Int32, "credentialDurationSeconds"

    define_shape_methods
  end

  class UpdateRoleAliasResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The role alias.
    member role_alias : ::String, "roleAlias"

    # The role alias ARN.
    member role_alias_arn : ::String, "roleAliasArn"

    define_shape_methods
  end

  class UpdateScheduledAuditRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # How often the scheduled audit takes place, either `DAILY`, `WEEKLY`,
    # `BIWEEKLY`, or `MONTHLY`. The start time of each audit is determined
    # by the system.
    member frequency : (AWS::IoT::AuditFrequency | ::String), "frequency", converter: AWS::IoT::Converters::AuditFrequency

    # The day of the month on which the scheduled audit takes place. This
    # can be `1` through `31` or `LAST`. This field is required if the
    # `frequency` parameter is set to `MONTHLY`. If days 29-31 are
    # specified, and the month does not have that many days, the audit takes
    # place on the "LAST" day of the month.
    member day_of_month : ::String, "dayOfMonth"

    # The day of the week on which the scheduled audit takes place. This can
    # be one of `SUN`, `MON`, `TUE`, `WED`, `THU`, `FRI`, or `SAT`. This
    # field is required if the "frequency" parameter is set to `WEEKLY` or
    # `BIWEEKLY`.
    member day_of_week : (AWS::IoT::DayOfWeek | ::String), "dayOfWeek", converter: AWS::IoT::Converters::DayOfWeek

    # Which checks are performed during the scheduled audit. Checks must be
    # enabled for your account. (Use `DescribeAccountAuditConfiguration` to
    # see the list of all checks, including those that are enabled or use
    # `UpdateAccountAuditConfiguration` to select which checks are enabled.)
    member target_check_names : ::Array(::String), "targetCheckNames"

    # **Required.**
    # The name of the scheduled audit. (Max. 128 chars)
    member scheduled_audit_name : ::String, "scheduledAuditName", ignore_serialize: true, required: true, http: {location: :label, wire: "scheduledAuditName"}

    define_shape_methods
  end

  class UpdateScheduledAuditResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the scheduled audit.
    member scheduled_audit_arn : ::String, "scheduledAuditArn"

    define_shape_methods
  end

  class UpdateSecurityProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the security profile you want to update.
    member security_profile_name : ::String, "securityProfileName", ignore_serialize: true, required: true, http: {location: :label, wire: "securityProfileName"}

    # A description of the security profile.
    member security_profile_description : ::String, "securityProfileDescription"

    # Specifies the behaviors that, when violated by a device (thing), cause
    # an alert.
    member behaviors : ::Array(AWS::IoT::Behavior), "behaviors"

    # Where the alerts are sent. (Alerts are always sent to the console.)
    member alert_targets : ::Hash((AWS::IoT::AlertTargetType | ::String), AWS::IoT::AlertTarget), "alertTargets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AlertTargetType, AWS::JSON::IdentityConverter(AWS::IoT::AlertTarget))

    # **Deprecated.** Use additionalMetricsToRetainV2.
    #
    # *Please use UpdateSecurityProfileRequest$additionalMetricsToRetainV2
    # instead.*
    #
    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's `behaviors`, but it is
    # also retained for any metric specified here. Can be used with custom
    # metrics; cannot be used with dimensions.
    member additional_metrics_to_retain : ::Array(::String), "additionalMetricsToRetain"

    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's behaviors, but it is
    # also retained for any metric specified here. Can be used with custom
    # metrics; cannot be used with dimensions.
    member additional_metrics_to_retain_v2 : ::Array(AWS::IoT::MetricToRetain), "additionalMetricsToRetainV2"

    # If true, delete all `behaviors` defined for this security profile. If
    # any `behaviors` are defined in the current invocation, an exception
    # occurs.
    member delete_behaviors : ::Bool, "deleteBehaviors"

    # If true, delete all `alertTargets` defined for this security profile.
    # If any `alertTargets` are defined in the current invocation, an
    # exception occurs.
    member delete_alert_targets : ::Bool, "deleteAlertTargets"

    # If true, delete all `additionalMetricsToRetain` defined for this
    # security profile. If any `additionalMetricsToRetain` are defined in
    # the current invocation, an exception occurs.
    member delete_additional_metrics_to_retain : ::Bool, "deleteAdditionalMetricsToRetain"

    # The expected version of the security profile. A new version is
    # generated whenever the security profile is updated. If you specify a
    # value that is different from the actual version, a
    # `VersionConflictException` is thrown.
    member expected_version : ::Int64, "expectedVersion", ignore_serialize: true, http: {location: :query, wire: "expectedVersion"}

    # Specifies the MQTT topic and role ARN required for metric export.
    member metrics_export_config : AWS::IoT::MetricsExportConfig, "metricsExportConfig"

    # Set the value as true to delete metrics export related configurations.
    member delete_metrics_export_config : ::Bool, "deleteMetricsExportConfig"

    define_shape_methods
  end

  class UpdateSecurityProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the security profile that was updated.
    member security_profile_name : ::String, "securityProfileName"

    # The ARN of the security profile that was updated.
    member security_profile_arn : ::String, "securityProfileArn"

    # The description of the security profile.
    member security_profile_description : ::String, "securityProfileDescription"

    # Specifies the behaviors that, when violated by a device (thing), cause
    # an alert.
    member behaviors : ::Array(AWS::IoT::Behavior), "behaviors"

    # Where the alerts are sent. (Alerts are always sent to the console.)
    member alert_targets : ::Hash((AWS::IoT::AlertTargetType | ::String), AWS::IoT::AlertTarget), "alertTargets", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::IoT::AlertTargetType, AWS::JSON::IdentityConverter(AWS::IoT::AlertTarget))

    # **Deprecated.** Use additionalMetricsToRetainV2.
    #
    # *Please use UpdateSecurityProfileResponse$additionalMetricsToRetainV2
    # instead.*
    #
    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the security profile's `behaviors`,
    # but it is also retained for any metric specified here.
    member additional_metrics_to_retain : ::Array(::String), "additionalMetricsToRetain"

    # A list of metrics whose data is retained (stored). By default, data is
    # retained for any metric used in the profile's behaviors, but it is
    # also retained for any metric specified here. Can be used with custom
    # metrics; cannot be used with dimensions.
    member additional_metrics_to_retain_v2 : ::Array(AWS::IoT::MetricToRetain), "additionalMetricsToRetainV2"

    # The updated version of the security profile.
    member version : ::Int64, "version", default: 0_i64

    # The time the security profile was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The time the security profile was last modified.
    member last_modified_date : ::Time, "lastModifiedDate", converter: AWS::JSON::EpochSecondsConverter

    # Specifies the MQTT topic and role ARN required for metric export.
    member metrics_export_config : AWS::IoT::MetricsExportConfig, "metricsExportConfig"

    define_shape_methods
  end

  class UpdateStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The stream ID.
    member stream_id : ::String, "streamId", ignore_serialize: true, required: true, http: {location: :label, wire: "streamId"}

    # The description of the stream.
    member description : ::String, "description"

    # The files associated with the stream.
    member files : ::Array(AWS::IoT::StreamFile), "files"

    # An IAM role that allows the IoT service principal assumes to access
    # your S3 files.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  class UpdateStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stream ID.
    member stream_id : ::String, "streamId"

    # The stream ARN.
    member stream_arn : ::String, "streamArn"

    # A description of the stream.
    member description : ::String, "description"

    # The stream version.
    member stream_version : ::Int32, "streamVersion"

    define_shape_methods
  end

  class UpdateThingGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The thing group to update.
    member thing_group_name : ::String, "thingGroupName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingGroupName"}

    # **Required.**
    # The thing group properties.
    member thing_group_properties : AWS::IoT::ThingGroupProperties, "thingGroupProperties", required: true

    # The expected version of the thing group. If this does not match the
    # version of the 			thing group being updated, the update will fail.
    member expected_version : ::Int64, "expectedVersion"

    define_shape_methods
  end

  class UpdateThingGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version of the updated thing group.
    member version : ::Int64, "version", default: 0_i64

    define_shape_methods
  end

  class UpdateThingGroupsForThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The thing whose group memberships will be updated.
    member thing_name : ::String, "thingName"

    # The groups to which the thing will be added.
    member thing_groups_to_add : ::Array(::String), "thingGroupsToAdd"

    # The groups from which the thing will be removed.
    member thing_groups_to_remove : ::Array(::String), "thingGroupsToRemove"

    # Override dynamic thing groups with static thing groups when 10-group
    # limit is 			reached. If a thing belongs to 10 thing groups, and one or
    # more of those groups are 			dynamic thing groups, adding a thing to a
    # static group removes the thing from the last 			dynamic group.
    member override_dynamic_groups : ::Bool, "overrideDynamicGroups"

    define_shape_methods
  end

  class UpdateThingGroupsForThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the UpdateThing operation.
  class UpdateThingRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the thing to update.
    #
    # You can't change a thing's name. To change a thing's name, you must
    # create a 			new thing, give it the new name, and then delete the old
    # thing.
    member thing_name : ::String, "thingName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingName"}

    # The name of the thing type.
    member thing_type_name : ::String, "thingTypeName"

    # A list of thing attributes, a JSON string containing name-value pairs.
    # For 			example:
    #
    # `{\"attributes\":{\"name1\":\"value2\"}}`
    #
    # This data is used to add new attributes or update existing attributes.
    member attribute_payload : AWS::IoT::AttributePayload, "attributePayload"

    # The expected version of the thing record in the registry. If the
    # version of the 			record in the registry does not match the expected
    # version specified in the request, the 				`UpdateThing` request is
    # rejected with a 				`VersionConflictException`.
    member expected_version : ::Int64, "expectedVersion"

    # Remove a thing type association. If **true**, the 			association is
    # removed.
    member remove_thing_type : ::Bool, "removeThingType"

    define_shape_methods
  end

  # The output from the UpdateThing operation.
  class UpdateThingResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateThingTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of a thing type.
    member thing_type_name : ::String, "thingTypeName", ignore_serialize: true, required: true, http: {location: :label, wire: "thingTypeName"}

    member thing_type_properties : AWS::IoT::ThingTypeProperties, "thingTypeProperties"

    define_shape_methods
  end

  class UpdateThingTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateTopicRuleDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the topic rule destination.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The status of the topic rule destination. Valid values are:
    #
    # IN_PROGRESS
    #
    # A topic rule destination was created but has not been confirmed. You
    # can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    #
    # ENABLED
    #
    # Confirmation was completed, and traffic to this destination is
    # allowed. You can set `status` to `DISABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # DISABLED
    #
    # Confirmation was completed, and traffic to this destination is not
    # allowed. You can set `status` to `ENABLED` by calling
    # `UpdateTopicRuleDestination`.
    #
    # ERROR
    #
    # Confirmation could not be completed, for example if the confirmation
    # timed out. You can call `GetTopicRuleDestination` for details about
    # the error. You can set `status` to `IN_PROGRESS` by calling
    # `UpdateTopicRuleDestination`. Calling `UpdateTopicRuleDestination`
    # causes a new confirmation challenge to be sent to your confirmation
    # endpoint.
    member status : (AWS::IoT::TopicRuleDestinationStatus | ::String), "status", converter: AWS::IoT::Converters::TopicRuleDestinationStatus, required: true

    define_shape_methods
  end

  class UpdateTopicRuleDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A key-value pair that you define in the header. Both the key and the
  # value are either literal strings or valid [substitution
  # templates](https://docs.aws.amazon.com/iot/latest/developerguide/iot-substitution-templates.html).
  class UserProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A key to be specified in `UserProperty`.
    member key : ::String, "key", required: true

    # **Required.**
    # A value to be specified in `UserProperty`.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class ValidateSecurityProfileBehaviorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies the behaviors that, when violated by a device (thing), cause
    # an alert.
    member behaviors : ::Array(AWS::IoT::Behavior), "behaviors", required: true

    define_shape_methods
  end

  class ValidateSecurityProfileBehaviorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # True if the behaviors were valid.
    member valid : ::Bool, "valid", default: false

    # The list of any errors found in the behaviors.
    member validation_errors : ::Array(AWS::IoT::ValidationError), "validationErrors"

    define_shape_methods
  end

  # Information about an error found in a behavior specification.
  class ValidationError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description of an error found in the behaviors.
    member error_message : ::String, "errorMessage"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::VerificationState, VerificationState,
    {FalsePositive, "FALSE_POSITIVE", ""},
    {BenignPositive, "BENIGN_POSITIVE", ""},
    {TruePositive, "TRUE_POSITIVE", ""},
    {Unknown, "UNKNOWN", ""},
  )

  struct VersionConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # An exception thrown when the version of an entity specified with the
  # `expectedVersion` parameter does not match the latest version in the
  # system.
  class VersionConflictException < ServiceError
    json_error VersionConflictExceptionPayload, message: message, message_key: "message"
  end

  # Configuration to manage IoT Job's package version reporting. If
  # configured, Jobs updates the thing's reserved named shadow with the
  # package version information up on successful job completion.
  #
  # **Note:** For each job, the destinationPackageVersions attribute has to
  # be set with the correct data for Jobs to report to the thing shadow.
  class VersionUpdateByJobsConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Indicates whether the Job is enabled or not.
    member enabled : ::Bool, "enabled"

    # The Amazon Resource Name (ARN) of the role that grants permission to
    # the IoT jobs service to update the reserved named shadow when the job
    # successfully completes.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  struct VersionsLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message for the exception.
    member message : ::String, "message"

    define_shape_methods
  end

  # The number of policy versions exceeds the limit.
  class VersionsLimitExceededException < ServiceError
    json_error VersionsLimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about a Device Defender security profile behavior violation.
  class ViolationEvent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the violation event.
    member violation_id : ::String, "violationId"

    # The name of the thing responsible for the violation event.
    member thing_name : ::String, "thingName"

    # The name of the security profile whose behavior was violated.
    member security_profile_name : ::String, "securityProfileName"

    # The behavior that was violated.
    member behavior : AWS::IoT::Behavior, "behavior"

    # The value of the metric (the measurement).
    member metric_value : AWS::IoT::MetricValue, "metricValue"

    # The details of a violation event.
    member violation_event_additional_info : AWS::IoT::ViolationEventAdditionalInfo, "violationEventAdditionalInfo"

    # The type of violation event.
    member violation_event_type : (AWS::IoT::ViolationEventType | ::String), "violationEventType", converter: AWS::IoT::Converters::ViolationEventType

    # The verification state of the violation (detect alarm).
    member verification_state : (AWS::IoT::VerificationState | ::String), "verificationState", converter: AWS::IoT::Converters::VerificationState

    # The description of the verification state of the violation.
    member verification_state_description : ::String, "verificationStateDescription"

    # The time the violation event occurred.
    member violation_event_time : ::Time, "violationEventTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details of a violation event.
  class ViolationEventAdditionalInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sensitivity of anomalous behavior evaluation. Can be `Low`,
    # `Medium`, or `High`.
    member confidence_level : (AWS::IoT::ConfidenceLevel | ::String), "confidenceLevel", converter: AWS::IoT::Converters::ConfidenceLevel

    define_shape_methods
  end

  # Specifies the time period of which violation events occurred between.
  class ViolationEventOccurrenceRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The start date and time of a time period in which violation events
    # occurred.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end date and time of a time period in which violation events
    # occurred.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::IoT::ViolationEventType, ViolationEventType,
    {InAlarm, "in-alarm", ""},
    {AlarmCleared, "alarm-cleared", ""},
    {AlarmInvalidated, "alarm-invalidated", ""},
  )

  # The configuration information for a virtual private cloud (VPC)
  # destination.
  class VpcDestinationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The subnet IDs of the VPC destination.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # The ID of the VPC.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The ARN of a role that has permission to create and attach to elastic
    # network interfaces (ENIs).
    member role_arn : ::String, "roleArn", required: true

    # The security groups of the VPC destination.
    member security_groups : ::Array(::String), "securityGroups"

    define_shape_methods
  end

  # The properties of a virtual private cloud (VPC) destination.
  class VpcDestinationProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subnet IDs of the VPC destination.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security groups of the VPC destination.
    member security_groups : ::Array(::String), "securityGroups"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    # The ARN of a role that has permission to create and attach to elastic
    # network interfaces (ENIs).
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # The summary of a virtual private cloud (VPC) destination.
  class VpcDestinationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The subnet IDs of the VPC destination.
    member subnet_ids : ::Array(::String), "subnetIds"

    # The security groups of the VPC destination.
    member security_groups : ::Array(::String), "securityGroups"

    # The ID of the VPC.
    member vpc_id : ::String, "vpcId"

    # The ARN of a role that has permission to create and attach to elastic
    # network interfaces (ENIs).
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end
end
