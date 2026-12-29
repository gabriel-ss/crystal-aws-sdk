require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ConfigService
  # A collection of accounts and regions.
  class AccountAggregationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of the account being aggregated.
    member account_ids : ::Array(::String), "AccountIds", required: true

    # If true, aggregate existing Config regions and future 			regions.
    member all_aws_regions : ::Bool, "AllAwsRegions", default: false

    # The source regions being aggregated.
    member aws_regions : ::Array(::String), "AwsRegions"

    define_shape_methods
  end

  # Indicates whether an Config rule is compliant based on 			account ID,
  # region, compliance, and rule name.
  #
  # A rule is compliant if all of the resources that the rule 			evaluated
  # comply with it. It is noncompliant if any of these 			resources do not
  # comply.
  class AggregateComplianceByConfigRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # Indicates whether an Amazon Web Services resource or Config rule is
    # 			compliant and provides the number of contributors that affect the
    # 			compliance.
    member compliance : AWS::ConfigService::Compliance, "Compliance"

    # The 12-digit account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source region from where the data is aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  # Provides aggregate compliance of the conformance pack. Indicates whether
  # a conformance pack is compliant based on the name of the conformance
  # pack, account ID, and region.
  #
  # A conformance pack is compliant if all of the rules in a conformance
  # packs are compliant. It is noncompliant if any of the rules are not
  # compliant. 			The compliance status of a conformance pack is
  # INSUFFICIENT_DATA only if all rules within a conformance pack cannot be
  # evaluated due to insufficient data. 			If some of the rules in a
  # conformance pack are compliant but the compliance status of other rules
  # in that same conformance pack is INSUFFICIENT_DATA, the conformance pack
  # shows 			compliant.
  class AggregateComplianceByConformancePack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName"

    # The compliance status of the conformance pack.
    member compliance : AWS::ConfigService::AggregateConformancePackCompliance, "Compliance"

    # The 12-digit Amazon Web Services account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source Amazon Web Services Region from where the data is
    # aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  # Returns the number of compliant and noncompliant rules for one 			or
  # more accounts and regions in an aggregator.
  class AggregateComplianceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit account ID or region based on the GroupByKey 			value.
    member group_name : ::String, "GroupName"

    # The number of compliant and noncompliant Config 			rules.
    member compliance_summary : AWS::ConfigService::ComplianceSummary, "ComplianceSummary"

    define_shape_methods
  end

  # Provides the number of compliant and noncompliant rules within a
  # conformance pack. 			Also provides the compliance status of the
  # conformance pack and the total rule count which includes compliant
  # rules, noncompliant rules, and rules that cannot be evaluated due to
  # insufficient data.
  #
  # A conformance pack is compliant if all of the rules in a conformance
  # packs are compliant. It is noncompliant if any of the rules are not
  # compliant. 			The compliance status of a conformance pack is
  # INSUFFICIENT_DATA only if all rules within a conformance pack cannot be
  # evaluated due to insufficient data. 			If some of the rules in a
  # conformance pack are compliant but the compliance status of other rules
  # in that same conformance pack is INSUFFICIENT_DATA, the conformance pack
  # shows compliant.
  class AggregateConformancePackCompliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The compliance status of the conformance pack.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType

    # The number of compliant Config Rules.
    member compliant_rule_count : ::Int32, "CompliantRuleCount", default: 0

    # The number of noncompliant Config Rules.
    member non_compliant_rule_count : ::Int32, "NonCompliantRuleCount", default: 0

    # Total number of compliant rules, noncompliant rules, and the rules
    # that do not have any applicable resources to evaluate upon resulting
    # in insufficient data.
    member total_rule_count : ::Int32, "TotalRuleCount", default: 0

    define_shape_methods
  end

  # The number of conformance packs that are compliant and noncompliant.
  class AggregateConformancePackComplianceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of compliant conformance packs.
    member compliant_conformance_pack_count : ::Int32, "CompliantConformancePackCount", default: 0

    # Number of noncompliant conformance packs.
    member non_compliant_conformance_pack_count : ::Int32, "NonCompliantConformancePackCount", default: 0

    define_shape_methods
  end

  # Filters the conformance packs based on an account ID, region, compliance
  # type, and the name of the conformance pack.
  class AggregateConformancePackComplianceFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName"

    # The compliance status of the conformance pack.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType

    # The 12-digit Amazon Web Services account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source Amazon Web Services Region from where the data is
    # aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  # Provides a summary of compliance based on either account ID or region.
  class AggregateConformancePackComplianceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an `AggregateConformancePackComplianceCount` object.
    member compliance_summary : AWS::ConfigService::AggregateConformancePackComplianceCount, "ComplianceSummary"

    # Groups the result based on Amazon Web Services account ID or Amazon
    # Web Services Region.
    member group_name : ::String, "GroupName"

    define_shape_methods
  end

  # Filters the results based on account ID and region.
  class AggregateConformancePackComplianceSummaryFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit Amazon Web Services account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source Amazon Web Services Region from where the data is
    # aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::AggregateConformancePackComplianceSummaryGroupKey, AggregateConformancePackComplianceSummaryGroupKey,
    {AccountId, "ACCOUNT_ID", ""},
    {AwsRegion, "AWS_REGION", ""},
  )

  # The details of an Config evaluation for an account ID and 			region in
  # an aggregator. Provides the Amazon Web Services resource that was
  # 			evaluated, the compliance of the resource, related time stamps, and
  # 			supplementary information.
  class AggregateEvaluationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies the evaluation result.
    member evaluation_result_identifier : AWS::ConfigService::EvaluationResultIdentifier, "EvaluationResultIdentifier"

    # The resource compliance status.
    #
    # For the `AggregationEvaluationResult` data type, Config supports only
    # the `COMPLIANT` and 				`NON_COMPLIANT`. Config does not support the
    # 				`NOT_APPLICABLE` and `INSUFFICIENT_DATA` 			value.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType

    # The time when Config recorded the aggregate evaluation 			result.
    member result_recorded_time : ::Time, "ResultRecordedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Config rule evaluated the Amazon Web Services
    # 			resource.
    member config_rule_invoked_time : ::Time, "ConfigRuleInvokedTime", converter: AWS::JSON::EpochSecondsConverter

    # Supplementary information about how the agrregate evaluation
    # 			determined the compliance.
    member annotation_ : ::String, "Annotation"

    # The 12-digit account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source region from where the data is aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  # The details that identify a resource that is collected by Config
  # aggregator, including the resource type, ID, (if available) the custom
  # resource name, the source account, and source region.
  class AggregateResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of the source account.
    member source_account_id : ::String, "SourceAccountId", required: true

    # **Required.**
    # The source region where data is aggregated.
    member source_region : ::String, "SourceRegion", required: true

    # **Required.**
    # The ID of the Amazon Web Services resource.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The type of the Amazon Web Services resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "ResourceType", converter: AWS::ConfigService::Converters::ResourceType, required: true

    # The name of the Amazon Web Services resource.
    member resource_name : ::String, "ResourceName"

    define_shape_methods
  end

  # The current sync status between the source and the aggregator
  # 			account.
  class AggregatedSourceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source account ID or an organization.
    member source_id : ::String, "SourceId"

    # The source account or an organization.
    member source_type : (AWS::ConfigService::AggregatedSourceType | ::String), "SourceType", converter: AWS::ConfigService::Converters::AggregatedSourceType

    # The region authorized to collect aggregated data.
    member aws_region : ::String, "AwsRegion"

    # Filters the last updated status type.
    #
    # - Valid value FAILED indicates errors while moving data.
    # - Valid value SUCCEEDED indicates the data was successfully moved.
    # - Valid value OUTDATED indicates the data is not the most recent.
    member last_update_status : (AWS::ConfigService::AggregatedSourceStatusType | ::String), "LastUpdateStatus", converter: AWS::ConfigService::Converters::AggregatedSourceStatusType

    # The time of the last update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # The error code that Config returned when the source account
    # 			aggregation last failed.
    member last_error_code : ::String, "LastErrorCode"

    # The message indicating that the source account aggregation 			failed
    # due to an error.
    member last_error_message : ::String, "LastErrorMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::AggregatedSourceStatusType, AggregatedSourceStatusType,
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Outdated, "OUTDATED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::AggregatedSourceType, AggregatedSourceType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
  )

  # An object that represents the authorizations granted to 			aggregator
  # accounts and regions.
  class AggregationAuthorization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the aggregation 			object.
    member aggregation_authorization_arn : ::String, "AggregationAuthorizationArn"

    # The 12-digit account ID of the account authorized to aggregate
    # 			data.
    member authorized_account_id : ::String, "AuthorizedAccountId"

    # The region authorized to collect aggregated data.
    member authorized_aws_region : ::String, "AuthorizedAwsRegion"

    # The time stamp when the aggregation authorization was 			created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # An object to filter the configuration recorders based on the resource
  # types in scope for recording.
  class AggregatorFilterResourceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource type filter to apply. `INCLUDE` specifies that
    # the list of resource types in the `Value` field will be aggregated and
    # no other resource types will be filtered.
    member type_ : (AWS::ConfigService::AggregatorFilterType | ::String), "Type", converter: AWS::ConfigService::Converters::AggregatorFilterType

    # Comma-separate list of resource types to filter your aggregated
    # configuration recorders.
    member value : ::Array(::String), "Value"

    define_shape_methods
  end

  # An object to filter service-linked configuration recorders in an
  # aggregator based on the linked Amazon Web Services service.
  class AggregatorFilterServicePrincipal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of service principal filter to apply. `INCLUDE` specifies
    # that the list of service principals in the `Value` field will be
    # aggregated and no other service principals will be filtered.
    member type_ : (AWS::ConfigService::AggregatorFilterType | ::String), "Type", converter: AWS::ConfigService::Converters::AggregatorFilterType

    # Comma-separated list of service principals for the linked Amazon Web
    # Services services to filter your aggregated service-linked
    # configuration recorders.
    member value : ::Array(::String), "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::AggregatorFilterType, AggregatorFilterType,
    {Include, "INCLUDE", ""},
  )

  # An object to filter the data you specify for an aggregator.
  class AggregatorFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object to filter the configuration recorders based on the resource
    # types in scope for recording.
    member resource_type : AWS::ConfigService::AggregatorFilterResourceType, "ResourceType"

    # An object to filter service-linked configuration recorders in an
    # aggregator based on the linked Amazon Web Services service.
    member service_principal : AWS::ConfigService::AggregatorFilterServicePrincipal, "ServicePrincipal"

    define_shape_methods
  end

  class AssociateResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member configuration_recorder_arn : ::String, "ConfigurationRecorderArn", required: true

    # **Required.**
    # The list of resource types you want to add to the recording group of
    # the specified configuration recorder.
    member resource_types : ::Array((AWS::ConfigService::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ResourceType), required: true

    define_shape_methods
  end

  class AssociateResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member configuration_recorder : AWS::ConfigService::ConfigurationRecorder, "ConfigurationRecorder", required: true

    define_shape_methods
  end

  # The configuration details for connecting to Microsoft Azure.
  class AzureConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Azure tenant identifier.
    member tenant_identifier : ::String, "tenantIdentifier", required: true

    # **Required.**
    # The Azure client identifier.
    member client_identifier : ::String, "clientIdentifier", required: true

    define_shape_methods
  end

  # The detailed configurations of a specified resource.
  class BaseConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the resource configuration.
    member version : ::String, "version"

    # The 12-digit Amazon Web Services account ID associated with the
    # resource.
    member account_id : ::String, "accountId"

    # The time when the recording of configuration changes was initiated for
    # the resource.
    member configuration_item_capture_time : ::Time, "configurationItemCaptureTime", converter: AWS::JSON::EpochSecondsConverter

    # The configuration item status. Valid values include:
    #
    # - OK – The resource configuration has been updated.
    # - ResourceDiscovered – The resource was newly discovered.
    # - ResourceNotRecorded – The resource was discovered, but its
    #   configuration was not recorded since the recorder doesn't record
    #   resources of this type.
    # - ResourceDeleted – The resource was deleted
    # - ResourceDeletedNotRecorded – The resource was deleted, but its
    #   configuration was not recorded since the recorder doesn't record
    #   resources of this type.
    member configuration_item_status : (AWS::ConfigService::ConfigurationItemStatus | ::String), "configurationItemStatus", converter: AWS::ConfigService::Converters::ConfigurationItemStatus

    # An identifier that indicates the ordering of the configuration
    # 			items of a resource.
    member configuration_state_id : ::String, "configurationStateId"

    # The Amazon Resource Name (ARN) of the resource.
    member arn : ::String, "arn"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The ID of the resource (for example., sg-xxxxxx).
    member resource_id : ::String, "resourceId"

    # The custom name of the resource, if available.
    member resource_name : ::String, "resourceName"

    # The region where the resource resides.
    member aws_region : ::String, "awsRegion"

    # The Availability Zone associated with the resource.
    member availability_zone : ::String, "availabilityZone"

    # The time stamp when the resource was created.
    member resource_creation_time : ::Time, "resourceCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A JSON-encoded string that contains the contents for the resource
    # configuration. This string needs to be deserialized using
    # `json.loads()` before you can access the contents.
    member configuration : ::String, "configuration"

    # A string to string map that contains additional contents for the
    # resource configuration.Config returns this field for certain
    # 			resource types to supplement the information returned for the
    # 			`configuration` field.
    #
    # This string needs to be deserialized using `json.loads()` before you
    # can access the contents.
    member supplementary_configuration : ::Hash(::String, ::String), "supplementaryConfiguration"

    # The recording frequency that Config uses to record configuration
    # changes for the resource.
    #
    # **Note:**
    #
    # This field only appears in the API response when `DAILY` recording is
    # enabled for a resource type. 				If this field is not present,
    # `CONTINUOUS` recording is enabled for that resource type. For more
    # information on daily recording and continuous recording, see
    # [Recording
    # Frequency](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-recording-frequency)
    # in the *Config 						Developer Guide*.
    member recording_frequency : (AWS::ConfigService::RecordingFrequency | ::String), "recordingFrequency", converter: AWS::ConfigService::Converters::RecordingFrequency

    # The time when configuration changes for the resource were delivered.
    #
    # **Note:**
    #
    # This field is optional and is not guaranteed to be present in a
    # configuration item (CI). If you are using daily recording, 			this
    # field will be populated. However, if you are using continuous
    # recording, 			this field will be omitted since the delivery time is
    # instantaneous as the CI is available right away. For more information
    # on daily recording and continuous recording, see [Recording
    # Frequency](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-recording-frequency)
    # in the *Config 					Developer Guide*.
    member configuration_item_delivery_time : ::Time, "configurationItemDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class BatchGetAggregateResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # **Required.**
    # A list of aggregate ResourceIdentifiers objects.
    member resource_identifiers : ::Array(AWS::ConfigService::AggregateResourceIdentifier), "ResourceIdentifiers", required: true

    define_shape_methods
  end

  class BatchGetAggregateResourceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the current configuration of one or more
    # resources.
    member base_configuration_items : ::Array(AWS::ConfigService::BaseConfigurationItem), "BaseConfigurationItems"

    # A list of resource identifiers that were not processed with current
    # scope. The list is empty if all the resources are processed.
    member unprocessed_resource_identifiers : ::Array(AWS::ConfigService::AggregateResourceIdentifier), "UnprocessedResourceIdentifiers"

    define_shape_methods
  end

  class BatchGetResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of resource keys to be processed with the current 			request.
    # Each element in the list consists of the resource type and 			resource
    # ID.
    member resource_keys : ::Array(AWS::ConfigService::ResourceKey), "resourceKeys", required: true

    define_shape_methods
  end

  class BatchGetResourceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the current configuration of one or more
    # 			resources.
    member base_configuration_items : ::Array(AWS::ConfigService::BaseConfigurationItem), "baseConfigurationItems"

    # A list of resource keys that were not processed with the 			current
    # response. The unprocessesResourceKeys value is in the same 			form as
    # ResourceKeys, so the value can be directly provided to a 			subsequent
    # BatchGetResourceConfig operation.
    #
    # 			If there are no unprocessed resource keys, the response contains an
    # 			empty unprocessedResourceKeys list.
    member unprocessed_resource_keys : ::Array(AWS::ConfigService::ResourceKey), "unprocessedResourceKeys"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ChronologicalOrder, ChronologicalOrder,
    {Reverse, "Reverse", ""},
    {Forward, "Forward", ""},
  )

  # Indicates whether an Amazon Web Services resource or Config rule is
  # 			compliant and provides the number of contributors that affect the
  # 			compliance.
  class Compliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether an Amazon Web Services resource or Config rule is
    # 			compliant.
    #
    # A resource is compliant if it complies with all of the Config rules
    # that evaluate it. A resource is noncompliant if it does 			not comply
    # with one or more of these rules.
    #
    # A rule is compliant if all of the resources that the rule 			evaluates
    # comply with it. A rule is noncompliant if any of these 			resources do
    # not comply.
    #
    # Config returns the `INSUFFICIENT_DATA` value 			when no evaluation
    # results are available for the Amazon Web Services resource or Config
    # rule.
    #
    # For the `Compliance` data type, Config supports 			only `COMPLIANT`,
    # `NON_COMPLIANT`, and 				`INSUFFICIENT_DATA` values. Config does not
    # 			support the `NOT_APPLICABLE` value for the 				`Compliance` data
    # type.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType

    # The number of Amazon Web Services resources or Config rules that cause
    # a 			result of `NON_COMPLIANT`, up to a maximum 			number.
    member compliance_contributor_count : AWS::ConfigService::ComplianceContributorCount, "ComplianceContributorCount"

    define_shape_methods
  end

  # Indicates whether an Config rule is compliant. A rule is 			compliant if
  # all of the resources that the rule evaluated comply 			with it. A rule
  # is noncompliant if any of these resources do not 			comply.
  class ComplianceByConfigRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # Indicates whether the Config rule is compliant.
    member compliance : AWS::ConfigService::Compliance, "Compliance"

    define_shape_methods
  end

  # Indicates whether an Amazon Web Services resource that is evaluated
  # according 			to one or more Config rules is compliant. A resource is
  # 			compliant if it complies with all of the rules that evaluate it. A
  # 			resource is noncompliant if it does not comply with one or more of
  # 			these rules.
  class ComplianceByResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Amazon Web Services resource that was evaluated.
    member resource_type : ::String, "ResourceType"

    # The ID of the Amazon Web Services resource that was evaluated.
    member resource_id : ::String, "ResourceId"

    # Indicates whether the Amazon Web Services resource complies with all
    # of the Config rules that evaluated it.
    member compliance : AWS::ConfigService::Compliance, "Compliance"

    define_shape_methods
  end

  # The number of Amazon Web Services resources or Config rules responsible
  # for 			the current compliance of the item, up to a maximum 			number.
  class ComplianceContributorCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Amazon Web Services resources or Config rules
    # responsible for 			the current compliance of the item.
    member capped_count : ::Int32, "CappedCount", default: 0

    # Indicates whether the maximum count is reached.
    member cap_exceeded : ::Bool, "CapExceeded", default: false

    define_shape_methods
  end

  # The number of Config rules or Amazon Web Services resources that are
  # 			compliant and noncompliant.
  class ComplianceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Config rules or Amazon Web Services resources that are
    # 			compliant, up to a maximum of 25 for rules and 100 for
    # 			resources.
    member compliant_resource_count : AWS::ConfigService::ComplianceContributorCount, "CompliantResourceCount"

    # The number of Config rules or Amazon Web Services resources that are
    # 			noncompliant, up to a maximum of 25 for rules and 100 for
    # 			resources.
    member non_compliant_resource_count : AWS::ConfigService::ComplianceContributorCount, "NonCompliantResourceCount"

    # The time that Config created the compliance 			summary.
    member compliance_summary_timestamp : ::Time, "ComplianceSummaryTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The number of Amazon Web Services resources of a specific type that are
  # 			compliant or noncompliant, up to a maximum of 100 for 			each.
  class ComplianceSummaryByResourceType
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of Amazon Web Services resource.
    member resource_type : ::String, "ResourceType"

    # The number of Amazon Web Services resources that are compliant or
    # noncompliant, 			up to a maximum of 100 for each.
    member compliance_summary : AWS::ConfigService::ComplianceSummary, "ComplianceSummary"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ComplianceType, ComplianceType,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
    {NotApplicable, "NOT_APPLICABLE", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  # Provides status of the delivery of the snapshot or the 			configuration
  # history to the specified Amazon S3 bucket. Also 			provides the status
  # of notifications about the Amazon S3 delivery to 			the specified Amazon
  # SNS topic.
  class ConfigExportDeliveryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the last attempted delivery.
    member last_status : (AWS::ConfigService::DeliveryStatus | ::String), "lastStatus", converter: AWS::ConfigService::Converters::DeliveryStatus

    # The error code from the last attempted delivery.
    member last_error_code : ::String, "lastErrorCode"

    # The error message from the last attempted delivery.
    member last_error_message : ::String, "lastErrorMessage"

    # The time of the last attempted delivery.
    member last_attempt_time : ::Time, "lastAttemptTime", converter: AWS::JSON::EpochSecondsConverter

    # The time of the last successful delivery.
    member last_successful_time : ::Time, "lastSuccessfulTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the next delivery occurs.
    member next_delivery_time : ::Time, "nextDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Config rules evaluate the configuration settings of your Amazon Web
  # Services resources. A rule can run when Config detects a configuration
  # change to 			an Amazon Web Services resource or at a periodic frequency
  # that you choose (for 			example, every 24 hours). There are two types of
  # rules: *Config Managed Rules* and *Config Custom Rules*.
  #
  # Config Managed Rules are predefined, 				customizable rules created by
  # Config. For a list of managed rules, see 				[List of Config
  # 					Managed
  # Rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html).
  #
  # Config Custom Rules are rules that you create from scratch. There are
  # two ways to create Config custom rules: with Lambda functions
  # 				([Lambda Developer
  # Guide](https://docs.aws.amazon.com/config/latest/developerguide/gettingstarted-concepts.html#gettingstarted-concepts-function))
  # and with Guard ([Guard GitHub
  # 						Repository](https://github.com/aws-cloudformation/cloudformation-guard)),
  # a policy-as-code language.
  #
  # 				Config custom rules created with Lambda 				are called *Config
  # Custom Lambda Rules* and Config custom rules created with 				Guard are
  # called *Config Custom Policy Rules*.
  #
  # For more information about developing and using Config 			rules, see
  # [Evaluating Resource with Config
  # Rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config.html)
  # 			in the *Config Developer Guide*.
  #
  # **Note:**
  #
  # You can use the Amazon Web Services CLI and Amazon Web Services SDKs if
  # you want to create 				a rule that triggers evaluations for your
  # resources when Config delivers the configuration snapshot. For more
  # 				information, see ConfigSnapshotDeliveryProperties.
  class ConfigRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the rule owner (`Amazon Web Services` for managed rules,
    # `CUSTOM_POLICY` for Custom Policy rules, and `CUSTOM_LAMBDA` for
    # Custom Lambda rules), the rule identifier, 			and the notifications
    # that cause the function to evaluate your Amazon Web Services
    # 			resources.
    member source : AWS::ConfigService::Source, "Source", required: true

    # The name that you assign to the Config rule. The name is 			required
    # if you are adding a new rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # The Amazon Resource Name (ARN) of the Config 			rule.
    member config_rule_arn : ::String, "ConfigRuleArn"

    # The ID of the Config rule.
    member config_rule_id : ::String, "ConfigRuleId"

    # The description that you provide for the Config 			rule.
    member description : ::String, "Description"

    # Defines which resources can trigger an evaluation for the rule. 			The
    # scope can include one or more resource types, a combination of 			one
    # resource type and one resource ID, or a combination of a tag key
    # 			and value. Specify a scope to constrain the resources that can
    # 			trigger an evaluation for the rule. If you do not specify a scope,
    # 			evaluations are triggered when any resource in the recording group
    # 			changes.
    member scope : AWS::ConfigService::Scope, "Scope"

    # A string, in JSON format, that is passed to the Config rule 			Lambda
    # function.
    member input_parameters : ::String, "InputParameters"

    # The maximum frequency with which Config runs evaluations 			for a
    # rule. You can specify a value for 				`MaximumExecutionFrequency`
    # when:
    #
    # - This is for an Config managed rule that is triggered at a periodic
    #   frequency.
    # - Your custom rule is triggered when Config delivers the configuration
    #   snapshot. For more information, see
    #   ConfigSnapshotDeliveryProperties.
    #
    # **Note:**
    #
    # By default, rules with a periodic trigger are evaluated 				every 24
    # hours. To change the frequency, specify a valid value 				for the
    # `MaximumExecutionFrequency` 				parameter.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    # Indicates whether the Config rule is active or is currently 			being
    # deleted by Config. It can also indicate the evaluation 			status for
    # the Config rule.
    #
    # Config sets the state of the rule to 				`EVALUATING` temporarily
    # after you use the 				`StartConfigRulesEvaluation` request to evaluate
    # your 			resources against the Config rule.
    #
    # Config sets the state of the rule to 				`DELETING_RESULTS`
    # temporarily after you use the 				`DeleteEvaluationResults` request to
    # delete the 			current evaluation results for the Config rule.
    #
    # Config temporarily sets the state of a rule to 				`DELETING` after
    # you use the 				`DeleteConfigRule` request to delete the rule. After
    # 			Config deletes the rule, the rule and all of its evaluations are
    # 			erased and are no longer available.
    member config_rule_state : (AWS::ConfigService::ConfigRuleState | ::String), "ConfigRuleState", converter: AWS::ConfigService::Converters::ConfigRuleState

    # Service principal name of the service that created the 			rule.
    #
    # **Note:**
    #
    # The field is populated only if the service-linked rule is 				created
    # by a service. The field is empty if you create your own 				rule.
    member created_by : ::String, "CreatedBy"

    # The modes the Config rule can be evaluated in. The valid values are
    # distinct objects. By default, the value is Detective evaluation mode
    # only.
    member evaluation_modes : ::Array(AWS::ConfigService::EvaluationModeConfiguration), "EvaluationModes"

    # Indicates whether you can get Evaluations for the Config rule. You can
    # get Evaluations for the Amazon Web Services Config rule if this value
    # is `EXTERNAL`. You cannot get Evaluations for the Amazon Web Services
    # Config rule if this value is `INTERNAL`.
    member rule_evaluation_visibility : (AWS::ConfigService::RuleEvaluationVisibility | ::String), "RuleEvaluationVisibility", converter: AWS::ConfigService::Converters::RuleEvaluationVisibility

    define_shape_methods
  end

  # Filters the compliance results based on account ID, region,
  # 			compliance type, and rule name.
  class ConfigRuleComplianceFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # The rule compliance status.
    #
    # For the `ConfigRuleComplianceFilters` data type, Config supports only
    # `COMPLIANT` and 				`NON_COMPLIANT`. Config does not support the
    # 				`NOT_APPLICABLE` and the 				`INSUFFICIENT_DATA` values.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType

    # The 12-digit account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source region where the data is aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  # Filters the results based on the account IDs and 			regions.
  class ConfigRuleComplianceSummaryFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit account ID of the source account.
    member account_id : ::String, "AccountId"

    # The source region where the data is aggregated.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConfigRuleComplianceSummaryGroupKey, ConfigRuleComplianceSummaryGroupKey,
    {AccountId, "ACCOUNT_ID", ""},
    {AwsRegion, "AWS_REGION", ""},
  )

  # Status information for your Config Managed rules and Config Custom
  # Policy rules. The 			status includes information such as the last time
  # the rule ran, the 			last time it failed, and the related error for the
  # last 			failure.
  #
  # This operation does not return status information about Config Custom
  # Lambda rules.
  class ConfigRuleEvaluationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # The Amazon Resource Name (ARN) of the Config 			rule.
    member config_rule_arn : ::String, "ConfigRuleArn"

    # The ID of the Config rule.
    member config_rule_id : ::String, "ConfigRuleId"

    # The time that Config last successfully invoked the Config rule to
    # evaluate your Amazon Web Services resources.
    member last_successful_invocation_time : ::Time, "LastSuccessfulInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that Config last failed to invoke the Config 			rule to
    # evaluate your Amazon Web Services resources.
    member last_failed_invocation_time : ::Time, "LastFailedInvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that Config last successfully evaluated your Amazon Web
    # Services 			resources against the rule.
    member last_successful_evaluation_time : ::Time, "LastSuccessfulEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that Config last failed to evaluate your Amazon Web Services
    # 			resources against the rule.
    member last_failed_evaluation_time : ::Time, "LastFailedEvaluationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that you first activated the Config 			rule.
    member first_activated_time : ::Time, "FirstActivatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that you last turned off the Config rule.
    member last_deactivated_time : ::Time, "LastDeactivatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The error code that Config returned when the rule last 			failed.
    member last_error_code : ::String, "LastErrorCode"

    # The error message that Config returned when the rule last 			failed.
    member last_error_message : ::String, "LastErrorMessage"

    # Indicates whether Config has evaluated your resources 			against the
    # rule at least once.
    #
    # - `true` - Config has evaluated your Amazon Web Services resources
    #   against the rule at least once.
    # - `false` - Config has not finished evaluating your Amazon Web
    #   Services resources against the rule at least once.
    member first_evaluation_started : ::Bool, "FirstEvaluationStarted", default: false

    # The status of the last attempted delivery of a debug log for your
    # Config Custom Policy rules. Either `Successful` or `Failed`.
    member last_debug_log_delivery_status : ::String, "LastDebugLogDeliveryStatus"

    # The reason Config was not able to deliver a debug log. This is for the
    # last 			failed attempt to retrieve a debug log for your Config Custom
    # Policy rules.
    member last_debug_log_delivery_status_reason : ::String, "LastDebugLogDeliveryStatusReason"

    # The time Config last attempted to deliver a debug log for your Config
    # Custom Policy rules.
    member last_debug_log_delivery_time : ::Time, "LastDebugLogDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConfigRuleState, ConfigRuleState,
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
    {DeletingResults, "DELETING_RESULTS", ""},
    {Evaluating, "EVALUATING", ""},
  )

  # Provides options for how often Config delivers 			configuration
  # snapshots to the Amazon S3 bucket in your delivery 			channel.
  #
  # The frequency for a rule that triggers evaluations for your 			resources
  # when Config delivers the configuration snapshot is set 			by one of two
  # values, depending on which is less frequent:
  #
  # - The value for the `deliveryFrequency` parameter within the delivery
  #   channel configuration, which sets how often Config delivers
  #   configuration snapshots. This value also sets how often Config invokes
  #   evaluations for Config rules.
  # - The value for the `MaximumExecutionFrequency` parameter, which sets
  #   the maximum frequency with which Config invokes evaluations for the
  #   rule. For more information, see ConfigRule.
  #
  # If the `deliveryFrequency` value is less frequent 			than the
  # `MaximumExecutionFrequency` value for a rule, 			Config invokes the rule
  # only as often as the 				`deliveryFrequency` value.
  #
  # - For example, you want your rule to run evaluations when Config
  #   delivers the configuration snapshot.
  # - You specify the `MaximumExecutionFrequency` value for `Six_Hours`.
  # - You then specify the delivery channel `deliveryFrequency` value for
  #   `TwentyFour_Hours`.
  # - Because the value for `deliveryFrequency` is less frequent than
  #   `MaximumExecutionFrequency`, Config invokes evaluations for the rule
  #   every 24 hours.
  #
  # You should set the `MaximumExecutionFrequency` value 			to be at least
  # as frequent as the `deliveryFrequency` 			value. You can view the
  # `deliveryFrequency` value by 			using the `DescribeDeliveryChannnels`
  # action.
  #
  # To update the `deliveryFrequency` with which Config delivers your
  # configuration snapshots, use the 				`PutDeliveryChannel` action.
  class ConfigSnapshotDeliveryProperties
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The frequency with which Config delivers configuration 			snapshots.
    member delivery_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "deliveryFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    define_shape_methods
  end

  # A list that contains the status of the delivery of the 			configuration
  # stream notification to the Amazon SNS topic.
  class ConfigStreamDeliveryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of the last attempted delivery.
    #
    # **Note** Providing an SNS topic on a
    # 				[DeliveryChannel](https://docs.aws.amazon.com/config/latest/APIReference/API_DeliveryChannel.html)
    # for Config is optional. If the SNS 			delivery is turned off, the last
    # status will be **Not_Applicable**.
    member last_status : (AWS::ConfigService::DeliveryStatus | ::String), "lastStatus", converter: AWS::ConfigService::Converters::DeliveryStatus

    # The error code from the last attempted delivery.
    member last_error_code : ::String, "lastErrorCode"

    # The error message from the last attempted delivery.
    member last_error_message : ::String, "lastErrorMessage"

    # The time from the last status change.
    member last_status_change_time : ::Time, "lastStatusChangeTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details about the configuration aggregator, including 			information
  # about source accounts, regions, and metadata of the 			aggregator.
  class ConfigurationAggregator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName"

    # The Amazon Resource Name (ARN) of the aggregator.
    member configuration_aggregator_arn : ::String, "ConfigurationAggregatorArn"

    # Provides a list of source accounts and regions to be 			aggregated.
    member account_aggregation_sources : ::Array(AWS::ConfigService::AccountAggregationSource), "AccountAggregationSources"

    # Provides an organization and list of regions to be 			aggregated.
    member organization_aggregation_source : AWS::ConfigService::OrganizationAggregationSource, "OrganizationAggregationSource"

    # The time stamp when the configuration aggregator was 			created.
    member creation_time : ::Time, "CreationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time of the last update.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Amazon Web Services service that created the configuration aggregator.
    member created_by : ::String, "CreatedBy"

    # An object to filter the data you specify for an aggregator.
    member aggregator_filters : AWS::ConfigService::AggregatorFilters, "AggregatorFilters"

    define_shape_methods
  end

  # A list that contains detailed configurations of a specified 			resource.
  class ConfigurationItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The version number of the resource configuration.
    member version : ::String, "version"

    # The 12-digit Amazon Web Services account ID associated with the
    # 			resource.
    member account_id : ::String, "accountId"

    # The time when the recording of configuration changes was 			initiated
    # for the resource.
    member configuration_item_capture_time : ::Time, "configurationItemCaptureTime", converter: AWS::JSON::EpochSecondsConverter

    # The configuration item status. Valid values include:
    #
    # - OK – The resource configuration has been updated
    # - ResourceDiscovered – The resource was newly discovered
    # - ResourceNotRecorded – The resource was discovered but its
    #   configuration was not recorded since the recorder doesn't record
    #   resources of this type
    # - ResourceDeleted – The resource was deleted
    # - ResourceDeletedNotRecorded – The resource was deleted but its
    #   configuration was not recorded since the recorder doesn't record
    #   resources of this type
    member configuration_item_status : (AWS::ConfigService::ConfigurationItemStatus | ::String), "configurationItemStatus", converter: AWS::ConfigService::Converters::ConfigurationItemStatus

    # An identifier that indicates the ordering of the configuration
    # 			items of a resource.
    member configuration_state_id : ::String, "configurationStateId"

    # Unique MD5 hash that represents the configuration item's 			state.
    #
    # You can use MD5 hash to compare the states of two or more
    # 			configuration items that are associated with the same 			resource.
    member configuration_item_md5_hash : ::String, "configurationItemMD5Hash"

    # Amazon Resource Name (ARN) associated with the resource.
    member arn : ::String, "arn"

    # The type of Amazon Web Services resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The ID of the resource (for example, 			`sg-xxxxxx`).
    member resource_id : ::String, "resourceId"

    # The custom name of the resource, if available.
    member resource_name : ::String, "resourceName"

    # The region where the resource resides.
    member aws_region : ::String, "awsRegion"

    # The Availability Zone associated with the resource.
    member availability_zone : ::String, "availabilityZone"

    # The time stamp when the resource was created.
    member resource_creation_time : ::Time, "resourceCreationTime", converter: AWS::JSON::EpochSecondsConverter

    # A mapping of key value tags associated with the 			resource.
    member tags : ::Hash(::String, ::String), "tags"

    # A list of CloudTrail event IDs.
    #
    # A populated field indicates that the current configuration was
    # 			initiated by the events recorded in the CloudTrail log. For more
    # 			information about CloudTrail, see [What Is
    # CloudTrail](https://docs.aws.amazon.com/awscloudtrail/latest/userguide/what_is_cloud_trail_top_level.html).
    #
    # An empty field indicates that the current configuration was not
    # 			initiated by any event. As of Version 1.3, the relatedEvents field
    # is empty. 			You can access the [LookupEvents
    # API](https://docs.aws.amazon.com/awscloudtrail/latest/APIReference/API_LookupEvents.html)
    # in the *CloudTrail API Reference* to retrieve the events for the
    # resource.
    member related_events : ::Array(::String), "relatedEvents"

    # A list of related Amazon Web Services resources.
    member relationships : ::Array(AWS::ConfigService::Relationship), "relationships"

    # A JSON-encoded string that contains the contents for the resource
    # configuration. This string needs to be deserialized using
    # `json.loads()` before you can access the contents.
    member configuration : ::String, "configuration"

    # A string to string map that contains additional contents for the
    # resource configuration.Config returns this field for certain
    # 			resource types to supplement the information returned for the
    # 			`configuration` field.
    #
    # This string to string map needs to be deserialized using
    # `json.loads()` before you can accessing the contents.
    member supplementary_configuration : ::Hash(::String, ::String), "supplementaryConfiguration"

    # The recording frequency that Config uses to record configuration
    # changes for the resource.
    #
    # **Note:**
    #
    # This field only appears in the API response when `DAILY` recording is
    # enabled for a resource type. 				If this field is not present,
    # `CONTINUOUS` recording is enabled for that resource type. For more
    # information on daily recording and continuous recording, see
    # [Recording
    # Frequency](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-recording-frequency)
    # in the *Config 						Developer Guide*.
    member recording_frequency : (AWS::ConfigService::RecordingFrequency | ::String), "recordingFrequency", converter: AWS::ConfigService::Converters::RecordingFrequency

    # The time when configuration changes for the resource were delivered.
    #
    # **Note:**
    #
    # This field is optional and is not guaranteed to be present in a
    # configuration item (CI). If you are using daily recording, 			this
    # field will be populated. However, if you are using continuous
    # recording, 			this field will be omitted since the delivery time is
    # instantaneous as the CI is available right away.
    #
    # For more information on daily recording and continuous recording, see
    # [Recording
    # Frequency](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-recording-frequency)
    # in the *Config 					Developer Guide*.
    member configuration_item_delivery_time : ::Time, "configurationItemDeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConfigurationItemStatus, ConfigurationItemStatus,
    {Ok, "OK", ""},
    {ResourceDiscovered, "ResourceDiscovered", ""},
    {ResourceNotRecorded, "ResourceNotRecorded", ""},
    {ResourceDeleted, "ResourceDeleted", ""},
    {ResourceDeletedNotRecorded, "ResourceDeletedNotRecorded", ""},
  )

  # Records configuration changes to the resource types in scope.
  #
  # For more information about the configuration recorder, 			see [Working
  # with the Configuration
  # Recorder](https://docs.aws.amazon.com/config/latest/developerguide/stop-start-recorder.html)
  # in the *Config Developer Guide*.
  class ConfigurationRecorder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member arn : ::String, "arn"

    # The name of the configuration recorder.
    #
    # For customer managed configuration recorders, Config automatically
    # assigns the name of "default" when creating a configuration recorder
    # if you do not specify a name at creation time.
    #
    # For service-linked configuration recorders, Config automatically
    # assigns a name that has the prefix "`AWSConfigurationRecorderFor`" to
    # a new service-linked configuration recorder.
    #
    # **Note:**
    #
    # **Changing the name of a configuration recorder**
    #
    # To change the name of the customer managed configuration recorder, you
    # must delete it and create a new customer managed configuration
    # recorder with a new name.
    #
    # You cannot change the name of a service-linked configuration recorder.
    member name : ::String, "name"

    # The Amazon Resource Name (ARN) of the IAM role assumed by Config and
    # used by the specified configuration recorder.
    #
    # **Note:**
    #
    # **The server will reject a request without a defined `roleARN` for the
    # configuration recorder**
    #
    # While the API model does not require this field, the server will
    # reject a request without a defined `roleARN` for the configuration
    # recorder.
    #
    # **Policies and compliance results**
    #
    # [IAM
    # policies](https://docs.aws.amazon.com/IAM/latest/UserGuide/access_policies.html)
    # 				and [other policies managed in
    # Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_policies.html)
    # 				can impact whether Config 				has permissions to record
    # configuration changes for your resources. Additionally, rules directly
    # evaluate the configuration of a resource and rules don't take into
    # account these policies when running evaluations. 				Make sure that
    # the policies in effect align with how you intend to use Config.
    #
    # **Keep Minimum Permisions When Reusing an IAM role**
    #
    # If you use an Amazon Web Services service that uses Config, such as
    # Security Hub CSPM or 				Control Tower, and an IAM role has already
    # been created, make sure that the 				IAM role that you use when
    # setting up Config keeps the same minimum 				permissions as the
    # pre-existing IAM role. You must do this to ensure that the 				other
    # Amazon Web Services service continues to run as expected.
    #
    # For example, if Control Tower has an IAM role that allows Config to
    # read 				S3 objects, make sure that the same permissions are granted
    # 				to the IAM role you use when setting up Config. Otherwise, it may
    # 				interfere with how Control Tower operates.
    #
    # **The service-linked IAM role for Config must be used for
    # service-linked configuration recorders**
    #
    # For service-linked configuration recorders, you must use the
    # service-linked IAM role for Config:
    # [AWSServiceRoleForConfig](https://docs.aws.amazon.com/config/latest/developerguide/using-service-linked-roles.html).
    member role_arn : ::String, "roleARN"

    # Specifies which resource types are in scope for the configuration
    # recorder to record.
    #
    # **Note:**
    #
    # **High Number of Config Evaluations**
    #
    # You might notice increased activity in your account during your
    # initial month recording with Config when compared to subsequent
    # months. During the 				initial bootstrapping process, Config runs
    # evaluations on all the resources in your account that you have
    # selected 				for Config to record.
    #
    # If you are running ephemeral workloads, you may see increased activity
    # from Config as it records configuration changes associated with
    # creating and deleting these 				temporary resources. An *ephemeral
    # workload* is a temporary use of computing resources that are loaded
    # 				and run when needed. Examples include Amazon Elastic Compute Cloud
    # (Amazon EC2) 				Spot Instances, Amazon EMR jobs, and Auto Scaling.
    #
    # If you want to avoid the increased activity from running ephemeral
    # workloads, you can set up the configuration recorder to exclude these
    # resource types from being recorded, or run these types of workloads in
    # a separate account with Config turned off to avoid 				increased
    # configuration recording and rule evaluations.
    member recording_group : AWS::ConfigService::RecordingGroup, "recordingGroup"

    # Specifies the default recording frequency for the configuration
    # recorder.
    #
    # 			Config supports *Continuous recording* and *Daily recording*.
    #
    # - Continuous recording allows you to record configuration changes
    #   continuously whenever a change occurs.
    # - Daily recording allows you to receive a configuration item (CI)
    #   representing the most recent state of your resources over the last
    #   24-hour period, only if it’s different from the previous CI
    #   recorded.
    #
    # **Note:**
    #
    # **Some resource types require continuous recording**
    #
    # Firewall Manager depends on continuous recording to monitor your
    # resources. If you are using Firewall Manager, 			it is recommended
    # that you set the recording frequency to Continuous.
    #
    # You can also override the recording frequency for specific resource
    # types.
    member recording_mode : AWS::ConfigService::RecordingMode, "recordingMode"

    # Specifies whether the
    # [ConfigurationItems](https://docs.aws.amazon.com/config/latest/APIReference/API_ConfigurationItem.html)
    # in scope for the specified configuration recorder are recorded for
    # free (`INTERNAL`) or if it impacts the costs to your bill (`PAID`).
    member recording_scope : (AWS::ConfigService::RecordingScope | ::String), "recordingScope", converter: AWS::ConfigService::Converters::RecordingScope

    # For service-linked configuration recorders, specifies the linked
    # Amazon Web Services service for the configuration recorder.
    member service_principal : ::String, "servicePrincipal"

    # The Amazon Resource Name (ARN) of the connector that specifies the
    # connection between a third-party cloud service provider and Config.
    member connector_arn : ::String, "connectorArn"

    # Specifies the scope of resources to record from the third-party cloud
    # service provider connected through the connector.
    member scope_configuration : AWS::ConfigService::ScopeConfiguration, "scopeConfiguration"

    define_shape_methods
  end

  # Filters configuration recorders by recording scope.
  class ConfigurationRecorderFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the type of filter. Currently, only `recordingScope` is
    # supported.
    member filter_name : (AWS::ConfigService::ConfigurationRecorderFilterName | ::String), "filterName", converter: AWS::ConfigService::Converters::ConfigurationRecorderFilterName

    # The value of the filter. For `recordingScope`, valid values include:
    # `INTERNAL` and `PAID`.
    #
    # `INTERNAL` indicates that the
    # [ConfigurationItems](https://docs.aws.amazon.com/config/latest/APIReference/API_ConfigurationItem.html)
    # in scope for the configuration recorder are recorded for free.
    #
    # `PAID` indicates that the
    # [ConfigurationItems](https://docs.aws.amazon.com/config/latest/APIReference/API_ConfigurationItem.html)
    # in scope for the configuration recorder impact the costs to your bill.
    member filter_value : ::Array(::String), "filterValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConfigurationRecorderFilterName, ConfigurationRecorderFilterName,
    {RecordingScope, "recordingScope", ""},
  )

  # The current status of the configuration recorder.
  #
  # For a detailed status of recording events over time, add your Config
  # events to CloudWatch metrics and use CloudWatch metrics.
  class ConfigurationRecorderStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration recorder.
    member arn : ::String, "arn"

    # The name of the configuration recorder.
    member name : ::String, "name"

    # The time the recorder was last started.
    member last_start_time : ::Time, "lastStartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the recorder was last stopped.
    member last_stop_time : ::Time, "lastStopTime", converter: AWS::JSON::EpochSecondsConverter

    # Specifies whether or not the recorder is currently 			recording.
    member recording : ::Bool, "recording", default: false

    # The status of the latest recording event processed by the recorder.
    member last_status : (AWS::ConfigService::RecorderStatus | ::String), "lastStatus", converter: AWS::ConfigService::Converters::RecorderStatus

    # The latest error code from when the recorder last failed.
    member last_error_code : ::String, "lastErrorCode"

    # The latest error message from when the recorder last failed.
    member last_error_message : ::String, "lastErrorMessage"

    # The time of the latest change in status of an recording event
    # processed by the recorder.
    member last_status_change_time : ::Time, "lastStatusChangeTime", converter: AWS::JSON::EpochSecondsConverter

    # For service-linked configuration recorders, the service principal of
    # the linked Amazon Web Services service.
    member service_principal : ::String, "servicePrincipal"

    define_shape_methods
  end

  # A summary of a configuration recorder, including the `arn`, `name`,
  # `servicePrincipal`, `recordingScope`, and `provider`.
  class ConfigurationRecorderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration recorder.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the configuration recorder.
    member name : ::String, "name", required: true

    # **Required.**
    # Indicates whether the
    # [ConfigurationItems](https://docs.aws.amazon.com/config/latest/APIReference/API_ConfigurationItem.html)
    # in scope for the configuration recorder are recorded for free
    # (`INTERNAL`) or if you are charged a service fee for recording
    # (`PAID`).
    member recording_scope : (AWS::ConfigService::RecordingScope | ::String), "recordingScope", converter: AWS::ConfigService::Converters::RecordingScope, required: true

    # For service-linked configuration recorders, indicates which Amazon Web
    # Services service the configuration recorder is linked to.
    member service_principal : ::String, "servicePrincipal"

    # For service-linked configuration recorders that record resources from
    # a third-party cloud service provider, indicates the cloud service
    # provider. Valid values:
    #
    # - `AZURE` – The recorder records resources from Microsoft Azure
    # - `GCP` – The recorder records resources from Google Cloud
    member provider : (AWS::ConfigService::Provider | ::String), "provider", converter: AWS::ConfigService::Converters::Provider

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # For
  # [PutServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutServiceLinkedConfigurationRecorder.html),
  # you cannot create a service-linked recorder because a service-linked
  # recorder already exists for the specified service.
  #
  # For
  # [PutThirdPartyServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutThirdPartyServiceLinkedConfigurationRecorder.html),
  # you cannot create a service-linked recorder because the specified
  # service principal does not support multiple configuration recorders and
  # one already exists.
  #
  # For
  # [PutThirdPartyServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutThirdPartyServiceLinkedConfigurationRecorder.html),
  # another in-progress operation is currently referencing the same
  # connector or service principal. Please try again later.
  #
  # For
  # [PutConnector](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConnector.html),
  # you cannot create a connector because a connector already exists for the
  # specified connector configuration.
  #
  # For
  # [DeleteServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteServiceLinkedConfigurationRecorder.html),
  # you cannot delete the service-linked recorder because it is currently in
  # use by the linked Amazon Web Services service.
  #
  # For
  # [DeleteServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteServiceLinkedConfigurationRecorder.html),
  # another in-progress operation is currently referencing the same
  # connector. Please try again later.
  #
  # For
  # [DeleteConnector](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteConnector.html),
  # another in-progress operation is currently referencing the connector.
  # Please try again later.
  #
  # For
  # [DeleteDeliveryChannel](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteDeliveryChannel.html),
  # you cannot delete the specified delivery channel because the customer
  # managed configuration recorder is running. Use the
  # [StopConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_StopConfigurationRecorder.html)
  # operation to stop the customer managed configuration 			recorder.
  #
  # For
  # [AssociateResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_AssociateResourceTypes.html)
  # and
  # [DisassociateResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_DisassociateResourceTypes.html),
  # one of the following errors:
  #
  # - For service-linked configuration recorders, the configuration recorder
  #   is not in use by the service. No association or dissociation of
  #   resource types is permitted.
  # - For service-linked configuration recorders, your requested change to
  #   the configuration recorder has been denied by its linked Amazon Web
  #   Services service.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Filters the conformance pack by compliance types and Config rule names.
  class ConformancePackComplianceFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results by Config rule names.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    # Filters the results by compliance.
    #
    # The allowed values are `COMPLIANT` and `NON_COMPLIANT`.
    # `INSUFFICIENT_DATA` is not supported.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType

    define_shape_methods
  end

  # A compliance score is the percentage of the number of compliant
  # rule-resource combinations in a conformance pack compared to the number
  # of total possible rule-resource combinations in the conformance pack.
  # 			This metric provides you with a high-level view of the compliance
  # state of your conformance packs. You can use it to identify,
  # investigate, and understand 			the level of compliance in your
  # conformance packs.
  class ConformancePackComplianceScore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Compliance score for the conformance pack. Conformance packs with no
    # evaluation results will have a compliance score of
    # `INSUFFICIENT_DATA`.
    member score : ::String, "Score"

    # The name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName"

    # The time that the conformance pack compliance score was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # A list of filters to apply to the conformance pack compliance score
  # result set.
  class ConformancePackComplianceScoresFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The names of the conformance packs whose compliance scores you want to
    # include in the conformance pack compliance score result set. 			You
    # can include up to 25 conformance packs in the `ConformancePackNames`
    # array of strings, each with a character limit of 256 characters for
    # the conformance pack name.
    member conformance_pack_names : ::Array(::String), "ConformancePackNames", required: true

    define_shape_methods
  end

  # Summary includes the name and status of the conformance pack.
  class ConformancePackComplianceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the conformance pack name.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # **Required.**
    # The status of the conformance pack.
    member conformance_pack_compliance_status : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ConformancePackComplianceStatus", converter: AWS::ConfigService::Converters::ConformancePackComplianceType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConformancePackComplianceType, ConformancePackComplianceType,
    {Compliant, "COMPLIANT", ""},
    {NonCompliant, "NON_COMPLIANT", ""},
    {InsufficientData, "INSUFFICIENT_DATA", ""},
  )

  # Returns details of a conformance pack. A conformance pack is a
  # collection of Config rules and remediation actions that can be easily
  # deployed in an account and a region.
  class ConformancePackDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the conformance pack.
    member conformance_pack_arn : ::String, "ConformancePackArn", required: true

    # **Required.**
    # ID of the conformance pack.
    member conformance_pack_id : ::String, "ConformancePackId", required: true

    # The name of the Amazon S3 bucket where Config stores conformance pack
    # templates.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_bucket : ::String, "DeliveryS3Bucket"

    # The prefix for the Amazon S3 bucket.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_key_prefix : ::String, "DeliveryS3KeyPrefix"

    # A list of `ConformancePackInputParameter` objects.
    member conformance_pack_input_parameters : ::Array(AWS::ConfigService::ConformancePackInputParameter), "ConformancePackInputParameters"

    # The last time a conformation pack update was requested.
    member last_update_requested_time : ::Time, "LastUpdateRequestedTime", converter: AWS::JSON::EpochSecondsConverter

    # The Amazon Web Services service that created the conformance pack.
    member created_by : ::String, "CreatedBy"

    # An object that contains the name or Amazon Resource Name (ARN) of the
    # Amazon Web Services Systems Manager document (SSM document) and the
    # version of the SSM document that is used to create a conformance pack.
    member template_ssm_document_details : AWS::ConfigService::TemplateSSMDocumentDetails, "TemplateSSMDocumentDetails"

    # The type of the conformance pack. Valid values:
    #
    # - `CUSTOM` – A custom conformance pack.
    # - `MANAGED` – A managed conformance pack.
    member type_ : (AWS::ConfigService::ConformancePackType | ::String), "Type", converter: AWS::ConfigService::Converters::ConformancePackType

    # Contains the identifier of the managed conformance pack that Config
    # deploys in your account.
    #
    # **Note:**
    #
    # This field applies only to managed conformance packs. Custom
    # conformance packs leave it empty.
    member source : AWS::ConfigService::ConformancePackSource, "Source"

    # An object of type `ConformancePackScope`, which contains the tag key
    # and optional tag value that defines which resources trigger an
    # evaluation for the Config rules in the managed conformance pack.
    #
    # **Note:**
    #
    # Managed conformance packs with a scope populate this field. Custom
    # conformance packs leave it empty.
    member scope : AWS::ConfigService::ConformancePackScope, "Scope"

    define_shape_methods
  end

  # Filters a conformance pack by Config rule names, compliance types,
  # Amazon Web Services resource types, and resource IDs.
  class ConformancePackEvaluationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results by Config rule names.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    # Filters the results by compliance.
    #
    # The allowed values are `COMPLIANT` and `NON_COMPLIANT`.
    # `INSUFFICIENT_DATA` is not supported.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType

    # Filters the results by the resource type (for example,
    # `"AWS::EC2::Instance"`).
    member resource_type : ::String, "ResourceType"

    # Filters the results by resource IDs.
    #
    # **Note:**
    #
    # This is valid only when you provide resource type. If there is no
    # resource type, you will see an error.
    member resource_ids : ::Array(::String), "ResourceIds"

    define_shape_methods
  end

  # The details of a conformance pack evaluation. Provides Config rule and
  # Amazon Web Services resource type that was evaluated, the compliance of
  # the conformance pack, related time stamps, and supplementary
  # information.
  class ConformancePackEvaluationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The compliance type. The allowed values are `COMPLIANT` and
    # `NON_COMPLIANT`. `INSUFFICIENT_DATA` is not supported.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType, required: true

    # **Required.**
    member evaluation_result_identifier : AWS::ConfigService::EvaluationResultIdentifier, "EvaluationResultIdentifier", required: true

    # **Required.**
    # The time when Config rule evaluated Amazon Web Services resource.
    member config_rule_invoked_time : ::Time, "ConfigRuleInvokedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when Config recorded the evaluation result.
    member result_recorded_time : ::Time, "ResultRecordedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Supplementary information about how the evaluation determined the
    # compliance.
    member annotation_ : ::String, "Annotation"

    define_shape_methods
  end

  # Input parameters in the form of key-value pairs for the conformance
  # pack, both of which you define. For managed conformance packs, keys can
  # have a maximum character length of 255 characters, and values can have a
  # maximum length of 1024 characters. For custom conformance packs, keys
  # can have a maximum character length of 255 characters, and values can
  # have a maximum length of 4096 characters.
  class ConformancePackInputParameter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # One part of a key-value pair.
    member parameter_name : ::String, "ParameterName", required: true

    # **Required.**
    # Another part of the key-value pair.
    member parameter_value : ::String, "ParameterValue", required: true

    define_shape_methods
  end

  # Compliance information of one or more Config rules within a conformance
  # pack. You can filter using Config rule names and compliance types.
  class ConformancePackRuleCompliance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName"

    # Compliance of the Config rule.
    member compliance_type : (AWS::ConfigService::ConformancePackComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ConformancePackComplianceType

    # Controls for the conformance pack. A control is a process to prevent
    # or detect problems while meeting objectives. 			A control can align
    # with a specific compliance regime or map to internal controls defined
    # by an organization.
    member controls : ::Array(::String), "Controls"

    define_shape_methods
  end

  # Defines which resources trigger an evaluation for the Config rules in a
  # conformance pack. The scope is a tag key, or a combination of a tag key
  # and value, that is applied to every rule in the conformance pack.
  # 			Specify a scope to constrain which resources trigger an evaluation
  # for the rules. Otherwise, evaluations of rules in the conformance pack
  # are triggered when any resource in your recording group changes in
  # configuration.
  class ConformancePackScope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The tag key that applies to only those Amazon Web Services resources
    # that you want to trigger an evaluation for the rules in the
    # conformance pack. Defines the Scope$TagKey of all Config rules in the
    # conformance pack.
    member tag_key : ::String, "TagKey", required: true

    # The tag value that applies to only those Amazon Web Services resources
    # that you want to trigger an evaluation for the rules in the
    # conformance pack. If you do not specify a value for `TagValue`,
    # 			resources that have the tag key `TagKey` trigger an evaluation,
    # regardless of the tag value. Defines the Scope$TagValue of all Config
    # rules in the conformance pack.
    member tag_value : ::String, "TagValue"

    define_shape_methods
  end

  # Provides the identifier of the managed conformance pack that Config
  # deploys in your account.
  class ConformancePackSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A predefined identifier for a managed conformance pack. The identifier
    # specifies which managed conformance pack Config deploys in your
    # account.
    member source_identifier : ::String, "SourceIdentifier", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConformancePackState, ConformancePackState,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateComplete, "CREATE_COMPLETE", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateComplete, "UPDATE_COMPLETE", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
  )

  # Status details of a conformance pack.
  class ConformancePackStatusDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # **Required.**
    # ID of the conformance pack.
    member conformance_pack_id : ::String, "ConformancePackId", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of comformance pack.
    member conformance_pack_arn : ::String, "ConformancePackArn", required: true

    # **Required.**
    # Indicates deployment status of conformance pack.
    #
    # Config sets the state of the conformance pack to:
    #
    # - CREATE_IN_PROGRESS when a conformance pack creation is in progress
    #   for an account.
    # - CREATE_COMPLETE when a conformance pack has been successfully
    #   created in your account.
    # - CREATE_FAILED when a conformance pack creation failed in your
    #   account.
    # - UPDATE_IN_PROGRESS when a conformance pack update is in progress for
    #   an account.
    # - UPDATE_COMPLETE when a conformance pack has been successfully
    #   updated in your account.
    # - UPDATE_FAILED when a conformance pack update failed in your account.
    # - DELETE_IN_PROGRESS when a conformance pack deletion is in progress.
    # - DELETE_FAILED when a conformance pack deletion failed in your
    #   account.
    member conformance_pack_state : (AWS::ConfigService::ConformancePackState | ::String), "ConformancePackState", converter: AWS::ConfigService::Converters::ConformancePackState, required: true

    # **Required.**
    # Last time when conformation pack creation and update was requested.
    member last_update_requested_time : ::Time, "LastUpdateRequestedTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Amazon Resource Name (ARN) of CloudFormation stack.
    #
    # **Note:**
    #
    # Custom conformance packs populate this field. Managed conformance
    # packs leave it empty.
    member stack_arn : ::String, "StackArn"

    # The reason of conformance pack creation failure.
    member conformance_pack_status_reason : ::String, "ConformancePackStatusReason"

    # Last time when conformation pack creation and update was successful.
    member last_update_completed_time : ::Time, "LastUpdateCompletedTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of the conformance pack. Valid values:
    #
    # - `CUSTOM` – A custom conformance pack.
    # - `MANAGED` – A managed conformance pack.
    member type_ : (AWS::ConfigService::ConformancePackType | ::String), "Type", converter: AWS::ConfigService::Converters::ConformancePackType

    define_shape_methods
  end

  struct ConformancePackTemplateValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a template that is not valid or supported.
  class ConformancePackTemplateValidationException < ServiceError
    json_error ConformancePackTemplateValidationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConformancePackType, ConformancePackType,
    {Custom, "CUSTOM", ""},
    {Managed, "MANAGED", ""},
  )

  # The details of the connector, including the connector configuration and
  # connector ARN.
  class Connector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the connector.
    member name : ::String, "name", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The provider-specific configuration for connecting to the third-party
    # cloud service provider.
    member connector_configuration : AWS::ConfigService::ConnectorConfiguration, "connectorConfiguration", required: true

    # **Required.**
    # The date and time that the connector was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The provider-specific configuration for connecting to the third-party
  # cloud service provider. You must specify exactly one provider
  # configuration.
  class ConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The configuration for an Azure connector.
    member azure : AWS::ConfigService::AzureConnectorConfiguration, "azure"

    # The configuration for a Google Cloud connector.
    member gcp : AWS::ConfigService::GcpConnectorConfiguration, "gcp"

    define_shape_methods
  end

  # Filters connectors based on the connector provider.
  class ConnectorFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the filter. Currently, only `provider` is supported.
    member filter_name : (AWS::ConfigService::ConnectorFilterName | ::String), "filterName", converter: AWS::ConfigService::Converters::ConnectorFilterName

    # The value of the filter. For `provider`, valid values include:
    #
    # - `AZURE` – The connector is for Microsoft Azure
    # - `GCP` – The connector is for Google Cloud
    member filter_values : ::Array(::String), "filterValues"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ConnectorFilterName, ConnectorFilterName,
    {Provider, "provider", ""},
  )

  # A summary of a connector.
  class ConnectorSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The name of the connector.
    member name : ::String, "name", required: true

    # **Required.**
    # The third-party cloud service provider. Valid values:
    #
    # - `AZURE` – The connector is for Microsoft Azure
    # - `GCP` – The connector is for Google Cloud
    member provider : (AWS::ConfigService::Provider | ::String), "provider", converter: AWS::ConfigService::Converters::Provider, required: true

    # **Required.**
    # The date and time that the connector was created.
    member created_time : ::Time, "createdTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Azure tenant identifier for the connector. Returned only for Azure
    # connectors.
    member tenant_identifier : ::String, "tenantIdentifier"

    # The Google Cloud organization ID for the connector. Returned only for
    # Google Cloud connectors.
    member gcp_organization_id : ::String, "gcpOrganizationId"

    # The email address of the Google Cloud service account for the
    # connector. Returned only for Google Cloud connectors.
    member service_account_email : ::String, "serviceAccountEmail"

    define_shape_methods
  end

  # Provides the runtime system, policy definition, and whether debug
  # logging enabled. You can 			specify the following CustomPolicyDetails
  # parameter values 			only 			for Config Custom Policy rules.
  class CustomPolicyDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The runtime system for your Config Custom Policy rule. Guard is a
    # policy-as-code language that allows you to write policies that are
    # enforced by Config Custom Policy rules. For more information about
    # Guard, see the [Guard GitHub
    # 					Repository](https://github.com/aws-cloudformation/cloudformation-guard).
    member policy_runtime : ::String, "PolicyRuntime", required: true

    # **Required.**
    # The policy definition containing the logic for your Config Custom
    # Policy rule.
    member policy_text : ::String, "PolicyText", required: true

    # The boolean expression for enabling debug logging for your Config
    # Custom Policy rule. The default value is `false`.
    member enable_debug_log_delivery : ::Bool, "EnableDebugLogDelivery", default: false

    define_shape_methods
  end

  class DeleteAggregationAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of the account authorized to aggregate
    # 			data.
    member authorized_account_id : ::String, "AuthorizedAccountId", required: true

    # **Required.**
    # The region authorized to collect aggregated data.
    member authorized_aws_region : ::String, "AuthorizedAwsRegion", required: true

    define_shape_methods
  end

  class DeleteConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule that you want to 			delete.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    define_shape_methods
  end

  class DeleteConfigurationAggregatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    define_shape_methods
  end

  # The request object for the 				`DeleteConfigurationRecorder` operation.
  class DeleteConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer managed configuration recorder that you want
    # to delete. You can 			retrieve the name of your configuration
    # recorders by using the
    # [DescribeConfigurationRecorders](https://docs.aws.amazon.com/config/latest/APIReference/API_DescribeConfigurationRecorders.html)
    # operation.
    member configuration_recorder_name : ::String, "ConfigurationRecorderName", required: true

    define_shape_methods
  end

  class DeleteConformancePackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack you want to delete.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    define_shape_methods
  end

  class DeleteConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that you want to
    # delete.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # The input for the DeleteDeliveryChannel 			action. The action accepts
  # the following data, in JSON format.
  class DeleteDeliveryChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery channel that you want to delete.
    member delivery_channel_name : ::String, "DeliveryChannelName", required: true

    define_shape_methods
  end

  class DeleteEvaluationResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule for which you want to delete 			the
    # evaluation results.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    define_shape_methods
  end

  # The output when you delete the evaluation results for the 			specified
  # Config rule.
  class DeleteEvaluationResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteOrganizationConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of organization Config rule that you want to delete.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    define_shape_methods
  end

  class DeleteOrganizationConformancePackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of organization conformance pack that you want to delete.
    member organization_conformance_pack_name : ::String, "OrganizationConformancePackName", required: true

    define_shape_methods
  end

  class DeletePendingAggregationRequestRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of the account requesting to aggregate
    # 			data.
    member requester_account_id : ::String, "RequesterAccountId", required: true

    # **Required.**
    # The region requesting to aggregate data.
    member requester_aws_region : ::String, "RequesterAwsRegion", required: true

    define_shape_methods
  end

  class DeleteRemediationConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule for which you want to delete remediation
    # configuration.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # The type of a resource.
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  class DeleteRemediationConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRemediationExceptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule for which you want to delete remediation
    # exception configuration.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # An exception list of resource exception keys to be processed with the
    # current request. Config adds exception for each resource key. For
    # example, Config adds 3 exceptions for 3 resource keys.
    member resource_keys : ::Array(AWS::ConfigService::RemediationExceptionResourceKey), "ResourceKeys", required: true

    define_shape_methods
  end

  class DeleteRemediationExceptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of failed delete remediation exceptions batch objects.
    # Each object in the batch consists of a list of failed items and
    # failure messages.
    member failed_batches : ::Array(AWS::ConfigService::FailedDeleteRemediationExceptionsBatch), "FailedBatches"

    define_shape_methods
  end

  class DeleteResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the resource.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # Unique identifier of the resource.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DeleteRetentionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the retention configuration to delete.
    member retention_configuration_name : ::String, "RetentionConfigurationName", required: true

    define_shape_methods
  end

  class DeleteServiceLinkedConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The service principal of the Amazon Web Services service for the
    # service-linked configuration recorder that you want to delete. This
    # field is only supported for Amazon Web Services service principals.
    # For third-party service-linked configuration recorders, use `Arn`
    # instead.
    member service_principal : ::String, "ServicePrincipal"

    # The Amazon Resource Name (ARN) of the service-linked configuration
    # recorder that you want to delete. For third-party service-linked
    # configuration recorders, you must use `Arn`. You must specify exactly
    # one of `Arn` or `ServicePrincipal`.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  class DeleteServiceLinkedConfigurationRecorderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the specified configuration recorder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  class DeleteStoredQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query that you want to delete.
    member query_name : ::String, "QueryName", required: true

    define_shape_methods
  end

  class DeleteStoredQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the DeliverConfigSnapshot 			action.
  class DeliverConfigSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the delivery channel through which the snapshot is
    # 			delivered.
    member delivery_channel_name : ::String, "deliveryChannelName", required: true

    define_shape_methods
  end

  # The output for the DeliverConfigSnapshot 			action, in JSON format.
  class DeliverConfigSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the snapshot that is being created.
    member config_snapshot_id : ::String, "configSnapshotId"

    define_shape_methods
  end

  # The channel through which Config delivers notifications and 			updated
  # configuration states.
  class DeliveryChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the delivery channel. By default, Config 			assigns the
    # name "default" when creating the delivery channel. To 			change the
    # delivery channel name, you must use the 			DeleteDeliveryChannel
    # action to delete your current delivery 			channel, and then you must
    # use the PutDeliveryChannel command to 			create a delivery channel
    # that has the desired name.
    member name : ::String, "name"

    # The name of the Amazon S3 bucket to which Config delivers
    # 			configuration snapshots and configuration history files.
    #
    # If you specify a bucket that belongs to another Amazon Web Services
    # account, 			that bucket must have policies that grant access
    # permissions to Config. For more information, see [Permissions for the
    # Amazon S3
    # Bucket](https://docs.aws.amazon.com/config/latest/developerguide/s3-bucket-policy.html)
    # in the *Config 			Developer Guide*.
    member s3_bucket_name : ::String, "s3BucketName"

    # The prefix for the specified Amazon S3 bucket.
    member s3_key_prefix : ::String, "s3KeyPrefix"

    # The Amazon Resource Name (ARN) of the Key Management Service (KMS )
    # KMS key (KMS key) used to encrypt objects delivered by Config. 			Must
    # belong to the same Region as the destination S3 bucket.
    member s3_kms_key_arn : ::String, "s3KmsKeyArn"

    # The Amazon Resource Name (ARN) of the Amazon SNS topic to which
    # 			Config sends notifications about configuration 			changes.
    #
    # If you choose a topic from another account, the topic must have
    # 			policies that grant access permissions to Config. For more
    # 			information, see [Permissions for the Amazon SNS
    # Topic](https://docs.aws.amazon.com/config/latest/developerguide/sns-topic-policy.html)
    # in the *Config 			Developer Guide*.
    member sns_topic_arn : ::String, "snsTopicARN"

    # The options for how often Config delivers configuration 			snapshots
    # to the Amazon S3 bucket.
    member config_snapshot_delivery_properties : AWS::ConfigService::ConfigSnapshotDeliveryProperties, "configSnapshotDeliveryProperties"

    define_shape_methods
  end

  # The status of a specified delivery channel.
  #
  # Valid values: `Success` | `Failure`
  class DeliveryChannelStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the delivery channel.
    member name : ::String, "name"

    # A list containing the status of the delivery of the snapshot to 			the
    # specified Amazon S3 bucket.
    member config_snapshot_delivery_info : AWS::ConfigService::ConfigExportDeliveryInfo, "configSnapshotDeliveryInfo"

    # A list that contains the status of the delivery of the
    # 			configuration history to the specified Amazon S3 bucket.
    member config_history_delivery_info : AWS::ConfigService::ConfigExportDeliveryInfo, "configHistoryDeliveryInfo"

    # A list containing the status of the delivery of the 			configuration
    # stream notification to the specified Amazon SNS 			topic.
    member config_stream_delivery_info : AWS::ConfigService::ConfigStreamDeliveryInfo, "configStreamDeliveryInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::DeliveryStatus, DeliveryStatus,
    {Success, "Success", ""},
    {Failure, "Failure", ""},
    {NotApplicable, "Not_Applicable", ""},
  )

  class DescribeAggregateComplianceByConfigRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the results by ConfigRuleComplianceFilters object.
    member filters : AWS::ConfigService::ConfigRuleComplianceFilters, "Filters"

    # The maximum number of evaluation results returned on each page. 			The
    # default is 			maximum. 			If you specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAggregateComplianceByConfigRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of AggregateComplianceByConfigRule 			object.
    member aggregate_compliance_by_config_rules : ::Array(AWS::ConfigService::AggregateComplianceByConfigRule), "AggregateComplianceByConfigRules"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAggregateComplianceByConformancePacksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the result by `AggregateConformancePackComplianceFilters`
    # object.
    member filters : AWS::ConfigService::AggregateConformancePackComplianceFilters, "Filters"

    # The maximum number of conformance packs compliance details returned on
    # each page. The default is maximum. If you specify 0, Config uses the
    # default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAggregateComplianceByConformancePacksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the `AggregateComplianceByConformancePack` object.
    member aggregate_compliance_by_conformance_packs : ::Array(AWS::ConfigService::AggregateComplianceByConformancePack), "AggregateComplianceByConformancePacks"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAggregationAuthorizationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of AggregationAuthorizations returned on 			each
    # page. The default is maximum. If you specify 0, Config uses 			the
    # default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAggregationAuthorizationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of authorizations granted to various aggregator
    # 			accounts and regions.
    member aggregation_authorizations : ::Array(AWS::ConfigService::AggregationAuthorization), "AggregationAuthorizations"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeComplianceByConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify one or more Config rule names to filter the results 			by
    # rule.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    # Filters the results by compliance.
    member compliance_types : ::Array((AWS::ConfigService::ComplianceType | ::String)), "ComplianceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ComplianceType)

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeComplianceByConfigRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether each of the specified Config rules is 			compliant.
    member compliance_by_config_rules : ::Array(AWS::ConfigService::ComplianceByConfigRule), "ComplianceByConfigRules"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeComplianceByResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The types of Amazon Web Services resources for which you want
    # compliance 			information (for example, `AWS::EC2::Instance`). For
    # this operation, you can specify that the resource type is an Amazon
    # Web Services account by 			specifying `AWS::::Account`.
    member resource_type : ::String, "ResourceType"

    # The ID of the Amazon Web Services resource for which you want
    # compliance 			information. You can specify only one resource ID. If
    # you specify a 			resource ID, you must also specify a type for
    # 				`ResourceType`.
    member resource_id : ::String, "ResourceId"

    # Filters the results by compliance.
    member compliance_types : ::Array((AWS::ConfigService::ComplianceType | ::String)), "ComplianceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ComplianceType)

    # The maximum number of evaluation results returned on each page. 			The
    # default is 10. You cannot specify a number greater than 100. If 			you
    # specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeComplianceByResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the specified Amazon Web Services resource complies
    # with all 			of the Config rules that evaluate it.
    member compliance_by_resources : ::Array(AWS::ConfigService::ComplianceByResource), "ComplianceByResources"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConfigRuleEvaluationStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config managed rules for which you want 			status
    # information. If you do not specify any names, Config 			returns status
    # information for all Config managed rules that you 			use.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    # The number of rule evaluation results that you want 			returned.
    #
    # This parameter is required if the rule limit for your account 			is
    # more than the default of 1000 rules.
    #
    # For information about requesting a rule limit increase, see
    # 				[Config
    # Limits](http://docs.aws.amazon.com/general/latest/gr/aws_service_limits.html#limits_config)
    # in the *Amazon Web Services General 				Reference Guide*.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeConfigRuleEvaluationStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status information about your Config managed rules.
    member config_rules_evaluation_status : ::Array(AWS::ConfigService::ConfigRuleEvaluationStatus), "ConfigRulesEvaluationStatus"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Returns a filtered list of Detective or Proactive Config rules. By
  # default, if the filter is not defined, this API returns an unfiltered
  # list. For more information on Detective or Proactive Config rules,
  # 			see [Evaluation
  # Mode](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config-rules.html)
  # in the *Config Developer Guide*.
  class DescribeConfigRulesFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mode of an evaluation. The valid values are Detective or
    # Proactive.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode

    # Filters the results by `RuleEvaluationVisibility`.
    member rule_evaluation_visibility : (AWS::ConfigService::RuleEvaluationVisibility | ::String), "RuleEvaluationVisibility", converter: AWS::ConfigService::Converters::RuleEvaluationVisibility

    define_shape_methods
  end

  class DescribeConfigRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of the Config rules for which you want details. 			If you do
    # not specify any names, Config returns details for all 			your rules.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    # Returns a list of Detective or Proactive Config rules. By default,
    # this API returns an unfiltered list. For more information on Detective
    # or Proactive Config rules, 			see [Evaluation
    # Mode](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config-rules.html)
    # in the *Config Developer Guide*.
    member filters : AWS::ConfigService::DescribeConfigRulesFilters, "Filters"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConfigRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details about your Config rules.
    member config_rules : ::Array(AWS::ConfigService::ConfigRule), "ConfigRules"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConfigurationAggregatorSourcesStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the status type.
    #
    # - Valid value FAILED indicates errors while moving data.
    # - Valid value SUCCEEDED indicates the data was successfully moved.
    # - Valid value OUTDATED indicates the data is not the most recent.
    member update_status : ::Array((AWS::ConfigService::AggregatedSourceStatusType | ::String)), "UpdateStatus", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::AggregatedSourceStatusType)

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    # The maximum number of AggregatorSourceStatus returned on each 			page.
    # The default is maximum. If you specify 0, Config uses the 			default.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeConfigurationAggregatorSourcesStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an AggregatedSourceStatus object.
    member aggregated_source_status_list : ::Array(AWS::ConfigService::AggregatedSourceStatus), "AggregatedSourceStatusList"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConfigurationAggregatorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration aggregators.
    member configuration_aggregator_names : ::Array(::String), "ConfigurationAggregatorNames"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    # The maximum number of configuration aggregators returned on 			each
    # page. The default is maximum. If you specify 0, Config uses 			the
    # default.
    member limit : ::Int32, "Limit"

    define_shape_methods
  end

  class DescribeConfigurationAggregatorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a ConfigurationAggregators object.
    member configuration_aggregators : ::Array(AWS::ConfigService::ConfigurationAggregator), "ConfigurationAggregators"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The input for the DescribeConfigurationRecorderStatus 			action.
  class DescribeConfigurationRecorderStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the configuration recorder. If the name is not
    # 			specified, the operation returns the status for the customer
    # managed configuration recorder configured for the 			account, if
    # applicable.
    #
    # **Note:**
    #
    # When making a request to this operation, you can only specify one
    # configuration recorder.
    member configuration_recorder_names : ::Array(::String), "ConfigurationRecorderNames"

    # For service-linked configuration recorders, you can use the service
    # principal of the linked Amazon Web Services service to specify the
    # configuration recorder. This field is only supported for Amazon Web
    # Services service principals. For third-party service-linked
    # configuration recorders, use `Arn` instead.
    member service_principal : ::String, "ServicePrincipal"

    # The Amazon Resource Name (ARN) of the configuration recorder that you
    # want to specify.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The output for the DescribeConfigurationRecorderStatus action, in JSON
  # 			format.
  class DescribeConfigurationRecorderStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains status of the specified 			recorders.
    member configuration_recorders_status : ::Array(AWS::ConfigService::ConfigurationRecorderStatus), "ConfigurationRecordersStatus"

    define_shape_methods
  end

  # The input for the DescribeConfigurationRecorders action.
  class DescribeConfigurationRecordersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of names of the configuration recorders that you want to
    # specify.
    #
    # **Note:**
    #
    # When making a request to this operation, you can only specify one
    # configuration recorder.
    member configuration_recorder_names : ::Array(::String), "ConfigurationRecorderNames"

    # For service-linked configuration recorders, you can use the service
    # principal of the linked Amazon Web Services service to specify the
    # configuration recorder. This field is only supported for Amazon Web
    # Services service principals. For third-party service-linked
    # configuration recorders, use `Arn` instead.
    member service_principal : ::String, "ServicePrincipal"

    # The Amazon Resource Name (ARN) of the configuration recorder that you
    # want to specify.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # The output for the DescribeConfigurationRecorders action.
  class DescribeConfigurationRecordersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the descriptions of the specified
    # 			configuration recorders.
    member configuration_recorders : ::Array(AWS::ConfigService::ConfigurationRecorder), "ConfigurationRecorders"

    define_shape_methods
  end

  class DescribeConformancePackComplianceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # A `ConformancePackComplianceFilters` object.
    member filters : AWS::ConfigService::ConformancePackComplianceFilters, "Filters"

    # The maximum number of Config rules within a conformance pack are
    # returned on each page.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConformancePackComplianceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # **Required.**
    # Returns a list of `ConformancePackRuleCompliance` objects.
    member conformance_pack_rule_compliance_list : ::Array(AWS::ConfigService::ConformancePackRuleCompliance), "ConformancePackRuleComplianceList", required: true

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConformancePackStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Comma-separated list of conformance pack names.
    member conformance_pack_names : ::Array(::String), "ConformancePackNames"

    # Returns a filtered list of custom or managed conformance pack
    # statuses. By default, if the filter is not defined, Config returns
    # details for all your conformance packs.
    member filters : AWS::ConfigService::DescribeConformancePacksFilters, "Filters"

    # The maximum number of conformance packs status returned on each page.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConformancePackStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ConformancePackStatusDetail` objects.
    member conformance_pack_status_details : ::Array(AWS::ConfigService::ConformancePackStatusDetail), "ConformancePackStatusDetails"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Filters for filtering results from DescribeConformancePacks and
  # DescribeConformancePackStatus by conformance pack type.
  class DescribeConformancePacksFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters results by conformance pack type. Valid values:
    #
    # - `CUSTOM` – A custom conformance pack.
    # - `MANAGED` – A managed conformance pack.
    #
    # If you specify both values, Config returns conformance packs of either
    # type.
    member types : ::Array((AWS::ConfigService::ConformancePackType | ::String)), "Types", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ConformancePackType)

    define_shape_methods
  end

  class DescribeConformancePacksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Comma-separated list of conformance pack names for which you want
    # details. If you do not specify any names, Config returns details for
    # all your conformance packs.
    member conformance_pack_names : ::Array(::String), "ConformancePackNames"

    # Returns a filtered list of custom or managed conformance packs. By
    # default, if the filter is not defined, Config returns details for all
    # your conformance packs.
    member filters : AWS::ConfigService::DescribeConformancePacksFilters, "Filters"

    # The maximum number of conformance packs returned on each page.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConformancePacksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of `ConformancePackDetail` objects.
    member conformance_pack_details : ::Array(AWS::ConfigService::ConformancePackDetail), "ConformancePackDetails"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The input for the DeliveryChannelStatus 			action.
  class DescribeDeliveryChannelStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of delivery channel names.
    member delivery_channel_names : ::Array(::String), "DeliveryChannelNames"

    define_shape_methods
  end

  # The output for the DescribeDeliveryChannelStatus action.
  class DescribeDeliveryChannelStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the status of a specified delivery 			channel.
    member delivery_channels_status : ::Array(AWS::ConfigService::DeliveryChannelStatus), "DeliveryChannelsStatus"

    define_shape_methods
  end

  # The input for the DescribeDeliveryChannels 			action.
  class DescribeDeliveryChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of delivery channel names.
    member delivery_channel_names : ::Array(::String), "DeliveryChannelNames"

    define_shape_methods
  end

  # The output for the DescribeDeliveryChannels 			action.
  class DescribeDeliveryChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list that contains the descriptions of the specified delivery
    # 			channel.
    member delivery_channels : ::Array(AWS::ConfigService::DeliveryChannel), "DeliveryChannels"

    define_shape_methods
  end

  class DescribeOrganizationConfigRuleStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of organization Config rules for which you want status
    # details. If you do not specify any names, Config returns details for
    # all your organization Config rules.
    member organization_config_rule_names : ::Array(::String), "OrganizationConfigRuleNames"

    # The maximum number of `OrganizationConfigRuleStatuses` returned on
    # each page. If you do no specify a number, Config uses the default. The
    # default is 100.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConfigRuleStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `OrganizationConfigRuleStatus` objects.
    member organization_config_rule_statuses : ::Array(AWS::ConfigService::OrganizationConfigRuleStatus), "OrganizationConfigRuleStatuses"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConfigRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of organization Config rules for which you want details. If
    # you do not specify any names, Config returns details for all your
    # organization Config rules.
    member organization_config_rule_names : ::Array(::String), "OrganizationConfigRuleNames"

    # The maximum number of organization Config rules returned on each page.
    # If you do no specify a number, Config uses the default. The default is
    # 100.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConfigRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of `OrganizationConfigRule` objects.
    member organization_config_rules : ::Array(AWS::ConfigService::OrganizationConfigRule), "OrganizationConfigRules"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConformancePackStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The names of organization conformance packs for which you want status
    # details. 			If you do not specify any names, Config returns details
    # for all your organization conformance packs.
    member organization_conformance_pack_names : ::Array(::String), "OrganizationConformancePackNames"

    # The maximum number of OrganizationConformancePackStatuses returned on
    # each page. 			If you do no specify a number, Config uses the default.
    # The default is 100.
    member limit : ::Int32, "Limit"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConformancePackStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `OrganizationConformancePackStatus` objects.
    member organization_conformance_pack_statuses : ::Array(AWS::ConfigService::OrganizationConformancePackStatus), "OrganizationConformancePackStatuses"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConformancePacksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name that you assign to an organization conformance pack.
    member organization_conformance_pack_names : ::Array(::String), "OrganizationConformancePackNames"

    # The maximum number of organization config packs returned on each page.
    # If you do no specify a 			number, Config uses the default. The default
    # is 100.
    member limit : ::Int32, "Limit"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a 			paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOrganizationConformancePacksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of OrganizationConformancePacks objects.
    member organization_conformance_packs : ::Array(AWS::ConfigService::OrganizationConformancePack), "OrganizationConformancePacks"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a 			paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePendingAggregationRequestsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of evaluation results returned on each page. 			The
    # default is maximum. If you specify 0, Config uses the 			default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePendingAggregationRequestsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a PendingAggregationRequests object.
    member pending_aggregation_requests : ::Array(AWS::ConfigService::PendingAggregationRequest), "PendingAggregationRequests"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRemediationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Config rule names of remediation configurations for which
    # you want details.
    member config_rule_names : ::Array(::String), "ConfigRuleNames", required: true

    define_shape_methods
  end

  class DescribeRemediationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a remediation configuration object.
    member remediation_configurations : ::Array(AWS::ConfigService::RemediationConfiguration), "RemediationConfigurations"

    define_shape_methods
  end

  class DescribeRemediationExceptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # An exception list of resource exception keys to be processed with the
    # current request. Config adds exception for each resource key. For
    # example, Config adds 3 exceptions for 3 resource keys.
    member resource_keys : ::Array(AWS::ConfigService::RemediationExceptionResourceKey), "ResourceKeys"

    # The maximum number of RemediationExceptionResourceKey returned on each
    # page. The default is 25. If you specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRemediationExceptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of remediation exception objects.
    member remediation_exceptions : ::Array(AWS::ConfigService::RemediationException), "RemediationExceptions"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRemediationExecutionStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # A list of resource keys to be processed with the current request. Each
    # element in the list consists of the resource type and resource ID.
    member resource_keys : ::Array(AWS::ConfigService::ResourceKey), "ResourceKeys"

    # The maximum number of RemediationExecutionStatuses returned on each
    # page. The default is maximum. If you specify 0, Config uses the
    # default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRemediationExecutionStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of remediation execution statuses objects.
    member remediation_execution_statuses : ::Array(AWS::ConfigService::RemediationExecutionStatus), "RemediationExecutionStatuses"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRetentionConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of names of retention configurations for which you want
    # 			details. If you do not specify a name, Config returns details
    # 			for all the retention configurations for that account.
    #
    # **Note:**
    #
    # Currently, Config supports only one retention 				configuration per
    # region in your account.
    member retention_configuration_names : ::Array(::String), "RetentionConfigurationNames"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRetentionConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a retention configuration object.
    member retention_configurations : ::Array(AWS::ConfigService::RetentionConfiguration), "RetentionConfigurations"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DisassociateResourceTypesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member configuration_recorder_arn : ::String, "ConfigurationRecorderArn", required: true

    # **Required.**
    # The list of resource types you want to remove from the recording group
    # of the specified configuration recorder.
    member resource_types : ::Array((AWS::ConfigService::ResourceType | ::String)), "ResourceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ResourceType), required: true

    define_shape_methods
  end

  class DisassociateResourceTypesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member configuration_recorder : AWS::ConfigService::ConfigurationRecorder, "ConfigurationRecorder", required: true

    define_shape_methods
  end

  # Identifies an Amazon Web Services resource and indicates whether it
  # complies 			with the Config rule that it was evaluated against.
  class Evaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of Amazon Web Services resource that was evaluated.
    member compliance_resource_type : ::String, "ComplianceResourceType", required: true

    # **Required.**
    # The ID of the Amazon Web Services resource that was evaluated.
    member compliance_resource_id : ::String, "ComplianceResourceId", required: true

    # **Required.**
    # Indicates whether the Amazon Web Services resource complies with the
    # Config 			rule that it was evaluated against.
    #
    # For the `Evaluation` data type, Config supports 			only the
    # `COMPLIANT`, `NON_COMPLIANT`, and 				`NOT_APPLICABLE` values. Config
    # does not support 			the `INSUFFICIENT_DATA` value for this data
    # 			type.
    #
    # Similarly, Config does not accept 				`INSUFFICIENT_DATA` as the value
    # for 				`ComplianceType` from a `PutEvaluations` 			request. For
    # example, an Lambda function for a custom Config 			rule cannot pass an
    # `INSUFFICIENT_DATA` value to Config.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType, required: true

    # **Required.**
    # The time of the event in Config that triggered the 			evaluation. For
    # event-based evaluations, the time indicates when Config created the
    # configuration item that triggered the evaluation. 			For periodic
    # evaluations, the time indicates when Config 			triggered the
    # evaluation at the frequency that you specified (for 			example, every
    # 24 hours).
    member ordering_timestamp : ::Time, "OrderingTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Supplementary information about how the evaluation determined 			the
    # compliance.
    member annotation_ : ::String, "Annotation"

    define_shape_methods
  end

  # Use EvaluationContext to group independently initiated proactive
  # resource evaluations. For example, CFN Stack. 			If you want to check
  # just a resource definition, you do not need to provide evaluation
  # context.
  class EvaluationContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique EvaluationContextIdentifier ID for an EvaluationContext.
    member evaluation_context_identifier : ::String, "EvaluationContextIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::EvaluationMode, EvaluationMode,
    {Detective, "DETECTIVE", ""},
    {Proactive, "PROACTIVE", ""},
  )

  # The configuration object for Config rule evaluation mode. The supported
  # valid values are Detective or Proactive.
  class EvaluationModeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The mode of an evaluation. The valid values are Detective or
    # Proactive.
    member mode : (AWS::ConfigService::EvaluationMode | ::String), "Mode", converter: AWS::ConfigService::Converters::EvaluationMode

    define_shape_methods
  end

  # The details of an Config evaluation. Provides the Amazon Web Services
  # 			resource that was evaluated, the compliance of the resource, related
  # 			time stamps, and supplementary information.
  class EvaluationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Uniquely identifies the evaluation result.
    member evaluation_result_identifier : AWS::ConfigService::EvaluationResultIdentifier, "EvaluationResultIdentifier"

    # Indicates whether the Amazon Web Services resource complies with the
    # Config 			rule that evaluated it.
    #
    # For the `EvaluationResult` data type, Config 			supports only the
    # `COMPLIANT`, 			`NON_COMPLIANT`, and `NOT_APPLICABLE` values.
    # 			Config does not support the `INSUFFICIENT_DATA` value 			for the
    # `EvaluationResult` data type.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType

    # The time when Config recorded the evaluation 			result.
    member result_recorded_time : ::Time, "ResultRecordedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the Config rule evaluated the Amazon Web Services
    # 			resource.
    member config_rule_invoked_time : ::Time, "ConfigRuleInvokedTime", converter: AWS::JSON::EpochSecondsConverter

    # Supplementary information about how the evaluation determined 			the
    # compliance.
    member annotation_ : ::String, "Annotation"

    # An encrypted token that associates an evaluation with an Config rule.
    # The token identifies the rule, the Amazon Web Services resource being
    # 			evaluated, and the event that triggered the evaluation.
    member result_token : ::String, "ResultToken"

    define_shape_methods
  end

  # Uniquely identifies an evaluation result.
  class EvaluationResultIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifies an Config rule used to evaluate an Amazon Web Services
    # resource, 			and provides the type and ID of the evaluated resource.
    member evaluation_result_qualifier : AWS::ConfigService::EvaluationResultQualifier, "EvaluationResultQualifier"

    # The time of the event that triggered the evaluation of your Amazon Web
    # Services 			resources. The time can indicate when Config delivered a
    # 			configuration item change notification, or it can indicate when
    # Config delivered the configuration snapshot, depending on which
    # 			event triggered the evaluation.
    member ordering_timestamp : ::Time, "OrderingTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A Unique ID for an evaluation result.
    member resource_evaluation_id : ::String, "ResourceEvaluationId"

    define_shape_methods
  end

  # Identifies an Config rule that evaluated an Amazon Web Services
  # resource, 			and provides the type and ID of the resource that the rule
  # 			evaluated.
  class EvaluationResultQualifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the Config rule that was used in the 			evaluation.
    member config_rule_name : ::String, "ConfigRuleName"

    # The type of Amazon Web Services resource that was evaluated.
    member resource_type : ::String, "ResourceType"

    # The ID of the evaluated Amazon Web Services resource.
    member resource_id : ::String, "ResourceId"

    # The mode of an evaluation. The valid values are Detective or
    # Proactive.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode

    define_shape_methods
  end

  # Returns status details of an evaluation.
  class EvaluationStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of an execution. The valid values are In_Progress,
    # Succeeded or Failed.
    member status : (AWS::ConfigService::ResourceEvaluationStatus | ::String), "Status", converter: AWS::ConfigService::Converters::ResourceEvaluationStatus, required: true

    # An explanation for failed execution status.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::EventSource, EventSource,
    {AwsConfig, "aws.config", ""},
  )

  # Specifies whether the configuration recorder excludes certain resource
  # types from being recorded. 			Use the `resourceTypes` field to enter a
  # comma-separated list of resource types you want to exclude from
  # recording.
  #
  # By default, when Config adds support for a new resource type in the
  # Region where you set up the configuration recorder, 			including global
  # resource types, Config starts recording resources of that type
  # automatically.
  #
  # **Note:**
  #
  # **How to use the exclusion recording strategy**
  #
  # To use this option, you must set the `useOnly` 				field of
  # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
  # 				to `EXCLUSION_BY_RESOURCE_TYPES`.
  #
  # Config will then record configuration changes for all supported resource
  # types, except the resource types that you specify to exclude from being
  # recorded.
  #
  # **Global resource types and the exclusion recording strategy**
  #
  # Unless specifically listed as exclusions, 				`AWS::RDS::GlobalCluster`
  # will be recorded automatically in all supported Config Regions were the
  # configuration recorder is enabled.
  #
  # IAM users, groups, roles, and customer managed policies will be recorded
  # in the Region where you set up the configuration recorder if that is a
  # Region where Config was available before February 2022. 				You cannot
  # be record the global IAM resouce types in Regions supported by Config
  # after February 2022. For a list of those Regions, 				see [Recording
  # Amazon Web Services Resources | Global
  # Resources](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-all).
  class ExclusionByResourceTypes
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A comma-separated list of resource types to exclude from recording by
    # the configuration 			recorder.
    member resource_types : ::Array((AWS::ConfigService::ResourceType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ResourceType)

    define_shape_methods
  end

  # The controls that Config uses for executing remediations.
  class ExecutionControls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A SsmControls object.
    member ssm_controls : AWS::ConfigService::SsmControls, "SsmControls"

    define_shape_methods
  end

  # Identifies an Amazon Web Services resource and indicates whether it
  # complies with the Config rule that it was evaluated against.
  class ExternalEvaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The evaluated compliance resource type. Config accepts
    # `AWS::::Account` resource type.
    member compliance_resource_type : ::String, "ComplianceResourceType", required: true

    # **Required.**
    # The evaluated compliance resource ID. Config accepts only Amazon Web
    # Services account ID.
    member compliance_resource_id : ::String, "ComplianceResourceId", required: true

    # **Required.**
    # The compliance of the Amazon Web Services resource. The valid values
    # are `COMPLIANT, NON_COMPLIANT,` and `NOT_APPLICABLE`.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType, required: true

    # **Required.**
    # The time when the compliance was recorded.
    member ordering_timestamp : ::Time, "OrderingTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Supplementary information about the reason of compliance. For example,
    # this task was completed on a specific date.
    member annotation_ : ::String, "Annotation"

    define_shape_methods
  end

  # List of each of the failed delete remediation exceptions with specific
  # reasons.
  class FailedDeleteRemediationExceptionsBatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a failure message for delete remediation exception. For
    # example, Config creates an exception due to an internal error.
    member failure_message : ::String, "FailureMessage"

    # Returns remediation exception resource key object of the failed items.
    member failed_items : ::Array(AWS::ConfigService::RemediationExceptionResourceKey), "FailedItems"

    define_shape_methods
  end

  # List of each of the failed remediations with specific reasons.
  class FailedRemediationBatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a failure message. For example, the resource is already
    # compliant.
    member failure_message : ::String, "FailureMessage"

    # Returns remediation configurations of the failed items.
    member failed_items : ::Array(AWS::ConfigService::RemediationConfiguration), "FailedItems"

    define_shape_methods
  end

  # List of each of the failed remediation exceptions with specific reasons.
  class FailedRemediationExceptionBatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a failure message. For example, the auto-remediation has
    # failed.
    member failure_message : ::String, "FailureMessage"

    # Returns remediation exception resource key object of the failed items.
    member failed_items : ::Array(AWS::ConfigService::RemediationException), "FailedItems"

    define_shape_methods
  end

  # Details about the fields such as name of the field.
  class FieldInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the field.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The configuration details for connecting to Google Cloud.
  class GcpConnectorConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The email address of the Google Cloud service account that Config uses
    # to access your Google Cloud resources. The format is
    # `SERVICE_ACCOUNT_NAME@PROJECT_ID.iam.gserviceaccount.com`.
    #
    # The project that contains this service account is the connector's
    # management project. If the connector has no `gcpOrganizationId`, it
    # can record only the management project.
    member service_account_email : ::String, "serviceAccountEmail", required: true

    # **Required.**
    # The full resource name of the Google Cloud workload identity pool
    # provider that trusts Config. The format is
    # `projects/PROJECT_NUMBER/locations/global/workloadIdentityPools/POOL_ID/providers/PROVIDER_ID`.
    member workload_identity_pool_provider : ::String, "workloadIdentityPoolProvider", required: true

    # The ID of the Google Cloud organization that contains the connector's
    # management project, which is the project of the service account in
    # `serviceAccountEmail`.
    #
    # Required if the management project belongs to an organization. A
    # connector needs an organization ID to record an entire organization or
    # more than one project. Omit it only if the management project doesn't
    # belong to an organization. In that case, the connector can record only
    # the management project.
    member gcp_organization_id : ::String, "gcpOrganizationId"

    define_shape_methods
  end

  class GetAggregateComplianceDetailsByConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # **Required.**
    # The name of the Config rule for which you want compliance
    # 			information.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # The 12-digit account ID of the source account.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The source region from where the data is aggregated.
    member aws_region : ::String, "AwsRegion", required: true

    # The resource compliance status.
    #
    # **Note:**
    #
    # For the 					`GetAggregateComplianceDetailsByConfigRuleRequest`
    # 				data type, Config supports only the `COMPLIANT` 				and
    # `NON_COMPLIANT`. Config does not support the 					`NOT_APPLICABLE` and
    # 					`INSUFFICIENT_DATA` values.
    member compliance_type : (AWS::ConfigService::ComplianceType | ::String), "ComplianceType", converter: AWS::ConfigService::Converters::ComplianceType

    # The maximum number of evaluation results returned on each page. 			The
    # default is 50. You cannot specify a number greater than 100. If 			you
    # specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateComplianceDetailsByConfigRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an AggregateEvaluationResults object.
    member aggregate_evaluation_results : ::Array(AWS::ConfigService::AggregateEvaluationResult), "AggregateEvaluationResults"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateConfigRuleComplianceSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the results based on the 			ConfigRuleComplianceSummaryFilters
    # object.
    member filters : AWS::ConfigService::ConfigRuleComplianceSummaryFilters, "Filters"

    # Groups the result based on ACCOUNT_ID or AWS_REGION.
    member group_by_key : (AWS::ConfigService::ConfigRuleComplianceSummaryGroupKey | ::String), "GroupByKey", converter: AWS::ConfigService::Converters::ConfigRuleComplianceSummaryGroupKey

    # The maximum number of evaluation results returned on each page. 			The
    # default is 1000. You cannot specify a number greater than 1000. 			If
    # you specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateConfigRuleComplianceSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Groups the result based on ACCOUNT_ID or AWS_REGION.
    member group_by_key : ::String, "GroupByKey"

    # Returns a list of AggregateComplianceCounts object.
    member aggregate_compliance_counts : ::Array(AWS::ConfigService::AggregateComplianceCount), "AggregateComplianceCounts"

    # The `nextToken` string returned on a previous page that you use 			to
    # get the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateConformancePackComplianceSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the results based on the
    # `AggregateConformancePackComplianceSummaryFilters` object.
    member filters : AWS::ConfigService::AggregateConformancePackComplianceSummaryFilters, "Filters"

    # Groups the result based on Amazon Web Services account ID or Amazon
    # Web Services Region.
    member group_by_key : (AWS::ConfigService::AggregateConformancePackComplianceSummaryGroupKey | ::String), "GroupByKey", converter: AWS::ConfigService::Converters::AggregateConformancePackComplianceSummaryGroupKey

    # The maximum number of results returned on each page. The default is
    # maximum. If you specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateConformancePackComplianceSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of `AggregateConformancePackComplianceSummary` object.
    member aggregate_conformance_pack_compliance_summaries : ::Array(AWS::ConfigService::AggregateConformancePackComplianceSummary), "AggregateConformancePackComplianceSummaries"

    # Groups the result based on Amazon Web Services account ID or Amazon
    # Web Services Region.
    member group_by_key : ::String, "GroupByKey"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateDiscoveredResourceCountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # Filters the results based on the `ResourceCountFilters` object.
    member filters : AWS::ConfigService::ResourceCountFilters, "Filters"

    # The key to group the resource counts.
    member group_by_key : (AWS::ConfigService::ResourceCountGroupKey | ::String), "GroupByKey", converter: AWS::ConfigService::Converters::ResourceCountGroupKey

    # The maximum number of GroupedResourceCount objects returned on each
    # page. The default is 1000. You cannot specify a number greater than
    # 1000. If you specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateDiscoveredResourceCountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of resources that are present in an aggregator with
    # the filters that you provide.
    member total_discovered_resources : ::Int64, "TotalDiscoveredResources", default: 0_i64, required: true

    # The key passed into the request object. If `GroupByKey` is not
    # provided, the result will be empty.
    member group_by_key : ::String, "GroupByKey"

    # Returns a list of GroupedResourceCount objects.
    member grouped_resource_counts : ::Array(AWS::ConfigService::GroupedResourceCount), "GroupedResourceCounts"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetAggregateResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # **Required.**
    # An object that identifies aggregate resource.
    member resource_identifier : AWS::ConfigService::AggregateResourceIdentifier, "ResourceIdentifier", required: true

    define_shape_methods
  end

  class GetAggregateResourceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `ConfigurationItem` object.
    member configuration_item : AWS::ConfigService::ConfigurationItem, "ConfigurationItem"

    define_shape_methods
  end

  class GetComplianceDetailsByConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule for which you want compliance
    # 			information.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # Filters the results by compliance.
    #
    # `INSUFFICIENT_DATA` is a valid `ComplianceType` that is returned when
    # an Config rule cannot be evaluated. However, `INSUFFICIENT_DATA`
    # cannot be used as a `ComplianceType` for filtering results.
    member compliance_types : ::Array((AWS::ConfigService::ComplianceType | ::String)), "ComplianceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ComplianceType)

    # The maximum number of evaluation results returned on each page. 			The
    # default is 10. You cannot specify a number greater than 100. If 			you
    # specify 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetComplianceDetailsByConfigRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the Amazon Web Services resource complies with the
    # specified 			Config rule.
    member evaluation_results : ::Array(AWS::ConfigService::EvaluationResult), "EvaluationResults"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetComplianceDetailsByResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Amazon Web Services resource for which you want
    # compliance 			information.
    member resource_type : ::String, "ResourceType"

    # The ID of the Amazon Web Services resource for which you want
    # compliance 			information.
    member resource_id : ::String, "ResourceId"

    # Filters the results by compliance.
    #
    # `INSUFFICIENT_DATA` is a valid `ComplianceType` that is returned when
    # an Config rule cannot be evaluated. However, `INSUFFICIENT_DATA`
    # cannot be used as a `ComplianceType` for filtering results.
    member compliance_types : ::Array((AWS::ConfigService::ComplianceType | ::String)), "ComplianceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ComplianceType)

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "NextToken"

    # The unique ID of Amazon Web Services resource execution for which you
    # want to retrieve evaluation results.
    #
    # **Note:**
    #
    # You need to only provide either a `ResourceEvaluationID` or a
    # `ResourceID`and `ResourceType`.
    member resource_evaluation_id : ::String, "ResourceEvaluationId"

    define_shape_methods
  end

  class GetComplianceDetailsByResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether the specified Amazon Web Services resource complies
    # each Config rule.
    member evaluation_results : ::Array(AWS::ConfigService::EvaluationResult), "EvaluationResults"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetComplianceSummaryByConfigRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of Config rules that are compliant and the 			number that
    # are noncompliant, up to a maximum of 25 for 			each.
    member compliance_summary : AWS::ConfigService::ComplianceSummary, "ComplianceSummary"

    define_shape_methods
  end

  class GetComplianceSummaryByResourceTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specify one or more resource types to get the number of 			resources
    # that are compliant and the number that are noncompliant 			for each
    # resource type.
    #
    # For this request, you can specify an Amazon Web Services resource type
    # such as 				`AWS::EC2::Instance`. You can specify that the 			resource
    # type is an Amazon Web Services account by specifying
    # 				`AWS::::Account`.
    member resource_types : ::Array(::String), "ResourceTypes"

    define_shape_methods
  end

  class GetComplianceSummaryByResourceTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of resources that are compliant and the number that 			are
    # noncompliant. If one or more resource types were provided with 			the
    # request, the numbers are returned for each resource type. The
    # 			maximum number returned is 100.
    member compliance_summaries_by_resource_type : ::Array(AWS::ConfigService::ComplianceSummaryByResourceType), "ComplianceSummariesByResourceType"

    define_shape_methods
  end

  class GetConformancePackComplianceDetailsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # A `ConformancePackEvaluationFilters` object.
    member filters : AWS::ConfigService::ConformancePackEvaluationFilters, "Filters"

    # The maximum number of evaluation results returned on each page. If you
    # do no specify a number, Config uses the default. The default is 100.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetConformancePackComplianceDetailsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the conformance pack.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # Returns a list of `ConformancePackEvaluationResult` objects.
    member conformance_pack_rule_evaluation_results : ::Array(AWS::ConfigService::ConformancePackEvaluationResult), "ConformancePackRuleEvaluationResults"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetConformancePackComplianceSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Names of conformance packs.
    member conformance_pack_names : ::Array(::String), "ConformancePackNames", required: true

    # The maximum number of conformance packs returned on each page.
    member limit : ::Int32, "Limit"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetConformancePackComplianceSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `ConformancePackComplianceSummary` objects.
    member conformance_pack_compliance_summary_list : ::Array(AWS::ConfigService::ConformancePackComplianceSummary), "ConformancePackComplianceSummaryList"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  class GetConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The details of the specified connector.
    member connector : AWS::ConfigService::Connector, "Connector", required: true

    define_shape_methods
  end

  class GetCustomRulePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your Config Custom Policy rule.
    member config_rule_name : ::String, "ConfigRuleName"

    define_shape_methods
  end

  class GetCustomRulePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy definition containing the logic for your Config Custom
    # Policy rule.
    member policy_text : ::String, "PolicyText"

    define_shape_methods
  end

  class GetDiscoveredResourceCountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The comma-separated list that specifies the resource types that 			you
    # want Config to return (for example, 				`"AWS::EC2::Instance"`,
    # 			`"AWS::IAM::User"`).
    #
    # If a value for `resourceTypes` is not specified, Config returns all
    # resource types that Config is recording in 			the region for your
    # account.
    #
    # **Note:**
    #
    # If the configuration recorder is turned off, Config 				returns an
    # empty list of ResourceCount 				objects. If the configuration recorder
    # is not recording a 				specific resource type (for example, S3
    # buckets), that resource 				type is not returned in the list of
    # ResourceCount objects.
    member resource_types : ::Array(::String), "resourceTypes"

    # The maximum number of ResourceCount objects 			returned on each page.
    # The default is 100. You cannot specify a 			number greater than 100.
    # If you specify 0, Config uses the 			default.
    member limit : ::Int32, "limit"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetDiscoveredResourceCountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total number of resources that Config is recording in 			the
    # region for your account. If you specify resource types in the
    # 			request, Config returns only the total number of resources for
    # 			those resource types.
    #
    # **Example**
    #
    # - Config is recording three resource types in the US East (Ohio)
    #   Region for your account: 25 EC2 instances, 20 IAM users, and 15 S3
    #   buckets, for a total of 60 resources.
    # - You make a call to the `GetDiscoveredResourceCounts` action and
    #   specify the resource type, `"AWS::EC2::Instances"`, in the request.
    # - Config returns 25 for `totalDiscoveredResources`.
    member total_discovered_resources : ::Int64, "totalDiscoveredResources", default: 0_i64

    # The list of `ResourceCount` objects. Each object is 			listed in
    # descending order by the number of resources.
    member resource_counts : ::Array(AWS::ConfigService::ResourceCount), "resourceCounts"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetOrganizationConfigRuleDetailedStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your organization Config rule for which you want status
    # details for member accounts.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    # A `StatusDetailFilters` object.
    member filters : AWS::ConfigService::StatusDetailFilters, "Filters"

    # The maximum number of `OrganizationConfigRuleDetailedStatus` returned
    # on each page. If you do not specify a number, Config uses the default.
    # The default is 100.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOrganizationConfigRuleDetailedStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `MemberAccountStatus` objects.
    member organization_config_rule_detailed_status : ::Array(AWS::ConfigService::MemberAccountStatus), "OrganizationConfigRuleDetailedStatus"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOrganizationConformancePackDetailedStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of organization conformance pack for which you want status
    # details for member accounts.
    member organization_conformance_pack_name : ::String, "OrganizationConformancePackName", required: true

    # An `OrganizationResourceDetailedStatusFilters` object.
    member filters : AWS::ConfigService::OrganizationResourceDetailedStatusFilters, "Filters"

    # The maximum number of `OrganizationConformancePackDetailedStatuses`
    # returned on each page. 			If you do not specify a number, Config uses
    # the default. The default is 100.
    member limit : ::Int32, "Limit"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOrganizationConformancePackDetailedStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `OrganizationConformancePackDetailedStatus` objects.
    member organization_conformance_pack_detailed_statuses : ::Array(AWS::ConfigService::OrganizationConformancePackDetailedStatus), "OrganizationConformancePackDetailedStatuses"

    # The nextToken string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class GetOrganizationCustomRulePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of your organization Config Custom Policy rule.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    define_shape_methods
  end

  class GetOrganizationCustomRulePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The policy definition containing the logic for your organization
    # Config Custom Policy rule.
    member policy_text : ::String, "PolicyText"

    define_shape_methods
  end

  # The input for the GetResourceConfigHistory 			action.
  class GetResourceConfigHistoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType, required: true

    # **Required.**
    # The ID of the resource (for example., 			`sg-xxxxxx`).
    member resource_id : ::String, "resourceId", required: true

    # The chronologically latest time in the time range for which the
    # history requested. If not specified, 			current time is taken.
    member later_time : ::Time, "laterTime", converter: AWS::JSON::EpochSecondsConverter

    # The chronologically earliest time in the time range for which the
    # history requested. If not 			specified, the action returns paginated
    # results that contain 			configuration items that start when the first
    # configuration item was 			recorded.
    member earlier_time : ::Time, "earlierTime", converter: AWS::JSON::EpochSecondsConverter

    # The chronological order for configuration items listed. By 			default,
    # the results are listed in reverse chronological 			order.
    member chronological_order : (AWS::ConfigService::ChronologicalOrder | ::String), "chronologicalOrder", converter: AWS::ConfigService::Converters::ChronologicalOrder

    # The maximum number of configuration items returned on each 			page.
    # The default is 10. You cannot specify a number greater than 			100. If
    # you specify 0, Config uses the default.
    member limit : ::Int32, "limit"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  # The output for the GetResourceConfigHistory 			action.
  class GetResourceConfigHistoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ConfigurationItems` Objects. Contatins the configuration
    # history for one or more 			resources.
    member configuration_items : ::Array(AWS::ConfigService::ConfigurationItem), "configurationItems"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetResourceEvaluationSummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique `ResourceEvaluationId` of Amazon Web Services resource
    # execution for which you want to retrieve the evaluation summary.
    member resource_evaluation_id : ::String, "ResourceEvaluationId", required: true

    define_shape_methods
  end

  class GetResourceEvaluationSummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique `ResourceEvaluationId` of Amazon Web Services resource
    # execution for which you want to retrieve the evaluation summary.
    member resource_evaluation_id : ::String, "ResourceEvaluationId"

    # Lists results of the mode that you requested to retrieve the resource
    # evaluation summary. The valid values are Detective or Proactive.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode

    # Returns an `EvaluationStatus` object.
    member evaluation_status : AWS::ConfigService::EvaluationStatus, "EvaluationStatus"

    # The start timestamp when Config rule starts evaluating compliance for
    # the provided resource details.
    member evaluation_start_timestamp : ::Time, "EvaluationStartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The compliance status of the resource evaluation summary.
    member compliance : (AWS::ConfigService::ComplianceType | ::String), "Compliance", converter: AWS::ConfigService::Converters::ComplianceType

    # Returns an `EvaluationContext` object.
    member evaluation_context : AWS::ConfigService::EvaluationContext, "EvaluationContext"

    # Returns a `ResourceDetails` object.
    member resource_details : AWS::ConfigService::ResourceDetails, "ResourceDetails"

    define_shape_methods
  end

  class GetStoredQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query.
    member query_name : ::String, "QueryName", required: true

    define_shape_methods
  end

  class GetStoredQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `StoredQuery` object.
    member stored_query : AWS::ConfigService::StoredQuery, "StoredQuery"

    define_shape_methods
  end

  # The count of resources that are grouped by the group name.
  class GroupedResourceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the group that can be region, account ID, or resource
    # type. For example, region1, region2 if the region was chosen as
    # `GroupByKey`.
    member group_name : ::String, "GroupName", required: true

    # **Required.**
    # The number of resources in the group.
    member resource_count : ::Int64, "ResourceCount", default: 0_i64, required: true

    define_shape_methods
  end

  struct IdempotentParameterMismatchPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Using the same client token with one or more different parameters.
  # Specify a new client token with the parameter changes and try again.
  class IdempotentParameterMismatch < ServiceError
    json_error IdempotentParameterMismatchPayload, message: message, message_key: "message"
  end

  struct InsufficientDeliveryPolicyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Your Amazon S3 bucket policy does not allow Config to 			write to it.
  class InsufficientDeliveryPolicyException < ServiceError
    json_error InsufficientDeliveryPolicyExceptionPayload, message: message, message_key: "message"
  end

  struct InsufficientPermissionsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Indicates one of the following errors:
  #
  # - For
  #   [PutConfigRule](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConfigRule.html),
  #   the rule cannot be created because the IAM role assigned to Config
  #   lacks permissions to perform the config:Put* action.
  # - For
  #   [PutConfigRule](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConfigRule.html),
  #   the Lambda function cannot be invoked. Check the function ARN, and
  #   check the function's permissions.
  # - For
  #   [PutOrganizationConfigRule](https://docs.aws.amazon.com/config/latest/APIReference/API_PutOrganizationConfigRule.html),
  #   organization Config rule cannot be created because you do not have
  #   permissions to call IAM `GetRole` action or create a service-linked
  #   role.
  # - For
  #   [PutConformancePack](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConformancePack.html)
  #   and
  #   [PutOrganizationConformancePack](https://docs.aws.amazon.com/config/latest/APIReference/API_PutOrganizationConformancePack.html),
  #   a conformance pack cannot be created because you do not have the
  #   following permissions: You do not have permission to call IAM
  #   `GetRole` action or create a service-linked role.
  # - You do not have permission to read Amazon S3 bucket or call
  #   SSM:GetDocument.
  #
  # For
  # [PutServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutServiceLinkedConfigurationRecorder.html),
  # a service-linked configuration recorder cannot be created because you do
  # not have the following permissions: IAM `CreateServiceLinkedRole`.
  #
  # For
  # [PutConnector](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConnector.html),
  # a connector cannot be created because you do not have the following
  # permissions: IAM `CreateServiceLinkedRole`.
  class InsufficientPermissionsException < ServiceError
    json_error InsufficientPermissionsExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidConfigurationRecorderNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration recorder name is not valid. The prefix
  # "`AWSConfigurationRecorderFor`" is reserved for service-linked
  # configuration recorders.
  class InvalidConfigurationRecorderNameException < ServiceError
    json_error InvalidConfigurationRecorderNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidDeliveryChannelNameExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified delivery channel name is not valid.
  class InvalidDeliveryChannelNameException < ServiceError
    json_error InvalidDeliveryChannelNameExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidExpressionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The syntax of the query is incorrect.
  class InvalidExpressionException < ServiceError
    json_error InvalidExpressionExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidLimitExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified limit is outside the allowable range.
  class InvalidLimitException < ServiceError
    json_error InvalidLimitExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidNextTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified next token is not valid. Specify the 				`nextToken`
  # string that was returned in the previous 			response to get the next
  # page of results.
  class InvalidNextTokenException < ServiceError
    json_error InvalidNextTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # One or more of the specified parameters are not valid. Verify 			that
  # your parameters are valid and try again.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRecordingGroupExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # One of the following errors:
  #
  # - You have provided a combination of parameter values that is not valid.
  #   For example: Setting the `allSupported` field of
  #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
  #   to `true`, but providing a non-empty list for the `resourceTypes`field
  #   of
  #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html).
  # - Setting the `allSupported` field of
  #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
  #   to `true`, but also setting the `useOnly` field of
  #   [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
  #   to `EXCLUSION_BY_RESOURCE_TYPES`.
  #
  # Every parameter is either null, false, or empty.
  #
  # You have reached the limit of the number of resource types you can
  # provide for the recording group.
  #
  # You have provided resource types or a recording strategy that are not
  # valid.
  class InvalidRecordingGroupException < ServiceError
    json_error InvalidRecordingGroupExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidResultTokenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified `ResultToken` is not valid.
  class InvalidResultTokenException < ServiceError
    json_error InvalidResultTokenExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidRoleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have provided a null or empty Amazon Resource Name (ARN) for the IAM
  # role assumed by Config and used by the customer managed configuration
  # recorder.
  class InvalidRoleException < ServiceError
    json_error InvalidRoleExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidS3KeyPrefixExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon S3 key prefix is not valid.
  class InvalidS3KeyPrefixException < ServiceError
    json_error InvalidS3KeyPrefixExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidS3KmsKeyArnExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon KMS Key ARN is not valid.
  class InvalidS3KmsKeyArnException < ServiceError
    json_error InvalidS3KmsKeyArnExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidSNSTopicARNExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon SNS topic does not exist.
  class InvalidSNSTopicARNException < ServiceError
    json_error InvalidSNSTopicARNExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidTimeRangeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified time range is not valid. The earlier time is not
  # 			chronologically before the later time.
  class InvalidTimeRangeException < ServiceError
    json_error InvalidTimeRangeExceptionPayload, message: message, message_key: "message"
  end

  struct LastDeliveryChannelDeleteFailedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You cannot delete the delivery channel you specified because the
  # customer managed configuration recorder is running.
  class LastDeliveryChannelDeleteFailedException < ServiceError
    json_error LastDeliveryChannelDeleteFailedExceptionPayload, message: message, message_key: "message"
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # For `PutServiceLinkedConfigurationRecorder` API, this exception 			is
  # thrown if the number of service-linked roles in the account exceeds the
  # limit.
  #
  # For `StartConfigRulesEvaluation` API, this exception 			is thrown if an
  # evaluation is in progress or if you call the StartConfigRulesEvaluation
  # API more than once per 			minute.
  #
  # For `PutConfigurationAggregator` API, this exception 			is thrown if the
  # number of accounts and aggregators exceeds the 			limit.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  class ListAggregateDiscoveredResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # **Required.**
    # The type of resources that you want Config to list in the response.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "ResourceType", converter: AWS::ConfigService::Converters::ResourceType, required: true

    # Filters the results based on the `ResourceFilters` object.
    member filters : AWS::ConfigService::ResourceFilters, "Filters"

    # The maximum number of resource identifiers returned on each page. You
    # cannot specify a number greater than 100. If you specify 0, Config
    # uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAggregateDiscoveredResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of `ResourceIdentifiers` objects.
    member resource_identifiers : ::Array(AWS::ConfigService::AggregateResourceIdentifier), "ResourceIdentifiers"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationRecordersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results based on a list of `ConfigurationRecorderFilter`
    # objects that you specify.
    member filters : ::Array(AWS::ConfigService::ConfigurationRecorderFilter), "Filters"

    # The maximum number of results to include in the response.
    member max_results : ::Int32, "MaxResults"

    # The `NextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConfigurationRecordersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `ConfigurationRecorderSummary` objects that includes.
    member configuration_recorder_summaries : ::Array(AWS::ConfigService::ConfigurationRecorderSummary), "ConfigurationRecorderSummaries", required: true

    # The `NextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConformancePackComplianceScoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results based on the
    # `ConformancePackComplianceScoresFilters`.
    member filters : AWS::ConfigService::ConformancePackComplianceScoresFilters, "Filters"

    # Determines the order in which conformance pack compliance scores are
    # sorted. Either in ascending or descending order.
    #
    # By default, conformance pack compliance scores are sorted in
    # alphabetical order by name of the conformance pack. Conformance pack
    # compliance scores are sorted in reverse alphabetical order if you
    # enter `DESCENDING`.
    #
    # You can sort conformance pack compliance scores by the numerical value
    # of the compliance score by entering `SCORE` in the `SortBy` action.
    # When compliance scores are sorted by `SCORE`, conformance packs with a
    # compliance score of `INSUFFICIENT_DATA` will be last when sorting by
    # ascending order and first when sorting by descending order.
    member sort_order : (AWS::ConfigService::SortOrder | ::String), "SortOrder", converter: AWS::ConfigService::Converters::SortOrder

    # Sorts your conformance pack compliance scores in either ascending or
    # descending order, depending on `SortOrder`.
    #
    # By default, conformance pack compliance scores are sorted in
    # alphabetical order by name of the conformance pack. 			Enter `SCORE`,
    # to sort conformance pack compliance scores by the numerical value of
    # the compliance score.
    member sort_by : (AWS::ConfigService::SortBy | ::String), "SortBy", converter: AWS::ConfigService::Converters::SortBy

    # The maximum number of conformance pack compliance scores returned on
    # each page.
    member limit : ::Int32, "Limit"

    # The `nextToken` string in a prior request that you can use to get the
    # paginated response for the next set of conformance pack compliance
    # scores.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConformancePackComplianceScoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `ConformancePackComplianceScore` objects.
    member conformance_pack_compliance_scores : ::Array(AWS::ConfigService::ConformancePackComplianceScore), "ConformancePackComplianceScores", required: true

    # The `nextToken` string that you can use to get the next page of
    # results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum number of results to include in the response.
    member max_results : ::Int32, "MaxResults"

    # The `NextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    # Filters the results based on a list of `ConnectorFilter` objects that
    # you specify.
    member filters : ::Array(AWS::ConfigService::ConnectorFilter), "Filters"

    define_shape_methods
  end

  class ListConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `ConnectorSummary` objects.
    member connector_summaries : ::Array(AWS::ConfigService::ConnectorSummary), "ConnectorSummaries", required: true

    # The `NextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of resources that you want Config to list in the 			response.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType, required: true

    # The IDs of only those resources that you want Config to 			list in the
    # response. If you do not specify this parameter, Config lists all
    # resources of the specified type that it has 			discovered. You can
    # list a minimum of 1 resourceID and a maximum of 20 resourceIds.
    member resource_ids : ::Array(::String), "resourceIds"

    # The custom name of only those resources that you want Config to list
    # in the response. If you do not specify this 			parameter, Config lists
    # all resources of the specified type that 			it has discovered.
    member resource_name : ::String, "resourceName"

    # The maximum number of resource identifiers returned on each 			page.
    # The default is 100. You cannot specify a number greater than 			100.
    # If you specify 0, Config uses the default.
    member limit : ::Int32, "limit"

    # Specifies whether Config includes deleted resources in the 			results.
    # By default, deleted resources are not included.
    member include_deleted_resources : ::Bool, "includeDeletedResources"

    # The `nextToken` string returned on a previous page 			that you use to
    # get the next page of results in a paginated 			response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDiscoveredResourcesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details that identify a resource that is discovered by Config,
    # including the resource type, ID, and (if available) the 			custom
    # resource name.
    member resource_identifiers : ::Array(AWS::ConfigService::ResourceIdentifier), "resourceIdentifiers"

    # The string that you use in a subsequent request to get the next
    # 			page of results in a paginated response.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListResourceEvaluationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `ResourceEvaluationFilters` object.
    member filters : AWS::ConfigService::ResourceEvaluationFilters, "Filters"

    # The maximum number of evaluations returned on each page. The default
    # is 10. 			You cannot specify a number greater than 100. If you specify
    # 0, Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceEvaluationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `ResourceEvaluations` object.
    member resource_evaluations : ::Array(AWS::ConfigService::ResourceEvaluation), "ResourceEvaluations"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListStoredQueriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The nextToken string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    # The maximum number of results to be returned with a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListStoredQueriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of `StoredQueryMetadata` objects.
    member stored_query_metadata : ::Array(AWS::ConfigService::StoredQueryMetadata), "StoredQueryMetadata"

    # If the previous paginated request didn't return all of the remaining
    # results, the response object's `NextToken` parameter value is set to a
    # token. 			To retrieve the next set of results, call this operation
    # again and assign that token to the request object's `NextToken`
    # parameter. 			If there are no remaining results, the previous response
    # object's `NextToken` parameter is set to `null`.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags. The following resources are supported:
    #
    # - `ConfigurationRecorder`
    # - `ConfigRule`
    # - `OrganizationConfigRule`
    # - `ConformancePack`
    # - `OrganizationConformancePack`
    # - `ConfigurationAggregator`
    # - `AggregationAuthorization`
    # - `StoredQuery`
    # - `Connector`
    member resource_arn : ::String, "ResourceArn", required: true

    # The maximum number of tags returned on each page. The limit maximum is
    # 50. You cannot specify a number greater than 50. If you specify 0,
    # Config uses the default.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags for the resource.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    # The `nextToken` string returned on a previous page that you use to get
    # the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct MaxActiveResourcesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of active custom resource types in your
  # account. There is a limit of 100,000. 			Delete unused resources using
  # [DeleteResourceConfig](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteResourceConfig.html)
  # .
  class MaxActiveResourcesExceededException < ServiceError
    json_error MaxActiveResourcesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfConfigRulesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Failed to add the Config rule because the account already 			contains
  # the maximum number of 1000 rules. Consider deleting any 			deactivated
  # rules before you add new rules.
  class MaxNumberOfConfigRulesExceededException < ServiceError
    json_error MaxNumberOfConfigRulesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfConfigurationRecordersExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of configuration recorders you
  # can 			create.
  class MaxNumberOfConfigurationRecordersExceededException < ServiceError
    json_error MaxNumberOfConfigurationRecordersExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfConformancePacksExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of conformance packs you can
  # create in an account. For more information, see [Service
  # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
  # in the *Config Developer Guide*.
  class MaxNumberOfConformancePacksExceededException < ServiceError
    json_error MaxNumberOfConformancePacksExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfConnectorsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of connectors in your account.
  class MaxNumberOfConnectorsExceededException < ServiceError
    json_error MaxNumberOfConnectorsExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfDeliveryChannelsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of delivery channels 			you can
  # create.
  class MaxNumberOfDeliveryChannelsExceededException < ServiceError
    json_error MaxNumberOfDeliveryChannelsExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfOrganizationConfigRulesExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of organization Config rules
  # you can create. For more information, see see [Service
  # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
  # in the *Config Developer Guide*.
  class MaxNumberOfOrganizationConfigRulesExceededException < ServiceError
    json_error MaxNumberOfOrganizationConfigRulesExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfOrganizationConformancePacksExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of organization conformance
  # packs you can create in an account. For more information, see [Service
  # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
  # in the *Config Developer Guide*.
  class MaxNumberOfOrganizationConformancePacksExceededException < ServiceError
    json_error MaxNumberOfOrganizationConformancePacksExceededExceptionPayload, message: message, message_key: "message"
  end

  struct MaxNumberOfRetentionConfigurationsExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Failed to add the retention configuration because a retention
  # configuration with that name already exists.
  class MaxNumberOfRetentionConfigurationsExceededException < ServiceError
    json_error MaxNumberOfRetentionConfigurationsExceededExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::MaximumExecutionFrequency, MaximumExecutionFrequency,
    {OneHour, "One_Hour", ""},
    {ThreeHours, "Three_Hours", ""},
    {SixHours, "Six_Hours", ""},
    {TwelveHours, "Twelve_Hours", ""},
    {TwentyFourHours, "TwentyFour_Hours", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::MemberAccountRuleStatus, MemberAccountRuleStatus,
    {CreateSuccessful, "CREATE_SUCCESSFUL", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteSuccessful, "DELETE_SUCCESSFUL", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {UpdateSuccessful, "UPDATE_SUCCESSFUL", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Organization Config rule creation or deletion status in each member
  # account. This includes the name of the rule, the status, error code and
  # error message when the rule creation or deletion failed.
  class MemberAccountStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of a member account.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The name of Config rule deployed in the member account.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # Indicates deployment status for Config rule in the member account.
    # 			When management account calls `PutOrganizationConfigRule` action
    # for the first time, Config rule status is created in the member
    # account. 			When management account calls `PutOrganizationConfigRule`
    # action for the second time, Config rule status is updated in the
    # member account. 			Config rule status is deleted when the management
    # account deletes `OrganizationConfigRule` and disables service access
    # for `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the rule to:
    #
    # - `CREATE_SUCCESSFUL` when Config rule has been created in the member
    #   account.
    # - `CREATE_IN_PROGRESS` when Config rule is being created in the member
    #   account.
    # - `CREATE_FAILED` when Config rule creation has failed in the member
    #   account.
    # - `DELETE_FAILED` when Config rule deletion has failed in the member
    #   account.
    # - `DELETE_IN_PROGRESS` when Config rule is being deleted in the member
    #   account.
    # - `DELETE_SUCCESSFUL` when Config rule has been deleted in the member
    #   account.
    # - `UPDATE_SUCCESSFUL` when Config rule has been updated in the member
    #   account.
    # - `UPDATE_IN_PROGRESS` when Config rule is being updated in the member
    #   account.
    # - `UPDATE_FAILED` when Config rule deletion has failed in the member
    #   account.
    member member_account_rule_status : (AWS::ConfigService::MemberAccountRuleStatus | ::String), "MemberAccountRuleStatus", converter: AWS::ConfigService::Converters::MemberAccountRuleStatus, required: true

    # An error code that is returned when Config rule creation or deletion
    # failed in the member account.
    member error_code : ::String, "ErrorCode"

    # An error message indicating that Config rule account creation or
    # deletion has failed due to an error in the member account.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of the last status update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::MessageType, MessageType,
    {ConfigurationItemChangeNotification, "ConfigurationItemChangeNotification", ""},
    {ConfigurationSnapshotDeliveryCompleted, "ConfigurationSnapshotDeliveryCompleted", ""},
    {ScheduledNotification, "ScheduledNotification", ""},
    {OversizedConfigurationItemChangeNotification, "OversizedConfigurationItemChangeNotification", ""},
  )

  struct NoAvailableConfigurationRecorderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # There are no customer managed configuration recorders available to
  # record your resources. Use the
  # [PutConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConfigurationRecorder.html)
  # operation to create the customer managed configuration 			recorder.
  class NoAvailableConfigurationRecorderException < ServiceError
    json_error NoAvailableConfigurationRecorderExceptionPayload, message: message, message_key: "message"
  end

  struct NoAvailableDeliveryChannelExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # There is no delivery channel available to record 			configurations.
  class NoAvailableDeliveryChannelException < ServiceError
    json_error NoAvailableDeliveryChannelExceptionPayload, message: message, message_key: "message"
  end

  struct NoAvailableOrganizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Organization is no longer available.
  class NoAvailableOrganizationException < ServiceError
    json_error NoAvailableOrganizationExceptionPayload, message: message, message_key: "message"
  end

  struct NoRunningConfigurationRecorderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # There is no configuration recorder running.
  class NoRunningConfigurationRecorderException < ServiceError
    json_error NoRunningConfigurationRecorderExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchBucketExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The specified Amazon S3 bucket does not exist.
  class NoSuchBucketException < ServiceError
    json_error NoSuchBucketExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchConfigRuleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The Config rule in the request is not valid. Verify that the rule is an
  # Config Process Check rule, that the rule name is correct, and that valid
  # Amazon Resouce Names (ARNs) are used before trying again.
  class NoSuchConfigRuleException < ServiceError
    json_error NoSuchConfigRuleExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchConfigRuleInConformancePackExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Config rule that you passed in the filter does not exist.
  class NoSuchConfigRuleInConformancePackException < ServiceError
    json_error NoSuchConfigRuleInConformancePackExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchConfigurationAggregatorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a configuration aggregator that does not exist.
  class NoSuchConfigurationAggregatorException < ServiceError
    json_error NoSuchConfigurationAggregatorExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchConfigurationRecorderExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a configuration recorder that does not 			exist.
  class NoSuchConfigurationRecorderException < ServiceError
    json_error NoSuchConfigurationRecorderExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchConformancePackExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You specified one or more conformance packs that do not exist.
  class NoSuchConformancePackException < ServiceError
    json_error NoSuchConformancePackExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchDeliveryChannelExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a delivery channel that does not 			exist.
  class NoSuchDeliveryChannelException < ServiceError
    json_error NoSuchDeliveryChannelExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchOrganizationConfigRuleExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The Config rule in the request is not valid. Verify that the rule is an
  # organization Config Process Check rule, that the rule name is correct,
  # and that valid Amazon Resouce Names (ARNs) are used before trying again.
  class NoSuchOrganizationConfigRuleException < ServiceError
    json_error NoSuchOrganizationConfigRuleExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchOrganizationConformancePackExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Config organization conformance pack that you passed in the filter does
  # not exist.
  #
  # For DeleteOrganizationConformancePack, you tried to delete an
  # organization conformance pack that does not exist.
  class NoSuchOrganizationConformancePackException < ServiceError
    json_error NoSuchOrganizationConformancePackExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchRemediationConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You specified an Config rule without a remediation configuration.
  class NoSuchRemediationConfigurationException < ServiceError
    json_error NoSuchRemediationConfigurationExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchRemediationExceptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You tried to delete a remediation exception that does not exist.
  class NoSuchRemediationExceptionException < ServiceError
    json_error NoSuchRemediationExceptionExceptionPayload, message: message, message_key: "message"
  end

  struct NoSuchRetentionConfigurationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a retention configuration that does not exist.
  class NoSuchRetentionConfigurationException < ServiceError
    json_error NoSuchRetentionConfigurationExceptionPayload, message: message, message_key: "message"
  end

  struct OrganizationAccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # For `PutConfigurationAggregator` API, you can see this exception for the
  # following reasons:
  #
  # - No permission to call `EnableAWSServiceAccess` API
  # - The configuration aggregator cannot be updated because your Amazon Web
  #   Services Organization management account or the delegated
  #   administrator role changed. Delete this aggregator and create a new
  #   one with the current Amazon Web Services Organization.
  # - The configuration aggregator is associated with a previous Amazon Web
  #   Services Organization and Config cannot aggregate data with current
  #   Amazon Web Services Organization. Delete this aggregator and create a
  #   new one with the current Amazon Web Services Organization.
  # - You are not a registered delegated administrator for Config with
  #   permissions to call `ListDelegatedAdministrators` API. Ensure that the
  #   management account registers delagated administrator for Config
  #   service principal name before the delegated administrator creates an
  #   aggregator.
  #
  # For all `OrganizationConfigRule` and `OrganizationConformancePack` APIs,
  # Config throws an exception if APIs are called from member accounts. All
  # APIs must be called from organization management account.
  class OrganizationAccessDeniedException < ServiceError
    json_error OrganizationAccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # This object contains regions to set up the aggregator and an IAM 			role
  # to retrieve organization details.
  class OrganizationAggregationSource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ARN of the IAM role used to retrieve Amazon Web Services Organization
    # details 			associated with the aggregator account.
    member role_arn : ::String, "RoleArn", required: true

    # The source regions being aggregated.
    member aws_regions : ::Array(::String), "AwsRegions"

    # If true, aggregate existing Config regions and future 			regions.
    member all_aws_regions : ::Bool, "AllAwsRegions", default: false

    define_shape_methods
  end

  struct OrganizationAllFeaturesNotEnabledExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Config resource cannot be created because your organization does not
  # have all features enabled.
  class OrganizationAllFeaturesNotEnabledException < ServiceError
    json_error OrganizationAllFeaturesNotEnabledExceptionPayload, message: message, message_key: "message"
  end

  # An organization Config rule that has information about Config rules that
  # Config creates in member accounts.
  class OrganizationConfigRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you assign to organization Config rule.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of organization Config rule.
    member organization_config_rule_arn : ::String, "OrganizationConfigRuleArn", required: true

    # An `OrganizationManagedRuleMetadata` object.
    member organization_managed_rule_metadata : AWS::ConfigService::OrganizationManagedRuleMetadata, "OrganizationManagedRuleMetadata"

    # An `OrganizationCustomRuleMetadata` object.
    member organization_custom_rule_metadata : AWS::ConfigService::OrganizationCustomRuleMetadata, "OrganizationCustomRuleMetadata"

    # A comma-separated list of accounts excluded from organization Config
    # rule.
    member excluded_accounts : ::Array(::String), "ExcludedAccounts"

    # The timestamp of the last update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    # An 			object that specifies metadata for your organization's Config
    # Custom Policy rule. The metadata includes the runtime system in use,
    # which accounts have 			debug logging enabled, and other custom rule
    # metadata, such as resource type, resource 			ID of Amazon Web Services
    # resource, and organization trigger types that initiate Config to
    # evaluate Amazon Web Services resources against a rule.
    member organization_custom_policy_rule_metadata : AWS::ConfigService::OrganizationCustomPolicyRuleMetadataNoPolicy, "OrganizationCustomPolicyRuleMetadata"

    define_shape_methods
  end

  # Returns the status for an organization Config rule in an organization.
  class OrganizationConfigRuleStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you assign to organization Config rule.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    # **Required.**
    # Indicates deployment status of an organization Config rule. 			When
    # management account calls PutOrganizationConfigRule action for the
    # first time, Config rule status is created in all the member accounts.
    # 			When management account calls PutOrganizationConfigRule action for
    # the second time, Config rule status is updated in all the member
    # accounts. Additionally, Config rule status is updated when one or more
    # member accounts join or leave an organization. 			Config rule status
    # is deleted when the management account deletes OrganizationConfigRule
    # in all the member accounts and disables service access for
    # `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the rule to:
    #
    # - `CREATE_SUCCESSFUL` when an organization Config rule has been
    #   successfully created in all the member accounts.
    # - `CREATE_IN_PROGRESS` when an organization Config rule creation is in
    #   progress.
    # - `CREATE_FAILED` when an organization Config rule creation failed in
    #   one or more member accounts within that organization.
    # - `DELETE_FAILED` when an organization Config rule deletion failed in
    #   one or more member accounts within that organization.
    # - `DELETE_IN_PROGRESS` when an organization Config rule deletion is in
    #   progress.
    # - `DELETE_SUCCESSFUL` when an organization Config rule has been
    #   successfully deleted from all the member accounts.
    # - `UPDATE_SUCCESSFUL` when an organization Config rule has been
    #   successfully updated in all the member accounts.
    # - `UPDATE_IN_PROGRESS` when an organization Config rule update is in
    #   progress.
    # - `UPDATE_FAILED` when an organization Config rule update failed in
    #   one or more member accounts within that organization.
    member organization_rule_status : (AWS::ConfigService::OrganizationRuleStatus | ::String), "OrganizationRuleStatus", converter: AWS::ConfigService::Converters::OrganizationRuleStatus, required: true

    # An error code that is returned when organization Config rule creation
    # or deletion has failed.
    member error_code : ::String, "ErrorCode"

    # An error message indicating that organization Config rule creation or
    # deletion failed due to an error.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of the last update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::OrganizationConfigRuleTriggerType, OrganizationConfigRuleTriggerType,
    {ConfigurationItemChangeNotification, "ConfigurationItemChangeNotification", ""},
    {OversizedConfigurationItemChangeNotifcation, "OversizedConfigurationItemChangeNotification", ""},
    {ScheduledNotification, "ScheduledNotification", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::OrganizationConfigRuleTriggerTypeNoSN, OrganizationConfigRuleTriggerTypeNoSN,
    {ConfigurationItemChangeNotification, "ConfigurationItemChangeNotification", ""},
    {OversizedConfigurationItemChangeNotifcation, "OversizedConfigurationItemChangeNotification", ""},
  )

  # An organization conformance pack that has information about conformance
  # packs that Config creates in member accounts.
  class OrganizationConformancePack
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name you assign to an organization conformance pack.
    member organization_conformance_pack_name : ::String, "OrganizationConformancePackName", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of organization conformance pack.
    member organization_conformance_pack_arn : ::String, "OrganizationConformancePackArn", required: true

    # **Required.**
    # Last time when organization conformation pack was updated.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The name of the Amazon S3 bucket where Config stores conformance pack
    # templates.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_bucket : ::String, "DeliveryS3Bucket"

    # Any folder structure you want to add to an Amazon S3 bucket.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_key_prefix : ::String, "DeliveryS3KeyPrefix"

    # A list of `ConformancePackInputParameter` objects.
    member conformance_pack_input_parameters : ::Array(AWS::ConfigService::ConformancePackInputParameter), "ConformancePackInputParameters"

    # A comma-separated list of accounts excluded from organization
    # conformance pack.
    member excluded_accounts : ::Array(::String), "ExcludedAccounts"

    define_shape_methods
  end

  # Organization conformance pack creation or deletion status in each member
  # account. 			This includes the name of the conformance pack, the status,
  # error code and error message 			when the conformance pack creation or
  # deletion failed.
  class OrganizationConformancePackDetailedStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of a member account.
    member account_id : ::String, "AccountId", required: true

    # **Required.**
    # The name of conformance pack deployed in the member account.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # **Required.**
    # Indicates deployment status for conformance pack in a member account.
    # 			When management account calls `PutOrganizationConformancePack`
    # action for the first time, conformance pack status is created in the
    # member account. 			When management account calls
    # `PutOrganizationConformancePack` action for the second time,
    # conformance pack status is updated in the member account.
    # 			Conformance pack status is deleted when the management account
    # deletes `OrganizationConformancePack` and disables service access for
    # `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the conformance pack to:
    #
    # - `CREATE_SUCCESSFUL` when conformance pack has been created in the
    #   member account.
    # - `CREATE_IN_PROGRESS` when conformance pack is being created in the
    #   member account.
    # - `CREATE_FAILED` when conformance pack creation has failed in the
    #   member account.
    # - `DELETE_FAILED` when conformance pack deletion has failed in the
    #   member account.
    # - `DELETE_IN_PROGRESS` when conformance pack is being deleted in the
    #   member account.
    # - `DELETE_SUCCESSFUL` when conformance pack has been deleted in the
    #   member account.
    # - `UPDATE_SUCCESSFUL` when conformance pack has been updated in the
    #   member account.
    # - `UPDATE_IN_PROGRESS` when conformance pack is being updated in the
    #   member account.
    # - `UPDATE_FAILED` when conformance pack deletion has failed in the
    #   member account.
    member status : (AWS::ConfigService::OrganizationResourceDetailedStatus | ::String), "Status", converter: AWS::ConfigService::Converters::OrganizationResourceDetailedStatus, required: true

    # An error code that is returned when conformance pack creation or
    # 			deletion failed in the member account.
    member error_code : ::String, "ErrorCode"

    # An error message indicating that conformance pack account creation or
    # deletion 			has failed due to an error in the member account.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of the last status update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Returns the status for an organization conformance pack in an
  # organization.
  class OrganizationConformancePackStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you assign to organization conformance pack.
    member organization_conformance_pack_name : ::String, "OrganizationConformancePackName", required: true

    # **Required.**
    # Indicates deployment status of an organization conformance pack.
    # 			When management account calls PutOrganizationConformancePack for
    # the first time, 			conformance pack status is created in all the
    # member accounts. 			When management account calls
    # PutOrganizationConformancePack for the second time, 			conformance
    # pack status is updated in all the member accounts. 			Additionally,
    # conformance pack status is updated when one or more member accounts
    # join or leave an 			organization. 			Conformance pack status is
    # deleted when the management account deletes
    # 			OrganizationConformancePack in all the member accounts and disables
    # service 			access for `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the conformance pack to:
    #
    # - `CREATE_SUCCESSFUL` when an organization conformance pack has been
    #   successfully created in all the member accounts.
    # - `CREATE_IN_PROGRESS` when an organization conformance pack creation
    #   is in progress.
    # - `CREATE_FAILED` when an organization conformance pack creation
    #   failed in one or more member accounts within that organization.
    # - `DELETE_FAILED` when an organization conformance pack deletion
    #   failed in one or more member accounts within that organization.
    # - `DELETE_IN_PROGRESS` when an organization conformance pack deletion
    #   is in progress.
    # - `DELETE_SUCCESSFUL` when an organization conformance pack has been
    #   successfully deleted from all the member accounts.
    # - `UPDATE_SUCCESSFUL` when an organization conformance pack has been
    #   successfully updated in all the member accounts.
    # - `UPDATE_IN_PROGRESS` when an organization conformance pack update is
    #   in progress.
    # - `UPDATE_FAILED` when an organization conformance pack update failed
    #   in one or more member accounts within that organization.
    member status : (AWS::ConfigService::OrganizationResourceStatus | ::String), "Status", converter: AWS::ConfigService::Converters::OrganizationResourceStatus, required: true

    # An error code that is returned when organization conformance pack
    # creation or deletion has failed in a member account.
    member error_code : ::String, "ErrorCode"

    # An error message indicating that organization conformance pack
    # creation or deletion failed due to an error.
    member error_message : ::String, "ErrorMessage"

    # The timestamp of the last update.
    member last_update_time : ::Time, "LastUpdateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct OrganizationConformancePackTemplateValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a template that is not valid or supported.
  class OrganizationConformancePackTemplateValidationException < ServiceError
    json_error OrganizationConformancePackTemplateValidationExceptionPayload, message: message, message_key: "message"
  end

  # An 			object that specifies metadata for your organization's Config
  # Custom Policy rule. The metadata includes the runtime system in use,
  # which accounts have 			debug logging enabled, and other custom rule
  # metadata, such as resource type, resource 			ID of Amazon Web Services
  # resource, and organization trigger types that initiate Config to
  # evaluate Amazon Web Services resources against a rule.
  class OrganizationCustomPolicyRuleMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The runtime system for your organization Config Custom Policy rules.
    # Guard is a policy-as-code language that allows you to write policies
    # that are enforced by Config Custom Policy rules. For more information
    # about Guard, see the [Guard GitHub
    # 			Repository](https://github.com/aws-cloudformation/cloudformation-guard).
    member policy_runtime : ::String, "PolicyRuntime", required: true

    # **Required.**
    # The policy definition containing the logic for your organization
    # Config Custom Policy rule.
    member policy_text : ::String, "PolicyText", required: true

    # The description that you provide for your organization Config Custom
    # Policy rule.
    member description : ::String, "Description"

    # The type of notification that initiates Config to run an evaluation
    # for a rule. 			For Config Custom Policy rules, Config supports
    # change-initiated notification types:
    #
    # - `ConfigurationItemChangeNotification` - Initiates an evaluation when
    #   Config delivers a configuration item as a result of a resource
    #   change.
    # - `OversizedConfigurationItemChangeNotification` - Initiates an
    #   evaluation when Config delivers an oversized configuration item.
    #   Config may generate this notification type when a resource changes
    #   and the notification exceeds the maximum size allowed by Amazon SNS.
    member organization_config_rule_trigger_types : ::Array((AWS::ConfigService::OrganizationConfigRuleTriggerTypeNoSN | ::String)), "OrganizationConfigRuleTriggerTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::OrganizationConfigRuleTriggerTypeNoSN)

    # A string, in JSON format, that is passed to your organization Config
    # Custom Policy rule.
    member input_parameters : ::String, "InputParameters"

    # The maximum frequency with which Config runs evaluations for a rule.
    # Your 			Config Custom Policy rule is triggered when Config delivers
    # 			the configuration snapshot. For more information, see
    # ConfigSnapshotDeliveryProperties.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    # The type of the Amazon Web Services resource that was evaluated.
    member resource_types_scope : ::Array(::String), "ResourceTypesScope"

    # The ID of the Amazon Web Services resource that was evaluated.
    member resource_id_scope : ::String, "ResourceIdScope"

    # One part of a key-value pair that make up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member tag_key_scope : ::String, "TagKeyScope"

    # The optional part of a key-value pair that make up a tag. A value acts
    # as a descriptor within a tag category (key).
    member tag_value_scope : ::String, "TagValueScope"

    # A list of accounts that you can enable debug logging for your
    # organization Config Custom Policy rule. List is null when debug
    # logging is enabled for all accounts.
    member debug_log_delivery_accounts : ::Array(::String), "DebugLogDeliveryAccounts"

    define_shape_methods
  end

  # metadata for your organization Config Custom Policy rule including the
  # runtime system in use, which accounts have debug logging enabled, and
  # 			other custom rule metadata such as resource type, resource ID of
  # Amazon Web Services 			resource, and organization trigger types that
  # trigger Config to evaluate 				Amazon Web Services resources against a
  # rule.
  class OrganizationCustomPolicyRuleMetadataNoPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The description that you provide for your organization Config Custom
    # Policy rule.
    member description : ::String, "Description"

    # The type of notification that triggers Config to run an evaluation for
    # a rule. 			For Config Custom Policy rules, Config supports change
    # 			triggered notification types:
    #
    # - `ConfigurationItemChangeNotification` - Triggers an evaluation when
    #   Config delivers a configuration item as a result of a resource
    #   change.
    # - `OversizedConfigurationItemChangeNotification` - Triggers an
    #   evaluation when Config delivers an oversized configuration item.
    #   Config may generate this notification type when a resource changes
    #   and the notification exceeds the maximum size allowed by Amazon SNS.
    member organization_config_rule_trigger_types : ::Array((AWS::ConfigService::OrganizationConfigRuleTriggerTypeNoSN | ::String)), "OrganizationConfigRuleTriggerTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::OrganizationConfigRuleTriggerTypeNoSN)

    # A string, in JSON format, that is passed to your organization Config
    # Custom Policy rule.
    member input_parameters : ::String, "InputParameters"

    # The maximum frequency with which Config runs evaluations for a rule.
    # Your 			Config Custom Policy rule is triggered when Config delivers
    # 			the configuration snapshot. For more information, see
    # ConfigSnapshotDeliveryProperties.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    # The type of the Amazon Web Services resource that was evaluated.
    member resource_types_scope : ::Array(::String), "ResourceTypesScope"

    # The ID of the Amazon Web Services resource that was evaluated.
    member resource_id_scope : ::String, "ResourceIdScope"

    # One part of a key-value pair that make up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member tag_key_scope : ::String, "TagKeyScope"

    # The optional part of a key-value pair that make up a tag. A value acts
    # as a descriptor within a tag category (key).
    member tag_value_scope : ::String, "TagValueScope"

    # The runtime system for your organization Config Custom Policy rules.
    # Guard is a policy-as-code language that allows you to write policies
    # that are enforced by Config Custom Policy rules. For more information
    # about Guard, see the [Guard GitHub
    # 			Repository](https://github.com/aws-cloudformation/cloudformation-guard).
    member policy_runtime : ::String, "PolicyRuntime"

    # A list of accounts that you can enable debug logging for your
    # organization Config Custom Policy rule. List is null when debug
    # logging is enabled for all accounts.
    member debug_log_delivery_accounts : ::Array(::String), "DebugLogDeliveryAccounts"

    define_shape_methods
  end

  # An object that specifies organization custom rule metadata such as
  # resource type, resource ID of Amazon Web Services resource, Lambda
  # function ARN, 			and organization trigger types that trigger Config to
  # evaluate your Amazon Web Services resources against a rule. 			It also
  # provides the frequency with which you want Config to run evaluations for
  # the rule if the trigger type is periodic.
  class OrganizationCustomRuleMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lambda function ARN.
    member lambda_function_arn : ::String, "LambdaFunctionArn", required: true

    # **Required.**
    # The type of notification that triggers Config to run an evaluation for
    # a rule. You can specify the following notification types:
    #
    # - `ConfigurationItemChangeNotification` - Triggers an evaluation when
    #   Config delivers a configuration item as a result of a resource
    #   change.
    # - `OversizedConfigurationItemChangeNotification` - Triggers an
    #   evaluation when Config delivers an oversized configuration item.
    #   Config may generate this notification type when a resource changes
    #   and the notification exceeds the maximum size allowed by Amazon SNS.
    # - `ScheduledNotification` - Triggers a periodic evaluation at the
    #   frequency specified for `MaximumExecutionFrequency`.
    member organization_config_rule_trigger_types : ::Array((AWS::ConfigService::OrganizationConfigRuleTriggerType | ::String)), "OrganizationConfigRuleTriggerTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::OrganizationConfigRuleTriggerType), required: true

    # The description that you provide for your organization Config rule.
    member description : ::String, "Description"

    # A string, in JSON format, that is passed to your organization Config
    # rule Lambda function.
    member input_parameters : ::String, "InputParameters"

    # The maximum frequency with which Config runs evaluations for a rule.
    # 			Your custom rule is triggered when Config delivers the
    # configuration snapshot. For more information, see
    # ConfigSnapshotDeliveryProperties.
    #
    # **Note:**
    #
    # By default, rules with a periodic trigger are evaluated every 24
    # hours. To change the frequency, specify a valid 			value for the
    # `MaximumExecutionFrequency` parameter.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    # The type of the Amazon Web Services resource that was evaluated.
    member resource_types_scope : ::Array(::String), "ResourceTypesScope"

    # The ID of the Amazon Web Services resource that was evaluated.
    member resource_id_scope : ::String, "ResourceIdScope"

    # One part of a key-value pair that make up a tag. 			A key is a general
    # label that acts like a category for more specific tag values.
    member tag_key_scope : ::String, "TagKeyScope"

    # The optional part of a key-value pair that make up a tag. 			A value
    # acts as a descriptor within a tag category (key).
    member tag_value_scope : ::String, "TagValueScope"

    define_shape_methods
  end

  # An object that specifies organization managed rule metadata such as
  # resource type and ID of Amazon Web Services resource along with the rule
  # identifier. 			It also provides the frequency with which you want Config
  # to run evaluations for the rule if the trigger type is periodic.
  class OrganizationManagedRuleMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # For organization config managed rules, a predefined identifier from a
    # 			list. For example, `IAM_PASSWORD_POLICY` is a managed 			rule. To
    # reference a managed rule, see [Using Config managed
    # rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config_use-managed-rules.html).
    member rule_identifier : ::String, "RuleIdentifier", required: true

    # The description that you provide for your organization Config rule.
    member description : ::String, "Description"

    # A string, in JSON format, that is passed to your organization Config
    # rule Lambda function.
    member input_parameters : ::String, "InputParameters"

    # The maximum frequency with which Config runs evaluations for a rule.
    # This is for an Config managed rule that is triggered at a periodic
    # frequency.
    #
    # **Note:**
    #
    # By default, rules with a periodic trigger are evaluated every 24
    # hours. To change the frequency, specify a valid 			value for the
    # `MaximumExecutionFrequency` parameter.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    # The type of the Amazon Web Services resource that was evaluated.
    member resource_types_scope : ::Array(::String), "ResourceTypesScope"

    # The ID of the Amazon Web Services resource that was evaluated.
    member resource_id_scope : ::String, "ResourceIdScope"

    # One part of a key-value pair that make up a tag. 			A key is a general
    # label that acts like a category for more specific tag values.
    member tag_key_scope : ::String, "TagKeyScope"

    # The optional part of a key-value pair that make up a tag. 			A value
    # acts as a descriptor within a tag category (key).
    member tag_value_scope : ::String, "TagValueScope"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::OrganizationResourceDetailedStatus, OrganizationResourceDetailedStatus,
    {CreateSuccessful, "CREATE_SUCCESSFUL", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteSuccessful, "DELETE_SUCCESSFUL", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {UpdateSuccessful, "UPDATE_SUCCESSFUL", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  # Status filter object to filter results based on specific member account
  # ID or status type for an organization conformance pack.
  class OrganizationResourceDetailedStatusFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit account ID of the member account within an organization.
    member account_id : ::String, "AccountId"

    # Indicates deployment status for conformance pack in a member account.
    # 			When management account calls `PutOrganizationConformancePack`
    # action for the first time, conformance pack status is created in the
    # member account. 			When management account calls
    # `PutOrganizationConformancePack` action for the second time,
    # conformance pack status is updated in the member account.
    # 			Conformance pack status is deleted when the management account
    # deletes `OrganizationConformancePack` and disables service access for
    # `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the conformance pack to:
    #
    # - `CREATE_SUCCESSFUL` when conformance pack has been created in the
    #   member account.
    # - `CREATE_IN_PROGRESS` when conformance pack is being created in the
    #   member account.
    # - `CREATE_FAILED` when conformance pack creation has failed in the
    #   member account.
    # - `DELETE_FAILED` when conformance pack deletion has failed in the
    #   member account.
    # - `DELETE_IN_PROGRESS` when conformance pack is being deleted in the
    #   member account.
    # - `DELETE_SUCCESSFUL` when conformance pack has been deleted in the
    #   member account.
    # - `UPDATE_SUCCESSFUL` when conformance pack has been updated in the
    #   member account.
    # - `UPDATE_IN_PROGRESS` when conformance pack is being updated in the
    #   member account.
    # - `UPDATE_FAILED` when conformance pack deletion has failed in the
    #   member account.
    member status : (AWS::ConfigService::OrganizationResourceDetailedStatus | ::String), "Status", converter: AWS::ConfigService::Converters::OrganizationResourceDetailedStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::OrganizationResourceStatus, OrganizationResourceStatus,
    {CreateSuccessful, "CREATE_SUCCESSFUL", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteSuccessful, "DELETE_SUCCESSFUL", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {UpdateSuccessful, "UPDATE_SUCCESSFUL", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::OrganizationRuleStatus, OrganizationRuleStatus,
    {CreateSuccessful, "CREATE_SUCCESSFUL", ""},
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {DeleteSuccessful, "DELETE_SUCCESSFUL", ""},
    {DeleteFailed, "DELETE_FAILED", ""},
    {DeleteInProgress, "DELETE_IN_PROGRESS", ""},
    {UpdateSuccessful, "UPDATE_SUCCESSFUL", ""},
    {UpdateInProgress, "UPDATE_IN_PROGRESS", ""},
    {UpdateFailed, "UPDATE_FAILED", ""},
  )

  struct OversizedConfigurationItemExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The configuration item size is outside the allowable range.
  class OversizedConfigurationItemException < ServiceError
    json_error OversizedConfigurationItemExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::Owner, Owner,
    {CustomLambda, "CUSTOM_LAMBDA", ""},
    {Aws, "AWS", ""},
    {CustomPolicy, "CUSTOM_POLICY", ""},
  )

  # An object that represents the account ID and region of an 			aggregator
  # account that is requesting authorization but is not yet 			authorized.
  class PendingAggregationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit account ID of the account requesting to aggregate
    # 			data.
    member requester_account_id : ::String, "RequesterAccountId"

    # The region requesting to aggregate data.
    member requester_aws_region : ::String, "RequesterAwsRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::Provider, Provider,
    {Azure, "AZURE", ""},
    {Gcp, "GCP", ""},
  )

  class PutAggregationAuthorizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The 12-digit account ID of the account authorized to aggregate data.
    member authorized_account_id : ::String, "AuthorizedAccountId", required: true

    # **Required.**
    # The region authorized to collect aggregated data.
    member authorized_aws_region : ::String, "AuthorizedAwsRegion", required: true

    # An array of tag object.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutAggregationAuthorizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns an AggregationAuthorization object.
    member aggregation_authorization : AWS::ConfigService::AggregationAuthorization, "AggregationAuthorization"

    define_shape_methods
  end

  class PutConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The rule that you want to add to your account.
    member config_rule : AWS::ConfigService::ConfigRule, "ConfigRule", required: true

    # An array of tag object.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutConfigurationAggregatorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # A list of AccountAggregationSource object.
    member account_aggregation_sources : ::Array(AWS::ConfigService::AccountAggregationSource), "AccountAggregationSources"

    # An OrganizationAggregationSource object.
    member organization_aggregation_source : AWS::ConfigService::OrganizationAggregationSource, "OrganizationAggregationSource"

    # An array of tag object.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    # An object to filter configuration recorders in an aggregator. Either
    # `ResourceType` or `ServicePrincipal` is required.
    member aggregator_filters : AWS::ConfigService::AggregatorFilters, "AggregatorFilters"

    define_shape_methods
  end

  class PutConfigurationAggregatorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a ConfigurationAggregator object.
    member configuration_aggregator : AWS::ConfigService::ConfigurationAggregator, "ConfigurationAggregator"

    define_shape_methods
  end

  # The input for the PutConfigurationRecorder 			action.
  class PutConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object for the configuration recorder. A configuration recorder
    # records configuration changes for the resource types in scope.
    member configuration_recorder : AWS::ConfigService::ConfigurationRecorder, "ConfigurationRecorder", required: true

    # The tags for the customer managed configuration recorder. Each tag
    # consists of a key and an optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutConformancePackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique name of the conformance pack you want to deploy.
    member conformance_pack_name : ::String, "ConformancePackName", required: true

    # The location of the file containing the template body
    # (`s3://bucketname/prefix`). The uri must point to a conformance pack
    # template (max size: 300 KB) that is located in an Amazon S3 bucket in
    # the same Region as the conformance pack.
    #
    # **Note:**
    #
    # You must have access to read Amazon S3 bucket. 			In addition, in
    # order to ensure a successful deployment, the template object must not
    # be in an [archived storage
    # class](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html)
    # if this parameter is passed.
    member template_s3_uri : ::String, "TemplateS3Uri"

    # A string that contains the full conformance pack template body. The
    # structure containing the template body has a minimum length of 1 byte
    # and a maximum length of 51,200 bytes.
    #
    # **Note:**
    #
    # You can use a YAML template with two resource types: Config rule
    # (`AWS::Config::ConfigRule`) and remediation action
    # (`AWS::Config::RemediationConfiguration`).
    member template_body : ::String, "TemplateBody"

    # The name of the Amazon S3 bucket where Config stores conformance pack
    # templates.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_bucket : ::String, "DeliveryS3Bucket"

    # The prefix for the Amazon S3 bucket.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_key_prefix : ::String, "DeliveryS3KeyPrefix"

    # A list of `ConformancePackInputParameter` objects. Custom conformance
    # packs can have at most 60 input parameters. Managed conformance packs
    # can have at most 330 input parameters.
    member conformance_pack_input_parameters : ::Array(AWS::ConfigService::ConformancePackInputParameter), "ConformancePackInputParameters"

    # An object of type `TemplateSSMDocumentDetails`, which contains the
    # name or the Amazon Resource Name (ARN) of the Amazon Web Services
    # Systems Manager document (SSM document) and the version of the SSM
    # document that is used to create a conformance pack.
    member template_ssm_document_details : AWS::ConfigService::TemplateSSMDocumentDetails, "TemplateSSMDocumentDetails"

    # The tags for the conformance pack. Each tag consists of a key and an
    # optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    # An object of type `ConformancePackSource`, which contains the
    # identifier of the managed conformance pack that you want to deploy. If
    # you specify a source, Config creates a managed conformance pack.
    # 			Managed conformance packs are predefined collections of Config
    # rules that are created and maintained by Amazon Web Services.
    #
    # **Note:**
    #
    # If you specify a source, you cannot specify `TemplateS3Uri`,
    # `TemplateBody`, `TemplateSSMDocumentDetails`, `DeliveryS3Bucket`, or
    # `DeliveryS3KeyPrefix`. 			You cannot convert an existing conformance
    # pack between a managed conformance pack and a custom conformance pack.
    # You also cannot change the source of an existing managed conformance
    # pack.
    member source : AWS::ConfigService::ConformancePackSource, "Source"

    # An object of type `ConformancePackScope` that defines which resources
    # can trigger an evaluation for Config rules in the conformance pack.
    # The scope can include a tag key and optional tag value. Specify a
    # scope to constrain the resources that can trigger an evaluation for
    # rules in the conformance pack. If you do not specify a scope, all
    # rules in the conformance pack are unscoped.
    #
    # **Note:**
    #
    # This field is optional and is supported only for managed conformance
    # packs. If you specify a scope, you must also specify `Source`.
    member scope : AWS::ConfigService::ConformancePackScope, "Scope"

    define_shape_methods
  end

  class PutConformancePackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the conformance pack.
    member conformance_pack_arn : ::String, "ConformancePackArn"

    define_shape_methods
  end

  class PutConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The provider-specific configuration for connecting to the third-party
    # cloud service provider.
    member connector_configuration : AWS::ConfigService::ConnectorConfiguration, "ConnectorConfiguration", required: true

    # The tags for the connector. Each tag consists of a key and an optional
    # value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # The input for the PutDeliveryChannel 			action.
  class PutDeliveryChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An object for the delivery channel. A delivery channel sends
    # notifications and updated configuration states.
    member delivery_channel : AWS::ConfigService::DeliveryChannel, "DeliveryChannel", required: true

    define_shape_methods
  end

  class PutEvaluationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The assessments that the Lambda function performs. Each 			evaluation
    # identifies an Amazon Web Services resource and indicates whether it
    # 			complies with the Config rule that invokes the Lambda 			function.
    member evaluations : ::Array(AWS::ConfigService::Evaluation), "Evaluations"

    # **Required.**
    # An encrypted token that associates an evaluation with an Config rule.
    # Identifies the rule and the event that triggered the 			evaluation.
    member result_token : ::String, "ResultToken", required: true

    # Use this parameter to specify a test run for 			`PutEvaluations`. You
    # can verify whether your Lambda function will deliver evaluation
    # results to Config. No 			updates occur to your existing evaluations,
    # and evaluation results 			are not sent to Config.
    #
    # **Note:**
    #
    # When `TestMode` is `true`, 					`PutEvaluations` doesn't require a
    # valid value 				for the `ResultToken` parameter, but the value cannot
    # 				be null.
    member test_mode : ::Bool, "TestMode"

    define_shape_methods
  end

  class PutEvaluationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Requests that failed because of a client or server 			error.
    member failed_evaluations : ::Array(AWS::ConfigService::Evaluation), "FailedEvaluations"

    define_shape_methods
  end

  class PutExternalEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # An `ExternalEvaluation` object that provides details about compliance.
    member external_evaluation : AWS::ConfigService::ExternalEvaluation, "ExternalEvaluation", required: true

    define_shape_methods
  end

  class PutExternalEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutOrganizationConfigRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name that you assign to an organization Config rule.
    member organization_config_rule_name : ::String, "OrganizationConfigRuleName", required: true

    # An `OrganizationManagedRuleMetadata` object. This object specifies
    # organization 			managed rule metadata such as resource type and ID of
    # Amazon Web Services resource along with the rule identifier. 			It
    # also provides the frequency with which you want Config to run
    # evaluations for the rule if the trigger type is periodic.
    member organization_managed_rule_metadata : AWS::ConfigService::OrganizationManagedRuleMetadata, "OrganizationManagedRuleMetadata"

    # An `OrganizationCustomRuleMetadata` object. This object specifies
    # organization custom rule metadata such as resource type, 			resource
    # ID of Amazon Web Services resource, Lambda function ARN, and
    # organization trigger types that trigger Config to evaluate your Amazon
    # Web Services resources against a rule. 			It also provides the
    # frequency with which you want Config to run evaluations for the rule
    # if the trigger type is periodic.
    member organization_custom_rule_metadata : AWS::ConfigService::OrganizationCustomRuleMetadata, "OrganizationCustomRuleMetadata"

    # A comma-separated list of accounts that you want to exclude from an
    # organization Config rule.
    member excluded_accounts : ::Array(::String), "ExcludedAccounts"

    # An `OrganizationCustomPolicyRuleMetadata` object. This object
    # specifies metadata for your organization's Config Custom Policy rule.
    # The metadata includes the runtime system in use, which accounts have
    # debug 			logging enabled, and other custom rule metadata, such as
    # resource type, resource ID of 			Amazon Web Services resource, and
    # organization trigger types that initiate Config to evaluate Amazon Web
    # Services resources against a rule.
    member organization_custom_policy_rule_metadata : AWS::ConfigService::OrganizationCustomPolicyRuleMetadata, "OrganizationCustomPolicyRuleMetadata"

    # The tags for the organization Config rule. Each tag consists of a key
    # and an optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutOrganizationConfigRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of an organization Config rule.
    member organization_config_rule_arn : ::String, "OrganizationConfigRuleArn"

    define_shape_methods
  end

  class PutOrganizationConformancePackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the organization conformance pack you want to create.
    member organization_conformance_pack_name : ::String, "OrganizationConformancePackName", required: true

    # Location of file containing the template body. The uri must point to
    # the conformance pack template 			(max size: 300 KB).
    #
    # **Note:**
    #
    # You must have access to read Amazon S3 bucket. 			In addition, in
    # order to ensure a successful deployment, the template object must not
    # be in an [archived storage
    # class](https://docs.aws.amazon.com/AmazonS3/latest/userguide/storage-class-intro.html)
    # if this parameter is passed.
    member template_s3_uri : ::String, "TemplateS3Uri"

    # A string that contains the full conformance pack template body.
    # Structure containing the template body 			with a minimum length of 1
    # byte and a maximum length of 51,200 bytes.
    member template_body : ::String, "TemplateBody"

    # The name of the Amazon S3 bucket where Config stores conformance pack
    # templates.
    #
    # **Note:**
    #
    # This field is optional. If used, it must be prefixed with
    # `awsconfigconforms`.
    member delivery_s3_bucket : ::String, "DeliveryS3Bucket"

    # The prefix for the Amazon S3 bucket.
    #
    # **Note:**
    #
    # This field is optional.
    member delivery_s3_key_prefix : ::String, "DeliveryS3KeyPrefix"

    # A list of `ConformancePackInputParameter` objects.
    member conformance_pack_input_parameters : ::Array(AWS::ConfigService::ConformancePackInputParameter), "ConformancePackInputParameters"

    # A list of Amazon Web Services accounts to be excluded from an
    # organization conformance pack while deploying a conformance pack.
    member excluded_accounts : ::Array(::String), "ExcludedAccounts"

    # The tags for the organization conformance pack. Each tag consists of a
    # key and an optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutOrganizationConformancePackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ARN of the organization conformance pack.
    member organization_conformance_pack_arn : ::String, "OrganizationConformancePackArn"

    define_shape_methods
  end

  class PutRemediationConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of remediation configuration objects.
    member remediation_configurations : ::Array(AWS::ConfigService::RemediationConfiguration), "RemediationConfigurations", required: true

    define_shape_methods
  end

  class PutRemediationConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of failed remediation batch objects.
    member failed_batches : ::Array(AWS::ConfigService::FailedRemediationBatch), "FailedBatches"

    define_shape_methods
  end

  class PutRemediationExceptionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule for which you want to create remediation
    # exception.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # An exception list of resource exception keys to be processed with the
    # current request. Config adds exception for each resource key. For
    # example, Config adds 3 exceptions for 3 resource keys.
    member resource_keys : ::Array(AWS::ConfigService::RemediationExceptionResourceKey), "ResourceKeys", required: true

    # The message contains an explanation of the exception.
    member message : ::String, "Message"

    # The exception is automatically deleted after the expiration date.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutRemediationExceptionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a list of failed remediation exceptions batch objects. Each
    # object in the batch consists of a list of failed items and failure
    # messages.
    member failed_batches : ::Array(AWS::ConfigService::FailedRemediationExceptionBatch), "FailedBatches"

    define_shape_methods
  end

  class PutResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the resource. The custom resource type must be registered
    # with CloudFormation.
    #
    # **Note:**
    #
    # You cannot use the organization names “amzn”, “amazon”,
    # “alexa”, “custom” with custom resource types. It is the first
    # part of the ResourceType up to the first ::.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # Version of the schema registered for the ResourceType in
    # CloudFormation.
    member schema_version_id : ::String, "SchemaVersionId", required: true

    # **Required.**
    # Unique identifier of the resource.
    member resource_id : ::String, "ResourceId", required: true

    # Name of the resource.
    member resource_name : ::String, "ResourceName"

    # **Required.**
    # The configuration object of the resource in valid JSON format. It must
    # match the schema registered with CloudFormation.
    #
    # **Note:**
    #
    # The configuration JSON must not exceed 64 KB.
    member configuration : ::String, "Configuration", required: true

    # Tags associated with the resource.
    #
    # **Note:**
    #
    # This field is not to be confused with the Amazon Web Services-wide tag
    # feature for Amazon Web Services resources. 			Tags for
    # `PutResourceConfig` are tags that you supply for the configuration
    # items of your custom resources.
    member tags : ::Hash(::String, ::String), "Tags"

    define_shape_methods
  end

  class PutRetentionConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Number of days Config stores your historical 			information.
    #
    # **Note:**
    #
    # Currently, only applicable to the configuration item 				history.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays", required: true

    define_shape_methods
  end

  class PutRetentionConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a retention configuration object.
    member retention_configuration : AWS::ConfigService::RetentionConfiguration, "RetentionConfiguration"

    define_shape_methods
  end

  class PutServiceLinkedConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal of the Amazon Web Services service for the
    # service-linked configuration recorder that you want to create.
    member service_principal : ::String, "ServicePrincipal", required: true

    # The tags for a service-linked configuration recorder. Each tag
    # consists of a key and an optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutServiceLinkedConfigurationRecorderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member arn : ::String, "Arn"

    # The name of the specified configuration recorder.
    #
    # For service-linked configuration recorders, Config automatically
    # assigns a name that has the prefix "`AWSConfigurationRecorderFor`" to
    # the new service-linked configuration recorder.
    member name : ::String, "Name"

    define_shape_methods
  end

  class PutStoredQueryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of `StoredQuery` objects. 			The mandatory fields are
    # `QueryName` and `Expression`.
    #
    # **Note:**
    #
    # When you are creating a query, you must provide a query name and an
    # expression. 			When you are updating a query, you must provide a query
    # name but updating the description is optional.
    member stored_query : AWS::ConfigService::StoredQuery, "StoredQuery", required: true

    # A list of `Tags` object.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutStoredQueryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the query. 			For example,
    # arn:partition:service:region:account-id:resource-type/resource-name/resource-id.
    member query_arn : ::String, "QueryArn"

    define_shape_methods
  end

  class PutThirdPartyServiceLinkedConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service principal of the Amazon Web Services service for the
    # service-linked configuration recorder that you want to create.
    member service_principal : ::String, "ServicePrincipal", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the connector that specifies the
    # connection between the third-party cloud service provider and Config.
    # The specified connector must exist.
    member connector_arn : ::String, "ConnectorArn", required: true

    # **Required.**
    # Specifies the scope of resources to record from the third-party cloud
    # service provider.
    member scope_configuration : AWS::ConfigService::ScopeConfiguration, "ScopeConfiguration", required: true

    # The tags for a service-linked configuration recorder. Each tag
    # consists of a key and an optional value, both of which you define.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags"

    define_shape_methods
  end

  class PutThirdPartyServiceLinkedConfigurationRecorderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the specified configuration
    # recorder.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The name of the specified configuration recorder.
    member name : ::String, "Name", required: true

    define_shape_methods
  end

  # Details about the query.
  class QueryInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a `FieldInfo` object.
    member select_fields : ::Array(AWS::ConfigService::FieldInfo), "SelectFields"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RecorderStatus, RecorderStatus,
    {Pending, "Pending", ""},
    {Success, "Success", ""},
    {Failure, "Failure", ""},
    {NotApplicable, "NotApplicable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RecordingFrequency, RecordingFrequency,
    {Continuous, "CONTINUOUS", ""},
    {Daily, "DAILY", ""},
  )

  # Specifies which resource types Config 			records for configuration
  # changes. By default, Config records configuration changes for all
  # current and future supported resource types in the Amazon Web Services
  # Region where you have enabled Config, 			excluding the global IAM
  # resource types: IAM users, groups, roles, and customer managed policies.
  #
  # In the recording group, you specify whether you want to record all
  # supported current and future supported resource types or to include or
  # exclude specific resources types. 			For a list of supported resource
  # types, see [Supported Resource
  # Types](https://docs.aws.amazon.com/config/latest/developerguide/resource-config-reference.html#supported-resources)
  # in the *Config developer guide*.
  #
  # If you don't want Config to record all current and future supported
  # resource types (excluding the global IAM resource types), use one of the
  # following recording strategies:
  #
  # - **Record all current and future resource types with exclusions**
  #   (`EXCLUSION_BY_RESOURCE_TYPES`), or
  # - **Record specific resource types** (`INCLUSION_BY_RESOURCE_TYPES`).
  #
  # If you use the recording strategy to **Record all current and future
  # resource types** (`ALL_SUPPORTED_RESOURCE_TYPES`), 			you can use the
  # flag `includeGlobalResourceTypes` to include the global IAM resource
  # types in your recording.
  #
  # **Important:**
  #
  # **Aurora global clusters are recorded in all enabled Regions**
  #
  # The `AWS::RDS::GlobalCluster` resource type 				will be recorded in all
  # supported Config Regions where the configuration recorder is enabled.
  #
  # If you do not want to record `AWS::RDS::GlobalCluster` in all enabled
  # Regions, use the `EXCLUSION_BY_RESOURCE_TYPES` or
  # `INCLUSION_BY_RESOURCE_TYPES` recording strategy.
  class RecordingGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether Config records configuration changes for all
    # supported resource types, excluding the global IAM resource types.
    #
    # If you set this field to `true`, when Config 			adds support for a new
    # resource type, Config starts recording resources of that type
    # automatically.
    #
    # If you set this field to `true`, 			you cannot enumerate specific
    # resource types to record in the `resourceTypes` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html),
    # or to exclude in the `resourceTypes` field of
    # [ExclusionByResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_ExclusionByResourceTypes.html).
    #
    # **Note:**
    #
    # **Region availability**
    #
    # Check [Resource Coverage by Region
    # Availability](https://docs.aws.amazon.com/config/latest/developerguide/what-is-resource-config-coverage.html)
    # 				to see if a resource type is supported in the Amazon Web Services
    # Region where you set up Config.
    member all_supported : ::Bool, "allSupported", default: false

    # This option is a bundle which only applies to the global IAM resource
    # types: 			IAM users, groups, roles, and customer managed policies.
    # These global IAM resource types can only be recorded 			by Config in
    # Regions where Config was available before February 2022. 			You cannot
    # be record the global IAM resouce types in Regions supported by Config
    # after February 2022. For a list of those Regions, 			see [Recording
    # Amazon Web Services Resources | Global
    # Resources](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-all).
    #
    # **Important:**
    #
    # **Aurora global clusters are recorded in all enabled Regions**
    #
    # The `AWS::RDS::GlobalCluster` resource type will be recorded in all
    # supported Config Regions where the configuration recorder is enabled,
    # even if `includeGlobalResourceTypes` is set`false`. 				The
    # `includeGlobalResourceTypes` option is a bundle which only applies to
    # IAM users, groups, roles, and customer managed policies.
    #
    # If you do not want to record `AWS::RDS::GlobalCluster` in all enabled
    # Regions, use one of the following recording strategies:
    #
    # - **Record all current and future resource types with exclusions**
    #   (`EXCLUSION_BY_RESOURCE_TYPES`), or
    # - **Record specific resource types** (`INCLUSION_BY_RESOURCE_TYPES`).
    #
    # For more information, see [Selecting Which Resources are
    # Recorded](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-all)
    # in the *Config developer guide*.
    #
    # **Important:**
    #
    # **includeGlobalResourceTypes and the exclusion recording strategy**
    #
    # The `includeGlobalResourceTypes` field has no impact on the
    # `EXCLUSION_BY_RESOURCE_TYPES` recording strategy. 				This means that
    # the global IAM resource types (IAM users, groups, roles, and customer
    # managed policies) will 				not be automatically added as exclusions
    # for `exclusionByResourceTypes` when `includeGlobalResourceTypes` is
    # set to `false`.
    #
    # The `includeGlobalResourceTypes` field should only be used to modify
    # the `AllSupported` field, as the default for 				the `AllSupported`
    # field is to record configuration changes for all supported resource
    # types excluding the global 				IAM resource types. To include the
    # global IAM resource types when `AllSupported` is set to `true`, make
    # sure to set `includeGlobalResourceTypes` to `true`.
    #
    # To exclude the global IAM resource types for the
    # `EXCLUSION_BY_RESOURCE_TYPES` recording strategy, you need to manually
    # add them to the `resourceTypes` field of `exclusionByResourceTypes`.
    #
    # **Note:**
    #
    # **Required and optional fields**
    #
    # Before you set this field to `true`, 			set the `allSupported` field
    # of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # to 			`true`. Optionally, you can set the `useOnly` field of
    # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    # to `ALL_SUPPORTED_RESOURCE_TYPES`.
    #
    # **Note:**
    #
    # **Overriding fields**
    #
    # If you set this field to `false` but list global IAM resource types in
    # the `resourceTypes` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html),
    # 			Config will still record configuration changes for those specified
    # resource types *regardless* of if you set the
    # `includeGlobalResourceTypes` field to false.
    #
    # If you do not want to record configuration changes to the global IAM
    # resource types (IAM users, groups, roles, and customer managed
    # policies), make sure to not list them in the `resourceTypes` field
    # 			in addition to setting the `includeGlobalResourceTypes` field to
    # false.
    member include_global_resource_types : ::Bool, "includeGlobalResourceTypes", default: false

    # A comma-separated list that specifies which resource types Config
    # 			records.
    #
    # For a list of valid `resourceTypes` values, see the 				**Resource
    # Type Value** column in 				[Supported Amazon Web Services resource
    # Types](https://docs.aws.amazon.com/config/latest/developerguide/resource-config-reference.html#supported-resources)
    # in the *Config developer guide*.
    #
    # **Note:**
    #
    # **Required and optional fields**
    #
    # Optionally, you can set the `useOnly` field of
    # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    # to `INCLUSION_BY_RESOURCE_TYPES`.
    #
    # To record all configuration changes, 				set the `allSupported` field
    # of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # to 				`true`, and either omit this field or don't specify any
    # resource types in this field. If you set the `allSupported` field to
    # `false` and specify values for `resourceTypes`, 				when Config adds
    # support for a new type of resource, 				it will not record resources
    # of that type unless you manually add that type to your recording
    # group.
    #
    # **Note:**
    #
    # **Region availability**
    #
    # Before specifying a resource type for Config to track, 				check
    # [Resource Coverage by Region
    # Availability](https://docs.aws.amazon.com/config/latest/developerguide/what-is-resource-config-coverage.html)
    # 				to see if the resource type is supported in the Amazon Web
    # Services Region where you set up Config. 				If a resource type is
    # supported by Config in at least one Region, 				you can enable the
    # recording of that resource type in all Regions supported by Config,
    # 				even if the specified resource type is not supported in the Amazon
    # Web Services Region where you set up Config.
    member resource_types : ::Array((AWS::ConfigService::ResourceType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ResourceType)

    # An object that specifies how Config excludes resource types from being
    # recorded by the configuration recorder.
    #
    # **Note:**
    #
    # **Required fields**
    #
    # To use this option, you must set the `useOnly` field of
    # [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    # to `EXCLUSION_BY_RESOURCE_TYPES`.
    member exclusion_by_resource_types : AWS::ConfigService::ExclusionByResourceTypes, "exclusionByResourceTypes"

    # An object that specifies the recording strategy for the configuration
    # recorder.
    #
    # - If you set the `useOnly` field of
    #   [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    #   to `ALL_SUPPORTED_RESOURCE_TYPES`, Config records configuration
    #   changes for all supported resource types, excluding the global IAM
    #   resource types. You also must set the `allSupported` field of
    #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    #   to `true`. When Config adds support for a new resource type, Config
    #   automatically starts recording resources of that type.
    # - If you set the `useOnly` field of
    #   [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    #   to `INCLUSION_BY_RESOURCE_TYPES`, Config records configuration
    #   changes for only the resource types you specify in the
    #   `resourceTypes` field of
    #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html).
    # - If you set the `useOnly` field of
    #   [RecordingStrategy](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingStrategy.html)
    #   to `EXCLUSION_BY_RESOURCE_TYPES`, Config records configuration
    #   changes for all supported resource types except the resource types
    #   that you specify to exclude from being recorded in the
    #   `resourceTypes` field of
    #   [ExclusionByResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_ExclusionByResourceTypes.html).
    #
    # **Note:**
    #
    # **Required and optional fields**
    #
    # The `recordingStrategy` field is optional when you set the
    # 			`allSupported` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # to `true`.
    #
    # The `recordingStrategy` field is optional when you list resource types
    # in the 				`resourceTypes` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html).
    #
    # The `recordingStrategy` field is required if you list resource types
    # to exclude from recording in the `resourceTypes` field of
    # [ExclusionByResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_ExclusionByResourceTypes.html).
    #
    # **Note:**
    #
    # **Overriding fields**
    #
    # If you choose `EXCLUSION_BY_RESOURCE_TYPES` for the recording
    # strategy, the `exclusionByResourceTypes` field will override other
    # properties in the request.
    #
    # For example, even if you set `includeGlobalResourceTypes` to false,
    # global IAM resource types will still be automatically 			recorded in
    # this option unless those resource types are specifically listed as
    # exclusions in the `resourceTypes` field of `exclusionByResourceTypes`.
    #
    # **Note:**
    #
    # **Global resources types and the resource exclusion recording
    # strategy**
    #
    # By default, if you choose the `EXCLUSION_BY_RESOURCE_TYPES` recording
    # strategy, 			when Config adds support for a new resource type in the
    # Region where you set up the configuration recorder, including global
    # resource types, 			Config starts recording resources of that type
    # automatically.
    #
    # Unless specifically listed as exclusions,
    # 				`AWS::RDS::GlobalCluster` will be recorded automatically in all
    # supported Config Regions were the configuration recorder is enabled.
    #
    # IAM users, groups, roles, and customer managed policies will be
    # recorded in the Region where you set up the configuration recorder if
    # that is a Region where Config was available before February 2022.
    # 				You cannot be record the global IAM resouce types in Regions
    # supported by Config after February 2022. For a list of those Regions,
    # 				see [Recording Amazon Web Services Resources | Global
    # Resources](https://docs.aws.amazon.com/config/latest/developerguide/select-resources.html#select-resources-all).
    member recording_strategy : AWS::ConfigService::RecordingStrategy, "recordingStrategy"

    define_shape_methods
  end

  # Specifies the default recording frequency that Config uses to record
  # configuration changes.
  #
  # 			Config supports *Continuous recording* and *Daily recording*.
  #
  # - Continuous recording allows you to record configuration changes
  #   continuously whenever a change occurs.
  # - Daily recording allows you to receive a configuration item (CI)
  #   representing the most recent state of your resources over the last
  #   24-hour period, only if it’s different from the previous CI
  #   recorded.
  #
  # **Note:**
  #
  # Firewall Manager depends on continuous recording to monitor your
  # resources. If you are using Firewall Manager, 			it is recommended that
  # you set the recording frequency to Continuous.
  #
  # You can also override the recording frequency for specific resource
  # types.
  class RecordingMode
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The default recording frequency that Config uses to record
    # configuration changes.
    #
    # **Important:**
    #
    # Daily recording cannot be specified for the following resource types:
    #
    # - `AWS::Config::ResourceCompliance`
    # - `AWS::Config::ConformancePackCompliance`
    # - `AWS::Config::ConfigurationRecorder`
    #
    # For the **allSupported** (`ALL_SUPPORTED_RESOURCE_TYPES`) recording
    # strategy, these resource types will be set to Continuous recording.
    member recording_frequency : (AWS::ConfigService::RecordingFrequency | ::String), "recordingFrequency", converter: AWS::ConfigService::Converters::RecordingFrequency, required: true

    # An array of `recordingModeOverride` objects for you to specify your
    # overrides for the recording mode. 			The `recordingModeOverride`
    # object in the `recordingModeOverrides` array consists of three fields:
    # a `description`, the new `recordingFrequency`, and an array of
    # `resourceTypes` to override.
    member recording_mode_overrides : ::Array(AWS::ConfigService::RecordingModeOverride), "recordingModeOverrides"

    define_shape_methods
  end

  # An object for you to specify your overrides for the recording mode.
  class RecordingModeOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A comma-separated list that specifies which resource types Config
    # 			includes in the override.
    #
    # **Important:**
    #
    # Daily recording cannot be specified for the following resource types:
    #
    # - `AWS::Config::ResourceCompliance`
    # - `AWS::Config::ConformancePackCompliance`
    # - `AWS::Config::ConfigurationRecorder`
    member resource_types : ::Array((AWS::ConfigService::ResourceType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::ConfigService::Converters::ResourceType), required: true

    # **Required.**
    # The recording frequency that will be applied to all the resource types
    # specified in the override.
    #
    # - Continuous recording allows you to record configuration changes
    #   continuously whenever a change occurs.
    # - Daily recording allows you to receive a configuration item (CI)
    #   representing the most recent state of your resources over the last
    #   24-hour period, only if it’s different from the previous CI
    #   recorded.
    #
    # **Note:**
    #
    # Firewall Manager depends on continuous recording to monitor your
    # resources. If you are using Firewall Manager, 			it is recommended
    # that you set the recording frequency to Continuous.
    member recording_frequency : (AWS::ConfigService::RecordingFrequency | ::String), "recordingFrequency", converter: AWS::ConfigService::Converters::RecordingFrequency, required: true

    # A description that you provide for the override.
    member description : ::String, "description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RecordingScope, RecordingScope,
    {Internal, "INTERNAL", ""},
    {Paid, "PAID", ""},
  )

  # Specifies the recording strategy of the configuration recorder.
  class RecordingStrategy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The recording strategy for the configuration recorder.
    #
    # - If you set this option to `ALL_SUPPORTED_RESOURCE_TYPES`, Config
    #   records configuration changes for all supported resource types,
    #   excluding the global IAM resource types. You also must set the
    #   `allSupported` field of
    #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    #   to `true`. When Config adds support for a new resource type, Config
    #   automatically starts recording resources of that type. For a list of
    #   supported resource types, see [Supported Resource
    #   Types](https://docs.aws.amazon.com/config/latest/developerguide/resource-config-reference.html#supported-resources)
    #   in the *Config developer guide*.
    # - If you set this option to `INCLUSION_BY_RESOURCE_TYPES`, Config
    #   records configuration changes for only the resource types that you
    #   specify in the `resourceTypes` field of
    #   [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html).
    # - If you set this option to `EXCLUSION_BY_RESOURCE_TYPES`, Config
    #   records configuration changes for all supported resource types,
    #   except the resource types that you specify to exclude from being
    #   recorded in the `resourceTypes` field of
    #   [ExclusionByResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_ExclusionByResourceTypes.html).
    #
    # **Note:**
    #
    # **Required and optional fields**
    #
    # The `recordingStrategy` field is optional when you set the
    # 			`allSupported` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html)
    # to `true`.
    #
    # The `recordingStrategy` field is optional when you list resource types
    # in the 				`resourceTypes` field of
    # [RecordingGroup](https://docs.aws.amazon.com/config/latest/APIReference/API_RecordingGroup.html).
    #
    # The `recordingStrategy` field is required if you list resource types
    # to exclude from recording in the `resourceTypes` field of
    # [ExclusionByResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_ExclusionByResourceTypes.html).
    #
    # **Note:**
    #
    # **Overriding fields**
    #
    # If you choose `EXCLUSION_BY_RESOURCE_TYPES` for the recording
    # strategy, the `exclusionByResourceTypes` field will override other
    # properties in the request.
    #
    # For example, even if you set `includeGlobalResourceTypes` to false,
    # global IAM resource types will still be automatically 			recorded in
    # this option unless those resource types are specifically listed as
    # exclusions in the `resourceTypes` field of `exclusionByResourceTypes`.
    #
    # **Note:**
    #
    # **Global resource types and the exclusion recording strategy**
    #
    # By default, if you choose the `EXCLUSION_BY_RESOURCE_TYPES` recording
    # strategy, 				when Config adds support for a new resource type in the
    # Region where you set up the configuration recorder, including global
    # resource types, 				Config starts recording resources of that type
    # automatically.
    #
    # Unless specifically listed as exclusions,
    # 				`AWS::RDS::GlobalCluster` will be recorded automatically in all
    # supported Config Regions were the configuration recorder is enabled.
    #
    # IAM users, groups, roles, and customer managed policies will be
    # recorded in the Region where you set up the configuration recorder if
    # that is a Region where Config was available before February 2022.
    # 				You cannot be record the global IAM resouce types in Regions
    # supported by Config after February 2022. This list where you cannot
    # record the global IAM resource types includes the following Regions:
    #
    # - Asia Pacific (Hyderabad)
    # - Asia Pacific (Melbourne)
    # - Canada West (Calgary)
    # - Europe (Spain)
    # - Europe (Zurich)
    # - Israel (Tel Aviv)
    # - Middle East (UAE)
    member use_only : (AWS::ConfigService::RecordingStrategyType | ::String), "useOnly", converter: AWS::ConfigService::Converters::RecordingStrategyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RecordingStrategyType, RecordingStrategyType,
    {AllSupportedResourceTypes, "ALL_SUPPORTED_RESOURCE_TYPES", ""},
    {InclusionByResourceTypes, "INCLUSION_BY_RESOURCE_TYPES", ""},
    {ExclusionByResourceTypes, "EXCLUSION_BY_RESOURCE_TYPES", ""},
  )

  # The relationship of the related resource to the main 			resource.
  class Relationship
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type of the related resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The ID of the related resource (for example, 				`sg-xxxxxx`).
    member resource_id : ::String, "resourceId"

    # The custom name of the related resource, if 			available.
    member resource_name : ::String, "resourceName"

    # The type of relationship with the related resource.
    member relationship_name : ::String, "relationshipName"

    define_shape_methods
  end

  # An object that represents the details about the remediation
  # configuration that includes the remediation action, parameters, and data
  # to execute the action.
  class RemediationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # The type of the target. Target executes remediation. For example, SSM
    # document.
    member target_type : (AWS::ConfigService::RemediationTargetType | ::String), "TargetType", converter: AWS::ConfigService::Converters::RemediationTargetType, required: true

    # **Required.**
    # Target ID is the name of the SSM document.
    member target_id : ::String, "TargetId", required: true

    # Version of the target. For example, version of the SSM document.
    #
    # **Note:**
    #
    # If you make backward incompatible changes to the SSM document, 			you
    # must call PutRemediationConfiguration API again to ensure the
    # remediations can run.
    member target_version : ::String, "TargetVersion"

    # An object of the RemediationParameterValue.
    member parameters : ::Hash(::String, AWS::ConfigService::RemediationParameterValue), "Parameters"

    # The type of a resource.
    member resource_type : ::String, "ResourceType"

    # The remediation is triggered automatically.
    member automatic : ::Bool, "Automatic", default: false

    # An ExecutionControls object.
    member execution_controls : AWS::ConfigService::ExecutionControls, "ExecutionControls"

    # The maximum number of failed attempts for auto-remediation. If you do
    # not select a number, the default is 5.
    #
    # For example, if you specify MaximumAutomaticAttempts as 5 with
    # RetryAttemptSeconds as 50 seconds,
    #
    # 			Config will put a RemediationException on your behalf for the
    # failing resource after the 5th failed attempt within 50 seconds.
    member maximum_automatic_attempts : ::Int32, "MaximumAutomaticAttempts"

    # Time window to determine whether or not to add a remediation exception
    # to prevent infinite remediation attempts. 			If
    # `MaximumAutomaticAttempts` remediation attempts have been made under
    # `RetryAttemptSeconds`, a remediation exception will be added to the
    # resource. 			If you do not select a number, the default is 60 seconds.
    #
    # For example, if you specify `RetryAttemptSeconds` as 50 seconds and
    # `MaximumAutomaticAttempts` as 5, 			Config will run auto-remediations
    # 5 times within 50 seconds before adding a remediation exception to the
    # resource.
    member retry_attempt_seconds : ::Int64, "RetryAttemptSeconds"

    # Amazon Resource Name (ARN) of remediation configuration.
    member arn : ::String, "Arn"

    # Name of the service that owns the service-linked rule, if applicable.
    member created_by_service : ::String, "CreatedByService"

    define_shape_methods
  end

  # An object that represents the details about the remediation exception.
  # The details include the rule name, an explanation of an exception, the
  # time when the exception will be deleted, the resource ID, and resource
  # type.
  class RemediationException
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Config rule.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # The type of a resource.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The ID of the resource (for example., sg-xxxxxx).
    member resource_id : ::String, "ResourceId", required: true

    # An explanation of an remediation exception.
    member message : ::String, "Message"

    # The time when the remediation exception will be deleted.
    member expiration_time : ::Time, "ExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The details that identify a resource within Config, including the
  # resource type and resource ID.
  class RemediationExceptionResourceKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of a resource.
    member resource_type : ::String, "ResourceType"

    # The ID of the resource (for example., sg-xxxxxx).
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RemediationExecutionState, RemediationExecutionState,
    {Queued, "QUEUED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  # Provides details of the current status of the invoked remediation action
  # for that resource.
  class RemediationExecutionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member resource_key : AWS::ConfigService::ResourceKey, "ResourceKey"

    # ENUM of the values.
    member state : (AWS::ConfigService::RemediationExecutionState | ::String), "State", converter: AWS::ConfigService::Converters::RemediationExecutionState

    # Details of every step.
    member step_details : ::Array(AWS::ConfigService::RemediationExecutionStep), "StepDetails"

    # Start time when the remediation was executed.
    member invocation_time : ::Time, "InvocationTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the remediation execution was last updated.
    member last_updated_time : ::Time, "LastUpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Name of the step from the SSM document.
  class RemediationExecutionStep
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the step.
    member name : ::String, "Name"

    # The valid status of the step.
    member state : (AWS::ConfigService::RemediationExecutionStepState | ::String), "State", converter: AWS::ConfigService::Converters::RemediationExecutionStepState

    # An error message if the step was interrupted during execution.
    member error_message : ::String, "ErrorMessage"

    # The time when the step started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the step stopped.
    member stop_time : ::Time, "StopTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RemediationExecutionStepState, RemediationExecutionStepState,
    {Succeeded, "SUCCEEDED", ""},
    {Pending, "PENDING", ""},
    {Failed, "FAILED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Exited, "EXITED", ""},
    {Unknown, "UNKNOWN", ""},
  )

  struct RemediationInProgressExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # Remediation action is in progress. You can either cancel execution in
  # Amazon Web Services Systems Manager or wait and try again later.
  class RemediationInProgressException < ServiceError
    json_error RemediationInProgressExceptionPayload, message: message, message_key: "message"
  end

  # The value is either a dynamic (resource) value or a static value. You
  # must select either a dynamic value or a static value.
  class RemediationParameterValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The value is dynamic and changes at run-time.
    member resource_value : AWS::ConfigService::ResourceValue, "ResourceValue"

    # The value is static and does not change at run-time.
    member static_value : AWS::ConfigService::StaticValue, "StaticValue"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RemediationTargetType, RemediationTargetType,
    {SsmDocument, "SSM_DOCUMENT", ""},
  )

  struct ResourceConcurrentModificationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Two users are trying to modify the same query at the same time. Wait for
  # a moment and try again.
  class ResourceConcurrentModificationException < ServiceError
    json_error ResourceConcurrentModificationExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ResourceConfigurationSchemaType, ResourceConfigurationSchemaType,
    {CfnResourceSchema, "CFN_RESOURCE_SCHEMA", ""},
  )

  # An object that contains the resource type and the number of
  # 			resources.
  class ResourceCount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource type (for example, 				`"AWS::EC2::Instance"`).
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The number of resources.
    member count : ::Int64, "count", default: 0_i64

    define_shape_methods
  end

  # Filters the resource count based on account ID, region, and resource
  # type.
  class ResourceCountFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of the Amazon Web Services resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "ResourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The 12-digit ID of the account.
    member account_id : ::String, "AccountId"

    # The region where the account is located.
    member region : ::String, "Region"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ResourceCountGroupKey, ResourceCountGroupKey,
    {ResourceType, "RESOURCE_TYPE", ""},
    {AccountId, "ACCOUNT_ID", ""},
    {AwsRegion, "AWS_REGION", ""},
  )

  # Returns information about the resource being evaluated.
  class ResourceDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A unique resource ID for an evaluation.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The type of resource being evaluated.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The resource definition to be evaluated as per the resource
    # configuration schema type.
    member resource_configuration : ::String, "ResourceConfiguration", required: true

    # The schema type of the resource configuration.
    #
    # **Note:**
    #
    # You can find the 			[Resource type
    # schema](https://docs.aws.amazon.com/cloudformation-cli/latest/userguide/resource-type-schema.html),
    # or `CFN_RESOURCE_SCHEMA`, in "*Amazon Web Services public extensions*"
    # within the CloudFormation registry or with the following CLI commmand:
    # 			`aws cloudformation describe-type --type-name "AWS::S3::Bucket"
    # --type RESOURCE`.
    #
    # For more information, see [Managing extensions through the
    # CloudFormation
    # registry](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/registry.html#registry-view)
    # 				and [Amazon Web Services resource and property types
    # reference](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/aws-template-resource-type-ref.html)
    # in the CloudFormation User Guide.
    member resource_configuration_schema_type : (AWS::ConfigService::ResourceConfigurationSchemaType | ::String), "ResourceConfigurationSchemaType", converter: AWS::ConfigService::Converters::ResourceConfigurationSchemaType

    define_shape_methods
  end

  # Returns details of a resource evaluation.
  class ResourceEvaluation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ResourceEvaluationId of a evaluation.
    member resource_evaluation_id : ::String, "ResourceEvaluationId"

    # The mode of an evaluation. The valid values are Detective or
    # Proactive.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode

    # The starting time of an execution.
    member evaluation_start_timestamp : ::Time, "EvaluationStartTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Returns details of a resource evaluation based on the selected filter.
  class ResourceEvaluationFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters all resource evaluations results based on an evaluation mode.
    #
    # **Important:**
    #
    # Currently, `DECTECTIVE` is not supported as a valid value. Ignore
    # other documentation stating otherwise.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode

    # Returns a `TimeWindow` object.
    member time_window : AWS::ConfigService::TimeWindow, "TimeWindow"

    # Filters evaluations for a given infrastructure deployment. For
    # example: CFN Stack.
    member evaluation_context_identifier : ::String, "EvaluationContextIdentifier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ResourceEvaluationStatus, ResourceEvaluationStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
    {Succeeded, "SUCCEEDED", ""},
  )

  # Filters the results by resource account ID, region, resource ID, and
  # resource name.
  class ResourceFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit source account ID.
    member account_id : ::String, "AccountId"

    # The ID of the resource.
    member resource_id : ::String, "ResourceId"

    # The name of the resource.
    member resource_name : ::String, "ResourceName"

    # The source region.
    member region : ::String, "Region"

    define_shape_methods
  end

  # The details that identify a resource that is discovered by Config,
  # including the resource type, ID, and (if available) the 			custom
  # resource name.
  class ResourceIdentifier
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of resource.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType

    # The ID of the resource (for example, 			`sg-xxxxxx`).
    member resource_id : ::String, "resourceId"

    # The custom name of the resource (if available).
    member resource_name : ::String, "resourceName"

    # The time that the resource was deleted.
    member resource_deletion_time : ::Time, "resourceDeletionTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You see this exception in the following cases:
  #
  # - For DeleteConfigRule, Config is deleting this rule. Try your request
  #   again later.
  # - For DeleteConfigRule, the rule is deleting your evaluation results.
  #   Try your request again later.
  # - For DeleteConfigRule, a remediation action is associated with the rule
  #   and Config cannot delete this rule. Delete the remediation action
  #   associated with the rule before deleting the rule and try your request
  #   again later.
  # - For PutConfigOrganizationRule, organization Config rule deletion is in
  #   progress. Try your request again later.
  # - For DeleteOrganizationConfigRule, organization Config rule creation is
  #   in progress. Try your request again later.
  # - For PutConformancePack and PutOrganizationConformancePack, a
  #   conformance pack creation, update, and deletion is in progress. Try
  #   your request again later.
  # - For DeleteConformancePack, a conformance pack creation, update, and
  #   deletion is in progress. Try your request again later.
  class ResourceInUseException < ServiceError
    json_error ResourceInUseExceptionPayload, message: message, message_key: "message"
  end

  # The details that identify a resource within Config, including 			the
  # resource type and resource ID.
  class ResourceKey
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The resource type.
    member resource_type : (AWS::ConfigService::ResourceType | ::String), "resourceType", converter: AWS::ConfigService::Converters::ResourceType, required: true

    # **Required.**
    # The ID of the resource (for example., sg-xxxxxx).
    member resource_id : ::String, "resourceId", required: true

    define_shape_methods
  end

  struct ResourceNotDiscoveredExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a resource that is either unknown or has not 			been
  # discovered.
  class ResourceNotDiscoveredException < ServiceError
    json_error ResourceNotDiscoveredExceptionPayload, message: message, message_key: "message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have specified a resource that does not exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ResourceType, ResourceType,
    {CustomerGateway, "AWS::EC2::CustomerGateway", ""},
    {Eip, "AWS::EC2::EIP", ""},
    {Host, "AWS::EC2::Host", ""},
    {Instance, "AWS::EC2::Instance", ""},
    {InternetGateway, "AWS::EC2::InternetGateway", ""},
    {NetworkAcl, "AWS::EC2::NetworkAcl", ""},
    {NetworkInterface, "AWS::EC2::NetworkInterface", ""},
    {RouteTable, "AWS::EC2::RouteTable", ""},
    {SecurityGroup, "AWS::EC2::SecurityGroup", ""},
    {Subnet, "AWS::EC2::Subnet", ""},
    {Trail, "AWS::CloudTrail::Trail", ""},
    {Volume, "AWS::EC2::Volume", ""},
    {Vpc, "AWS::EC2::VPC", ""},
    {VpnConnection, "AWS::EC2::VPNConnection", ""},
    {VpnGateway, "AWS::EC2::VPNGateway", ""},
    {RegisteredHaInstance, "AWS::EC2::RegisteredHAInstance", ""},
    {NatGateway, "AWS::EC2::NatGateway", ""},
    {EgressOnlyInternetGateway, "AWS::EC2::EgressOnlyInternetGateway", ""},
    {VpcEndpoint, "AWS::EC2::VPCEndpoint", ""},
    {VpcEndpointService, "AWS::EC2::VPCEndpointService", ""},
    {FlowLog, "AWS::EC2::FlowLog", ""},
    {VpcPeeringConnection, "AWS::EC2::VPCPeeringConnection", ""},
    {Domain, "AWS::Elasticsearch::Domain", ""},
    {Group, "AWS::IAM::Group", ""},
    {Policy, "AWS::IAM::Policy", ""},
    {Role, "AWS::IAM::Role", ""},
    {User, "AWS::IAM::User", ""},
    {LoadBalancerv2, "AWS::ElasticLoadBalancingV2::LoadBalancer", ""},
    {Certificate, "AWS::ACM::Certificate", ""},
    {DbInstance, "AWS::RDS::DBInstance", ""},
    {DbSubnetGroup, "AWS::RDS::DBSubnetGroup", ""},
    {DbSecurityGroup, "AWS::RDS::DBSecurityGroup", ""},
    {DbSnapshot, "AWS::RDS::DBSnapshot", ""},
    {DbCluster, "AWS::RDS::DBCluster", ""},
    {DbClusterSnapshot, "AWS::RDS::DBClusterSnapshot", ""},
    {EventSubscription, "AWS::RDS::EventSubscription", ""},
    {Bucket, "AWS::S3::Bucket", ""},
    {AccountPublicAccessBlock, "AWS::S3::AccountPublicAccessBlock", ""},
    {Cluster, "AWS::Redshift::Cluster", ""},
    {ClusterSnapshot, "AWS::Redshift::ClusterSnapshot", ""},
    {ClusterParameterGroup, "AWS::Redshift::ClusterParameterGroup", ""},
    {ClusterSecurityGroup, "AWS::Redshift::ClusterSecurityGroup", ""},
    {ClusterSubnetGroup, "AWS::Redshift::ClusterSubnetGroup", ""},
    {RedshiftEventSubscription, "AWS::Redshift::EventSubscription", ""},
    {ManagedInstanceInventory, "AWS::SSM::ManagedInstanceInventory", ""},
    {Alarm, "AWS::CloudWatch::Alarm", ""},
    {Stack, "AWS::CloudFormation::Stack", ""},
    {LoadBalancer, "AWS::ElasticLoadBalancing::LoadBalancer", ""},
    {AutoScalingGroup, "AWS::AutoScaling::AutoScalingGroup", ""},
    {LaunchConfiguration, "AWS::AutoScaling::LaunchConfiguration", ""},
    {ScalingPolicy, "AWS::AutoScaling::ScalingPolicy", ""},
    {ScheduledAction, "AWS::AutoScaling::ScheduledAction", ""},
    {Table, "AWS::DynamoDB::Table", ""},
    {Project, "AWS::CodeBuild::Project", ""},
    {RateBasedRule, "AWS::WAF::RateBasedRule", ""},
    {Rule, "AWS::WAF::Rule", ""},
    {RuleGroup, "AWS::WAF::RuleGroup", ""},
    {Webacl, "AWS::WAF::WebACL", ""},
    {RegionalRateBasedRule, "AWS::WAFRegional::RateBasedRule", ""},
    {RegionalRule, "AWS::WAFRegional::Rule", ""},
    {RegionalRuleGroup, "AWS::WAFRegional::RuleGroup", ""},
    {RegionalWebacl, "AWS::WAFRegional::WebACL", ""},
    {Distribution, "AWS::CloudFront::Distribution", ""},
    {StreamingDistribution, "AWS::CloudFront::StreamingDistribution", ""},
    {Function, "AWS::Lambda::Function", ""},
    {NetworkFirewallFirewall, "AWS::NetworkFirewall::Firewall", ""},
    {NetworkFirewallFirewallPolicy, "AWS::NetworkFirewall::FirewallPolicy", ""},
    {NetworkFirewallRuleGroup, "AWS::NetworkFirewall::RuleGroup", ""},
    {Application, "AWS::ElasticBeanstalk::Application", ""},
    {ApplicationVersion, "AWS::ElasticBeanstalk::ApplicationVersion", ""},
    {Environment, "AWS::ElasticBeanstalk::Environment", ""},
    {Webaclv2, "AWS::WAFv2::WebACL", ""},
    {RuleGroupv2, "AWS::WAFv2::RuleGroup", ""},
    {IpSetv2, "AWS::WAFv2::IPSet", ""},
    {RegexPatternSetv2, "AWS::WAFv2::RegexPatternSet", ""},
    {ManagedRuleSetv2, "AWS::WAFv2::ManagedRuleSet", ""},
    {EncryptionConfig, "AWS::XRay::EncryptionConfig", ""},
    {AssociationCompliance, "AWS::SSM::AssociationCompliance", ""},
    {PatchCompliance, "AWS::SSM::PatchCompliance", ""},
    {Protection, "AWS::Shield::Protection", ""},
    {RegionalProtection, "AWS::ShieldRegional::Protection", ""},
    {ConformancePackCompliance, "AWS::Config::ConformancePackCompliance", ""},
    {ResourceCompliance, "AWS::Config::ResourceCompliance", ""},
    {Stage, "AWS::ApiGateway::Stage", ""},
    {RestApi, "AWS::ApiGateway::RestApi", ""},
    {Stagev2, "AWS::ApiGatewayV2::Stage", ""},
    {Api, "AWS::ApiGatewayV2::Api", ""},
    {Pipeline, "AWS::CodePipeline::Pipeline", ""},
    {CloudFormationProvisionedProduct, "AWS::ServiceCatalog::CloudFormationProvisionedProduct", ""},
    {CloudFormationProduct, "AWS::ServiceCatalog::CloudFormationProduct", ""},
    {Portfolio, "AWS::ServiceCatalog::Portfolio", ""},
    {Queue, "AWS::SQS::Queue", ""},
    {Key, "AWS::KMS::Key", ""},
    {QldbLedger, "AWS::QLDB::Ledger", ""},
    {Secret, "AWS::SecretsManager::Secret", ""},
    {Topic, "AWS::SNS::Topic", ""},
    {FileData, "AWS::SSM::FileData", ""},
    {BackupPlan, "AWS::Backup::BackupPlan", ""},
    {BackupSelection, "AWS::Backup::BackupSelection", ""},
    {BackupVault, "AWS::Backup::BackupVault", ""},
    {BackupRecoveryPoint, "AWS::Backup::RecoveryPoint", ""},
    {EcrRepository, "AWS::ECR::Repository", ""},
    {EcsCluster, "AWS::ECS::Cluster", ""},
    {EcsService, "AWS::ECS::Service", ""},
    {EcsTaskDefinition, "AWS::ECS::TaskDefinition", ""},
    {EfsAccessPoint, "AWS::EFS::AccessPoint", ""},
    {EfsFileSystem, "AWS::EFS::FileSystem", ""},
    {EksCluster, "AWS::EKS::Cluster", ""},
    {OpenSearchDomain, "AWS::OpenSearch::Domain", ""},
    {TransitGateway, "AWS::EC2::TransitGateway", ""},
    {KinesisStream, "AWS::Kinesis::Stream", ""},
    {KinesisStreamConsumer, "AWS::Kinesis::StreamConsumer", ""},
    {CodeDeployApplication, "AWS::CodeDeploy::Application", ""},
    {CodeDeployDeploymentConfig, "AWS::CodeDeploy::DeploymentConfig", ""},
    {CodeDeployDeploymentGroup, "AWS::CodeDeploy::DeploymentGroup", ""},
    {LaunchTemplate, "AWS::EC2::LaunchTemplate", ""},
    {EcrPublicRepository, "AWS::ECR::PublicRepository", ""},
    {GuardDutyDetector, "AWS::GuardDuty::Detector", ""},
    {EmrSecurityConfiguration, "AWS::EMR::SecurityConfiguration", ""},
    {SageMakerCodeRepository, "AWS::SageMaker::CodeRepository", ""},
    {Route53ResolverResolverEndpoint, "AWS::Route53Resolver::ResolverEndpoint", ""},
    {Route53ResolverResolverRule, "AWS::Route53Resolver::ResolverRule", ""},
    {Route53ResolverResolverRuleAssociation, "AWS::Route53Resolver::ResolverRuleAssociation", ""},
    {DmsReplicationSubnetGroup, "AWS::DMS::ReplicationSubnetGroup", ""},
    {DmsEventSubscription, "AWS::DMS::EventSubscription", ""},
    {MskCluster, "AWS::MSK::Cluster", ""},
    {StepFunctionsActivity, "AWS::StepFunctions::Activity", ""},
    {WorkSpacesWorkspace, "AWS::WorkSpaces::Workspace", ""},
    {WorkSpacesConnectionAlias, "AWS::WorkSpaces::ConnectionAlias", ""},
    {SageMakerModel, "AWS::SageMaker::Model", ""},
    {Listenerv2, "AWS::ElasticLoadBalancingV2::Listener", ""},
    {StepFunctionsStateMachine, "AWS::StepFunctions::StateMachine", ""},
    {BatchJobQueue, "AWS::Batch::JobQueue", ""},
    {BatchComputeEnvironment, "AWS::Batch::ComputeEnvironment", ""},
    {AccessAnalyzerAnalyzer, "AWS::AccessAnalyzer::Analyzer", ""},
    {AthenaWorkGroup, "AWS::Athena::WorkGroup", ""},
    {AthenaDataCatalog, "AWS::Athena::DataCatalog", ""},
    {DetectiveGraph, "AWS::Detective::Graph", ""},
    {GlobalAcceleratorAccelerator, "AWS::GlobalAccelerator::Accelerator", ""},
    {GlobalAcceleratorEndpointGroup, "AWS::GlobalAccelerator::EndpointGroup", ""},
    {GlobalAcceleratorListener, "AWS::GlobalAccelerator::Listener", ""},
    {TransitGatewayAttachment, "AWS::EC2::TransitGatewayAttachment", ""},
    {TransitGatewayRouteTable, "AWS::EC2::TransitGatewayRouteTable", ""},
    {DmsCertificate, "AWS::DMS::Certificate", ""},
    {AppConfigApplication, "AWS::AppConfig::Application", ""},
    {AppSyncGraphQlApi, "AWS::AppSync::GraphQLApi", ""},
    {DataSyncLocationsmb, "AWS::DataSync::LocationSMB", ""},
    {DataSyncLocationFSxLustre, "AWS::DataSync::LocationFSxLustre", ""},
    {DataSyncLocations3, "AWS::DataSync::LocationS3", ""},
    {DataSyncLocationefs, "AWS::DataSync::LocationEFS", ""},
    {DataSyncTask, "AWS::DataSync::Task", ""},
    {DataSyncLocationnfs, "AWS::DataSync::LocationNFS", ""},
    {NetworkInsightsAccessScopeAnalysis, "AWS::EC2::NetworkInsightsAccessScopeAnalysis", ""},
    {EksFargateProfile, "AWS::EKS::FargateProfile", ""},
    {GlueJob, "AWS::Glue::Job", ""},
    {GuardDutyThreatIntelSet, "AWS::GuardDuty::ThreatIntelSet", ""},
    {GuardDutyIpSet, "AWS::GuardDuty::IPSet", ""},
    {SageMakerWorkteam, "AWS::SageMaker::Workteam", ""},
    {SageMakerNotebookInstanceLifecycleConfig, "AWS::SageMaker::NotebookInstanceLifecycleConfig", ""},
    {ServiceDiscoveryService, "AWS::ServiceDiscovery::Service", ""},
    {ServiceDiscoveryPublicDnsNamespace, "AWS::ServiceDiscovery::PublicDnsNamespace", ""},
    {SesContactList, "AWS::SES::ContactList", ""},
    {SesConfigurationSet, "AWS::SES::ConfigurationSet", ""},
    {Route53HostedZone, "AWS::Route53::HostedZone", ""},
    {IoTEventsInput, "AWS::IoTEvents::Input", ""},
    {IoTEventsDetectorModel, "AWS::IoTEvents::DetectorModel", ""},
    {IoTEventsAlarmModel, "AWS::IoTEvents::AlarmModel", ""},
    {ServiceDiscoveryHttpNamespace, "AWS::ServiceDiscovery::HttpNamespace", ""},
    {EventsEventBus, "AWS::Events::EventBus", ""},
    {ImageBuilderContainerRecipe, "AWS::ImageBuilder::ContainerRecipe", ""},
    {ImageBuilderDistributionConfiguration, "AWS::ImageBuilder::DistributionConfiguration", ""},
    {ImageBuilderInfrastructureConfiguration, "AWS::ImageBuilder::InfrastructureConfiguration", ""},
    {DataSyncLocationObjectStorage, "AWS::DataSync::LocationObjectStorage", ""},
    {DataSyncLocationhdfs, "AWS::DataSync::LocationHDFS", ""},
    {GlueClassifier, "AWS::Glue::Classifier", ""},
    {Route53RecoveryReadinessCell, "AWS::Route53RecoveryReadiness::Cell", ""},
    {Route53RecoveryReadinessReadinessCheck, "AWS::Route53RecoveryReadiness::ReadinessCheck", ""},
    {EcrRegistryPolicy, "AWS::ECR::RegistryPolicy", ""},
    {BackupReportPlan, "AWS::Backup::ReportPlan", ""},
    {LightsailCertificate, "AWS::Lightsail::Certificate", ""},
    {RumAppMonitor, "AWS::RUM::AppMonitor", ""},
    {EventsEndpoint, "AWS::Events::Endpoint", ""},
    {SesReceiptRuleSet, "AWS::SES::ReceiptRuleSet", ""},
    {EventsArchive, "AWS::Events::Archive", ""},
    {EventsApiDestination, "AWS::Events::ApiDestination", ""},
    {LightsailDisk, "AWS::Lightsail::Disk", ""},
    {FisExperimentTemplate, "AWS::FIS::ExperimentTemplate", ""},
    {DataSyncLocationFSxWindows, "AWS::DataSync::LocationFSxWindows", ""},
    {SesReceiptFilter, "AWS::SES::ReceiptFilter", ""},
    {GuardDutyFilter, "AWS::GuardDuty::Filter", ""},
    {SesTemplate, "AWS::SES::Template", ""},
    {AmazonMqBroker, "AWS::AmazonMQ::Broker", ""},
    {AppConfigEnvironment, "AWS::AppConfig::Environment", ""},
    {AppConfigConfigurationProfile, "AWS::AppConfig::ConfigurationProfile", ""},
    {Cloud9Environmentec2, "AWS::Cloud9::EnvironmentEC2", ""},
    {EventSchemasRegistry, "AWS::EventSchemas::Registry", ""},
    {EventSchemasRegistryPolicy, "AWS::EventSchemas::RegistryPolicy", ""},
    {EventSchemasDiscoverer, "AWS::EventSchemas::Discoverer", ""},
    {FraudDetectorLabel, "AWS::FraudDetector::Label", ""},
    {FraudDetectorEntityType, "AWS::FraudDetector::EntityType", ""},
    {FraudDetectorVariable, "AWS::FraudDetector::Variable", ""},
    {FraudDetectorOutcome, "AWS::FraudDetector::Outcome", ""},
    {IoTAuthorizer, "AWS::IoT::Authorizer", ""},
    {IoTSecurityProfile, "AWS::IoT::SecurityProfile", ""},
    {IoTRoleAlias, "AWS::IoT::RoleAlias", ""},
    {IoTDimension, "AWS::IoT::Dimension", ""},
    {IoTAnalyticsDatastore, "AWS::IoTAnalytics::Datastore", ""},
    {LightsailBucket, "AWS::Lightsail::Bucket", ""},
    {LightsailStaticIp, "AWS::Lightsail::StaticIp", ""},
    {MediaPackagePackagingGroup, "AWS::MediaPackage::PackagingGroup", ""},
    {Route53RecoveryReadinessRecoveryGroup, "AWS::Route53RecoveryReadiness::RecoveryGroup", ""},
    {ResilienceHubResiliencyPolicy, "AWS::ResilienceHub::ResiliencyPolicy", ""},
    {TransferWorkflow, "AWS::Transfer::Workflow", ""},
    {EksIdentityProviderConfig, "AWS::EKS::IdentityProviderConfig", ""},
    {EksAddon, "AWS::EKS::Addon", ""},
    {GlueMlTransform, "AWS::Glue::MLTransform", ""},
    {IoTPolicy, "AWS::IoT::Policy", ""},
    {IoTMitigationAction, "AWS::IoT::MitigationAction", ""},
    {IoTTwinMakerWorkspace, "AWS::IoTTwinMaker::Workspace", ""},
    {IoTTwinMakerEntity, "AWS::IoTTwinMaker::Entity", ""},
    {IoTAnalyticsDataset, "AWS::IoTAnalytics::Dataset", ""},
    {IoTAnalyticsPipeline, "AWS::IoTAnalytics::Pipeline", ""},
    {IoTAnalyticsChannel, "AWS::IoTAnalytics::Channel", ""},
    {IoTSiteWiseDashboard, "AWS::IoTSiteWise::Dashboard", ""},
    {IoTSiteWiseProject, "AWS::IoTSiteWise::Project", ""},
    {IoTSiteWisePortal, "AWS::IoTSiteWise::Portal", ""},
    {IoTSiteWiseAssetModel, "AWS::IoTSiteWise::AssetModel", ""},
    {IvsChannel, "AWS::IVS::Channel", ""},
    {IvsRecordingConfiguration, "AWS::IVS::RecordingConfiguration", ""},
    {IvsPlaybackKeyPair, "AWS::IVS::PlaybackKeyPair", ""},
    {KinesisAnalyticsV2Application, "AWS::KinesisAnalyticsV2::Application", ""},
    {RdsGlobalCluster, "AWS::RDS::GlobalCluster", ""},
    {S3MultiRegionAccessPoint, "AWS::S3::MultiRegionAccessPoint", ""},
    {DeviceFarmTestGridProject, "AWS::DeviceFarm::TestGridProject", ""},
    {BudgetsBudgetsAction, "AWS::Budgets::BudgetsAction", ""},
    {LexBot, "AWS::Lex::Bot", ""},
    {CodeGuruReviewerRepositoryAssociation, "AWS::CodeGuruReviewer::RepositoryAssociation", ""},
    {IoTCustomMetric, "AWS::IoT::CustomMetric", ""},
    {Route53ResolverFirewallDomainList, "AWS::Route53Resolver::FirewallDomainList", ""},
    {RoboMakerRobotApplicationVersion, "AWS::RoboMaker::RobotApplicationVersion", ""},
    {Ec2TrafficMirrorSession, "AWS::EC2::TrafficMirrorSession", ""},
    {IoTSiteWiseGateway, "AWS::IoTSiteWise::Gateway", ""},
    {LexBotAlias, "AWS::Lex::BotAlias", ""},
    {LookoutMetricsAlert, "AWS::LookoutMetrics::Alert", ""},
    {IoTAccountAuditConfiguration, "AWS::IoT::AccountAuditConfiguration", ""},
    {Ec2TrafficMirrorTarget, "AWS::EC2::TrafficMirrorTarget", ""},
    {S3StorageLens, "AWS::S3::StorageLens", ""},
    {IoTScheduledAudit, "AWS::IoT::ScheduledAudit", ""},
    {EventsConnection, "AWS::Events::Connection", ""},
    {EventSchemasSchema, "AWS::EventSchemas::Schema", ""},
    {MediaPackagePackagingConfiguration, "AWS::MediaPackage::PackagingConfiguration", ""},
    {KinesisVideoSignalingChannel, "AWS::KinesisVideo::SignalingChannel", ""},
    {AppStreamDirectoryConfig, "AWS::AppStream::DirectoryConfig", ""},
    {LookoutVisionProject, "AWS::LookoutVision::Project", ""},
    {Route53RecoveryControlCluster, "AWS::Route53RecoveryControl::Cluster", ""},
    {Route53RecoveryControlSafetyRule, "AWS::Route53RecoveryControl::SafetyRule", ""},
    {Route53RecoveryControlControlPanel, "AWS::Route53RecoveryControl::ControlPanel", ""},
    {Route53RecoveryControlRoutingControl, "AWS::Route53RecoveryControl::RoutingControl", ""},
    {Route53RecoveryReadinessResourceSet, "AWS::Route53RecoveryReadiness::ResourceSet", ""},
    {RoboMakerSimulationApplication, "AWS::RoboMaker::SimulationApplication", ""},
    {RoboMakerRobotApplication, "AWS::RoboMaker::RobotApplication", ""},
    {HealthLakeFhirDatastore, "AWS::HealthLake::FHIRDatastore", ""},
    {PinpointSegment, "AWS::Pinpoint::Segment", ""},
    {PinpointApplicationSettings, "AWS::Pinpoint::ApplicationSettings", ""},
    {EventsRule, "AWS::Events::Rule", ""},
    {Ec2DhcpOptions, "AWS::EC2::DHCPOptions", ""},
    {Ec2NetworkInsightsPath, "AWS::EC2::NetworkInsightsPath", ""},
    {Ec2TrafficMirrorFilter, "AWS::EC2::TrafficMirrorFilter", ""},
    {Ec2Ipam, "AWS::EC2::IPAM", ""},
    {IoTTwinMakerScene, "AWS::IoTTwinMaker::Scene", ""},
    {NetworkManagerTransitGatewayRegistration, "AWS::NetworkManager::TransitGatewayRegistration", ""},
    {CustomerProfilesDomain, "AWS::CustomerProfiles::Domain", ""},
    {AutoScalingWarmPool, "AWS::AutoScaling::WarmPool", ""},
    {ConnectPhoneNumber, "AWS::Connect::PhoneNumber", ""},
    {AppConfigDeploymentStrategy, "AWS::AppConfig::DeploymentStrategy", ""},
    {AppFlowFlow, "AWS::AppFlow::Flow", ""},
    {AuditManagerAssessment, "AWS::AuditManager::Assessment", ""},
    {CloudWatchMetricStream, "AWS::CloudWatch::MetricStream", ""},
    {DeviceFarmInstanceProfile, "AWS::DeviceFarm::InstanceProfile", ""},
    {DeviceFarmProject, "AWS::DeviceFarm::Project", ""},
    {Ec2Ec2Fleet, "AWS::EC2::EC2Fleet", ""},
    {Ec2SubnetRouteTableAssociation, "AWS::EC2::SubnetRouteTableAssociation", ""},
    {EcrPullThroughCacheRule, "AWS::ECR::PullThroughCacheRule", ""},
    {GroundStationConfig, "AWS::GroundStation::Config", ""},
    {ImageBuilderImagePipeline, "AWS::ImageBuilder::ImagePipeline", ""},
    {IoTFleetMetric, "AWS::IoT::FleetMetric", ""},
    {IoTWirelessServiceProfile, "AWS::IoTWireless::ServiceProfile", ""},
    {NetworkManagerDevice, "AWS::NetworkManager::Device", ""},
    {NetworkManagerGlobalNetwork, "AWS::NetworkManager::GlobalNetwork", ""},
    {NetworkManagerLink, "AWS::NetworkManager::Link", ""},
    {NetworkManagerSite, "AWS::NetworkManager::Site", ""},
    {PanoramaPackage, "AWS::Panorama::Package", ""},
    {PinpointApp, "AWS::Pinpoint::App", ""},
    {RedshiftScheduledAction, "AWS::Redshift::ScheduledAction", ""},
    {Route53ResolverFirewallRuleGroupAssociation, "AWS::Route53Resolver::FirewallRuleGroupAssociation", ""},
    {SageMakerAppImageConfig, "AWS::SageMaker::AppImageConfig", ""},
    {SageMakerImage, "AWS::SageMaker::Image", ""},
    {EcsTaskSet, "AWS::ECS::TaskSet", ""},
    {CassandraKeyspace, "AWS::Cassandra::Keyspace", ""},
    {SignerSigningProfile, "AWS::Signer::SigningProfile", ""},
    {AmplifyApp, "AWS::Amplify::App", ""},
    {AppMeshVirtualNode, "AWS::AppMesh::VirtualNode", ""},
    {AppMeshVirtualService, "AWS::AppMesh::VirtualService", ""},
    {AppRunnerVpcConnector, "AWS::AppRunner::VpcConnector", ""},
    {AppStreamApplication, "AWS::AppStream::Application", ""},
    {CodeArtifactRepository, "AWS::CodeArtifact::Repository", ""},
    {Ec2PrefixList, "AWS::EC2::PrefixList", ""},
    {Ec2SpotFleet, "AWS::EC2::SpotFleet", ""},
    {EvidentlyProject, "AWS::Evidently::Project", ""},
    {ForecastDataset, "AWS::Forecast::Dataset", ""},
    {IamsamlProvider, "AWS::IAM::SAMLProvider", ""},
    {IamServerCertificate, "AWS::IAM::ServerCertificate", ""},
    {PinpointCampaign, "AWS::Pinpoint::Campaign", ""},
    {PinpointInAppTemplate, "AWS::Pinpoint::InAppTemplate", ""},
    {SageMakerDomain, "AWS::SageMaker::Domain", ""},
    {TransferAgreement, "AWS::Transfer::Agreement", ""},
    {TransferConnector, "AWS::Transfer::Connector", ""},
    {KinesisFirehoseDeliveryStream, "AWS::KinesisFirehose::DeliveryStream", ""},
    {AmplifyBranch, "AWS::Amplify::Branch", ""},
    {AppIntegrationsEventIntegration, "AWS::AppIntegrations::EventIntegration", ""},
    {AppMeshRoute, "AWS::AppMesh::Route", ""},
    {AthenaPreparedStatement, "AWS::Athena::PreparedStatement", ""},
    {Ec2IpamScope, "AWS::EC2::IPAMScope", ""},
    {EvidentlyLaunch, "AWS::Evidently::Launch", ""},
    {ForecastDatasetGroup, "AWS::Forecast::DatasetGroup", ""},
    {GreengrassV2ComponentVersion, "AWS::GreengrassV2::ComponentVersion", ""},
    {GroundStationMissionProfile, "AWS::GroundStation::MissionProfile", ""},
    {MediaConnectFlowEntitlement, "AWS::MediaConnect::FlowEntitlement", ""},
    {MediaConnectFlowVpcInterface, "AWS::MediaConnect::FlowVpcInterface", ""},
    {MediaTailorPlaybackConfiguration, "AWS::MediaTailor::PlaybackConfiguration", ""},
    {MskConfiguration, "AWS::MSK::Configuration", ""},
    {PersonalizeDataset, "AWS::Personalize::Dataset", ""},
    {PersonalizeSchema, "AWS::Personalize::Schema", ""},
    {PersonalizeSolution, "AWS::Personalize::Solution", ""},
    {PinpointEmailTemplate, "AWS::Pinpoint::EmailTemplate", ""},
    {PinpointEventStream, "AWS::Pinpoint::EventStream", ""},
    {ResilienceHubApp, "AWS::ResilienceHub::App", ""},
    {AcmpcaCertificateAuthority, "AWS::ACMPCA::CertificateAuthority", ""},
    {AppConfigHostedConfigurationVersion, "AWS::AppConfig::HostedConfigurationVersion", ""},
    {AppMeshVirtualGateway, "AWS::AppMesh::VirtualGateway", ""},
    {AppMeshVirtualRouter, "AWS::AppMesh::VirtualRouter", ""},
    {AppRunnerService, "AWS::AppRunner::Service", ""},
    {CustomerProfilesObjectType, "AWS::CustomerProfiles::ObjectType", ""},
    {DmsEndpoint, "AWS::DMS::Endpoint", ""},
    {Ec2CapacityReservation, "AWS::EC2::CapacityReservation", ""},
    {Ec2ClientVpnEndpoint, "AWS::EC2::ClientVpnEndpoint", ""},
    {KendraIndex, "AWS::Kendra::Index", ""},
    {KinesisVideoStream, "AWS::KinesisVideo::Stream", ""},
    {LogsDestination, "AWS::Logs::Destination", ""},
    {PinpointEmailChannel, "AWS::Pinpoint::EmailChannel", ""},
    {S3AccessPoint, "AWS::S3::AccessPoint", ""},
    {NetworkManagerCustomerGatewayAssociation, "AWS::NetworkManager::CustomerGatewayAssociation", ""},
    {NetworkManagerLinkAssociation, "AWS::NetworkManager::LinkAssociation", ""},
    {IoTWirelessMulticastGroup, "AWS::IoTWireless::MulticastGroup", ""},
    {PersonalizeDatasetGroup, "AWS::Personalize::DatasetGroup", ""},
    {IoTTwinMakerComponentType, "AWS::IoTTwinMaker::ComponentType", ""},
    {CodeBuildReportGroup, "AWS::CodeBuild::ReportGroup", ""},
    {SageMakerFeatureGroup, "AWS::SageMaker::FeatureGroup", ""},
    {MskBatchScramSecret, "AWS::MSK::BatchScramSecret", ""},
    {AppStreamStack, "AWS::AppStream::Stack", ""},
    {IoTJobTemplate, "AWS::IoT::JobTemplate", ""},
    {IoTWirelessFuotaTask, "AWS::IoTWireless::FuotaTask", ""},
    {IoTProvisioningTemplate, "AWS::IoT::ProvisioningTemplate", ""},
    {InspectorV2Filter, "AWS::InspectorV2::Filter", ""},
    {Route53ResolverResolverQueryLoggingConfigAssociation, "AWS::Route53Resolver::ResolverQueryLoggingConfigAssociation", ""},
    {ServiceDiscoveryInstance, "AWS::ServiceDiscovery::Instance", ""},
    {TransferCertificate, "AWS::Transfer::Certificate", ""},
    {MediaConnectFlowSource, "AWS::MediaConnect::FlowSource", ""},
    {ApsRuleGroupsNamespace, "AWS::APS::RuleGroupsNamespace", ""},
    {CodeGuruProfilerProfilingGroup, "AWS::CodeGuruProfiler::ProfilingGroup", ""},
    {Route53ResolverResolverQueryLoggingConfig, "AWS::Route53Resolver::ResolverQueryLoggingConfig", ""},
    {BatchSchedulingPolicy, "AWS::Batch::SchedulingPolicy", ""},
    {AcmpcaCertificateAuthorityActivation, "AWS::ACMPCA::CertificateAuthorityActivation", ""},
    {AppMeshGatewayRoute, "AWS::AppMesh::GatewayRoute", ""},
    {AppMeshMesh, "AWS::AppMesh::Mesh", ""},
    {ConnectInstance, "AWS::Connect::Instance", ""},
    {ConnectQuickConnect, "AWS::Connect::QuickConnect", ""},
    {Ec2CarrierGateway, "AWS::EC2::CarrierGateway", ""},
    {Ec2IpamPool, "AWS::EC2::IPAMPool", ""},
    {Ec2TransitGatewayConnect, "AWS::EC2::TransitGatewayConnect", ""},
    {Ec2TransitGatewayMulticastDomain, "AWS::EC2::TransitGatewayMulticastDomain", ""},
    {EcsCapacityProvider, "AWS::ECS::CapacityProvider", ""},
    {IamInstanceProfile, "AWS::IAM::InstanceProfile", ""},
    {IoTcaCertificate, "AWS::IoT::CACertificate", ""},
    {IoTTwinMakerSyncJob, "AWS::IoTTwinMaker::SyncJob", ""},
    {KafkaConnectConnector, "AWS::KafkaConnect::Connector", ""},
    {LambdaCodeSigningConfig, "AWS::Lambda::CodeSigningConfig", ""},
    {NetworkManagerConnectPeer, "AWS::NetworkManager::ConnectPeer", ""},
    {ResourceExplorer2Index, "AWS::ResourceExplorer2::Index", ""},
    {AppStreamFleet, "AWS::AppStream::Fleet", ""},
    {CognitoUserPool, "AWS::Cognito::UserPool", ""},
    {CognitoUserPoolClient, "AWS::Cognito::UserPoolClient", ""},
    {CognitoUserPoolGroup, "AWS::Cognito::UserPoolGroup", ""},
    {Ec2NetworkInsightsAccessScope, "AWS::EC2::NetworkInsightsAccessScope", ""},
    {Ec2NetworkInsightsAnalysis, "AWS::EC2::NetworkInsightsAnalysis", ""},
    {GrafanaWorkspace, "AWS::Grafana::Workspace", ""},
    {GroundStationDataflowEndpointGroup, "AWS::GroundStation::DataflowEndpointGroup", ""},
    {ImageBuilderImageRecipe, "AWS::ImageBuilder::ImageRecipe", ""},
    {KmsAlias, "AWS::KMS::Alias", ""},
    {M2Environment, "AWS::M2::Environment", ""},
    {QuickSightDataSource, "AWS::QuickSight::DataSource", ""},
    {QuickSightTemplate, "AWS::QuickSight::Template", ""},
    {QuickSightTheme, "AWS::QuickSight::Theme", ""},
    {RdsOptionGroup, "AWS::RDS::OptionGroup", ""},
    {RedshiftEndpointAccess, "AWS::Redshift::EndpointAccess", ""},
    {Route53ResolverFirewallRuleGroup, "AWS::Route53Resolver::FirewallRuleGroup", ""},
    {SsmDocument, "AWS::SSM::Document", ""},
    {AppConfigExtensionAssociation, "AWS::AppConfig::ExtensionAssociation", ""},
    {AppIntegrationsApplication, "AWS::AppIntegrations::Application", ""},
    {AppSyncApiCache, "AWS::AppSync::ApiCache", ""},
    {BedrockGuardrail, "AWS::Bedrock::Guardrail", ""},
    {BedrockKnowledgeBase, "AWS::Bedrock::KnowledgeBase", ""},
    {CognitoIdentityPool, "AWS::Cognito::IdentityPool", ""},
    {ConnectRule, "AWS::Connect::Rule", ""},
    {ConnectUser, "AWS::Connect::User", ""},
    {Ec2ClientVpnTargetNetworkAssociation, "AWS::EC2::ClientVpnTargetNetworkAssociation", ""},
    {Ec2EipAssociation, "AWS::EC2::EIPAssociation", ""},
    {Ec2IpamResourceDiscovery, "AWS::EC2::IPAMResourceDiscovery", ""},
    {Ec2IpamResourceDiscoveryAssociation, "AWS::EC2::IPAMResourceDiscoveryAssociation", ""},
    {Ec2InstanceConnectEndpoint, "AWS::EC2::InstanceConnectEndpoint", ""},
    {Ec2SnapshotBlockPublicAccess, "AWS::EC2::SnapshotBlockPublicAccess", ""},
    {Ec2VpcBlockPublicAccessExclusion, "AWS::EC2::VPCBlockPublicAccessExclusion", ""},
    {Ec2VpcBlockPublicAccessOptions, "AWS::EC2::VPCBlockPublicAccessOptions", ""},
    {Ec2VpcEndpointConnectionNotification, "AWS::EC2::VPCEndpointConnectionNotification", ""},
    {Ec2VpnConnectionRoute, "AWS::EC2::VPNConnectionRoute", ""},
    {EvidentlySegment, "AWS::Evidently::Segment", ""},
    {IamoidcProvider, "AWS::IAM::OIDCProvider", ""},
    {InspectorV2Activation, "AWS::InspectorV2::Activation", ""},
    {MskClusterPolicy, "AWS::MSK::ClusterPolicy", ""},
    {MskVpcConnection, "AWS::MSK::VpcConnection", ""},
    {MediaConnectGateway, "AWS::MediaConnect::Gateway", ""},
    {MemoryDbSubnetGroup, "AWS::MemoryDB::SubnetGroup", ""},
    {OpenSearchServerlessCollection, "AWS::OpenSearchServerless::Collection", ""},
    {OpenSearchServerlessVpcEndpoint, "AWS::OpenSearchServerless::VpcEndpoint", ""},
    {RedshiftEndpointAuthorization, "AWS::Redshift::EndpointAuthorization", ""},
    {Route53ProfilesProfile, "AWS::Route53Profiles::Profile", ""},
    {S3StorageLensGroup, "AWS::S3::StorageLensGroup", ""},
    {S3ExpressBucketPolicy, "AWS::S3Express::BucketPolicy", ""},
    {S3ExpressDirectoryBucket, "AWS::S3Express::DirectoryBucket", ""},
    {SageMakerInferenceExperiment, "AWS::SageMaker::InferenceExperiment", ""},
    {SecurityHubStandard, "AWS::SecurityHub::Standard", ""},
    {TransferProfile, "AWS::Transfer::Profile", ""},
    {CloudFormationStackSet, "AWS::CloudFormation::StackSet", ""},
    {MediaPackageV2Channel, "AWS::MediaPackageV2::Channel", ""},
    {S3AccessGrantsLocation, "AWS::S3::AccessGrantsLocation", ""},
    {S3AccessGrant, "AWS::S3::AccessGrant", ""},
    {S3AccessGrantsInstance, "AWS::S3::AccessGrantsInstance", ""},
    {EmrServerlessApplication, "AWS::EMRServerless::Application", ""},
    {ConfigAggregationAuthorization, "AWS::Config::AggregationAuthorization", ""},
    {BedrockApplicationInferenceProfile, "AWS::Bedrock::ApplicationInferenceProfile", ""},
    {ApiGatewayV2Integration, "AWS::ApiGatewayV2::Integration", ""},
    {SageMakerMlflowTrackingServer, "AWS::SageMaker::MlflowTrackingServer", ""},
    {SageMakerModelBiasJobDefinition, "AWS::SageMaker::ModelBiasJobDefinition", ""},
    {SecretsManagerRotationSchedule, "AWS::SecretsManager::RotationSchedule", ""},
    {DeadlineQueueFleetAssociation, "AWS::Deadline::QueueFleetAssociation", ""},
    {EcrRepositoryCreationTemplate, "AWS::ECR::RepositoryCreationTemplate", ""},
    {CloudFormationLambdaHook, "AWS::CloudFormation::LambdaHook", ""},
    {Ec2SubnetNetworkAclAssociation, "AWS::EC2::SubnetNetworkAclAssociation", ""},
    {ApiGatewayUsagePlan, "AWS::ApiGateway::UsagePlan", ""},
    {AppConfigExtension, "AWS::AppConfig::Extension", ""},
    {DeadlineFleet, "AWS::Deadline::Fleet", ""},
    {EmrStudio, "AWS::EMR::Studio", ""},
    {S3TablesTableBucket, "AWS::S3Tables::TableBucket", ""},
    {CloudFrontRealtimeLogConfig, "AWS::CloudFront::RealtimeLogConfig", ""},
    {BackupGatewayHypervisor, "AWS::BackupGateway::Hypervisor", ""},
    {BcmDataExportsExport, "AWS::BCMDataExports::Export", ""},
    {CloudFormationGuardHook, "AWS::CloudFormation::GuardHook", ""},
    {CloudFrontPublicKey, "AWS::CloudFront::PublicKey", ""},
    {CloudTrailEventDataStore, "AWS::CloudTrail::EventDataStore", ""},
    {EntityResolutionIdMappingWorkflow, "AWS::EntityResolution::IdMappingWorkflow", ""},
    {EntityResolutionSchemaMapping, "AWS::EntityResolution::SchemaMapping", ""},
    {IoTDomainConfiguration, "AWS::IoT::DomainConfiguration", ""},
    {PcaConnectorAdDirectoryRegistration, "AWS::PCAConnectorAD::DirectoryRegistration", ""},
    {RdsIntegration, "AWS::RDS::Integration", ""},
    {ConfigConformancePack, "AWS::Config::ConformancePack", ""},
    {RolesAnywhereProfile, "AWS::RolesAnywhere::Profile", ""},
    {CodeArtifactDomain, "AWS::CodeArtifact::Domain", ""},
    {BackupRestoreTestingPlan, "AWS::Backup::RestoreTestingPlan", ""},
    {ConfigStoredQuery, "AWS::Config::StoredQuery", ""},
    {SageMakerDataQualityJobDefinition, "AWS::SageMaker::DataQualityJobDefinition", ""},
    {SageMakerModelExplainabilityJobDefinition, "AWS::SageMaker::ModelExplainabilityJobDefinition", ""},
    {SageMakerModelQualityJobDefinition, "AWS::SageMaker::ModelQualityJobDefinition", ""},
    {SageMakerStudioLifecycleConfig, "AWS::SageMaker::StudioLifecycleConfig", ""},
    {SesDedicatedIpPool, "AWS::SES::DedicatedIpPool", ""},
    {SesMailManagerTrafficPolicy, "AWS::SES::MailManagerTrafficPolicy", ""},
    {SsmResourceDataSync, "AWS::SSM::ResourceDataSync", ""},
    {BedrockAgentCoreRuntime, "AWS::BedrockAgentCore::Runtime", ""},
    {BedrockAgentCoreBrowserCustom, "AWS::BedrockAgentCore::BrowserCustom", ""},
    {ElasticLoadBalancingV2TargetGroup, "AWS::ElasticLoadBalancingV2::TargetGroup", ""},
    {EmrContainersVirtualCluster, "AWS::EMRContainers::VirtualCluster", ""},
    {EntityResolutionMatchingWorkflow, "AWS::EntityResolution::MatchingWorkflow", ""},
    {IoTCoreDeviceAdvisorSuiteDefinition, "AWS::IoTCoreDeviceAdvisor::SuiteDefinition", ""},
    {Ec2SecurityGroupVpcAssociation, "AWS::EC2::SecurityGroupVpcAssociation", ""},
    {Ec2VerifiedAccessInstance, "AWS::EC2::VerifiedAccessInstance", ""},
    {KafkaConnectCustomPlugin, "AWS::KafkaConnect::CustomPlugin", ""},
    {NetworkManagerTransitGatewayPeering, "AWS::NetworkManager::TransitGatewayPeering", ""},
    {OpenSearchServerlessSecurityConfig, "AWS::OpenSearchServerless::SecurityConfig", ""},
    {RedshiftIntegration, "AWS::Redshift::Integration", ""},
    {RolesAnywhereTrustAnchor, "AWS::RolesAnywhere::TrustAnchor", ""},
    {Route53ProfilesProfileAssociation, "AWS::Route53Profiles::ProfileAssociation", ""},
    {SsmIncidentsResponsePlan, "AWS::SSMIncidents::ResponsePlan", ""},
    {TransferServer, "AWS::Transfer::Server", ""},
    {GlueDatabase, "AWS::Glue::Database", ""},
    {OrganizationsOrganizationalUnit, "AWS::Organizations::OrganizationalUnit", ""},
    {Ec2IpamPoolCidr, "AWS::EC2::IPAMPoolCidr", ""},
    {Ec2VpcGatewayAttachment, "AWS::EC2::VPCGatewayAttachment", ""},
    {BedrockPrompt, "AWS::Bedrock::Prompt", ""},
    {ComprehendFlywheel, "AWS::Comprehend::Flywheel", ""},
    {DataSyncAgent, "AWS::DataSync::Agent", ""},
    {MediaTailorLiveSource, "AWS::MediaTailor::LiveSource", ""},
    {MskServerlessCluster, "AWS::MSK::ServerlessCluster", ""},
    {IoTSiteWiseAsset, "AWS::IoTSiteWise::Asset", ""},
    {B2BiCapability, "AWS::B2BI::Capability", ""},
    {CloudFrontKeyValueStore, "AWS::CloudFront::KeyValueStore", ""},
    {DeadlineMonitor, "AWS::Deadline::Monitor", ""},
    {GuardDutyMalwareProtectionPlan, "AWS::GuardDuty::MalwareProtectionPlan", ""},
    {LocationApiKey, "AWS::Location::APIKey", ""},
    {MediaPackageV2OriginEndpoint, "AWS::MediaPackageV2::OriginEndpoint", ""},
    {PcaConnectorAdConnector, "AWS::PCAConnectorAD::Connector", ""},
    {S3TablesTableBucketPolicy, "AWS::S3Tables::TableBucketPolicy", ""},
    {SecretsManagerResourcePolicy, "AWS::SecretsManager::ResourcePolicy", ""},
    {SsmContactsContact, "AWS::SSMContacts::Contact", ""},
    {IoTThingGroup, "AWS::IoT::ThingGroup", ""},
    {ImageBuilderLifecyclePolicy, "AWS::ImageBuilder::LifecyclePolicy", ""},
    {GameLiftBuild, "AWS::GameLift::Build", ""},
    {EcrReplicationConfiguration, "AWS::ECR::ReplicationConfiguration", ""},
    {Ec2SubnetCidrBlock, "AWS::EC2::SubnetCidrBlock", ""},
    {ConnectSecurityProfile, "AWS::Connect::SecurityProfile", ""},
    {CleanRoomsMlTrainingDataset, "AWS::CleanRoomsML::TrainingDataset", ""},
    {AppStreamAppBlockBuilder, "AWS::AppStream::AppBlockBuilder", ""},
    {Route53Dnssec, "AWS::Route53::DNSSEC", ""},
    {SageMakerUserProfile, "AWS::SageMaker::UserProfile", ""},
    {ApiGatewayMethod, "AWS::ApiGateway::Method", ""},
  )

  # The dynamic value of the resource.
  class ResourceValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value is a resource ID.
    member value : (AWS::ConfigService::ResourceValueType | ::String), "Value", converter: AWS::ConfigService::Converters::ResourceValueType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::ResourceValueType, ResourceValueType,
    {ResourceId, "RESOURCE_ID", ""},
  )

  # An object with the name of the retention configuration and the retention
  # period in days. The object stores the configuration for data retention
  # in Config.
  class RetentionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the retention configuration object.
    member name : ::String, "Name", required: true

    # **Required.**
    # Number of days Config stores your historical information.
    #
    # **Note:**
    #
    # Currently, only applicable to the configuration item history.
    member retention_period_in_days : ::Int32, "RetentionPeriodInDays", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::RuleEvaluationVisibility, RuleEvaluationVisibility,
    {External, "EXTERNAL", ""},
    {Internal, "INTERNAL", ""},
  )

  # Defines which resources trigger an evaluation for an Config 			rule. The
  # scope can include one or more resource types, a 			combination of a tag
  # key and value, or a combination of one resource 			type and one resource
  # ID. Specify a scope to constrain which 			resources trigger an
  # evaluation for a rule. Otherwise, evaluations 			for the rule are
  # triggered when any resource in your recording group 			changes in
  # configuration.
  class Scope
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource types of only those Amazon Web Services resources that
    # you want to 			trigger an evaluation for the rule. You can only
    # specify one type if 			you also specify a resource ID for
    # 			`ComplianceResourceId`.
    member compliance_resource_types : ::Array(::String), "ComplianceResourceTypes"

    # The tag key that is applied to only those Amazon Web Services
    # resources that 			you want to trigger an evaluation for the rule.
    member tag_key : ::String, "TagKey"

    # The tag value applied to only those Amazon Web Services resources that
    # you want 			to trigger an evaluation for the rule. If you specify a
    # value for 				`TagValue`, you must also specify a value for
    # 				`TagKey`.
    member tag_value : ::String, "TagValue"

    # The ID of the only Amazon Web Services resource that you want to
    # trigger an 			evaluation for the rule. If you specify a resource ID,
    # you must 			specify one resource type for
    # 			`ComplianceResourceTypes`.
    member compliance_resource_id : ::String, "ComplianceResourceId"

    # The service principals of the Amazon Web Services services for the
    # rule.
    #
    # **Note:**
    #
    # The field is populated only if the service-linked rule is created by a
    # service. The field is empty if you create your own rule.
    member service_principals : ::Array(::String), "ServicePrincipals"

    define_shape_methods
  end

  # Specifies the scope of resources to record from a third-party cloud
  # service provider.
  class ScopeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of scope for the third-party cloud resources. Valid values
    # include:
    #
    # - `tenant` – Applies to all resources in an Azure tenant
    # - `subscription` – Applies to resources in the Azure subscriptions
    #   you specify
    # - `organization` – Applies to all resources in a Google Cloud
    #   organization
    # - `project` – Applies to resources in the Google Cloud projects you
    #   specify
    member scope_type : ::String, "scopeType", required: true

    # **Required.**
    # Specifies whether to record resources from all supported regions for
    # the third-party cloud service provider.
    member all_regions : ::Bool, "allRegions", default: false, required: true

    # The list of specific scope values for the third-party cloud resources.
    # For example, a list of Azure subscription IDs, or a list of Google
    # Cloud project IDs. Don't specify `scopeValues` when `scopeType` is
    # `tenant` or `organization`.
    member scope_values : ::Array(::String), "scopeValues"

    # The list of regions from the third-party cloud service provider to
    # include when recording resources. Used when `allRegions` is set to
    # `false`.
    member included_regions : ::Array(::String), "includedRegions"

    define_shape_methods
  end

  class SelectAggregateResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL query SELECT command.
    member expression : ::String, "Expression", required: true

    # **Required.**
    # The name of the configuration aggregator.
    member configuration_aggregator_name : ::String, "ConfigurationAggregatorName", required: true

    # The maximum number of query results returned on each page.
    member limit : ::Int32, "Limit"

    # The maximum number of query results returned on each page. Config also
    # allows the Limit request parameter.
    member max_results : ::Int32, "MaxResults"

    # The nextToken string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SelectAggregateResourceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the results for the SQL query.
    member results : ::Array(::String), "Results"

    member query_info : AWS::ConfigService::QueryInfo, "QueryInfo"

    # The nextToken string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SelectResourceConfigRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The SQL query `SELECT` command.
    member expression : ::String, "Expression", required: true

    # The maximum number of query results returned on each page.
    member limit : ::Int32, "Limit"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SelectResourceConfigResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the results for the SQL query.
    member results : ::Array(::String), "Results"

    # Returns the `QueryInfo` object.
    member query_info : AWS::ConfigService::QueryInfo, "QueryInfo"

    # The `nextToken` string returned in a previous request that you use to
    # request the next page of results in a paginated response.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::SortBy, SortBy,
    {Score, "SCORE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ConfigService::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # Provides the CustomPolicyDetails, the rule owner (`Amazon Web Services`
  # for managed rules, `CUSTOM_POLICY` for Custom Policy rules, and
  # `CUSTOM_LAMBDA` for Custom Lambda rules), the rule 			identifier, and
  # the events that cause the evaluation of your Amazon Web Services
  # 			resources.
  class Source
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether Amazon Web Services or the customer owns and manages
    # the Config rule.
    #
    # Config Managed Rules are predefined rules owned by Amazon Web
    # Services. For more information, see [Config Managed
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config_use-managed-rules.html)
    # in the *Config developer guide*.
    #
    # Config Custom Rules are rules that you can develop either with Guard
    # (`CUSTOM_POLICY`) or Lambda (`CUSTOM_LAMBDA`). For more information,
    # see [Config Custom
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/evaluate-config_develop-rules.html)
    # in the *Config developer guide*.
    member owner : (AWS::ConfigService::Owner | ::String), "Owner", converter: AWS::ConfigService::Converters::Owner, required: true

    # For Config Managed rules, a predefined identifier from a 			list. For
    # example, `IAM_PASSWORD_POLICY` is a managed 			rule. To reference a
    # managed rule, see [List of Config Managed
    # Rules](https://docs.aws.amazon.com/config/latest/developerguide/managed-rules-by-aws-config.html).
    #
    # For Config Custom Lambda rules, the identifier is the Amazon Resource
    # Name 			(ARN) of the rule's Lambda function, such as
    # 			`arn:aws:lambda:us-east-2:123456789012:function:custom_rule_name`.
    #
    # For Config Custom Policy rules, this field will be ignored.
    member source_identifier : ::String, "SourceIdentifier"

    # Provides the source and the message types that cause Config to
    # evaluate your Amazon Web Services resources against a rule. It also
    # provides the frequency with which you want Config to run evaluations
    # for the rule if the trigger type is periodic.
    #
    # If the owner is set to `CUSTOM_POLICY`, the only acceptable values for
    # the Config rule trigger message type are
    # `ConfigurationItemChangeNotification` and
    # `OversizedConfigurationItemChangeNotification`.
    member source_details : ::Array(AWS::ConfigService::SourceDetail), "SourceDetails"

    # Provides the runtime system, policy definition, and whether debug
    # logging is enabled. Required when owner is set to `CUSTOM_POLICY`.
    member custom_policy_details : AWS::ConfigService::CustomPolicyDetails, "CustomPolicyDetails"

    define_shape_methods
  end

  # Provides the source and the message types that trigger Config to
  # evaluate your Amazon Web Services resources against a rule. It also
  # 			provides the frequency with which you want Config to run
  # 			evaluations for the rule if the trigger type is periodic. You can
  # 			specify the parameter values for `SourceDetail` only for 			custom
  # rules.
  class SourceDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The source of the event, such as an Amazon Web Services service, that
    # triggers 			Config to evaluate your Amazon Web Services resources.
    member event_source : (AWS::ConfigService::EventSource | ::String), "EventSource", converter: AWS::ConfigService::Converters::EventSource

    # The type of notification that triggers Config to run an 			evaluation
    # for a rule. You can specify the following notification 			types:
    #
    # - `ConfigurationItemChangeNotification` - Triggers an evaluation when
    #   Config delivers a configuration item as a result of a resource
    #   change.
    # - `OversizedConfigurationItemChangeNotification` - Triggers an
    #   evaluation when Config delivers an oversized configuration item.
    #   Config may generate this notification type when a resource changes
    #   and the notification exceeds the maximum size allowed by Amazon SNS.
    # - `ScheduledNotification` - Triggers a periodic evaluation at the
    #   frequency specified for `MaximumExecutionFrequency`.
    # - `ConfigurationSnapshotDeliveryCompleted` - Triggers a periodic
    #   evaluation when Config delivers a configuration snapshot.
    #
    # If you want your custom rule to be triggered by configuration
    # 			changes, specify two SourceDetail objects, one for
    # 				`ConfigurationItemChangeNotification` and one for
    # 				`OversizedConfigurationItemChangeNotification`.
    member message_type : (AWS::ConfigService::MessageType | ::String), "MessageType", converter: AWS::ConfigService::Converters::MessageType

    # The frequency at which you want Config to run evaluations 			for a
    # custom rule with a periodic trigger. If you specify a value 			for
    # `MaximumExecutionFrequency`, then 				`MessageType` must use the
    # 				`ScheduledNotification` value.
    #
    # **Note:**
    #
    # By default, rules with a periodic trigger are evaluated 				every 24
    # hours. To change the frequency, specify a valid value 				for the
    # `MaximumExecutionFrequency` 				parameter.
    #
    # Based on the valid value you choose, Config runs 				evaluations once
    # for each valid value. For example, if you 				choose `Three_Hours`,
    # Config runs evaluations 				once every three hours. In this case,
    # `Three_Hours` 				is the frequency of this rule.
    member maximum_execution_frequency : (AWS::ConfigService::MaximumExecutionFrequency | ::String), "MaximumExecutionFrequency", converter: AWS::ConfigService::Converters::MaximumExecutionFrequency

    define_shape_methods
  end

  # Amazon Web Services Systems Manager (SSM) specific remediation controls.
  class SsmControls
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum percentage of remediation actions allowed to run in
    # parallel on the non-compliant resources for that specific rule. You
    # can specify a percentage, such as 10%. The default value is 10.
    member concurrent_execution_rate_percentage : ::Int32, "ConcurrentExecutionRatePercentage"

    # The percentage of errors that are allowed before SSM stops running
    # automations on non-compliant resources for that specific rule. 			You
    # can specify a percentage of errors, for example 10%. If you do not
    # specifiy a percentage, the default is 50%. 			For example, if you set
    # the ErrorPercentage to 40% for 10 non-compliant resources, then SSM
    # stops running the automations when the fifth error is received.
    member error_percentage : ::Int32, "ErrorPercentage"

    define_shape_methods
  end

  class StartConfigRulesEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of names of Config rules that you want to run 			evaluations
    # for.
    member config_rule_names : ::Array(::String), "ConfigRuleNames"

    define_shape_methods
  end

  # The output when you start the evaluation for the specified Config rule.
  class StartConfigRulesEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The input for the StartConfigurationRecorder 			operation.
  class StartConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer managed configuration recorder that you want
    # to start.
    member configuration_recorder_name : ::String, "ConfigurationRecorderName", required: true

    define_shape_methods
  end

  class StartRemediationExecutionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of names of Config rules that you want to run remediation
    # execution for.
    member config_rule_name : ::String, "ConfigRuleName", required: true

    # **Required.**
    # A list of resource keys to be processed with the current request. Each
    # element in the list consists of the resource type and resource ID.
    member resource_keys : ::Array(AWS::ConfigService::ResourceKey), "ResourceKeys", required: true

    define_shape_methods
  end

  class StartRemediationExecutionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns a failure message. For example, the resource is already
    # compliant.
    member failure_message : ::String, "FailureMessage"

    # For resources that have failed to start execution, the API returns a
    # resource key object.
    member failed_items : ::Array(AWS::ConfigService::ResourceKey), "FailedItems"

    define_shape_methods
  end

  class StartResourceEvaluationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Returns a `ResourceDetails` object.
    member resource_details : AWS::ConfigService::ResourceDetails, "ResourceDetails", required: true

    # Returns an `EvaluationContext` object.
    member evaluation_context : AWS::ConfigService::EvaluationContext, "EvaluationContext"

    # **Required.**
    # The mode of an evaluation.
    #
    # **Note:**
    #
    # The only valid value for this API is `PROACTIVE`.
    member evaluation_mode : (AWS::ConfigService::EvaluationMode | ::String), "EvaluationMode", converter: AWS::ConfigService::Converters::EvaluationMode, required: true

    # The timeout for an evaluation. The default is 900 seconds. You cannot
    # specify a number greater than 3600. If you specify 0, Config uses the
    # default.
    member evaluation_timeout : ::Int32, "EvaluationTimeout"

    # A client token is a unique, case-sensitive string of up to 64 ASCII
    # characters. 			To make an idempotent API request using one of these
    # actions, specify a client token in the request.
    #
    # **Note:**
    #
    # Avoid reusing the same client token for other API requests. If you
    # retry 				a request that completed successfully using the same client
    # token and the same 				parameters, the retry succeeds without
    # performing any further actions. If you retry 				a successful request
    # using the same client token, but one or more of the parameters 				are
    # different, other than the Region or Availability Zone, the retry fails
    # with an 				IdempotentParameterMismatch error.
    member client_token : ::String, "ClientToken"

    define_shape_methods
  end

  class StartResourceEvaluationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A 			unique ResourceEvaluationId that is associated with a single
    # execution.
    member resource_evaluation_id : ::String, "ResourceEvaluationId"

    define_shape_methods
  end

  # The static value of the resource.
  class StaticValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of values. For example, the ARN of the assumed role.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Status filter object to filter results based on specific member account
  # ID or status type for an organization Config rule.
  class StatusDetailFilters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The 12-digit account ID of the member account within an organization.
    member account_id : ::String, "AccountId"

    # Indicates deployment status for Config rule in the member account.
    # 			When management account calls `PutOrganizationConfigRule` action
    # for the first time, Config rule status is created in the member
    # account. 			When management account calls `PutOrganizationConfigRule`
    # action for the second time, Config rule status is updated in the
    # member account. 			Config rule status is deleted when the management
    # account deletes `OrganizationConfigRule` and disables service access
    # for `config-multiaccountsetup.amazonaws.com`.
    #
    # Config sets the state of the rule to:
    #
    # - `CREATE_SUCCESSFUL` when Config rule has been created in the member
    #   account.
    # - `CREATE_IN_PROGRESS` when Config rule is being created in the member
    #   account.
    # - `CREATE_FAILED` when Config rule creation has failed in the member
    #   account.
    # - `DELETE_FAILED` when Config rule deletion has failed in the member
    #   account.
    # - `DELETE_IN_PROGRESS` when Config rule is being deleted in the member
    #   account.
    # - `DELETE_SUCCESSFUL` when Config rule has been deleted in the member
    #   account.
    # - `UPDATE_SUCCESSFUL` when Config rule has been updated in the member
    #   account.
    # - `UPDATE_IN_PROGRESS` when Config rule is being updated in the member
    #   account.
    # - `UPDATE_FAILED` when Config rule deletion has failed in the member
    #   account.
    member member_account_rule_status : (AWS::ConfigService::MemberAccountRuleStatus | ::String), "MemberAccountRuleStatus", converter: AWS::ConfigService::Converters::MemberAccountRuleStatus

    define_shape_methods
  end

  # The input for the StopConfigurationRecorder operation.
  class StopConfigurationRecorderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer managed configuration recorder that you want
    # to stop.
    member configuration_recorder_name : ::String, "ConfigurationRecorderName", required: true

    define_shape_methods
  end

  # Provides the details of a stored query.
  class StoredQuery
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the query.
    member query_name : ::String, "QueryName", required: true

    # The ID of the query.
    member query_id : ::String, "QueryId"

    # Amazon Resource Name (ARN) of the query. For example,
    # arn:partition:service:region:account-id:resource-type/resource-name/resource-id.
    member query_arn : ::String, "QueryArn"

    # A unique description for the query.
    member description : ::String, "Description"

    # The expression of the query. For example, `SELECT 			resourceId,
    # 			resourceType,
    # 			supplementaryConfiguration.BucketVersioningConfiguration.status
    # 			WHERE 			resourceType = 'AWS::S3::Bucket' 			AND
    # supplementaryConfiguration.BucketVersioningConfiguration.status =
    # 'Off'.`
    member expression : ::String, "Expression"

    define_shape_methods
  end

  # Returns details of a specific query.
  class StoredQueryMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the query.
    member query_id : ::String, "QueryId", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the query. For example,
    # arn:partition:service:region:account-id:resource-type/resource-name/resource-id.
    member query_arn : ::String, "QueryArn", required: true

    # **Required.**
    # The name of the query.
    member query_name : ::String, "QueryName", required: true

    # A unique description for the query.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The tags for the resource. The metadata that you apply to a resource to
  # help you categorize and organize them. 			Each tag consists of a key and
  # an optional value, both of which you define. 			Tag keys can have a
  # maximum character length of 128 characters, and tag values can have a
  # maximum length of 256 characters.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # One part of a key-value pair that make up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "Key"

    # The optional part of a key-value pair that make up a tag. A value acts
    # as a descriptor within a tag category (key).
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags. The following resources are supported:
    #
    # - `ConfigurationRecorder`
    # - `ConfigRule`
    # - `OrganizationConfigRule`
    # - `ConformancePack`
    # - `OrganizationConformancePack`
    # - `ConfigurationAggregator`
    # - `AggregationAuthorization`
    # - `StoredQuery`
    # - `Connector`
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of tag object.
    member tags : ::Array(AWS::ConfigService::Tag), "Tags", required: true

    define_shape_methods
  end

  # This API allows you to create a conformance pack template with an Amazon
  # Web Services Systems Manager document (SSM document). 			To deploy a
  # conformance pack using an SSM document, first create an SSM document
  # with conformance pack content, and then provide the `DocumentName` in
  # the [PutConformancePack
  # API](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConformancePack.html).
  # You can also provide the `DocumentVersion`.
  #
  # The `TemplateSSMDocumentDetails` object contains the name of the SSM
  # document and the version of the SSM document.
  class TemplateSSMDocumentDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name or Amazon Resource Name (ARN) of the SSM document to use to
    # create a conformance pack. 			If you use the document name, Config
    # checks only your account and Amazon Web Services Region for the SSM
    # document.
    member document_name : ::String, "DocumentName", required: true

    # The version of the SSM document to use to create a conformance pack.
    # By default, Config uses the latest version.
    #
    # **Note:**
    #
    # This field is optional.
    member document_version : ::String, "DocumentVersion"

    define_shape_methods
  end

  # Filters evaluation results based on start and end times.
  class TimeWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start time of an execution.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of an execution. The end time must be after the start
    # date.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # You have reached the limit of the number of tags you can use. 			For
  # more information, see [Service
  # Limits](https://docs.aws.amazon.com/config/latest/developerguide/configlimits.html)
  # in the *Config Developer Guide*.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  struct UnmodifiableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation is not valid.
  #
  # For
  # [PutConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutConfigurationRecorder.html),
  # 			you will see this exception because you cannot use this operation to
  # create a service-linked configuration recorder. Use the
  # [PutServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_PutServiceLinkedConfigurationRecorder.html)
  # operation to create a service-linked configuration 			recorder.
  #
  # For
  # [DeleteConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteConfigurationRecorder.html),
  # you will see this exception because you cannot use this operation to
  # delete a service-linked configuration recorder. Use the
  # [DeleteServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteServiceLinkedConfigurationRecorder.html)
  # operation to delete a service-linked configuration 			recorder.
  #
  # For
  # [StartConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_StartConfigurationRecorder.html)
  # and
  # [StopConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_StopConfigurationRecorder.html),
  # you will see this exception because these operations do not affect
  # service-linked configuration recorders. 			Service-linked configuration
  # recorders are always recording. To stop recording, you must delete the
  # service-linked configuration recorder. Use the
  # [DeleteServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteServiceLinkedConfigurationRecorder.html)
  # operation to delete a service-linked configuration 			recorder.
  class UnmodifiableEntityException < ServiceError
    json_error UnmodifiableEntityExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) that identifies the resource for which
    # to list the tags. The following resources are supported:
    #
    # - `ConfigurationRecorder`
    # - `ConfigRule`
    # - `OrganizationConfigRule`
    # - `ConformancePack`
    # - `OrganizationConformancePack`
    # - `ConfigurationAggregator`
    # - `AggregationAuthorization`
    # - `StoredQuery`
    # - `Connector`
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the tags to be removed.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Error executing the command
    member message : ::String, "message"

    define_shape_methods
  end

  # The requested operation is not valid. You will see this exception if
  # there are missing required fields or if the input value fails the
  # validation.
  #
  # For
  # [PutStoredQuery](https://docs.aws.amazon.com/config/latest/APIReference/API_PutStoredQuery.html),
  # one of the following errors:
  #
  # - There are missing required fields.
  # - The input value fails the validation.
  # - You are trying to create more than 300 queries.
  #
  # For
  # [DescribeConfigurationRecorders](https://docs.aws.amazon.com/config/latest/APIReference/API_DescribeConfigurationRecorders.html)
  # and
  # [DescribeConfigurationRecorderStatus](https://docs.aws.amazon.com/config/latest/APIReference/API_DescribeConfigurationRecorderStatus.html),
  # one of the following errors:
  #
  # - You have specified more than one configuration recorder.
  # - You have provided a service principal for service-linked configuration
  #   recorder that is not valid.
  #
  # For
  # [AssociateResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_AssociateResourceTypes.html)
  # and
  # [DisassociateResourceTypes](https://docs.aws.amazon.com/config/latest/APIReference/API_DisassociateResourceTypes.html),
  # one of the following errors:
  #
  # - Your configuraiton recorder has a recording strategy that does not
  #   allow the association or disassociation of resource types.
  # - One or more of the specified resource types are already associated or
  #   disassociated with the configuration recorder.
  # - For service-linked configuration recorders, the configuration recorder
  #   does not record one or more of the specified resource types.
  #
  # For
  # [DeleteServiceLinkedConfigurationRecorder](https://docs.aws.amazon.com/config/latest/APIReference/API_DeleteServiceLinkedConfigurationRecorder.html),
  # one of the following errors:
  #
  # - You have provided both `Arn` and `ServicePrincipal`. Only one of `Arn`
  #   or `ServicePrincipal` can be specified.
  # - You have provided a service principal for service-linked configuration
  #   recorder that is not valid.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end
end
