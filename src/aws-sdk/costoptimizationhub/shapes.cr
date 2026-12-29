require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::CostOptimizationHub
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You are not authorized to use this operation with the given parameters.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes the enrollment status of an organization's member accounts in
  # Cost Optimization Hub.
  class AccountEnrollmentStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId"

    # The account enrollment status.
    member status : (AWS::CostOptimizationHub::EnrollmentStatus | ::String), "status", converter: AWS::CostOptimizationHub::Converters::EnrollmentStatus

    # The time when the account enrollment status was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the account enrollment status was created.
    member created_timestamp : ::Time, "createdTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::ActionType, ActionType,
    {Rightsize, "Rightsize", ""},
    {Stop, "Stop", ""},
    {Upgrade, "Upgrade", ""},
    {PurchaseSavingsPlans, "PurchaseSavingsPlans", ""},
    {PurchaseReservedInstances, "PurchaseReservedInstances", ""},
    {MigrateToGraviton, "MigrateToGraviton", ""},
    {Delete, "Delete", ""},
    {ScaleIn, "ScaleIn", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::AllocationStrategy, AllocationStrategy,
    {Prioritized, "Prioritized", ""},
    {LowestPrice, "LowestPrice", ""},
  )

  # Contains the details of an Aurora DB cluster storage.
  class AuroraDbClusterStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Aurora DB cluster storage configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::AuroraDbClusterStorageConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Aurora DB cluster storage configuration used for recommendations.
  class AuroraDbClusterStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The storage type to associate with the Aurora DB cluster.
    member storage_type : ::String, "storageType"

    define_shape_methods
  end

  # Describes the Amazon Elastic Block Store performance configuration of
  # the current and recommended resource configuration for a recommendation.
  class BlockStoragePerformanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of I/O operations per second.
    member iops : ::Float64, "iops", converter: AWS::JSON::Float64Converter

    # The throughput that the volume supports.
    member throughput : ::Float64, "throughput", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the performance configuration for compute services such as
  # Amazon EC2, Lambda, and ECS.
  class ComputeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of vCPU cores in the resource.
    member v_cpu : ::Float64, "vCpu", converter: AWS::JSON::Float64Converter

    # The memory size of the resource.
    member memory_size_in_mb : ::Int32, "memorySizeInMB"

    # The architecture of the resource.
    member architecture : ::String, "architecture"

    # The platform of the resource. The platform is the specific combination
    # of operating system, license model, and software on an instance.
    member platform : ::String, "platform"

    define_shape_methods
  end

  # The Compute Savings Plans recommendation details.
  class ComputeSavingsPlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Configuration details of the Compute Savings Plans to purchase.
    member configuration : AWS::CostOptimizationHub::ComputeSavingsPlansConfiguration, "configuration"

    # Cost impact of the Savings Plans purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::SavingsPlansCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Compute Savings Plans configuration used for recommendations.
  class ComputeSavingsPlansConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations. Amazon Web
    # Services calculates recommendations including the management account
    # and member accounts if the value is set to `PAYER`. If the value is
    # `LINKED`, recommendations are calculated for individual member
    # accounts only.
    member account_scope : ::String, "accountScope"

    # The Savings Plans recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The hourly commitment for the Savings Plans type.
    member hourly_commitment : ::String, "hourlyCommitment"

    define_shape_methods
  end

  # The DB instance configuration used for recommendations.
  class DbInstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DB instance class of the DB instance.
    member db_instance_class : ::String, "dbInstanceClass"

    define_shape_methods
  end

  # The Amazon DocumentDB cluster recommendation details.
  class DocumentDbCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The DynamoDB reserved capacity recommendation details.
  class DynamoDbReservedCapacity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The DynamoDB reserved capacity configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::DynamoDbReservedCapacityConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The DynamoDB reserved capacity configuration used for recommendations.
  class DynamoDbReservedCapacityConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved capacity recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this reserved capacity costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing this reserved capacity costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of reserved capacity units that Amazon Web Services
    # recommends that you purchase.
    member number_of_capacity_units_to_purchase : ::String, "numberOfCapacityUnitsToPurchase"

    # The capacity unit of the recommended reservation.
    member capacity_units : ::String, "capacityUnits"

    define_shape_methods
  end

  # The DynamoDB table recommendation details.
  class DynamoDbTable
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # Describes the Amazon Elastic Block Store volume configuration of the
  # current and recommended resource configuration for a recommendation.
  class EbsVolume
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Elastic Block Store volume configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::EbsVolumeConfiguration, "configuration"

    # Cost impact of the recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Amazon Elastic Block Store volume configuration used for
  # recommendations.
  class EbsVolumeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The disk storage of the Amazon Elastic Block Store volume.
    member storage : AWS::CostOptimizationHub::StorageConfiguration, "storage"

    # The Amazon Elastic Block Store performance configuration.
    member performance : AWS::CostOptimizationHub::BlockStoragePerformanceConfiguration, "performance"

    # The Amazon Elastic Block Store attachment state.
    member attachment_state : ::String, "attachmentState"

    define_shape_methods
  end

  # The EC2 Auto Scaling group recommendation details.
  class Ec2AutoScalingGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 Auto Scaling group configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::Ec2AutoScalingGroupConfiguration, "configuration"

    # Cost impact of the recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The EC2 Auto Scaling group configuration used for recommendations.
  class Ec2AutoScalingGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the instance for the EC2 Auto Scaling group with a
    # single instance type.
    member instance : AWS::CostOptimizationHub::InstanceConfiguration, "instance"

    # A list of instance types for an EC2 Auto Scaling group with mixed
    # instance types.
    member mixed_instances : ::Array(AWS::CostOptimizationHub::MixedInstanceConfiguration), "mixedInstances"

    # The type of EC2 Auto Scaling group, showing whether it consists of a
    # single instance type or mixed instance types.
    member type_ : (AWS::CostOptimizationHub::Ec2AutoScalingGroupType | ::String), "type", converter: AWS::CostOptimizationHub::Converters::Ec2AutoScalingGroupType

    # The strategy used for allocating instances, based on a predefined
    # priority order or based on the lowest available price.
    member allocation_strategy : (AWS::CostOptimizationHub::AllocationStrategy | ::String), "allocationStrategy", converter: AWS::CostOptimizationHub::Converters::AllocationStrategy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::Ec2AutoScalingGroupType, Ec2AutoScalingGroupType,
    {SingleInstanceType, "SingleInstanceType", ""},
    {MixedInstanceTypes, "MixedInstanceTypes", ""},
  )

  # Describes the EC2 instance configuration of the current and recommended
  # resource configuration for a recommendation.
  class Ec2Instance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 instance configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::Ec2InstanceConfiguration, "configuration"

    # Cost impact of the recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The EC2 instance configuration used for recommendations.
  class Ec2InstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the instance.
    member instance : AWS::CostOptimizationHub::InstanceConfiguration, "instance"

    define_shape_methods
  end

  # The EC2 instance Savings Plans recommendation details.
  class Ec2InstanceSavingsPlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 instance Savings Plans configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::Ec2InstanceSavingsPlansConfiguration, "configuration"

    # Cost impact of the Savings Plans purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::SavingsPlansCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The EC2 instance Savings Plans configuration used for recommendations.
  class Ec2InstanceSavingsPlansConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The Savings Plans recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The hourly commitment for the Savings Plans type.
    member hourly_commitment : ::String, "hourlyCommitment"

    # The instance family of the recommended Savings Plans.
    member instance_family : ::String, "instanceFamily"

    # The Amazon Web Services Region of the commitment.
    member savings_plans_region : ::String, "savingsPlansRegion"

    define_shape_methods
  end

  # The EC2 reserved instances recommendation details.
  class Ec2ReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The EC2 reserved instances configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::Ec2ReservedInstancesConfiguration, "configuration"

    # Cost impact of the purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The EC2 reserved instances configuration used for recommendations.
  class Ec2ReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing these reserved instances costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # Indicates whether the recommendation is for standard or convertible
    # reservations.
    member offering_class : ::String, "offeringClass"

    # The instance family of the recommended reservation.
    member instance_family : ::String, "instanceFamily"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    # The platform of the recommended reservation. The platform is the
    # specific combination of operating system, license model, and software
    # on an instance.
    member platform : ::String, "platform"

    # Determines whether the recommended reservation is dedicated or shared.
    member tenancy : ::String, "tenancy"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    define_shape_methods
  end

  # The ECS service recommendation details.
  class EcsService
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ECS service configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::EcsServiceConfiguration, "configuration"

    # Cost impact of the recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The ECS service configuration used for recommendations.
  class EcsServiceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the compute configuration.
    member compute : AWS::CostOptimizationHub::ComputeConfiguration, "compute"

    define_shape_methods
  end

  # Contains cost efficiency metrics for a specific group over time. The
  # group is defined by the grouping dimension specified in the request,
  # such as account ID, Amazon Web Services Region.
  class EfficiencyMetricsByGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of time-series data points containing efficiency metrics for
    # this group. Each data point includes an efficiency score, estimated
    # savings, spending, and a timestamp corresponding to the specified
    # granularity. This field is null when efficiency metrics cannot be
    # calculated for the group, in which case the message field provides an
    # explanation.
    member metrics_by_time : ::Array(AWS::CostOptimizationHub::MetricsByTime), "metricsByTime"

    # The value of the grouping dimension for this set of metrics. For
    # example, if grouped by account ID, this field contains the account ID.
    # If no grouping is specified, this field is empty.
    member group : ::String, "group"

    # An explanation of why efficiency metrics could not be calculated for
    # this group when the metricsByTime field is null. Common reasons
    # include insufficient or inconclusive cost and usage data during the
    # specified time period. This field is null or empty when metrics are
    # successfully calculated.
    member message : ::String, "message"

    define_shape_methods
  end

  # The ElastiCache cluster recommendation details.
  class ElastiCacheCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The ElastiCache reserved instances recommendation details.
  class ElastiCacheReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ElastiCache reserved instances configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::ElastiCacheReservedInstancesConfiguration, "configuration"

    # Cost impact of the purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The ElastiCache reserved instances configuration used for
  # recommendations.
  class ElastiCacheReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing these reserved instances costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # The instance family of the recommended reservation.
    member instance_family : ::String, "instanceFamily"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::EnrollmentStatus, EnrollmentStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  # Estimated discount details of the current and recommended resource
  # configuration for a recommendation.
  class EstimatedDiscounts
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Estimated Savings Plans discounts.
    member savings_plans_discount : ::Float64, "savingsPlansDiscount", converter: AWS::JSON::Float64Converter

    # Estimated reserved instance discounts.
    member reserved_instances_discount : ::Float64, "reservedInstancesDiscount", converter: AWS::JSON::Float64Converter

    # Estimated other discounts include all discounts that are not itemized.
    # Itemized discounts include `reservedInstanceDiscount` and
    # `savingsPlansDiscount`.
    member other_discount : ::Float64, "otherDiscount", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of recommendations.
  # Filters recommendations by different dimensions.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Whether or not implementing the recommendation requires a restart.
    member restart_needed : ::Bool, "restartNeeded"

    # Whether or not implementing the recommendation can be rolled back.
    member rollback_possible : ::Bool, "rollbackPossible"

    # The effort required to implement the recommendation.
    member implementation_efforts : ::Array((AWS::CostOptimizationHub::ImplementationEffort | ::String)), "implementationEfforts", converter: ::JSON::ArrayConverter(AWS::CostOptimizationHub::Converters::ImplementationEffort)

    # The account to which the recommendation applies.
    member account_ids : ::Array(::String), "accountIds"

    # The Amazon Web Services Region of the resource.
    member regions : ::Array(::String), "regions"

    # The resource type of the recommendation.
    member resource_types : ::Array((AWS::CostOptimizationHub::ResourceType | ::String)), "resourceTypes", converter: ::JSON::ArrayConverter(AWS::CostOptimizationHub::Converters::ResourceType)

    # The type of action you can take by adopting the recommendation.
    member action_types : ::Array((AWS::CostOptimizationHub::ActionType | ::String)), "actionTypes", converter: ::JSON::ArrayConverter(AWS::CostOptimizationHub::Converters::ActionType)

    # A list of tags assigned to the recommendation.
    member tags : ::Array(AWS::CostOptimizationHub::Tag), "tags"

    # The resource ID of the recommendation.
    member resource_ids : ::Array(::String), "resourceIds"

    # The Amazon Resource Name (ARN) of the recommendation.
    member resource_arns : ::Array(::String), "resourceArns"

    # The IDs for the recommendations.
    member recommendation_ids : ::Array(::String), "recommendationIds"

    define_shape_methods
  end

  class GetPreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetPreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Retrieves the status of the "savings estimation mode" preference.
    member savings_estimation_mode : (AWS::CostOptimizationHub::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::CostOptimizationHub::Converters::SavingsEstimationMode

    # Retrieves the status of the "member account discount visibility"
    # preference.
    member member_account_discount_visibility : (AWS::CostOptimizationHub::MemberAccountDiscountVisibility | ::String), "memberAccountDiscountVisibility", converter: AWS::CostOptimizationHub::Converters::MemberAccountDiscountVisibility

    # Retrieves the current preferences for how Reserved Instances and
    # Savings Plans cost-saving opportunities are prioritized in terms of
    # payment option and term length.
    member preferred_commitment : AWS::CostOptimizationHub::PreferredCommitment, "preferredCommitment"

    define_shape_methods
  end

  class GetRecommendationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID for the recommendation.
    member recommendation_id : ::String, "recommendationId", required: true

    define_shape_methods
  end

  class GetRecommendationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the recommendation.
    member recommendation_id : ::String, "recommendationId"

    # The unique identifier for the resource. This is the same as the Amazon
    # Resource Name (ARN), if available.
    member resource_id : ::String, "resourceId"

    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn"

    # The account to which the recommendation applies.
    member account_id : ::String, "accountId"

    # The currency code used for the recommendation.
    member currency_code : ::String, "currencyCode"

    # The lookback period that's used to generate the recommendation.
    member recommendation_lookback_period_in_days : ::Int32, "recommendationLookbackPeriodInDays"

    # The lookback period used to calculate cost impact for a
    # recommendation.
    member cost_calculation_lookback_period_in_days : ::Int32, "costCalculationLookbackPeriodInDays"

    # The estimated savings percentage relative to the total cost over the
    # cost calculation lookback period.
    member estimated_savings_percentage : ::Float64, "estimatedSavingsPercentage", converter: AWS::JSON::Float64Converter

    # The estimated savings amount over the lookback period used to
    # calculate cost impact for a recommendation.
    member estimated_savings_over_cost_calculation_lookback_period : ::Float64, "estimatedSavingsOverCostCalculationLookbackPeriod", converter: AWS::JSON::Float64Converter

    # The type of resource.
    member current_resource_type : (AWS::CostOptimizationHub::ResourceType | ::String), "currentResourceType", converter: AWS::CostOptimizationHub::Converters::ResourceType

    # The resource type of the recommendation.
    member recommended_resource_type : (AWS::CostOptimizationHub::ResourceType | ::String), "recommendedResourceType", converter: AWS::CostOptimizationHub::Converters::ResourceType

    # The Amazon Web Services Region of the resource.
    member region : ::String, "region"

    # The source of the recommendation.
    member source : (AWS::CostOptimizationHub::Source | ::String), "source", converter: AWS::CostOptimizationHub::Converters::Source

    # The time when the recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The estimated monthly savings amount for the recommendation.
    member estimated_monthly_savings : ::Float64, "estimatedMonthlySavings", converter: AWS::JSON::Float64Converter

    # The estimated monthly cost of the current resource. For Reserved
    # Instances and Savings Plans, it refers to the cost for eligible usage.
    member estimated_monthly_cost : ::Float64, "estimatedMonthlyCost", converter: AWS::JSON::Float64Converter

    # The effort required to implement the recommendation.
    member implementation_effort : (AWS::CostOptimizationHub::ImplementationEffort | ::String), "implementationEffort", converter: AWS::CostOptimizationHub::Converters::ImplementationEffort

    # Whether or not implementing the recommendation requires a restart.
    member restart_needed : ::Bool, "restartNeeded"

    # The type of action you can take by adopting the recommendation.
    member action_type : (AWS::CostOptimizationHub::ActionType | ::String), "actionType", converter: AWS::CostOptimizationHub::Converters::ActionType

    # Whether or not implementing the recommendation can be rolled back.
    member rollback_possible : ::Bool, "rollbackPossible"

    # The details for the resource.
    member current_resource_details : AWS::CostOptimizationHub::ResourceDetails::Type, "currentResourceDetails", converter: AWS::CostOptimizationHub::ResourceDetails

    # The details about the recommended resource.
    member recommended_resource_details : AWS::CostOptimizationHub::ResourceDetails::Type, "recommendedResourceDetails", converter: AWS::CostOptimizationHub::ResourceDetails

    # A list of tags associated with the resource for which the
    # recommendation exists.
    member tags : ::Array(AWS::CostOptimizationHub::Tag), "tags"

    define_shape_methods
  end

  # The time granularity for aggregating the cost efficiency metrics.
  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::GranularityType, GranularityType,
    {Daily, "Daily", "Metrics are aggregated daily, with each data point representing a single\nday's worth of efficiency data. Timestamps are formatted as YYYY-MM-DD."},
    {Monthly, "Monthly", "Metrics are aggregated monthly, with each data point representing a full\nmonth's worth of efficiency data. Timestamps are formatted as YYYY-MM."},
  )

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::ImplementationEffort, ImplementationEffort,
    {VeryLow, "VeryLow", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
    {VeryHigh, "VeryHigh", ""},
  )

  # The instance configuration used for recommendations.
  class InstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance type of the configuration.
    member type_ : ::String, "type"

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An error on the server occurred during the processing of your request.
  # Try again later.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # The Lambda function recommendation details.
  class LambdaFunction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Lambda function configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::LambdaFunctionConfiguration, "configuration"

    # Cost impact of the recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Lambda function configuration used for recommendations.
  class LambdaFunctionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the compute configuration.
    member compute : AWS::CostOptimizationHub::ComputeConfiguration, "compute"

    define_shape_methods
  end

  class ListEfficiencyMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The dimension by which to group the cost efficiency metrics. Valid
    # values include account ID, Amazon Web Services Region. When no
    # grouping is specified, metrics are aggregated across all resources in
    # the specified time period.
    member group_by : ::String, "groupBy"

    # **Required.**
    # The time granularity for the cost efficiency metrics. Specify `Daily`
    # for metrics aggregated by day, or `Monthly` for metrics aggregated by
    # month.
    member granularity : (AWS::CostOptimizationHub::GranularityType | ::String), "granularity", converter: AWS::CostOptimizationHub::Converters::GranularityType, required: true

    # **Required.**
    # The time period for which to retrieve the cost efficiency metrics. The
    # start date is inclusive and the end date is exclusive. Dates can be
    # specified in either YYYY-MM-DD format or YYYY-MM format depending on
    # the desired granularity.
    member time_period : AWS::CostOptimizationHub::TimePeriod, "timePeriod", required: true

    # The maximum number of groups to return in the response. Valid values
    # range from 0 to 1000. Use in conjunction with `nextToken` to paginate
    # through results when the total number of groups exceeds this limit.
    member max_results : ::Int32, "maxResults"

    # The ordering specification for the results. Defines which dimension to
    # sort by and whether to sort in ascending or descending order.
    member order_by : AWS::CostOptimizationHub::OrderBy, "orderBy"

    # The token to retrieve the next page of results. This value is returned
    # in the response when the number of groups exceeds the specified
    # `maxResults` value.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEfficiencyMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of cost efficiency metrics grouped by the specified dimension.
    # Each group contains time-series data points with cost efficiency,
    # potential savings, and optimzable spend for the specified time period.
    member efficiency_metrics_by_group : ::Array(AWS::CostOptimizationHub::EfficiencyMetricsByGroup), "efficiencyMetricsByGroup"

    # The token to retrieve the next page of results. When this value is
    # present in the response, additional groups are available. Pass this
    # token in the `nextToken` parameter of a subsequent request to retrieve
    # the next page.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListEnrollmentStatusesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates whether to return the enrollment status for the
    # organization.
    member include_organization_info : ::Bool, "includeOrganizationInfo"

    # The account ID of a member account in the organization.
    member account_id : ::String, "accountId"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    # The maximum number of objects that are returned for the request.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class ListEnrollmentStatusesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The enrollment status of a specific account ID, including creation and
    # last updated timestamps.
    member items : ::Array(AWS::CostOptimizationHub::AccountEnrollmentStatus), "items"

    # The enrollment status of all member accounts in the organization if
    # the account is the management account or delegated administrator.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationSummariesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member filter : AWS::CostOptimizationHub::Filter, "filter"

    # **Required.**
    # The grouping of recommendations by a dimension.
    member group_by : ::String, "groupBy", required: true

    # The maximum number of recommendations to be returned for the request.
    member max_results : ::Int32, "maxResults"

    # Additional metrics to be returned for the request. The only valid
    # value is `savingsPercentage`.
    member metrics : ::Array((AWS::CostOptimizationHub::SummaryMetrics | ::String)), "metrics", converter: ::JSON::ArrayConverter(AWS::CostOptimizationHub::Converters::SummaryMetrics)

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationSummariesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The total overall savings for the aggregated view.
    member estimated_total_deduped_savings : ::Float64, "estimatedTotalDedupedSavings", converter: AWS::JSON::Float64Converter

    # A list of all savings recommendations.
    member items : ::Array(AWS::CostOptimizationHub::RecommendationSummary), "items"

    # The dimension used to group the recommendations by.
    member group_by : ::String, "groupBy"

    # The currency code used for the recommendation.
    member currency_code : ::String, "currencyCode"

    # The results or descriptions for the additional metrics, based on
    # whether the metrics were or were not requested.
    member metrics : AWS::CostOptimizationHub::SummaryMetricsResult, "metrics"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The constraints that you want all returned recommendations to match.
    member filter : AWS::CostOptimizationHub::Filter, "filter"

    # The ordering of recommendations by a dimension.
    member order_by : AWS::CostOptimizationHub::OrderBy, "orderBy"

    # List of all recommendations for a resource, or a single recommendation
    # if de-duped by `resourceId`.
    member include_all_recommendations : ::Bool, "includeAllRecommendations"

    # The maximum number of recommendations that are returned for the
    # request.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of all savings recommendations.
    member items : ::Array(AWS::CostOptimizationHub::Recommendation), "items"

    # The token to retrieve the next set of results.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::MemberAccountDiscountVisibility, MemberAccountDiscountVisibility,
    {All, "All", ""},
    {None, "None", ""},
  )

  # The MemoryDB cluster recommendation details.
  class MemoryDbCluster
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The MemoryDB reserved instances recommendation details.
  #
  # **Note:**
  #
  # While the API reference uses "MemoryDB reserved instances", the user
  # guide and other documentation refer to them as "MemoryDB reserved
  # nodes", as the terms are used interchangeably.
  class MemoryDbReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MemoryDB reserved instances configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::MemoryDbReservedInstancesConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The MemoryDB reserved instances configuration used for recommendations.
  #
  # **Note:**
  #
  # While the API reference uses "MemoryDB reserved instances", the user
  # guide and other documentation refer to them as "MemoryDB reserved
  # nodes", as the terms are used interchangeably.
  class MemoryDbReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing these reserved instances costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing these reserved instances costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # The instance family of the recommended reservation.
    member instance_family : ::String, "instanceFamily"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    define_shape_methods
  end

  # Contains efficiency metrics for a specific point in time, including an
  # efficiency score, potential savings, optimizable spend, and timestamp.
  class MetricsByTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The efficiency score for this time period. The score represents a
    # measure of how effectively the cloud resources are being optimized,
    # with higher scores indicating better optimization performance.
    member score : ::Float64, "score", converter: AWS::JSON::Float64Converter

    # The estimated savings amount for this time period, representing the
    # potential cost reduction achieved through optimization
    # recommendations.
    member savings : ::Float64, "savings", converter: AWS::JSON::Float64Converter

    # The total spending amount for this time period.
    member spend : ::Float64, "spend", converter: AWS::JSON::Float64Converter

    # The timestamp for this data point. The format depends on the
    # granularity: YYYY-MM-DD for daily metrics, or YYYY-MM for monthly
    # metrics.
    member timestamp : ::String, "timestamp"

    define_shape_methods
  end

  # The configuration for the EC2 Auto Scaling group with mixed instance
  # types.
  class MixedInstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The instance type of the configuration.
    member type_ : ::String, "type"

    define_shape_methods
  end

  # The NAT Gateway recommendation details.
  class NatGateway
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The NAT Gateway configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::NatGatewayConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The NAT Gateway configuration used for recommendations.
  class NatGatewayConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of active connections through the NAT Gateway.
    member active_connection_count : ::Int64, "activeConnectionCount"

    # The number of packets received from the source through the NAT
    # Gateway.
    member packets_in_from_source : ::Int64, "packetsInFromSource"

    # The number of packets received from the destination through the NAT
    # Gateway.
    member packets_in_from_destination : ::Int64, "packetsInFromDestination"

    define_shape_methods
  end

  # The OpenSearch reserved instances recommendation details.
  class OpenSearchReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OpenSearch reserved instances configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::OpenSearchReservedInstancesConfiguration, "configuration"

    # Cost impact of the purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The OpenSearch reserved instances configuration used for
  # recommendations.
  class OpenSearchReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing these reserved instances costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::Order, Order,
    {Asc, "Asc", ""},
    {Desc, "Desc", ""},
  )

  # Defines how rows will be sorted in the response.
  class OrderBy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sorts by dimension values.
    member dimension : ::String, "dimension"

    # The order that's used to sort the data.
    member order : (AWS::CostOptimizationHub::Order | ::String), "order", converter: AWS::CostOptimizationHub::Converters::Order

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::PaymentOption, PaymentOption,
    {AllUpfront, "AllUpfront", ""},
    {PartialUpfront, "PartialUpfront", ""},
    {NoUpfront, "NoUpfront", ""},
  )

  # The preferred configuration for Reserved Instances and Savings Plans
  # commitment-based discounts, consisting of a payment option and a
  # commitment duration.
  class PreferredCommitment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferred length of the commitment period. If the value is null,
    # it will default to `ThreeYears` (highest savings) where applicable.
    member term : (AWS::CostOptimizationHub::Term | ::String), "term", converter: AWS::CostOptimizationHub::Converters::Term

    # The preferred upfront payment structure for commitments. If the value
    # is null, it will default to `AllUpfront` (highest savings) where
    # applicable.
    member payment_option : (AWS::CostOptimizationHub::PaymentOption | ::String), "paymentOption", converter: AWS::CostOptimizationHub::Converters::PaymentOption

    define_shape_methods
  end

  # Contains the details of an Amazon RDS DB instance.
  class RdsDbInstance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon RDS DB instance configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::RdsDbInstanceConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Amazon RDS DB instance configuration used for recommendations.
  class RdsDbInstanceConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about the instance configuration.
    member instance : AWS::CostOptimizationHub::DbInstanceConfiguration, "instance"

    define_shape_methods
  end

  # Contains the details of an Amazon RDS DB instance storage.
  class RdsDbInstanceStorage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon RDS DB instance storage configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::RdsDbInstanceStorageConfiguration, "configuration"

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Amazon RDS DB instance storage configuration used for
  # recommendations.
  class RdsDbInstanceStorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The storage type to associate with the DB instance.
    member storage_type : ::String, "storageType"

    # The new amount of storage in GB to allocate for the DB instance.
    member allocated_storage_in_gb : ::Float64, "allocatedStorageInGb", converter: AWS::JSON::Float64Converter

    # The amount of Provisioned IOPS (input/output operations per second) to
    # be initially allocated for the DB instance.
    member iops : ::Float64, "iops", converter: AWS::JSON::Float64Converter

    # The storage throughput for the DB instance.
    member storage_throughput : ::Float64, "storageThroughput", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The RDS reserved instances recommendation details.
  class RdsReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The RDS reserved instances configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::RdsReservedInstancesConfiguration, "configuration"

    # Cost impact of the purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The RDS reserved instances configuration used for recommendations.
  class RdsReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing this instance costs you on a monthly basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # The instance family of the recommended reservation.
    member instance_family : ::String, "instanceFamily"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    # The license model that the recommended reservation supports.
    member license_model : ::String, "licenseModel"

    # The database edition that the recommended reservation supports.
    member database_edition : ::String, "databaseEdition"

    # The database engine that the recommended reservation supports.
    member database_engine : ::String, "databaseEngine"

    # Determines whether the recommendation is for a reservation in a single
    # Availability Zone or a reservation with a backup in a second
    # Availability Zone.
    member deployment_option : ::String, "deploymentOption"

    define_shape_methods
  end

  # Describes a recommendation.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the recommendation.
    member recommendation_id : ::String, "recommendationId"

    # The account to which the recommendation applies.
    member account_id : ::String, "accountId"

    # The Amazon Web Services Region of the resource.
    member region : ::String, "region"

    # The resource ID for the recommendation.
    member resource_id : ::String, "resourceId"

    # The Amazon Resource Name (ARN) for the recommendation.
    member resource_arn : ::String, "resourceArn"

    # The current resource type.
    member current_resource_type : ::String, "currentResourceType"

    # The recommended resource type.
    member recommended_resource_type : ::String, "recommendedResourceType"

    # The estimated monthly savings amount for the recommendation.
    member estimated_monthly_savings : ::Float64, "estimatedMonthlySavings", converter: AWS::JSON::Float64Converter

    # The estimated savings percentage relative to the total cost over the
    # cost calculation lookback period.
    member estimated_savings_percentage : ::Float64, "estimatedSavingsPercentage", converter: AWS::JSON::Float64Converter

    # The estimated monthly cost of the current resource. For Reserved
    # Instances and Savings Plans, it refers to the cost for eligible usage.
    member estimated_monthly_cost : ::Float64, "estimatedMonthlyCost", converter: AWS::JSON::Float64Converter

    # The currency code used for the recommendation.
    member currency_code : ::String, "currencyCode"

    # The effort required to implement the recommendation.
    member implementation_effort : ::String, "implementationEffort"

    # Whether or not implementing the recommendation requires a restart.
    member restart_needed : ::Bool, "restartNeeded"

    # The type of tasks that can be carried out by this action.
    member action_type : ::String, "actionType"

    # Whether or not implementing the recommendation can be rolled back.
    member rollback_possible : ::Bool, "rollbackPossible"

    # Describes the current resource.
    member current_resource_summary : ::String, "currentResourceSummary"

    # Describes the recommended resource.
    member recommended_resource_summary : ::String, "recommendedResourceSummary"

    # The time when the recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The lookback period that's used to generate the recommendation.
    member recommendation_lookback_period_in_days : ::Int32, "recommendationLookbackPeriodInDays"

    # The source of the recommendation.
    member source : (AWS::CostOptimizationHub::Source | ::String), "source", converter: AWS::CostOptimizationHub::Converters::Source

    # A list of tags assigned to the recommendation.
    member tags : ::Array(AWS::CostOptimizationHub::Tag), "tags"

    define_shape_methods
  end

  # The summary of rightsizing recommendations, including de-duped savings
  # from all types of recommendations.
  class RecommendationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The grouping of recommendations.
    member group : ::String, "group"

    # The estimated total savings resulting from modifications, on a monthly
    # basis.
    member estimated_monthly_savings : ::Float64, "estimatedMonthlySavings", converter: AWS::JSON::Float64Converter

    # The total number of instance recommendations.
    member recommendation_count : ::Int32, "recommendationCount"

    define_shape_methods
  end

  # The Redshift reserved instances recommendation details.
  class RedshiftReservedInstances
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Redshift reserved instances configuration used for
    # recommendations.
    member configuration : AWS::CostOptimizationHub::RedshiftReservedInstancesConfiguration, "configuration"

    # Cost impact of the purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::ReservedInstancesCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The Redshift reserved instances configuration used for recommendations.
  class RedshiftReservedInstancesConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The service for which you want recommendations.
    member service : ::String, "service"

    # The reserved instances recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The Amazon Web Services Region of the commitment.
    member reserved_instances_region : ::String, "reservedInstancesRegion"

    # How much purchasing this instance costs you upfront.
    member upfront_cost : ::String, "upfrontCost"

    # How much purchasing these reserved instances costs you on a monthly
    # basis.
    member monthly_recurring_cost : ::String, "monthlyRecurringCost"

    # The number of normalized units that Amazon Web Services recommends
    # that you purchase.
    member normalized_units_to_purchase : ::String, "normalizedUnitsToPurchase"

    # The number of instances that Amazon Web Services recommends that you
    # purchase.
    member number_of_instances_to_purchase : ::String, "numberOfInstancesToPurchase"

    # The instance family of the recommended reservation.
    member instance_family : ::String, "instanceFamily"

    # The type of instance that Amazon Web Services recommends.
    member instance_type : ::String, "instanceType"

    # Determines whether the recommendation is size flexible.
    member size_flex_eligible : ::Bool, "sizeFlexEligible"

    # Determines whether the recommendation is for a current generation
    # instance.
    member current_generation : ::String, "currentGeneration"

    define_shape_methods
  end

  # Cost impact of the purchase recommendation.
  class ReservedInstancesCostCalculation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pricing details of the purchase recommendation.
    member pricing : AWS::CostOptimizationHub::ReservedInstancesPricing, "pricing"

    define_shape_methods
  end

  # Pricing details for your recommended reserved instance.
  class ReservedInstancesPricing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The remaining On-Demand cost estimated to not be covered by the
    # recommended reserved instance, over the length of the lookback period.
    member estimated_on_demand_cost : ::Float64, "estimatedOnDemandCost", converter: AWS::JSON::Float64Converter

    # The cost of paying for the recommended reserved instance monthly.
    member monthly_reservation_eligible_cost : ::Float64, "monthlyReservationEligibleCost", converter: AWS::JSON::Float64Converter

    # The savings percentage relative to the total On-Demand costs that are
    # associated with this instance.
    member savings_percentage : ::Float64, "savingsPercentage", converter: AWS::JSON::Float64Converter

    # The estimated cost of your recurring monthly fees for the recommended
    # reserved instance across the month.
    member estimated_monthly_amortized_reservation_cost : ::Float64, "estimatedMonthlyAmortizedReservationCost", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Cost impact of the resource recommendation.
  class ResourceCostCalculation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Usage details of the resource recommendation.
    member usages : ::Array(AWS::CostOptimizationHub::Usage), "usages"

    # Pricing details of the resource recommendation.
    member pricing : AWS::CostOptimizationHub::ResourcePricing, "pricing"

    define_shape_methods
  end

  # Contains detailed information about the specified resource.
  module ResourceDetails
    module Readers
      define_variant_readers(
        {as_lambda_function, Variants::LambdaFunction, AWS::CostOptimizationHub::LambdaFunction},
        {as_ecs_service, Variants::EcsService, AWS::CostOptimizationHub::EcsService},
        {as_ec2_instance, Variants::Ec2Instance, AWS::CostOptimizationHub::Ec2Instance},
        {as_ebs_volume, Variants::EbsVolume, AWS::CostOptimizationHub::EbsVolume},
        {as_ec2_auto_scaling_group, Variants::Ec2AutoScalingGroup, AWS::CostOptimizationHub::Ec2AutoScalingGroup},
        {as_ec2_reserved_instances, Variants::Ec2ReservedInstances, AWS::CostOptimizationHub::Ec2ReservedInstances},
        {as_rds_reserved_instances, Variants::RdsReservedInstances, AWS::CostOptimizationHub::RdsReservedInstances},
        {as_elasti_cache_reserved_instances, Variants::ElastiCacheReservedInstances, AWS::CostOptimizationHub::ElastiCacheReservedInstances},
        {as_open_search_reserved_instances, Variants::OpenSearchReservedInstances, AWS::CostOptimizationHub::OpenSearchReservedInstances},
        {as_redshift_reserved_instances, Variants::RedshiftReservedInstances, AWS::CostOptimizationHub::RedshiftReservedInstances},
        {as_ec2_instance_savings_plans, Variants::Ec2InstanceSavingsPlans, AWS::CostOptimizationHub::Ec2InstanceSavingsPlans},
        {as_compute_savings_plans, Variants::ComputeSavingsPlans, AWS::CostOptimizationHub::ComputeSavingsPlans},
        {as_sage_maker_savings_plans, Variants::SageMakerSavingsPlans, AWS::CostOptimizationHub::SageMakerSavingsPlans},
        {as_rds_db_instance, Variants::RdsDbInstance, AWS::CostOptimizationHub::RdsDbInstance},
        {as_rds_db_instance_storage, Variants::RdsDbInstanceStorage, AWS::CostOptimizationHub::RdsDbInstanceStorage},
        {as_aurora_db_cluster_storage, Variants::AuroraDbClusterStorage, AWS::CostOptimizationHub::AuroraDbClusterStorage},
        {as_dynamo_db_reserved_capacity, Variants::DynamoDbReservedCapacity, AWS::CostOptimizationHub::DynamoDbReservedCapacity},
        {as_memory_db_reserved_instances, Variants::MemoryDbReservedInstances, AWS::CostOptimizationHub::MemoryDbReservedInstances},
        {as_nat_gateway, Variants::NatGateway, AWS::CostOptimizationHub::NatGateway},
        {as_dynamo_db_table, Variants::DynamoDbTable, AWS::CostOptimizationHub::DynamoDbTable},
        {as_elasti_cache_cluster, Variants::ElastiCacheCluster, AWS::CostOptimizationHub::ElastiCacheCluster},
        {as_memory_db_cluster, Variants::MemoryDbCluster, AWS::CostOptimizationHub::MemoryDbCluster},
        {as_document_db_cluster, Variants::DocumentDbCluster, AWS::CostOptimizationHub::DocumentDbCluster},
        {as_work_spaces, Variants::WorkSpaces, AWS::CostOptimizationHub::WorkSpaces},
        {as_sage_maker_endpoint, Variants::SageMakerEndpoint, AWS::CostOptimizationHub::SageMakerEndpoint},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The Lambda function recommendation details.
      class LambdaFunction
        getter value : AWS::CostOptimizationHub::LambdaFunction

        def initialize(@value : AWS::CostOptimizationHub::LambdaFunction)
        end

        include Readers
        override_variant_reader(as_lambda_function, AWS::CostOptimizationHub::LambdaFunction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::LambdaFunction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ECS service recommendation details.
      class EcsService
        getter value : AWS::CostOptimizationHub::EcsService

        def initialize(@value : AWS::CostOptimizationHub::EcsService)
        end

        include Readers
        override_variant_reader(as_ecs_service, AWS::CostOptimizationHub::EcsService)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::EcsService.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The EC2 instance recommendation details.
      class Ec2Instance
        getter value : AWS::CostOptimizationHub::Ec2Instance

        def initialize(@value : AWS::CostOptimizationHub::Ec2Instance)
        end

        include Readers
        override_variant_reader(as_ec2_instance, AWS::CostOptimizationHub::Ec2Instance)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::Ec2Instance.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon Elastic Block Store volume recommendation details.
      class EbsVolume
        getter value : AWS::CostOptimizationHub::EbsVolume

        def initialize(@value : AWS::CostOptimizationHub::EbsVolume)
        end

        include Readers
        override_variant_reader(as_ebs_volume, AWS::CostOptimizationHub::EbsVolume)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::EbsVolume.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The EC2 Auto Scaling group recommendation details.
      class Ec2AutoScalingGroup
        getter value : AWS::CostOptimizationHub::Ec2AutoScalingGroup

        def initialize(@value : AWS::CostOptimizationHub::Ec2AutoScalingGroup)
        end

        include Readers
        override_variant_reader(as_ec2_auto_scaling_group, AWS::CostOptimizationHub::Ec2AutoScalingGroup)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::Ec2AutoScalingGroup.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The EC2 reserved instances recommendation details.
      class Ec2ReservedInstances
        getter value : AWS::CostOptimizationHub::Ec2ReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::Ec2ReservedInstances)
        end

        include Readers
        override_variant_reader(as_ec2_reserved_instances, AWS::CostOptimizationHub::Ec2ReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::Ec2ReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The RDS reserved instances recommendation details.
      class RdsReservedInstances
        getter value : AWS::CostOptimizationHub::RdsReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::RdsReservedInstances)
        end

        include Readers
        override_variant_reader(as_rds_reserved_instances, AWS::CostOptimizationHub::RdsReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::RdsReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ElastiCache reserved instances recommendation details.
      class ElastiCacheReservedInstances
        getter value : AWS::CostOptimizationHub::ElastiCacheReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::ElastiCacheReservedInstances)
        end

        include Readers
        override_variant_reader(as_elasti_cache_reserved_instances, AWS::CostOptimizationHub::ElastiCacheReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::ElastiCacheReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The OpenSearch reserved instances recommendation details.
      class OpenSearchReservedInstances
        getter value : AWS::CostOptimizationHub::OpenSearchReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::OpenSearchReservedInstances)
        end

        include Readers
        override_variant_reader(as_open_search_reserved_instances, AWS::CostOptimizationHub::OpenSearchReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::OpenSearchReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Redshift reserved instances recommendation details.
      class RedshiftReservedInstances
        getter value : AWS::CostOptimizationHub::RedshiftReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::RedshiftReservedInstances)
        end

        include Readers
        override_variant_reader(as_redshift_reserved_instances, AWS::CostOptimizationHub::RedshiftReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::RedshiftReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The EC2 instance Savings Plans recommendation details.
      class Ec2InstanceSavingsPlans
        getter value : AWS::CostOptimizationHub::Ec2InstanceSavingsPlans

        def initialize(@value : AWS::CostOptimizationHub::Ec2InstanceSavingsPlans)
        end

        include Readers
        override_variant_reader(as_ec2_instance_savings_plans, AWS::CostOptimizationHub::Ec2InstanceSavingsPlans)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::Ec2InstanceSavingsPlans.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Compute Savings Plans recommendation details.
      class ComputeSavingsPlans
        getter value : AWS::CostOptimizationHub::ComputeSavingsPlans

        def initialize(@value : AWS::CostOptimizationHub::ComputeSavingsPlans)
        end

        include Readers
        override_variant_reader(as_compute_savings_plans, AWS::CostOptimizationHub::ComputeSavingsPlans)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::ComputeSavingsPlans.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The SageMaker AI Savings Plans recommendation details.
      class SageMakerSavingsPlans
        getter value : AWS::CostOptimizationHub::SageMakerSavingsPlans

        def initialize(@value : AWS::CostOptimizationHub::SageMakerSavingsPlans)
        end

        include Readers
        override_variant_reader(as_sage_maker_savings_plans, AWS::CostOptimizationHub::SageMakerSavingsPlans)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::SageMakerSavingsPlans.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DB instance recommendation details.
      class RdsDbInstance
        getter value : AWS::CostOptimizationHub::RdsDbInstance

        def initialize(@value : AWS::CostOptimizationHub::RdsDbInstance)
        end

        include Readers
        override_variant_reader(as_rds_db_instance, AWS::CostOptimizationHub::RdsDbInstance)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::RdsDbInstance.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DB instance storage recommendation details.
      class RdsDbInstanceStorage
        getter value : AWS::CostOptimizationHub::RdsDbInstanceStorage

        def initialize(@value : AWS::CostOptimizationHub::RdsDbInstanceStorage)
        end

        include Readers
        override_variant_reader(as_rds_db_instance_storage, AWS::CostOptimizationHub::RdsDbInstanceStorage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::RdsDbInstanceStorage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Aurora DB cluster storage recommendation details.
      class AuroraDbClusterStorage
        getter value : AWS::CostOptimizationHub::AuroraDbClusterStorage

        def initialize(@value : AWS::CostOptimizationHub::AuroraDbClusterStorage)
        end

        include Readers
        override_variant_reader(as_aurora_db_cluster_storage, AWS::CostOptimizationHub::AuroraDbClusterStorage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::AuroraDbClusterStorage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DynamoDB reserved capacity recommendation details.
      class DynamoDbReservedCapacity
        getter value : AWS::CostOptimizationHub::DynamoDbReservedCapacity

        def initialize(@value : AWS::CostOptimizationHub::DynamoDbReservedCapacity)
        end

        include Readers
        override_variant_reader(as_dynamo_db_reserved_capacity, AWS::CostOptimizationHub::DynamoDbReservedCapacity)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::DynamoDbReservedCapacity.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The MemoryDB reserved instances recommendation details.
      class MemoryDbReservedInstances
        getter value : AWS::CostOptimizationHub::MemoryDbReservedInstances

        def initialize(@value : AWS::CostOptimizationHub::MemoryDbReservedInstances)
        end

        include Readers
        override_variant_reader(as_memory_db_reserved_instances, AWS::CostOptimizationHub::MemoryDbReservedInstances)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::MemoryDbReservedInstances.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The NAT Gateway recommendation details.
      class NatGateway
        getter value : AWS::CostOptimizationHub::NatGateway

        def initialize(@value : AWS::CostOptimizationHub::NatGateway)
        end

        include Readers
        override_variant_reader(as_nat_gateway, AWS::CostOptimizationHub::NatGateway)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::NatGateway.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The DynamoDB table recommendation details.
      class DynamoDbTable
        getter value : AWS::CostOptimizationHub::DynamoDbTable

        def initialize(@value : AWS::CostOptimizationHub::DynamoDbTable)
        end

        include Readers
        override_variant_reader(as_dynamo_db_table, AWS::CostOptimizationHub::DynamoDbTable)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::DynamoDbTable.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The ElastiCache cluster recommendation details.
      class ElastiCacheCluster
        getter value : AWS::CostOptimizationHub::ElastiCacheCluster

        def initialize(@value : AWS::CostOptimizationHub::ElastiCacheCluster)
        end

        include Readers
        override_variant_reader(as_elasti_cache_cluster, AWS::CostOptimizationHub::ElastiCacheCluster)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::ElastiCacheCluster.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The MemoryDB cluster recommendation details.
      class MemoryDbCluster
        getter value : AWS::CostOptimizationHub::MemoryDbCluster

        def initialize(@value : AWS::CostOptimizationHub::MemoryDbCluster)
        end

        include Readers
        override_variant_reader(as_memory_db_cluster, AWS::CostOptimizationHub::MemoryDbCluster)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::MemoryDbCluster.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The Amazon DocumentDB cluster recommendation details.
      class DocumentDbCluster
        getter value : AWS::CostOptimizationHub::DocumentDbCluster

        def initialize(@value : AWS::CostOptimizationHub::DocumentDbCluster)
        end

        include Readers
        override_variant_reader(as_document_db_cluster, AWS::CostOptimizationHub::DocumentDbCluster)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::DocumentDbCluster.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The WorkSpaces recommendation details.
      class WorkSpaces
        getter value : AWS::CostOptimizationHub::WorkSpaces

        def initialize(@value : AWS::CostOptimizationHub::WorkSpaces)
        end

        include Readers
        override_variant_reader(as_work_spaces, AWS::CostOptimizationHub::WorkSpaces)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::WorkSpaces.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The SageMaker endpoint recommendation details.
      class SageMakerEndpoint
        getter value : AWS::CostOptimizationHub::SageMakerEndpoint

        def initialize(@value : AWS::CostOptimizationHub::SageMakerEndpoint)
        end

        include Readers
        override_variant_reader(as_sage_maker_endpoint, AWS::CostOptimizationHub::SageMakerEndpoint)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::CostOptimizationHub::SageMakerEndpoint.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::LambdaFunction | Variants::EcsService | Variants::Ec2Instance | Variants::EbsVolume | Variants::Ec2AutoScalingGroup | Variants::Ec2ReservedInstances | Variants::RdsReservedInstances | Variants::ElastiCacheReservedInstances | Variants::OpenSearchReservedInstances | Variants::RedshiftReservedInstances | Variants::Ec2InstanceSavingsPlans | Variants::ComputeSavingsPlans | Variants::SageMakerSavingsPlans | Variants::RdsDbInstance | Variants::RdsDbInstanceStorage | Variants::AuroraDbClusterStorage | Variants::DynamoDbReservedCapacity | Variants::MemoryDbReservedInstances | Variants::NatGateway | Variants::DynamoDbTable | Variants::ElastiCacheCluster | Variants::MemoryDbCluster | Variants::DocumentDbCluster | Variants::WorkSpaces | Variants::SageMakerEndpoint | Unknown

    define_variant_factories(
      {lambda_function, LambdaFunction, AWS::CostOptimizationHub::LambdaFunction},
      {ecs_service, EcsService, AWS::CostOptimizationHub::EcsService},
      {ec2_instance, Ec2Instance, AWS::CostOptimizationHub::Ec2Instance},
      {ebs_volume, EbsVolume, AWS::CostOptimizationHub::EbsVolume},
      {ec2_auto_scaling_group, Ec2AutoScalingGroup, AWS::CostOptimizationHub::Ec2AutoScalingGroup},
      {ec2_reserved_instances, Ec2ReservedInstances, AWS::CostOptimizationHub::Ec2ReservedInstances},
      {rds_reserved_instances, RdsReservedInstances, AWS::CostOptimizationHub::RdsReservedInstances},
      {elasti_cache_reserved_instances, ElastiCacheReservedInstances, AWS::CostOptimizationHub::ElastiCacheReservedInstances},
      {open_search_reserved_instances, OpenSearchReservedInstances, AWS::CostOptimizationHub::OpenSearchReservedInstances},
      {redshift_reserved_instances, RedshiftReservedInstances, AWS::CostOptimizationHub::RedshiftReservedInstances},
      {ec2_instance_savings_plans, Ec2InstanceSavingsPlans, AWS::CostOptimizationHub::Ec2InstanceSavingsPlans},
      {compute_savings_plans, ComputeSavingsPlans, AWS::CostOptimizationHub::ComputeSavingsPlans},
      {sage_maker_savings_plans, SageMakerSavingsPlans, AWS::CostOptimizationHub::SageMakerSavingsPlans},
      {rds_db_instance, RdsDbInstance, AWS::CostOptimizationHub::RdsDbInstance},
      {rds_db_instance_storage, RdsDbInstanceStorage, AWS::CostOptimizationHub::RdsDbInstanceStorage},
      {aurora_db_cluster_storage, AuroraDbClusterStorage, AWS::CostOptimizationHub::AuroraDbClusterStorage},
      {dynamo_db_reserved_capacity, DynamoDbReservedCapacity, AWS::CostOptimizationHub::DynamoDbReservedCapacity},
      {memory_db_reserved_instances, MemoryDbReservedInstances, AWS::CostOptimizationHub::MemoryDbReservedInstances},
      {nat_gateway, NatGateway, AWS::CostOptimizationHub::NatGateway},
      {dynamo_db_table, DynamoDbTable, AWS::CostOptimizationHub::DynamoDbTable},
      {elasti_cache_cluster, ElastiCacheCluster, AWS::CostOptimizationHub::ElastiCacheCluster},
      {memory_db_cluster, MemoryDbCluster, AWS::CostOptimizationHub::MemoryDbCluster},
      {document_db_cluster, DocumentDbCluster, AWS::CostOptimizationHub::DocumentDbCluster},
      {work_spaces, WorkSpaces, AWS::CostOptimizationHub::WorkSpaces},
      {sage_maker_endpoint, SageMakerEndpoint, AWS::CostOptimizationHub::SageMakerEndpoint},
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
                 when "lambdaFunction"               then Variants::LambdaFunction.new(pull)
                 when "ecsService"                   then Variants::EcsService.new(pull)
                 when "ec2Instance"                  then Variants::Ec2Instance.new(pull)
                 when "ebsVolume"                    then Variants::EbsVolume.new(pull)
                 when "ec2AutoScalingGroup"          then Variants::Ec2AutoScalingGroup.new(pull)
                 when "ec2ReservedInstances"         then Variants::Ec2ReservedInstances.new(pull)
                 when "rdsReservedInstances"         then Variants::RdsReservedInstances.new(pull)
                 when "elastiCacheReservedInstances" then Variants::ElastiCacheReservedInstances.new(pull)
                 when "openSearchReservedInstances"  then Variants::OpenSearchReservedInstances.new(pull)
                 when "redshiftReservedInstances"    then Variants::RedshiftReservedInstances.new(pull)
                 when "ec2InstanceSavingsPlans"      then Variants::Ec2InstanceSavingsPlans.new(pull)
                 when "computeSavingsPlans"          then Variants::ComputeSavingsPlans.new(pull)
                 when "sageMakerSavingsPlans"        then Variants::SageMakerSavingsPlans.new(pull)
                 when "rdsDbInstance"                then Variants::RdsDbInstance.new(pull)
                 when "rdsDbInstanceStorage"         then Variants::RdsDbInstanceStorage.new(pull)
                 when "auroraDbClusterStorage"       then Variants::AuroraDbClusterStorage.new(pull)
                 when "dynamoDbReservedCapacity"     then Variants::DynamoDbReservedCapacity.new(pull)
                 when "memoryDbReservedInstances"    then Variants::MemoryDbReservedInstances.new(pull)
                 when "natGateway"                   then Variants::NatGateway.new(pull)
                 when "dynamoDbTable"                then Variants::DynamoDbTable.new(pull)
                 when "elastiCacheCluster"           then Variants::ElastiCacheCluster.new(pull)
                 when "memoryDbCluster"              then Variants::MemoryDbCluster.new(pull)
                 when "documentDbCluster"            then Variants::DocumentDbCluster.new(pull)
                 when "workSpaces"                   then Variants::WorkSpaces.new(pull)
                 when "sageMakerEndpoint"            then Variants::SageMakerEndpoint.new(pull)
                 else                                     Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceDetails",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceDetails",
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
              in Variants::LambdaFunction               then "lambdaFunction"
              in Variants::EcsService                   then "ecsService"
              in Variants::Ec2Instance                  then "ec2Instance"
              in Variants::EbsVolume                    then "ebsVolume"
              in Variants::Ec2AutoScalingGroup          then "ec2AutoScalingGroup"
              in Variants::Ec2ReservedInstances         then "ec2ReservedInstances"
              in Variants::RdsReservedInstances         then "rdsReservedInstances"
              in Variants::ElastiCacheReservedInstances then "elastiCacheReservedInstances"
              in Variants::OpenSearchReservedInstances  then "openSearchReservedInstances"
              in Variants::RedshiftReservedInstances    then "redshiftReservedInstances"
              in Variants::Ec2InstanceSavingsPlans      then "ec2InstanceSavingsPlans"
              in Variants::ComputeSavingsPlans          then "computeSavingsPlans"
              in Variants::SageMakerSavingsPlans        then "sageMakerSavingsPlans"
              in Variants::RdsDbInstance                then "rdsDbInstance"
              in Variants::RdsDbInstanceStorage         then "rdsDbInstanceStorage"
              in Variants::AuroraDbClusterStorage       then "auroraDbClusterStorage"
              in Variants::DynamoDbReservedCapacity     then "dynamoDbReservedCapacity"
              in Variants::MemoryDbReservedInstances    then "memoryDbReservedInstances"
              in Variants::NatGateway                   then "natGateway"
              in Variants::DynamoDbTable                then "dynamoDbTable"
              in Variants::ElastiCacheCluster           then "elastiCacheCluster"
              in Variants::MemoryDbCluster              then "memoryDbCluster"
              in Variants::DocumentDbCluster            then "documentDbCluster"
              in Variants::WorkSpaces                   then "workSpaces"
              in Variants::SageMakerEndpoint            then "sageMakerEndpoint"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("CostOptimizationHub::ResourceDetails::Unknown"))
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
        pull.read_array { arr << ::AWS::CostOptimizationHub::ResourceDetails.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::CostOptimizationHub::ResourceDetails.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::CostOptimizationHub::ResourceDetails.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::CostOptimizationHub::ResourceDetails.to_json(__v, json) } }
        end
      end
    end
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # The identifier of the resource that was not found.
    member resource_id : ::String, "resourceId"

    define_shape_methods
  end

  # The specified Amazon Resource Name (ARN) in the request doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains pricing information about the specified resource.
  class ResourcePricing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The savings estimate using Amazon Web Services public pricing without
    # incorporating any discounts.
    member estimated_cost_before_discounts : ::Float64, "estimatedCostBeforeDiscounts", converter: AWS::JSON::Float64Converter

    # The estimated net unused amortized commitment for the recommendation.
    member estimated_net_unused_amortized_commitments : ::Float64, "estimatedNetUnusedAmortizedCommitments", converter: AWS::JSON::Float64Converter

    # The estimated discounts for a recommendation.
    member estimated_discounts : AWS::CostOptimizationHub::EstimatedDiscounts, "estimatedDiscounts"

    # The savings estimate incorporating all discounts with Amazon Web
    # Services, such as Reserved Instances and Savings Plans.
    member estimated_cost_after_discounts : ::Float64, "estimatedCostAfterDiscounts", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::ResourceType, ResourceType,
    {Ec2Instance, "Ec2Instance", ""},
    {LambdaFunction, "LambdaFunction", ""},
    {EbsVolume, "EbsVolume", ""},
    {EcsService, "EcsService", ""},
    {Ec2AutoScalingGroup, "Ec2AutoScalingGroup", ""},
    {Ec2InstanceSavingsPlans, "Ec2InstanceSavingsPlans", ""},
    {ComputeSavingsPlans, "ComputeSavingsPlans", ""},
    {SageMakerSavingsPlans, "SageMakerSavingsPlans", ""},
    {Ec2ReservedInstances, "Ec2ReservedInstances", ""},
    {RdsReservedInstances, "RdsReservedInstances", ""},
    {OpenSearchReservedInstances, "OpenSearchReservedInstances", ""},
    {RedshiftReservedInstances, "RedshiftReservedInstances", ""},
    {ElastiCacheReservedInstances, "ElastiCacheReservedInstances", ""},
    {RdsDbInstanceStorage, "RdsDbInstanceStorage", ""},
    {RdsDbInstance, "RdsDbInstance", ""},
    {AuroraDbClusterStorage, "AuroraDbClusterStorage", ""},
    {DynamoDbReservedCapacity, "DynamoDbReservedCapacity", ""},
    {MemoryDbReservedInstances, "MemoryDbReservedInstances", ""},
    {NatGateway, "NatGateway", ""},
    {DynamoDbTable, "DynamoDBTable", ""},
    {ElastiCacheCluster, "ElastiCacheCluster", ""},
    {MemoryDbCluster, "MemoryDBCluster", ""},
    {DocumentDbCluster, "DocumentDBCluster", ""},
    {WorkSpaces, "WorkSpaces", ""},
    {SageMakerEndpoint, "SageMakerEndpoint", ""},
  )

  # The SageMaker endpoint recommendation details.
  class SageMakerEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The SageMaker Savings Plans recommendation details.
  class SageMakerSavingsPlans
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SageMaker Savings Plans configuration used for recommendations.
    member configuration : AWS::CostOptimizationHub::SageMakerSavingsPlansConfiguration, "configuration"

    # Cost impact of the Savings Plans purchase recommendation.
    member cost_calculation : AWS::CostOptimizationHub::SavingsPlansCostCalculation, "costCalculation"

    define_shape_methods
  end

  # The SageMaker Savings Plans configuration used for recommendations.
  class SageMakerSavingsPlansConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The account scope for which you want recommendations.
    member account_scope : ::String, "accountScope"

    # The Savings Plans recommendation term in years.
    member term : ::String, "term"

    # The payment option for the commitment.
    member payment_option : ::String, "paymentOption"

    # The hourly commitment for the Savings Plans type.
    member hourly_commitment : ::String, "hourlyCommitment"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::SavingsEstimationMode, SavingsEstimationMode,
    {BeforeDiscounts, "BeforeDiscounts", ""},
    {AfterDiscounts, "AfterDiscounts", ""},
  )

  # Cost impact of the purchase recommendation.
  class SavingsPlansCostCalculation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Pricing details of the purchase recommendation.
    member pricing : AWS::CostOptimizationHub::SavingsPlansPricing, "pricing"

    define_shape_methods
  end

  # Pricing information about a Savings Plans.
  class SavingsPlansPricing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The cost of paying for the recommended Savings Plans monthly.
    member monthly_savings_plans_eligible_cost : ::Float64, "monthlySavingsPlansEligibleCost", converter: AWS::JSON::Float64Converter

    # Estimated monthly commitment for the Savings Plans.
    member estimated_monthly_commitment : ::Float64, "estimatedMonthlyCommitment", converter: AWS::JSON::Float64Converter

    # Estimated savings as a percentage of your overall costs after buying
    # the Savings Plans.
    member savings_percentage : ::Float64, "savingsPercentage", converter: AWS::JSON::Float64Converter

    # Estimated On-Demand cost you will pay after buying the Savings Plans.
    member estimated_on_demand_cost : ::Float64, "estimatedOnDemandCost", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::Source, Source,
    {ComputeOptimizer, "ComputeOptimizer", ""},
    {CostExplorer, "CostExplorer", ""},
  )

  # The storage configuration used for recommendations.
  class StorageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The storage type.
    member type_ : ::String, "type"

    # The storage volume.
    member size_in_gb : ::Float64, "sizeInGb", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::SummaryMetrics, SummaryMetrics,
    {SavingsPercentage, "SavingsPercentage", ""},
  )

  # The results or descriptions for the additional metrics, based on whether
  # the metrics were or were not requested.
  class SummaryMetricsResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The savings percentage based on your Amazon Web Services spend over
    # the past 30 days.
    #
    # **Note:**
    #
    # Savings percentage is only supported when filtering by Region, account
    # ID, or tags.
    member savings_percentage : ::String, "savingsPercentage"

    define_shape_methods
  end

  # The tag structure that contains a tag key and value.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key that's associated with the tag.
    member key : ::String, "key"

    # The value that's associated with the tag.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::Term, Term,
    {OneYear, "OneYear", ""},
    {ThreeYears, "ThreeYears", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  # Specifies a date range for retrieving efficiency metrics. The start date
  # is inclusive and the end date is exclusive.
  class TimePeriod
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The beginning of the time period (inclusive). Specify the date in ISO
    # 8601 format, such as 2024-01-01.
    member start : ::String, "start", required: true

    # **Required.**
    # The end of the time period (exclusive). Specify the date in ISO 8601
    # format, such as 2024-12-31.
    member end_ : ::String, "end", required: true

    define_shape_methods
  end

  class UpdateEnrollmentStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sets the account status.
    member status : (AWS::CostOptimizationHub::EnrollmentStatus | ::String), "status", converter: AWS::CostOptimizationHub::Converters::EnrollmentStatus, required: true

    # Indicates whether to enroll member accounts of the organization if the
    # account is the management account or delegated administrator.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class UpdateEnrollmentStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The enrollment status of the account.
    member status : ::String, "status"

    define_shape_methods
  end

  class UpdatePreferencesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Sets the "savings estimation mode" preference.
    member savings_estimation_mode : (AWS::CostOptimizationHub::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::CostOptimizationHub::Converters::SavingsEstimationMode

    # Sets the "member account discount visibility" preference.
    member member_account_discount_visibility : (AWS::CostOptimizationHub::MemberAccountDiscountVisibility | ::String), "memberAccountDiscountVisibility", converter: AWS::CostOptimizationHub::Converters::MemberAccountDiscountVisibility

    # Sets the preferences for how Reserved Instances and Savings Plans
    # cost-saving opportunities are prioritized in terms of payment option
    # and term length.
    member preferred_commitment : AWS::CostOptimizationHub::PreferredCommitment, "preferredCommitment"

    define_shape_methods
  end

  class UpdatePreferencesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Shows the status of the "savings estimation mode" preference.
    member savings_estimation_mode : (AWS::CostOptimizationHub::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::CostOptimizationHub::Converters::SavingsEstimationMode

    # Shows the status of the "member account discount visibility"
    # preference.
    member member_account_discount_visibility : (AWS::CostOptimizationHub::MemberAccountDiscountVisibility | ::String), "memberAccountDiscountVisibility", converter: AWS::CostOptimizationHub::Converters::MemberAccountDiscountVisibility

    # Shows the updated preferences for how Reserved Instances and Savings
    # Plans cost-saving opportunities are prioritized in terms of payment
    # option and term length.
    member preferred_commitment : AWS::CostOptimizationHub::PreferredCommitment, "preferredCommitment"

    define_shape_methods
  end

  # Details about the usage.
  class Usage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The usage type.
    member usage_type : ::String, "usageType"

    # The usage amount.
    member usage_amount : ::Float64, "usageAmount", converter: AWS::JSON::Float64Converter

    # The operation value.
    member operation : ::String, "operation"

    # The product code.
    member product_code : ::String, "productCode"

    # The usage unit.
    member unit : ::String, "unit"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The reason for the validation exception.
    member reason : (AWS::CostOptimizationHub::ValidationExceptionReason | ::String), "reason", converter: AWS::CostOptimizationHub::Converters::ValidationExceptionReason

    # The list of fields that are invalid.
    member fields : ::Array(AWS::CostOptimizationHub::ValidationExceptionDetail), "fields"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The input failed to meet the constraints specified by the Amazon Web
  # Services service in a specified field.
  class ValidationExceptionDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field name where the invalid entry was detected.
    member field_name : ::String, "fieldName", required: true

    # **Required.**
    # A message with the reason for the validation exception error.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::CostOptimizationHub::ValidationExceptionReason, ValidationExceptionReason,
    {FieldValidationFailed, "FieldValidationFailed", ""},
    {Other, "Other", ""},
  )

  # The WorkSpaces recommendation details.
  class WorkSpaces
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member cost_calculation : AWS::CostOptimizationHub::ResourceCostCalculation, "costCalculation"

    define_shape_methods
  end
end
