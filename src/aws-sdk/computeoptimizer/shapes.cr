require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ComputeOptimizer
  struct AccessDeniedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    cbor_error AccessDeniedExceptionPayload, message: message
  end

  # Describes the enrollment status of an organization's member accounts in
  # Compute Optimizer.
  class AccountEnrollmentStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account ID.
    member account_id : ::String, "accountId"

    # The account enrollment status.
    member status : (AWS::ComputeOptimizer::Status | ::String), "status", converter: AWS::ComputeOptimizer::Converters::Status

    # The reason for the account enrollment status.
    #
    # For example, an account might show a status of `Pending` because
    # member accounts of an organization require more time to be enrolled in
    # the service.
    member status_reason : ::String, "statusReason"

    # The Unix epoch timestamp, in seconds, of when the account enrollment
    # status was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::AllocationStrategy, AllocationStrategy,
    {Prioritized, "Prioritized", ""},
    {LowestPrice, "LowestPrice", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::AsgType, AsgType,
    {SingleInstanceType, "SingleInstanceType", ""},
    {MixedInstanceType, "MixedInstanceTypes", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::AutoScalingConfiguration, AutoScalingConfiguration,
    {TargetTrackingScalingCpu, "TargetTrackingScalingCpu", ""},
    {TargetTrackingScalingMemory, "TargetTrackingScalingMemory", ""},
  )

  # Describes the configuration of an EC2 Auto Scaling group.
  class AutoScalingGroupConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The desired capacity, or number of instances, for the EC2 Auto Scaling
    # group.
    member desired_capacity : ::Int32, "desiredCapacity", default: 0

    # The minimum size, or minimum number of instances, for the EC2 Auto
    # Scaling group.
    member min_size : ::Int32, "minSize", default: 0

    # The maximum size, or maximum number of instances, for the EC2 Auto
    # Scaling group.
    member max_size : ::Int32, "maxSize", default: 0

    # The instance type for the EC2 Auto Scaling group.
    member instance_type : ::String, "instanceType"

    # Describes the allocation strategy that the EC2 Auto Scaling group
    # uses. This field is only available for EC2 Auto Scaling groups with
    # mixed instance types.
    member allocation_strategy : (AWS::ComputeOptimizer::AllocationStrategy | ::String), "allocationStrategy", converter: AWS::ComputeOptimizer::Converters::AllocationStrategy

    # Describes the projected percentage reduction in instance hours after
    # adopting the recommended configuration. This field is only available
    # for EC2 Auto Scaling groups with scaling policies.
    member estimated_instance_hour_reduction_percentage : ::Float64, "estimatedInstanceHourReductionPercentage", converter: AWS::JSON::Float64Converter

    # Describes whether the EC2 Auto Scaling group has a single instance
    # type or a mixed instance type configuration.
    member type_ : (AWS::ComputeOptimizer::AsgType | ::String), "type", converter: AWS::ComputeOptimizer::Converters::AsgType

    # List the instance types within an EC2 Auto Scaling group that has
    # mixed instance types.
    member mixed_instance_types : ::Array(::String), "mixedInstanceTypes"

    define_shape_methods
  end

  # An object that describes the estimated monthly savings possible by
  # adopting Compute Optimizer’s Auto Scaling group recommendations. This
  # is based on the Savings Plans and Reserved Instances discounts.
  class AutoScalingGroupEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes an Auto Scaling group recommendation.
  class AutoScalingGroupRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account ID of the Auto Scaling group.
    member account_id : ::String, "accountId"

    # The Amazon Resource Name (ARN) of the Auto Scaling group.
    member auto_scaling_group_arn : ::String, "autoScalingGroupArn"

    # The name of the Auto Scaling group.
    member auto_scaling_group_name : ::String, "autoScalingGroupName"

    # The finding classification of the Auto Scaling group.
    #
    # Findings for Auto Scaling groups include:
    #
    # - **`NotOptimized`**—An Auto Scaling group is considered not
    #   optimized when Compute Optimizer identifies a recommendation that
    #   can provide better performance for your workload.
    # - **`Optimized`**—An Auto Scaling group is considered optimized when
    #   Compute Optimizer determines that the group is correctly provisioned
    #   to run your workload based on the chosen instance type. For
    #   optimized resources, Compute Optimizer might recommend a new
    #   generation instance type.
    member finding : (AWS::ComputeOptimizer::Finding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::Finding

    # An array of objects that describe the utilization metrics of the Auto
    # Scaling group.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::UtilizationMetric), "utilizationMetrics"

    # The number of days for which utilization metrics were analyzed for the
    # Auto Scaling group.
    member look_back_period_in_days : ::Float64, "lookBackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # An array of objects that describe the current configuration of the
    # Auto Scaling group.
    member current_configuration : AWS::ComputeOptimizer::AutoScalingGroupConfiguration, "currentConfiguration"

    # Describes the GPU accelerator settings for the current instance type
    # of the Auto Scaling group.
    member current_instance_gpu_info : AWS::ComputeOptimizer::GpuInfo, "currentInstanceGpuInfo"

    # An array of objects that describe the recommendation options for the
    # Auto Scaling group.
    member recommendation_options : ::Array(AWS::ComputeOptimizer::AutoScalingGroupRecommendationOption), "recommendationOptions"

    # The timestamp of when the Auto Scaling group recommendation was last
    # generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The risk of the current Auto Scaling group not meeting the performance
    # needs of its workloads. The higher the risk, the more likely the
    # current Auto Scaling group configuration has insufficient capacity and
    # cannot meet workload requirements.
    member current_performance_risk : (AWS::ComputeOptimizer::CurrentPerformanceRisk | ::String), "currentPerformanceRisk", converter: AWS::ComputeOptimizer::Converters::CurrentPerformanceRisk

    # An object that describes the effective recommendation preferences for
    # the Auto Scaling group.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::EffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # The applications that might be running on the instances in the Auto
    # Scaling group as inferred by Compute Optimizer.
    #
    # Compute Optimizer can infer if one of the following applications might
    # be running on the instances:
    #
    # - `AmazonEmr` - Infers that Amazon EMR might be running on the
    #   instances.
    # - `ApacheCassandra` - Infers that Apache Cassandra might be running on
    #   the instances.
    # - `ApacheHadoop` - Infers that Apache Hadoop might be running on the
    #   instances.
    # - `Memcached` - Infers that Memcached might be running on the
    #   instances.
    # - `NGINX` - Infers that NGINX might be running on the instances.
    # - `PostgreSql` - Infers that PostgreSQL might be running on the
    #   instances.
    # - `Redis` - Infers that Redis might be running on the instances.
    # - `Kafka` - Infers that Kafka might be running on the instance.
    # - `SQLServer` - Infers that SQLServer might be running on the
    #   instance.
    member inferred_workload_types : ::Array((AWS::ComputeOptimizer::InferredWorkloadType | ::String)), "inferredWorkloadTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::InferredWorkloadType)

    define_shape_methods
  end

  # Describes a recommendation option for an Auto Scaling group.
  class AutoScalingGroupRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describe an Auto Scaling group configuration.
    member configuration : AWS::ComputeOptimizer::AutoScalingGroupConfiguration, "configuration"

    # Describes the GPU accelerator settings for the recommended instance
    # type of the Auto Scaling group.
    member instance_gpu_info : AWS::ComputeOptimizer::GpuInfo, "instanceGpuInfo"

    # An array of objects that describe the projected utilization metrics of
    # the Auto Scaling group recommendation option.
    #
    # **Note:**
    #
    # The `Cpu` and `Memory` metrics are the only projected utilization
    # metrics returned. Additionally, the `Memory` metric is returned only
    # for resources that have the unified CloudWatch agent installed on
    # them. For more information, see [Enabling Memory Utilization with the
    # CloudWatch
    # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
    member projected_utilization_metrics : ::Array(AWS::ComputeOptimizer::UtilizationMetric), "projectedUtilizationMetrics"

    # The performance risk of the Auto Scaling group configuration
    # recommendation.
    #
    # Performance risk indicates the likelihood of the recommended instance
    # type not meeting the resource needs of your workload. Compute
    # Optimizer calculates an individual performance risk score for each
    # specification of the recommended instance, including CPU, memory, EBS
    # throughput, EBS IOPS, disk throughput, disk IOPS, network throughput,
    # and network PPS. The performance risk of the recommended instance is
    # calculated as the maximum performance risk score across the analyzed
    # resource specifications.
    #
    # The value ranges from `0` - `4`, with `0` meaning that the recommended
    # resource is predicted to always provide enough hardware capability.
    # The higher the performance risk is, the more likely you should
    # validate whether the recommendation will meet the performance
    # requirements of your workload before migrating your resource.
    member performance_risk : ::Float64, "performanceRisk", default: 0.0, converter: AWS::JSON::Float64Converter

    # The rank of the Auto Scaling group recommendation option.
    #
    # The top recommendation option is ranked as `1`.
    member rank : ::Int32, "rank", default: 0

    # An object that describes the savings opportunity for the Auto Scaling
    # group recommendation option. Savings opportunity includes the
    # estimated monthly savings amount and percentage.
    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # An object that describes the savings opportunity for the Auto Scaling
    # group recommendation option that includes Savings Plans and Reserved
    # Instances discounts. Savings opportunity includes the estimated
    # monthly savings and percentage.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::AutoScalingGroupSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    # The level of effort required to migrate from the current instance type
    # to the recommended instance type.
    #
    # For example, the migration effort is `Low` if Amazon EMR is the
    # inferred workload type and an Amazon Web Services Graviton instance
    # type is recommended. The migration effort is `Medium` if a workload
    # type couldn't be inferred but an Amazon Web Services Graviton instance
    # type is recommended. The migration effort is `VeryLow` if both the
    # current and recommended instance types are of the same CPU
    # architecture.
    member migration_effort : (AWS::ComputeOptimizer::MigrationEffort | ::String), "migrationEffort", converter: AWS::ComputeOptimizer::Converters::MigrationEffort

    define_shape_methods
  end

  # Describes the savings opportunity for Auto Scaling group recommendations
  # after applying the Savings Plans and Reserved Instances discounts.
  #
  # Savings opportunity represents the estimated monthly savings you can
  # achieve by implementing Compute Optimizer recommendations.
  class AutoScalingGroupSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # after applying the Savings Plans and Reserved Instances discounts.
    # This saving can be achieved by adopting Compute Optimizer’s Auto
    # Scaling group recommendations.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # An object that describes the estimated monthly savings possible by
    # adopting Compute Optimizer’s Auto Scaling group recommendations.
    # This is based on the Savings Plans and Reserved Instances pricing
    # discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::AutoScalingGroupEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the container configurations within the tasks of your Amazon
  # ECS service.
  class ContainerConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the container.
    member container_name : ::String, "containerName"

    # The memory size configurations for the container.
    member memory_size_configuration : AWS::ComputeOptimizer::MemorySizeConfiguration, "memorySizeConfiguration"

    # The number of CPU units reserved for the container.
    member cpu : ::Int32, "cpu"

    define_shape_methods
  end

  # The CPU and memory recommendations for a container within the tasks of
  # your Amazon ECS service.
  class ContainerRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the container.
    member container_name : ::String, "containerName"

    # The recommended memory size configurations for the container.
    member memory_size_configuration : AWS::ComputeOptimizer::MemorySizeConfiguration, "memorySizeConfiguration"

    # The recommended number of CPU units reserved for the container.
    member cpu : ::Int32, "cpu"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::CpuVendorArchitecture, CpuVendorArchitecture,
    {AwsArm64, "AWS_ARM64", ""},
    {Current, "CURRENT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Currency, Currency,
    {Usd, "USD", ""},
    {Cny, "CNY", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::CurrentPerformanceRisk, CurrentPerformanceRisk,
    {VeryLow, "VeryLow", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  # Describes the performance risk ratings for a given resource type.
  #
  # Resources with a `high` or `medium` rating are at risk of not meeting
  # the performance needs of their workloads, while resources with a `low`
  # rating are performing well in their workloads.
  class CurrentPerformanceRiskRatings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A count of the applicable resource types with a high performance risk
    # rating.
    member high : ::Int64, "high", default: 0_i64

    # A count of the applicable resource types with a medium performance
    # risk rating.
    member medium : ::Int64, "medium", default: 0_i64

    # A count of the applicable resource types with a low performance risk
    # rating.
    member low : ::Int64, "low", default: 0_i64

    # A count of the applicable resource types with a very low performance
    # risk rating.
    member very_low : ::Int64, "veryLow", default: 0_i64

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::CustomizableMetricHeadroom, CustomizableMetricHeadroom,
    {Percent30, "PERCENT_30", ""},
    {Percent20, "PERCENT_20", ""},
    {Percent10, "PERCENT_10", ""},
    {Percent0, "PERCENT_0", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::CustomizableMetricName, CustomizableMetricName,
    {CpuUtilization, "CpuUtilization", ""},
    {MemoryUtilization, "MemoryUtilization", ""},
  )

  # Defines the various metric parameters that can be customized, such as
  # threshold and headroom.
  class CustomizableMetricParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The threshold value used for the specified metric parameter.
    #
    # **Note:**
    #
    # You can only specify the threshold value for CPU utilization.
    member threshold : (AWS::ComputeOptimizer::CustomizableMetricThreshold | ::String), "threshold", converter: AWS::ComputeOptimizer::Converters::CustomizableMetricThreshold

    # The headroom value in percentage used for the specified metric
    # parameter.
    #
    # The following lists the valid values for CPU and memory utilization.
    #
    # - CPU utilization: `PERCENT_30 | PERCENT_20 | PERCENT_0`
    # - Memory utilization: `PERCENT_30 | PERCENT_20 | PERCENT_10`
    member headroom : (AWS::ComputeOptimizer::CustomizableMetricHeadroom | ::String), "headroom", converter: AWS::ComputeOptimizer::Converters::CustomizableMetricHeadroom

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::CustomizableMetricThreshold, CustomizableMetricThreshold,
    {P90, "P90", ""},
    {P95, "P95", ""},
    {P995, "P99_5", ""},
  )

  # The configuration of the recommended RDS storage.
  class DBStorageConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of DB storage.
    member storage_type : ::String, "storageType"

    # The size of the DB storage in gigabytes (GB).
    member allocated_storage : ::Int32, "allocatedStorage", default: 0

    # The provisioned IOPs of the DB storage.
    member iops : ::Int32, "iops"

    # The maximum limit in gibibytes (GiB) to which Amazon RDS can
    # automatically scale the storage of the DB instance.
    member max_allocated_storage : ::Int32, "maxAllocatedStorage"

    # The storage throughput of the DB storage.
    member storage_throughput : ::Int32, "storageThroughput"

    define_shape_methods
  end

  class DeleteRecommendationPreferencesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The target resource type of the recommendation preference to delete.
    #
    # The `Ec2Instance` option encompasses standalone instances and
    # instances that are part of Auto Scaling groups. The `AutoScalingGroup`
    # option encompasses only instances that are part of an Auto Scaling
    # group.
    member resource_type : (AWS::ComputeOptimizer::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::ResourceType, required: true

    # An object that describes the scope of the recommendation preference to
    # delete.
    #
    # You can delete recommendation preferences that are created at the
    # organization level (for management accounts of an organization only),
    # account level, and resource level. For more information, see
    # [Activating enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member scope : AWS::ComputeOptimizer::Scope, "scope"

    # **Required.**
    # The name of the recommendation preference to delete.
    member recommendation_preference_names : ::Array((AWS::ComputeOptimizer::RecommendationPreferenceName | ::String)), "recommendationPreferenceNames", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::RecommendationPreferenceName), required: true

    define_shape_methods
  end

  class DeleteRecommendationPreferencesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeRecommendationExportJobsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification numbers of the export jobs to return.
    #
    # An export job ID is returned when you create an export using the
    # ExportAutoScalingGroupRecommendations or
    # ExportEC2InstanceRecommendations actions.
    #
    # All export jobs created in the last seven days are returned if this
    # parameter is omitted.
    member job_ids : ::Array(::String), "jobIds"

    # An array of objects to specify a filter that returns a more specific
    # list of export jobs.
    member filters : ::Array(AWS::ComputeOptimizer::JobFilter), "filters"

    # The token to advance to the next page of export jobs.
    member next_token : ::String, "nextToken"

    # The maximum number of export jobs to return with a single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class DescribeRecommendationExportJobsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describe recommendation export jobs.
    member recommendation_export_jobs : ::Array(AWS::ComputeOptimizer::RecommendationExportJob), "recommendationExportJobs"

    # The token to use to advance to the next page of export jobs.
    #
    # This value is null when there are no more pages of export jobs to
    # return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Dimension, Dimension,
    {SavingsValue, "SavingsValue", ""},
    {SavingsValueAfterDiscount, "SavingsValueAfterDiscount", ""},
  )

  # Describes the effective recommendation preferences for Amazon EBS
  # volumes.
  class EBSEffectiveRecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the savings estimation mode preference applied for
    # calculating savings opportunity for Amazon EBS volumes.
    member savings_estimation_mode : AWS::ComputeOptimizer::EBSSavingsEstimationMode, "savingsEstimationMode"

    # The number of days for which utilization metrics were analyzed for the
    # volume.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    define_shape_methods
  end

  # An object that describes the estimated monthly savings possible by
  # adopting Compute Optimizer’s Amazon EBS volume recommendations. This
  # includes any applicable discounts.
  class EBSEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of Amazon Elastic
  # Block Store (Amazon EBS) volume recommendations. Use this filter with
  # the GetEBSVolumeRecommendations action.
  #
  # You can use `LambdaFunctionRecommendationFilter` with the
  # GetLambdaFunctionRecommendations action, `JobFilter` with the
  # DescribeRecommendationExportJobs action, and `Filter` with the
  # GetAutoScalingGroupRecommendations and GetEC2InstanceRecommendations
  # actions.
  class EBSFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification (for example, `NotOptimized`).
    #
    # You can filter your Amazon EBS volume recommendations by `tag:key` and
    # `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # Amazon EBS volume recommendations. Use the tag key in the filter name
    # and the tag value as the filter value. For example, to find all Amazon
    # EBS volume recommendations that have a tag with the key of `Owner` and
    # the value of `TeamA`, specify `tag:Owner` for the filter name and
    # `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your Amazon EBS volume
    # recommendations. Use this filter to find all of your Amazon EBS volume
    # recommendations that have a tag with a specific key. This doesn’t
    # consider the tag value. For example, you can find your Amazon EBS
    # volume recommendations with a tag key value of `Owner` or without any
    # tag keys assigned.
    member name : (AWS::ComputeOptimizer::EBSFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::EBSFilterName

    # The value of the filter.
    #
    # The valid values are `Optimized`, or `NotOptimized`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EBSFilterName, EBSFilterName,
    {Finding, "Finding", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EBSFinding, EBSFinding,
    {Optimized, "Optimized", ""},
    {NotOptimized, "NotOptimized", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EBSMetricName, EBSMetricName,
    {VolumeReadOpsPerSecond, "VolumeReadOpsPerSecond", ""},
    {VolumeWriteOpsPerSecond, "VolumeWriteOpsPerSecond", ""},
    {VolumeReadBytesPerSecond, "VolumeReadBytesPerSecond", ""},
    {VolumeWriteBytesPerSecond, "VolumeWriteBytesPerSecond", ""},
    {VolumeIopsExceeded, "VolumeIOPSExceeded", ""},
    {VolumeThroughputExceeded, "VolumeThroughputExceeded", ""},
    {VolumeConsumedBytes, "VolumeConsumedBytes", ""},
  )

  # Describes the savings estimation mode used for calculating savings
  # opportunity for Amazon EBS volumes.
  class EBSSavingsEstimationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the source for calculating the savings opportunity for
    # Amazon EBS volumes.
    member source : (AWS::ComputeOptimizer::EBSSavingsEstimationModeSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::EBSSavingsEstimationModeSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EBSSavingsEstimationModeSource, EBSSavingsEstimationModeSource,
    {PublicPricing, "PublicPricing", ""},
    {CostExplorerRightsizing, "CostExplorerRightsizing", ""},
    {CostOptimizationHub, "CostOptimizationHub", ""},
  )

  # Describes the savings opportunity for Amazon EBS volume recommendations
  # after applying specific discounts.
  class EBSSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # after applying the specific discounts. This saving can be achieved by
    # adopting Compute Optimizer’s Amazon EBS volume recommendations.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer’s Amazon EBS volume recommendations.
    # This saving includes any applicable discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::EBSEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes a utilization metric of an Amazon Elastic Block Store (Amazon
  # EBS) volume.
  #
  # Compare the utilization metric data of your resource against its
  # projected utilization metric data to determine the performance
  # difference between your current resource and the recommended option.
  class EBSUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    #
    # The following utilization metrics are available:
    #
    # - `VolumeReadOpsPerSecond` - The completed read operations per second
    #   from the volume in a specified period of time. Unit: Count
    # - `VolumeWriteOpsPerSecond` - The completed write operations per
    #   second to the volume in a specified period of time. Unit: Count
    # - `VolumeReadBytesPerSecond` - The bytes read per second from the
    #   volume in a specified period of time. Unit: Bytes
    # - `VolumeWriteBytesPerSecond` - The bytes written to the volume in a
    #   specified period of time. Unit: Bytes
    # - `VolumeIOPSExceeded` - Indicates whether the volume's provisioned
    #   IOPS performance was exceeded in a specified period of time. A value
    #   of `1` means the provisioned IOPS were exceeded; a value of `0`
    #   means they were not. Unit: None
    # - `VolumeThroughputExceeded` - Indicates whether the volume's
    #   provisioned throughput performance was exceeded in a specified
    #   period of time. A value of `1` means the provisioned throughput was
    #   exceeded; a value of `0` means it was not. Unit: None
    # - `VolumeConsumedBytes` - The peak bytes consumed on the volume in a
    #   specified period of time. Unit: Bytes
    member name : (AWS::ComputeOptimizer::EBSMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::EBSMetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::MetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::MetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the effective recommendation preferences for Amazon ECS
  # services.
  class ECSEffectiveRecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the savings estimation mode preference applied for
    # calculating savings opportunity for Amazon ECS services.
    member savings_estimation_mode : AWS::ComputeOptimizer::ECSSavingsEstimationMode, "savingsEstimationMode"

    # The number of days the Amazon ECS service utilization metrics were
    # analyzed.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    define_shape_methods
  end

  # Describes the estimated monthly savings possible for Amazon ECS services
  # by adopting Compute Optimizer recommendations. This is based on Amazon
  # ECS service pricing after applying Savings Plans discounts.
  class ECSEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings for Amazon ECS services.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the savings estimation mode used for calculating savings
  # opportunity for Amazon ECS services.
  class ECSSavingsEstimationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the source for calculating the savings opportunity for
    # Amazon ECS services.
    member source : (AWS::ComputeOptimizer::ECSSavingsEstimationModeSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::ECSSavingsEstimationModeSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSSavingsEstimationModeSource, ECSSavingsEstimationModeSource,
    {PublicPricing, "PublicPricing", ""},
    {CostExplorerRightsizing, "CostExplorerRightsizing", ""},
    {CostOptimizationHub, "CostOptimizationHub", ""},
  )

  # Describes the savings opportunity for Amazon ECS service recommendations
  # after applying Savings Plans discounts.
  #
  # Savings opportunity represents the estimated monthly savings after
  # applying Savings Plans discounts. You can achieve this by implementing a
  # given Compute Optimizer recommendation.
  class ECSSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer’s Amazon ECS service recommendations.
    # This includes any applicable Savings Plans discounts.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute
    # Optimizer’s Amazon ECS service recommendations. This includes any
    # applicable Savings Plans discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::ECSEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceLaunchType, ECSServiceLaunchType,
    {Ec2, "EC2", ""},
    {Fargate, "Fargate", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceMetricName, ECSServiceMetricName,
    {Cpu, "Cpu", ""},
    {Memory, "Memory", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceMetricStatistic, ECSServiceMetricStatistic,
    {Maximum, "Maximum", ""},
    {Average, "Average", ""},
  )

  # Describes the projected metrics of an Amazon ECS service recommendation
  # option.
  #
  # To determine the performance difference between your current Amazon ECS
  # service and the recommended option, compare the metric data of your
  # service against its projected metric data.
  class ECSServiceProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the projected metric.
    #
    # The following metrics are available:
    #
    # - `Cpu` — The percentage of allocated compute units that are
    #   currently in use on the service tasks.
    # - `Memory` — The percentage of memory that's currently in use on the
    #   service tasks.
    member name : (AWS::ComputeOptimizer::ECSServiceMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::ECSServiceMetricName

    # The timestamps of the projected metric.
    member timestamps : ::Array(::Time), "timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The upper bound values for the projected metric.
    member upper_bound_values : ::Array(::Float64), "upperBoundValues", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    # The lower bound values for the projected metric.
    member lower_bound_values : ::Array(::Float64), "lowerBoundValues", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # Describes the projected utilization metrics of an Amazon ECS service
  # recommendation option.
  #
  # To determine the performance difference between your current Amazon ECS
  # service and the recommended option, compare the utilization metric data
  # of your service against its projected utilization metric data.
  class ECSServiceProjectedUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the projected utilization metric.
    #
    # The following utilization metrics are available:
    #
    # - `Cpu` — The percentage of allocated compute units that are
    #   currently in use on the service tasks.
    # - `Memory` — The percentage of memory that's currently in use on the
    #   service tasks.
    member name : (AWS::ComputeOptimizer::ECSServiceMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::ECSServiceMetricName

    # The statistic of the projected utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::ECSServiceMetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::ECSServiceMetricStatistic

    # The lower bound values for the projected utilization metrics.
    member lower_bound_value : ::Float64, "lowerBoundValue", default: 0.0, converter: AWS::JSON::Float64Converter

    # The upper bound values for the projected utilization metrics.
    member upper_bound_value : ::Float64, "upperBoundValue", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes an Amazon ECS service recommendation.
  class ECSServiceRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the current Amazon ECS service.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:ecs:region:aws_account_id:service/cluster-name/service-name`
    member service_arn : ::String, "serviceArn"

    # The Amazon Web Services account ID of the Amazon ECS service.
    member account_id : ::String, "accountId"

    # The configuration of the current Amazon ECS service.
    member current_service_configuration : AWS::ComputeOptimizer::ServiceConfiguration, "currentServiceConfiguration"

    # An array of objects that describe the utilization metrics of the
    # Amazon ECS service.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::ECSServiceUtilizationMetric), "utilizationMetrics"

    # The number of days the Amazon ECS service utilization metrics were
    # analyzed.
    member lookback_period_in_days : ::Float64, "lookbackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # The launch type the Amazon ECS service is using.
    #
    # **Note:**
    #
    # Compute Optimizer only supports the Fargate launch type.
    member launch_type : (AWS::ComputeOptimizer::ECSServiceLaunchType | ::String), "launchType", converter: AWS::ComputeOptimizer::Converters::ECSServiceLaunchType

    # The timestamp of when the Amazon ECS service recommendation was last
    # generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The finding classification of an Amazon ECS service.
    #
    # Findings for Amazon ECS services include:
    #
    # - **`Underprovisioned`** — When Compute Optimizer detects that
    #   there’s not enough memory or CPU, an Amazon ECS service is
    #   considered under-provisioned. An under-provisioned service might
    #   result in poor application performance.
    # - **`Overprovisioned`** — When Compute Optimizer detects that
    #   there’s excessive memory or CPU, an Amazon ECS service is
    #   considered over-provisioned. An over-provisioned service might
    #   result in additional infrastructure costs.
    # - **`Optimized`** — When both the CPU and memory of your Amazon ECS
    #   service meet the performance requirements of your workload, the
    #   service is considered optimized.
    member finding : (AWS::ComputeOptimizer::ECSServiceRecommendationFinding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::ECSServiceRecommendationFinding

    # The reason for the finding classification of an Amazon ECS service.
    #
    # Finding reason codes for Amazon ECS services include:
    #
    # - **`CPUUnderprovisioned`** — The service CPU configuration can be
    #   sized up to enhance the performance of your workload. This is
    #   identified by analyzing the `CPUUtilization` metric of the current
    #   service during the look-back period.
    # - **`CPUOverprovisioned`** — The service CPU configuration can be
    #   sized down while still meeting the performance requirements of your
    #   workload. This is identified by analyzing the `CPUUtilization`
    #   metric of the current service during the look-back period.
    # - **`MemoryUnderprovisioned`** — The service memory configuration
    #   can be sized up to enhance the performance of your workload. This is
    #   identified by analyzing the `MemoryUtilization` metric of the
    #   current service during the look-back period.
    # - **`MemoryOverprovisioned`** — The service memory configuration can
    #   be sized down while still meeting the performance requirements of
    #   your workload. This is identified by analyzing the
    #   `MemoryUtilization` metric of the current service during the
    #   look-back period.
    member finding_reason_codes : ::Array((AWS::ComputeOptimizer::ECSServiceRecommendationFindingReasonCode | ::String)), "findingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ECSServiceRecommendationFindingReasonCode)

    # An array of objects that describe the recommendation options for the
    # Amazon ECS service.
    member service_recommendation_options : ::Array(AWS::ComputeOptimizer::ECSServiceRecommendationOption), "serviceRecommendationOptions"

    # The risk of the current Amazon ECS service not meeting the performance
    # needs of its workloads. The higher the risk, the more likely the
    # current service can't meet the performance requirements of its
    # workload.
    member current_performance_risk : (AWS::ComputeOptimizer::CurrentPerformanceRisk | ::String), "currentPerformanceRisk", converter: AWS::ComputeOptimizer::Converters::CurrentPerformanceRisk

    # Describes the effective recommendation preferences for Amazon ECS
    # services.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::ECSEffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # A list of tags assigned to your Amazon ECS service recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of Amazon ECS
  # service recommendations. Use this filter with the
  # GetECSServiceRecommendations action.
  class ECSServiceRecommendationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification.
    #
    # Specify `FindingReasonCode` to return recommendations with a specific
    # finding reason code.
    #
    # You can filter your Amazon ECS service recommendations by `tag:key`
    # and `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # Amazon ECS service recommendations. Use the tag key in the filter name
    # and the tag value as the filter value. For example, to find all Amazon
    # ECS service recommendations that have a tag with the key of `Owner`
    # and the value of `TeamA`, specify `tag:Owner` for the filter name and
    # `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your Amazon ECS service
    # recommendations. Use this filter to find all of your Amazon ECS
    # service recommendations that have a tag with a specific key. This
    # doesn’t consider the tag value. For example, you can find your
    # Amazon ECS service recommendations with a tag key value of `Owner` or
    # without any tag keys assigned.
    member name : (AWS::ComputeOptimizer::ECSServiceRecommendationFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::ECSServiceRecommendationFilterName

    # The value of the filter.
    #
    # The valid values for this parameter are as follows:
    #
    # - If you specify the `name` parameter as `Finding`, specify
    #   `Optimized`, `Underprovisioned`, or `Overprovisioned`.
    # - If you specify the `name` parameter as `FindingReasonCode`, specify
    #   `CPUUnderprovisioned`, `CPUOverprovisioned`,
    #   `MemoryUnderprovisioned`, or `MemoryOverprovisioned`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceRecommendationFilterName, ECSServiceRecommendationFilterName,
    {Finding, "Finding", ""},
    {FindingReasonCode, "FindingReasonCode", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceRecommendationFinding, ECSServiceRecommendationFinding,
    {Optimized, "Optimized", ""},
    {UnderProvisioned, "Underprovisioned", ""},
    {OverProvisioned, "Overprovisioned", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ECSServiceRecommendationFindingReasonCode, ECSServiceRecommendationFindingReasonCode,
    {MemoryOverProvisioned, "MemoryOverprovisioned", ""},
    {MemoryUnderProvisioned, "MemoryUnderprovisioned", ""},
    {CpuOverProvisioned, "CPUOverprovisioned", ""},
    {CpuUnderProvisioned, "CPUUnderprovisioned", ""},
  )

  # Describes the recommendation options for an Amazon ECS service.
  class ECSServiceRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The memory size of the Amazon ECS service recommendation option.
    member memory : ::Int32, "memory"

    # The CPU size of the Amazon ECS service recommendation option.
    member cpu : ::Int32, "cpu"

    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # Describes the savings opportunity for Amazon ECS service
    # recommendations or for the recommendation option.
    #
    # Savings opportunity represents the estimated monthly savings after
    # applying Savings Plans discounts. You can achieve this by implementing
    # a given Compute Optimizer recommendation.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::ECSSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    # An array of objects that describe the projected utilization metrics of
    # the Amazon ECS service recommendation option.
    member projected_utilization_metrics : ::Array(AWS::ComputeOptimizer::ECSServiceProjectedUtilizationMetric), "projectedUtilizationMetrics"

    # The CPU and memory size recommendations for the containers within the
    # task of your Amazon ECS service.
    member container_recommendations : ::Array(AWS::ComputeOptimizer::ContainerRecommendation), "containerRecommendations"

    define_shape_methods
  end

  # Describes the projected metrics of an Amazon ECS service recommendation
  # option.
  #
  # To determine the performance difference between your current Amazon ECS
  # service and the recommended option, compare the metric data of your
  # service against its projected metric data.
  class ECSServiceRecommendedOptionProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The recommended CPU size for the Amazon ECS service.
    member recommended_cpu_units : ::Int32, "recommendedCpuUnits", default: 0

    # The recommended memory size for the Amazon ECS service.
    member recommended_memory_size : ::Int32, "recommendedMemorySize", default: 0

    # An array of objects that describe the projected metric.
    member projected_metrics : ::Array(AWS::ComputeOptimizer::ECSServiceProjectedMetric), "projectedMetrics"

    define_shape_methods
  end

  # Describes the utilization metric of an Amazon ECS service.
  #
  # To determine the performance difference between your current Amazon ECS
  # service and the recommended option, compare the utilization metric data
  # of your service against its projected utilization metric data.
  class ECSServiceUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    #
    # The following utilization metrics are available:
    #
    # - `Cpu` — The amount of CPU capacity that's used in the service.
    # - `Memory` — The amount of memory that's used in the service.
    member name : (AWS::ComputeOptimizer::ECSServiceMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::ECSServiceMetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::ECSServiceMetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::ECSServiceMetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the effective preferred resources that Compute Optimizer
  # considers as rightsizing recommendation candidates.
  #
  # **Note:**
  #
  # Compute Optimizer only supports Amazon EC2 instance types.
  class EffectivePreferredResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the preferred resource list.
    member name : (AWS::ComputeOptimizer::PreferredResourceName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::PreferredResourceName

    # The list of preferred resource values that you want considered as
    # rightsizing recommendation candidates.
    member include_list : ::Array(::String), "includeList"

    # The expanded version of your preferred resource's include list.
    member effective_include_list : ::Array(::String), "effectiveIncludeList"

    # The list of preferred resources values that you want excluded from
    # rightsizing recommendation candidates.
    member exclude_list : ::Array(::String), "excludeList"

    define_shape_methods
  end

  # Describes the effective recommendation preferences for a resource.
  class EffectiveRecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the CPU vendor and architecture for an instance or Auto
    # Scaling group recommendations.
    #
    # For example, when you specify `AWS_ARM64` with:
    #
    # - A GetEC2InstanceRecommendations or
    #   GetAutoScalingGroupRecommendations request, Compute Optimizer
    #   returns recommendations that consist of Graviton instance types
    #   only.
    # - A GetEC2RecommendationProjectedMetrics request, Compute Optimizer
    #   returns projected utilization metrics for Graviton instance type
    #   recommendations only.
    # - A ExportEC2InstanceRecommendations or
    #   ExportAutoScalingGroupRecommendations request, Compute Optimizer
    #   exports recommendations that consist of Graviton instance types
    #   only.
    member cpu_vendor_architectures : ::Array((AWS::ComputeOptimizer::CpuVendorArchitecture | ::String)), "cpuVendorArchitectures", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::CpuVendorArchitecture)

    # Describes the activation status of the enhanced infrastructure metrics
    # preference.
    #
    # A status of `Active` confirms that the preference is applied in the
    # latest recommendation refresh, and a status of `Inactive` confirms
    # that it's not yet applied to recommendations.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member enhanced_infrastructure_metrics : (AWS::ComputeOptimizer::EnhancedInfrastructureMetrics | ::String), "enhancedInfrastructureMetrics", converter: AWS::ComputeOptimizer::Converters::EnhancedInfrastructureMetrics

    # Describes the activation status of the inferred workload types
    # preference.
    #
    # A status of `Active` confirms that the preference is applied in the
    # latest recommendation refresh. A status of `Inactive` confirms that
    # it's not yet applied to recommendations.
    member inferred_workload_types : (AWS::ComputeOptimizer::InferredWorkloadTypesPreference | ::String), "inferredWorkloadTypes", converter: AWS::ComputeOptimizer::Converters::InferredWorkloadTypesPreference

    # An object that describes the external metrics recommendation
    # preference.
    #
    # If the preference is applied in the latest recommendation refresh, an
    # object with a valid `source` value appears in the response. If the
    # preference isn't applied to the recommendations already, then this
    # object doesn't appear in the response.
    member external_metrics_preference : AWS::ComputeOptimizer::ExternalMetricsPreference, "externalMetricsPreference"

    # The number of days the utilization metrics of the Amazon Web Services
    # resource are analyzed.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    # The resource’s CPU and memory utilization preferences, such as
    # threshold and headroom, that are used to generate rightsizing
    # recommendations.
    #
    # **Note:**
    #
    # This preference is only available for the Amazon EC2 instance resource
    # type.
    member utilization_preferences : ::Array(AWS::ComputeOptimizer::UtilizationPreference), "utilizationPreferences"

    # The resource type values that are considered as candidates when
    # generating rightsizing recommendations.
    member preferred_resources : ::Array(AWS::ComputeOptimizer::EffectivePreferredResource), "preferredResources"

    # Describes the savings estimation mode applied for calculating savings
    # opportunity for a resource.
    member savings_estimation_mode : AWS::ComputeOptimizer::InstanceSavingsEstimationMode, "savingsEstimationMode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EnhancedInfrastructureMetrics, EnhancedInfrastructureMetrics,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  # Describes a filter that returns a more specific list of account
  # enrollment statuses. Use this filter with the
  # GetEnrollmentStatusesForOrganization action.
  class EnrollmentFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Status` to return accounts with a specific enrollment status
    # (for example, `Active`).
    member name : (AWS::ComputeOptimizer::EnrollmentFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::EnrollmentFilterName

    # The value of the filter.
    #
    # The valid values are `Active`, `Inactive`, `Pending`, and `Failed`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::EnrollmentFilterName, EnrollmentFilterName,
    {Status, "Status", ""},
  )

  # Describes the estimated monthly savings amount possible, based on
  # On-Demand instance pricing, by adopting Compute Optimizer
  # recommendations for a given resource.
  #
  # For more information, see [Estimated monthly savings and savings
  # opportunities](https://docs.aws.amazon.com/compute-optimizer/latest/ug/view-ec2-recommendations.html#ec2-savings-calculation)
  # in the *Compute Optimizer User Guide*.
  class EstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class ExportAutoScalingGroupRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the Amazon Web Services accounts for which to export Auto
    # Scaling group recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to export
    # recommendations.
    #
    # This parameter cannot be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the include member accounts parameter, is omitted.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of Auto Scaling group recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::Filter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableAutoScalingGroupField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableAutoScalingGroupField)

    # **Required.**
    # An object to specify the destination Amazon Simple Storage Service
    # (Amazon S3) bucket name and key prefix for the export job.
    #
    # You must create the destination Amazon S3 bucket for your
    # recommendations export before you create the export job. Compute
    # Optimizer does not create the S3 bucket for you. After you create the
    # S3 bucket, ensure that it has the required permissions policy to allow
    # Compute Optimizer to write the export file to it. If you plan to
    # specify an object prefix when you create the export job, you must
    # include the object prefix in the policy that you add to the S3 bucket.
    # For more information, see [Amazon S3 Bucket Policy for Compute
    # Optimizer](https://docs.aws.amazon.com/compute-optimizer/latest/ug/create-s3-bucket-policy-for-compute-optimizer.html)
    # in the *Compute Optimizer User Guide*.
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The only export file format currently supported is `Csv`.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # Indicates whether to include recommendations for resources in all
    # member accounts of the organization if your account is the management
    # account of an organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # Recommendations for member accounts of the organization are not
    # included in the export file if this parameter is omitted.
    #
    # This parameter cannot be specified together with the account IDs
    # parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the account IDs parameter, is omitted.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    # An object to specify the preferences for the Auto Scaling group
    # recommendations to export.
    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class ExportAutoScalingGroupRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # Use the DescribeRecommendationExportJobs action, and specify the job
    # ID to view the status of an export job.
    member job_id : ::String, "jobId"

    # An object that describes the destination Amazon S3 bucket of a
    # recommendations export file.
    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  # Describes the destination of the recommendations export and metadata
  # files.
  class ExportDestination
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the destination Amazon Simple Storage Service
    # (Amazon S3) bucket name and object keys of a recommendations export
    # file, and its associated metadata file.
    member s3 : AWS::ComputeOptimizer::S3Destination, "s3"

    define_shape_methods
  end

  class ExportEBSVolumeRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the Amazon Web Services accounts for which to export Amazon
    # EBS volume recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to export
    # recommendations.
    #
    # This parameter cannot be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the include member accounts parameter, is omitted.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of Amazon EBS volume recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::EBSFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableVolumeField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableVolumeField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The only export file format currently supported is `Csv`.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # Indicates whether to include recommendations for resources in all
    # member accounts of the organization if your account is the management
    # account of an organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # Recommendations for member accounts of the organization are not
    # included in the export file if this parameter is omitted.
    #
    # This parameter cannot be specified together with the account IDs
    # parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the account IDs parameter, is omitted.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class ExportEBSVolumeRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # Use the DescribeRecommendationExportJobs action, and specify the job
    # ID to view the status of an export job.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportEC2InstanceRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the Amazon Web Services accounts for which to export
    # instance recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to export
    # recommendations.
    #
    # This parameter cannot be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the include member accounts parameter, is omitted.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of instance recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::Filter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableInstanceField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableInstanceField)

    # **Required.**
    # An object to specify the destination Amazon Simple Storage Service
    # (Amazon S3) bucket name and key prefix for the export job.
    #
    # You must create the destination Amazon S3 bucket for your
    # recommendations export before you create the export job. Compute
    # Optimizer does not create the S3 bucket for you. After you create the
    # S3 bucket, ensure that it has the required permissions policy to allow
    # Compute Optimizer to write the export file to it. If you plan to
    # specify an object prefix when you create the export job, you must
    # include the object prefix in the policy that you add to the S3 bucket.
    # For more information, see [Amazon S3 Bucket Policy for Compute
    # Optimizer](https://docs.aws.amazon.com/compute-optimizer/latest/ug/create-s3-bucket-policy-for-compute-optimizer.html)
    # in the *Compute Optimizer User Guide*.
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The only export file format currently supported is `Csv`.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # Indicates whether to include recommendations for resources in all
    # member accounts of the organization if your account is the management
    # account of an organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # Recommendations for member accounts of the organization are not
    # included in the export file if this parameter is omitted.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the account IDs parameter, is omitted.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    # An object to specify the preferences for the Amazon EC2 instance
    # recommendations to export.
    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class ExportEC2InstanceRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # Use the DescribeRecommendationExportJobs action, and specify the job
    # ID to view the status of an export job.
    member job_id : ::String, "jobId"

    # An object that describes the destination Amazon S3 bucket of a
    # recommendations export file.
    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportECSServiceRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account IDs for the export Amazon ECS service
    # recommendations.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to specify the
    # member account you want to export recommendations to.
    #
    # This parameter can't be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # If this parameter or the include member accounts parameter is omitted,
    # the recommendations for member accounts aren't included in the export.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of Amazon ECS service recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::ECSServiceRecommendationFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableECSServiceField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableECSServiceField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The CSV file is the only export file format currently supported.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # If your account is the management account or the delegated
    # administrator of an organization, this parameter indicates whether to
    # include recommendations for resources in all member accounts of the
    # organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # If this parameter is omitted, recommendations for member accounts of
    # the organization aren't included in the export file.
    #
    # If this parameter or the account ID parameter is omitted,
    # recommendations for member accounts aren't included in the export.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class ExportECSServiceRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # To view the status of an export job, use the
    # DescribeRecommendationExportJobs action and specify the job ID.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportIdleRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account IDs for the export idle resource
    # recommendations.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to specify the
    # member account you want to export recommendations to.
    #
    # This parameter can't be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # If this parameter or the include member accounts parameter is omitted,
    # the recommendations for member accounts aren't included in the export.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of idle resource recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::IdleRecommendationFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableIdleField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableIdleField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file. The CSV file is the only export file
    # format currently supported.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # If your account is the management account or the delegated
    # administrator of an organization, this parameter indicates whether to
    # include recommendations for resources in all member accounts of the
    # organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # If this parameter is omitted, recommendations for member accounts of
    # the organization aren't included in the export file.
    #
    # If this parameter or the account ID parameter is omitted,
    # recommendations for member accounts aren't included in the export.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class ExportIdleRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # To view the status of an export job, use the
    # DescribeRecommendationExportJobs action and specify the job ID.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportLambdaFunctionRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the Amazon Web Services accounts for which to export Lambda
    # function recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to export
    # recommendations.
    #
    # This parameter cannot be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the include member accounts parameter, is omitted.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of Lambda function recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::LambdaFunctionRecommendationFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableLambdaFunctionField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableLambdaFunctionField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The only export file format currently supported is `Csv`.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # Indicates whether to include recommendations for resources in all
    # member accounts of the organization if your account is the management
    # account of an organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # Recommendations for member accounts of the organization are not
    # included in the export file if this parameter is omitted.
    #
    # This parameter cannot be specified together with the account IDs
    # parameter. The parameters are mutually exclusive.
    #
    # Recommendations for member accounts are not included in the export if
    # this parameter, or the account IDs parameter, is omitted.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class ExportLambdaFunctionRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # Use the DescribeRecommendationExportJobs action, and specify the job
    # ID to view the status of an export job.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportLicenseRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The IDs of the Amazon Web Services accounts for which to export
    # license recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to export
    # recommendations.
    #
    # This parameter can't be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # If this parameter is omitted, recommendations for member accounts
    # aren't included in the export.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of license recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::LicenseRecommendationFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableLicenseField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableLicenseField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # A CSV file is the only export format currently supported.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # Indicates whether to include recommendations for resources in all
    # member accounts of the organization if your account is the management
    # account of an organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # If this parameter is omitted, recommendations for member accounts of
    # the organization aren't included in the export file .
    #
    # This parameter cannot be specified together with the account IDs
    # parameter. The parameters are mutually exclusive.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class ExportLicenseRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # To view the status of an export job, use the
    # DescribeRecommendationExportJobs action and specify the job ID.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  class ExportRDSDatabaseRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Web Services account IDs for the export Amazon Aurora and
    # RDS database recommendations.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to specify the
    # member account you want to export recommendations to.
    #
    # This parameter can't be specified together with the include member
    # accounts parameter. The parameters are mutually exclusive.
    #
    # If this parameter or the include member accounts parameter is omitted,
    # the recommendations for member accounts aren't included in the export.
    #
    # You can specify multiple account IDs per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that exports a more specific
    # set of Amazon Aurora and RDS recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::RDSDBRecommendationFilter), "filters"

    # The recommendations data to include in the export file. For more
    # information about the fields that can be exported, see [Exported
    # files](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html#exported-files)
    # in the *Compute Optimizer User Guide*.
    member fields_to_export : ::Array((AWS::ComputeOptimizer::ExportableRDSDBField | ::String)), "fieldsToExport", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::ExportableRDSDBField)

    # **Required.**
    member s3_destination_config : AWS::ComputeOptimizer::S3DestinationConfig, "s3DestinationConfig", required: true

    # The format of the export file.
    #
    # The CSV file is the only export file format currently supported.
    member file_format : (AWS::ComputeOptimizer::FileFormat | ::String), "fileFormat", converter: AWS::ComputeOptimizer::Converters::FileFormat

    # If your account is the management account or the delegated
    # administrator of an organization, this parameter indicates whether to
    # include recommendations for resources in all member accounts of the
    # organization.
    #
    # The member accounts must also be opted in to Compute Optimizer, and
    # trusted access for Compute Optimizer must be enabled in the
    # organization account. For more information, see [Compute Optimizer and
    # Amazon Web Services Organizations trusted
    # access](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html#trusted-service-access)
    # in the *Compute Optimizer User Guide*.
    #
    # If this parameter is omitted, recommendations for member accounts of
    # the organization aren't included in the export file.
    #
    # If this parameter or the account ID parameter is omitted,
    # recommendations for member accounts aren't included in the export.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class ExportRDSDatabaseRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    #
    # To view the status of an export job, use the
    # DescribeRecommendationExportJobs action and specify the job ID.
    member job_id : ::String, "jobId"

    member s3_destination : AWS::ComputeOptimizer::S3Destination, "s3Destination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableAutoScalingGroupField, ExportableAutoScalingGroupField,
    {AccountId, "AccountId", ""},
    {AutoScalingGroupArn, "AutoScalingGroupArn", ""},
    {AutoScalingGroupName, "AutoScalingGroupName", ""},
    {Finding, "Finding", ""},
    {UtilizationMetricsCpuMaximum, "UtilizationMetricsCpuMaximum", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {UtilizationMetricsEbsReadOpsPerSecondMaximum, "UtilizationMetricsEbsReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsEbsWriteOpsPerSecondMaximum, "UtilizationMetricsEbsWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsEbsReadBytesPerSecondMaximum, "UtilizationMetricsEbsReadBytesPerSecondMaximum", ""},
    {UtilizationMetricsEbsWriteBytesPerSecondMaximum, "UtilizationMetricsEbsWriteBytesPerSecondMaximum", ""},
    {UtilizationMetricsDiskReadOpsPerSecondMaximum, "UtilizationMetricsDiskReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsDiskWriteOpsPerSecondMaximum, "UtilizationMetricsDiskWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsDiskReadBytesPerSecondMaximum, "UtilizationMetricsDiskReadBytesPerSecondMaximum", ""},
    {UtilizationMetricsDiskWriteBytesPerSecondMaximum, "UtilizationMetricsDiskWriteBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkInBytesPerSecondMaximum, "UtilizationMetricsNetworkInBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkOutBytesPerSecondMaximum, "UtilizationMetricsNetworkOutBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkPacketsInPerSecondMaximum, "UtilizationMetricsNetworkPacketsInPerSecondMaximum", ""},
    {UtilizationMetricsNetworkPacketsOutPerSecondMaximum, "UtilizationMetricsNetworkPacketsOutPerSecondMaximum", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {CurrentConfigurationInstanceType, "CurrentConfigurationInstanceType", ""},
    {CurrentConfigurationDesiredCapacity, "CurrentConfigurationDesiredCapacity", ""},
    {CurrentConfigurationMinSize, "CurrentConfigurationMinSize", ""},
    {CurrentConfigurationMaxSize, "CurrentConfigurationMaxSize", ""},
    {CurrentConfigurationAllocationStrategy, "CurrentConfigurationAllocationStrategy", ""},
    {CurrentConfigurationMixedInstanceTypes, "CurrentConfigurationMixedInstanceTypes", ""},
    {CurrentConfigurationType, "CurrentConfigurationType", ""},
    {CurrentOnDemandPrice, "CurrentOnDemandPrice", ""},
    {CurrentStandardOneYearNoUpfrontReservedPrice, "CurrentStandardOneYearNoUpfrontReservedPrice", ""},
    {CurrentStandardThreeYearNoUpfrontReservedPrice, "CurrentStandardThreeYearNoUpfrontReservedPrice", ""},
    {CurrentVcpus, "CurrentVCpus", ""},
    {CurrentMemory, "CurrentMemory", ""},
    {CurrentStorage, "CurrentStorage", ""},
    {CurrentNetwork, "CurrentNetwork", ""},
    {RecommendationOptionsConfigurationInstanceType, "RecommendationOptionsConfigurationInstanceType", ""},
    {RecommendationOptionsConfigurationDesiredCapacity, "RecommendationOptionsConfigurationDesiredCapacity", ""},
    {RecommendationOptionsConfigurationMinSize, "RecommendationOptionsConfigurationMinSize", ""},
    {RecommendationOptionsConfigurationMaxSize, "RecommendationOptionsConfigurationMaxSize", ""},
    {RecommendationOptionsConfigurationEstimatedInstanceHourReductionPercentage, "RecommendationOptionsConfigurationEstimatedInstanceHourReductionPercentage", ""},
    {RecommendationOptionsConfigurationAllocationStrategy, "RecommendationOptionsConfigurationAllocationStrategy", ""},
    {RecommendationOptionsConfigurationMixedInstanceTypes, "RecommendationOptionsConfigurationMixedInstanceTypes", ""},
    {RecommendationOptionsConfigurationType, "RecommendationOptionsConfigurationType", ""},
    {RecommendationOptionsProjectedUtilizationMetricsCpuMaximum, "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum, "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum", ""},
    {RecommendationOptionsPerformanceRisk, "RecommendationOptionsPerformanceRisk", ""},
    {RecommendationOptionsOnDemandPrice, "RecommendationOptionsOnDemandPrice", ""},
    {RecommendationOptionsStandardOneYearNoUpfrontReservedPrice, "RecommendationOptionsStandardOneYearNoUpfrontReservedPrice", ""},
    {RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice, "RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice", ""},
    {RecommendationOptionsVcpus, "RecommendationOptionsVcpus", ""},
    {RecommendationOptionsMemory, "RecommendationOptionsMemory", ""},
    {RecommendationOptionsStorage, "RecommendationOptionsStorage", ""},
    {RecommendationOptionsNetwork, "RecommendationOptionsNetwork", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {CurrentPerformanceRisk, "CurrentPerformanceRisk", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {EffectiveRecommendationPreferencesCpuVendorArchitectures, "EffectiveRecommendationPreferencesCpuVendorArchitectures", ""},
    {EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics, "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics", ""},
    {EffectiveRecommendationPreferencesInferredWorkloadTypes, "EffectiveRecommendationPreferencesInferredWorkloadTypes", ""},
    {EffectiveRecommendationPreferencesPreferredResources, "EffectiveRecommendationPreferencesPreferredResources", ""},
    {EffectiveRecommendationPreferencesLookbackPeriod, "EffectiveRecommendationPreferencesLookBackPeriod", ""},
    {InferredWorkloadTypes, "InferredWorkloadTypes", ""},
    {RecommendationOptionsMigrationEffort, "RecommendationOptionsMigrationEffort", ""},
    {CurrentInstanceGpuInfo, "CurrentInstanceGpuInfo", ""},
    {RecommendationOptionsInstanceGpuInfo, "RecommendationOptionsInstanceGpuInfo", ""},
    {UtilizationMetricsGpuPercentageMaximum, "UtilizationMetricsGpuPercentageMaximum", ""},
    {UtilizationMetricsGpuMemoryPercentageMaximum, "UtilizationMetricsGpuMemoryPercentageMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsGpuMaximum, "RecommendationOptionsProjectedUtilizationMetricsGpuPercentageMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsGpuMemoryMaximum, "RecommendationOptionsProjectedUtilizationMetricsGpuMemoryPercentageMaximum", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableECSServiceField, ExportableECSServiceField,
    {AccountId, "AccountId", ""},
    {ServiceArn, "ServiceArn", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {LaunchType, "LaunchType", ""},
    {CurrentPerformanceRisk, "CurrentPerformanceRisk", ""},
    {CurrentServiceConfigurationMemory, "CurrentServiceConfigurationMemory", ""},
    {CurrentServiceConfigurationCpu, "CurrentServiceConfigurationCpu", ""},
    {CurrentServiceConfigurationTaskDefinitionArn, "CurrentServiceConfigurationTaskDefinitionArn", ""},
    {CurrentServiceConfigurationAutoScalingConfiguration, "CurrentServiceConfigurationAutoScalingConfiguration", ""},
    {CurrentServiceContainerConfigurations, "CurrentServiceContainerConfigurations", ""},
    {UtilizationMetricsCpuMaximum, "UtilizationMetricsCpuMaximum", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {Finding, "Finding", ""},
    {FindingReasonCodes, "FindingReasonCodes", ""},
    {RecommendationOptionsMemory, "RecommendationOptionsMemory", ""},
    {RecommendationOptionsCpu, "RecommendationOptionsCpu", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {RecommendationOptionsContainerRecommendations, "RecommendationOptionsContainerRecommendations", ""},
    {RecommendationOptionsProjectedUtilizationMetricsCpuMaximum, "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum, "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum", ""},
    {Tags, "Tags", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
    {EffectiveRecommendationPreferencesLookbackPeriod, "EffectiveRecommendationPreferencesLookBackPeriod", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableIdleField, ExportableIdleField,
    {AccountId, "AccountId", ""},
    {ResourceArn, "ResourceArn", ""},
    {ResourceId, "ResourceId", ""},
    {ResourceType, "ResourceType", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {SavingsOpportunity, "SavingsOpportunity", ""},
    {SavingsOpportunityAfterDiscount, "SavingsOpportunityAfterDiscount", ""},
    {UtilizationMetricsCpuMaximum, "UtilizationMetricsCpuMaximum", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {UtilizationMetricsNetworkOutBytesPerSecondMaximum, "UtilizationMetricsNetworkOutBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkInBytesPerSecondMaximum, "UtilizationMetricsNetworkInBytesPerSecondMaximum", ""},
    {UtilizationMetricsDatabaseConnectionsMaximum, "UtilizationMetricsDatabaseConnectionsMaximum", ""},
    {UtilizationMetricsEbsVolumeReadIopsMaximum, "UtilizationMetricsEBSVolumeReadIOPSMaximum", ""},
    {UtilizationMetricsEbsVolumeWriteIopsMaximum, "UtilizationMetricsEBSVolumeWriteIOPSMaximum", ""},
    {UtilizationMetricsVolumeReadOpsPerSecondMaximum, "UtilizationMetricsVolumeReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsVolumeWriteOpsPerSecondMaximum, "UtilizationMetricsVolumeWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsActiveConnectionCountMaximum, "UtilizationMetricsActiveConnectionCountMaximum", ""},
    {UtilizationMetricsPacketsInFromSourceMaximum, "UtilizationMetricsPacketsInFromSourceMaximum", ""},
    {UtilizationMetricsPacketsInFromDestinationMaximum, "UtilizationMetricsPacketsInFromDestinationMaximum", ""},
    {UtilizationMetricsConsumedReadCapacityUnitsSum, "UtilizationMetricsConsumedReadCapacityUnitsSum", ""},
    {UtilizationMetricsConsumedWriteCapacityUnitsSum, "UtilizationMetricsConsumedWriteCapacityUnitsSum", ""},
    {UtilizationMetricsNewConnectionsSum, "UtilizationMetricsNewConnectionsSum", ""},
    {UtilizationMetricsEngineCpuUtilizationMaximum, "UtilizationMetricsEngineCPUUtilizationMaximum", ""},
    {UtilizationMetricsCacheHitsSum, "UtilizationMetricsCacheHitsSum", ""},
    {UtilizationMetricsCacheMissesSum, "UtilizationMetricsCacheMissesSum", ""},
    {UtilizationMetricsKeyspaceHitsSum, "UtilizationMetricsKeyspaceHitsSum", ""},
    {UtilizationMetricsKeyspaceMissesSum, "UtilizationMetricsKeyspaceMissesSum", ""},
    {UtilizationMetricsIsIdleMinimum, "UtilizationMetricsIsIdleMinimum", ""},
    {UtilizationMetricsUserConnectedSum, "UtilizationMetricsUserConnectedSum", ""},
    {UtilizationMetricsInvocationsSum, "UtilizationMetricsInvocationsSum", ""},
    {UtilizationMetricsGetTypeCmdsSum, "UtilizationMetricsGetTypeCmdsSum", ""},
    {UtilizationMetricsSetTypeCmdsSum, "UtilizationMetricsSetTypeCmdsSum", ""},
    {UtilizationMetricsElastiCacheProcessingUnitsSum, "UtilizationMetricsElastiCacheProcessingUnitsSum", ""},
    {UtilizationMetricsCurrConnectionsSum, "UtilizationMetricsCurrConnectionsSum", ""},
    {UtilizationMetricsDatabaseConnectionsSum, "UtilizationMetricsDatabaseConnectionsSum", ""},
    {Finding, "Finding", ""},
    {FindingDescription, "FindingDescription", ""},
    {Tags, "Tags", ""},
    {UtilizationMetricsVolumeConsumedBytesMaximum, "UtilizationMetricsVolumeConsumedBytesMaximum", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableInstanceField, ExportableInstanceField,
    {AccountId, "AccountId", ""},
    {InstanceArn, "InstanceArn", ""},
    {InstanceName, "InstanceName", ""},
    {Finding, "Finding", ""},
    {FindingReasonCodes, "FindingReasonCodes", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {CurrentInstanceType, "CurrentInstanceType", ""},
    {UtilizationMetricsCpuMaximum, "UtilizationMetricsCpuMaximum", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {UtilizationMetricsEbsReadOpsPerSecondMaximum, "UtilizationMetricsEbsReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsEbsWriteOpsPerSecondMaximum, "UtilizationMetricsEbsWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsEbsReadBytesPerSecondMaximum, "UtilizationMetricsEbsReadBytesPerSecondMaximum", ""},
    {UtilizationMetricsEbsWriteBytesPerSecondMaximum, "UtilizationMetricsEbsWriteBytesPerSecondMaximum", ""},
    {UtilizationMetricsDiskReadOpsPerSecondMaximum, "UtilizationMetricsDiskReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsDiskWriteOpsPerSecondMaximum, "UtilizationMetricsDiskWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsDiskReadBytesPerSecondMaximum, "UtilizationMetricsDiskReadBytesPerSecondMaximum", ""},
    {UtilizationMetricsDiskWriteBytesPerSecondMaximum, "UtilizationMetricsDiskWriteBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkInBytesPerSecondMaximum, "UtilizationMetricsNetworkInBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkOutBytesPerSecondMaximum, "UtilizationMetricsNetworkOutBytesPerSecondMaximum", ""},
    {UtilizationMetricsNetworkPacketsInPerSecondMaximum, "UtilizationMetricsNetworkPacketsInPerSecondMaximum", ""},
    {UtilizationMetricsNetworkPacketsOutPerSecondMaximum, "UtilizationMetricsNetworkPacketsOutPerSecondMaximum", ""},
    {CurrentOnDemandPrice, "CurrentOnDemandPrice", ""},
    {CurrentStandardOneYearNoUpfrontReservedPrice, "CurrentStandardOneYearNoUpfrontReservedPrice", ""},
    {CurrentStandardThreeYearNoUpfrontReservedPrice, "CurrentStandardThreeYearNoUpfrontReservedPrice", ""},
    {CurrentVcpus, "CurrentVCpus", ""},
    {CurrentMemory, "CurrentMemory", ""},
    {CurrentStorage, "CurrentStorage", ""},
    {CurrentNetwork, "CurrentNetwork", ""},
    {RecommendationOptionsInstanceType, "RecommendationOptionsInstanceType", ""},
    {RecommendationOptionsProjectedUtilizationMetricsCpuMaximum, "RecommendationOptionsProjectedUtilizationMetricsCpuMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum, "RecommendationOptionsProjectedUtilizationMetricsMemoryMaximum", ""},
    {RecommendationOptionsPlatformDifferences, "RecommendationOptionsPlatformDifferences", ""},
    {RecommendationOptionsPerformanceRisk, "RecommendationOptionsPerformanceRisk", ""},
    {RecommendationOptionsVcpus, "RecommendationOptionsVcpus", ""},
    {RecommendationOptionsMemory, "RecommendationOptionsMemory", ""},
    {RecommendationOptionsStorage, "RecommendationOptionsStorage", ""},
    {RecommendationOptionsNetwork, "RecommendationOptionsNetwork", ""},
    {RecommendationOptionsOnDemandPrice, "RecommendationOptionsOnDemandPrice", ""},
    {RecommendationOptionsStandardOneYearNoUpfrontReservedPrice, "RecommendationOptionsStandardOneYearNoUpfrontReservedPrice", ""},
    {RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice, "RecommendationOptionsStandardThreeYearNoUpfrontReservedPrice", ""},
    {RecommendationsSourcesRecommendationSourceArn, "RecommendationsSourcesRecommendationSourceArn", ""},
    {RecommendationsSourcesRecommendationSourceType, "RecommendationsSourcesRecommendationSourceType", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {CurrentPerformanceRisk, "CurrentPerformanceRisk", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {EffectiveRecommendationPreferencesCpuVendorArchitectures, "EffectiveRecommendationPreferencesCpuVendorArchitectures", ""},
    {EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics, "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics", ""},
    {EffectiveRecommendationPreferencesInferredWorkloadTypes, "EffectiveRecommendationPreferencesInferredWorkloadTypes", ""},
    {InferredWorkloadTypes, "InferredWorkloadTypes", ""},
    {RecommendationOptionsMigrationEffort, "RecommendationOptionsMigrationEffort", ""},
    {EffectiveRecommendationPreferencesExternalMetricsSource, "EffectiveRecommendationPreferencesExternalMetricsSource", ""},
    {Tags, "Tags", ""},
    {InstanceState, "InstanceState", ""},
    {ExternalMetricStatusCode, "ExternalMetricStatusCode", ""},
    {ExternalMetricStatusReason, "ExternalMetricStatusReason", ""},
    {CurrentInstanceGpuInfo, "CurrentInstanceGpuInfo", ""},
    {RecommendationOptionsInstanceGpuInfo, "RecommendationOptionsInstanceGpuInfo", ""},
    {UtilizationMetricsGpuPercentageMaximum, "UtilizationMetricsGpuPercentageMaximum", ""},
    {UtilizationMetricsGpuMemoryPercentageMaximum, "UtilizationMetricsGpuMemoryPercentageMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsGpuPercentageMaximum, "RecommendationOptionsProjectedUtilizationMetricsGpuPercentageMaximum", ""},
    {RecommendationOptionsProjectedUtilizationMetricsGpuMemoryPercentageMaximum, "RecommendationOptionsProjectedUtilizationMetricsGpuMemoryPercentageMaximum", ""},
    {Idle, "Idle", ""},
    {EffectiveRecommendationPreferencesPreferredResources, "EffectiveRecommendationPreferencesPreferredResources", ""},
    {EffectiveRecommendationPreferencesLookbackPeriod, "EffectiveRecommendationPreferencesLookBackPeriod", ""},
    {EffectiveRecommendationPreferencesUtilizationPreferences, "EffectiveRecommendationPreferencesUtilizationPreferences", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableLambdaFunctionField, ExportableLambdaFunctionField,
    {AccountId, "AccountId", ""},
    {FunctionArn, "FunctionArn", ""},
    {FunctionVersion, "FunctionVersion", ""},
    {Finding, "Finding", ""},
    {FindingReasonCodes, "FindingReasonCodes", ""},
    {NumberOfInvocations, "NumberOfInvocations", ""},
    {UtilizationMetricsDurationMaximum, "UtilizationMetricsDurationMaximum", ""},
    {UtilizationMetricsDurationAverage, "UtilizationMetricsDurationAverage", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {UtilizationMetricsMemoryAverage, "UtilizationMetricsMemoryAverage", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {CurrentConfigurationMemorySize, "CurrentConfigurationMemorySize", ""},
    {CurrentConfigurationTimeout, "CurrentConfigurationTimeout", ""},
    {CurrentCostTotal, "CurrentCostTotal", ""},
    {CurrentCostAverage, "CurrentCostAverage", ""},
    {RecommendationOptionsConfigurationMemorySize, "RecommendationOptionsConfigurationMemorySize", ""},
    {RecommendationOptionsCostLow, "RecommendationOptionsCostLow", ""},
    {RecommendationOptionsCostHigh, "RecommendationOptionsCostHigh", ""},
    {RecommendationOptionsProjectedUtilizationMetricsDurationLowerBound, "RecommendationOptionsProjectedUtilizationMetricsDurationLowerBound", ""},
    {RecommendationOptionsProjectedUtilizationMetricsDurationUpperBound, "RecommendationOptionsProjectedUtilizationMetricsDurationUpperBound", ""},
    {RecommendationOptionsProjectedUtilizationMetricsDurationExpected, "RecommendationOptionsProjectedUtilizationMetricsDurationExpected", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {CurrentPerformanceRisk, "CurrentPerformanceRisk", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {Tags, "Tags", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableLicenseField, ExportableLicenseField,
    {AccountId, "AccountId", ""},
    {ResourceArn, "ResourceArn", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {LicenseFinding, "Finding", ""},
    {LicenseFindingReasonCodes, "FindingReasonCodes", ""},
    {CurrentLicenseConfigurationNumberOfCores, "CurrentLicenseConfigurationNumberOfCores", ""},
    {CurrentLicenseConfigurationInstanceType, "CurrentLicenseConfigurationInstanceType", ""},
    {CurrentLicenseConfigurationOperatingSystem, "CurrentLicenseConfigurationOperatingSystem", ""},
    {CurrentLicenseConfigurationLicenseName, "CurrentLicenseConfigurationLicenseName", ""},
    {CurrentLicenseConfigurationLicenseEdition, "CurrentLicenseConfigurationLicenseEdition", ""},
    {CurrentLicenseConfigurationLicenseModel, "CurrentLicenseConfigurationLicenseModel", ""},
    {CurrentLicenseConfigurationLicenseVersion, "CurrentLicenseConfigurationLicenseVersion", ""},
    {CurrentLicenseConfigurationMetricsSource, "CurrentLicenseConfigurationMetricsSource", ""},
    {RecommendationOptionsOperatingSystem, "RecommendationOptionsOperatingSystem", ""},
    {RecommendationOptionsLicenseEdition, "RecommendationOptionsLicenseEdition", ""},
    {RecommendationOptionsLicenseModel, "RecommendationOptionsLicenseModel", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {Tags, "Tags", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableRDSDBField, ExportableRDSDBField,
    {ResourceArn, "ResourceArn", ""},
    {AccountId, "AccountId", ""},
    {Engine, "Engine", ""},
    {EngineVersion, "EngineVersion", ""},
    {Idle, "Idle", ""},
    {MultiAzDbInstance, "MultiAZDBInstance", ""},
    {ClusterWriter, "ClusterWriter", ""},
    {CurrentDbInstanceClass, "CurrentDBInstanceClass", ""},
    {CurrentStorageConfigurationStorageType, "CurrentStorageConfigurationStorageType", ""},
    {CurrentStorageConfigurationAllocatedStorage, "CurrentStorageConfigurationAllocatedStorage", ""},
    {CurrentStorageConfigurationMaxAllocatedStorage, "CurrentStorageConfigurationMaxAllocatedStorage", ""},
    {CurrentStorageConfigurationIops, "CurrentStorageConfigurationIOPS", ""},
    {CurrentStorageConfigurationStorageThroughput, "CurrentStorageConfigurationStorageThroughput", ""},
    {CurrentStorageEstimatedMonthlyVolumeIopsCostVariation, "CurrentStorageEstimatedMonthlyVolumeIOPsCostVariation", ""},
    {CurrentInstanceOnDemandHourlyPrice, "CurrentInstanceOnDemandHourlyPrice", ""},
    {CurrentStorageOnDemandMonthlyPrice, "CurrentStorageOnDemandMonthlyPrice", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {CurrentStorageEstimatedClusterInstanceOnDemandMonthlyCost, "CurrentStorageEstimatedClusterInstanceOnDemandMonthlyCost", ""},
    {CurrentStorageEstimatedClusterStorageOnDemandMonthlyCost, "CurrentStorageEstimatedClusterStorageOnDemandMonthlyCost", ""},
    {CurrentStorageEstimatedClusterStorageIoOnDemandMonthlyCost, "CurrentStorageEstimatedClusterStorageIOOnDemandMonthlyCost", ""},
    {CurrentInstancePerformanceRisk, "CurrentInstancePerformanceRisk", ""},
    {UtilizationMetricsCpuMaximum, "UtilizationMetricsCpuMaximum", ""},
    {UtilizationMetricsMemoryMaximum, "UtilizationMetricsMemoryMaximum", ""},
    {UtilizationMetricsEbsVolumeStorageSpaceUtilizationMaximum, "UtilizationMetricsEBSVolumeStorageSpaceUtilizationMaximum", ""},
    {UtilizationMetricsNetworkReceiveThroughputMaximum, "UtilizationMetricsNetworkReceiveThroughputMaximum", ""},
    {UtilizationMetricsNetworkTransmitThroughputMaximum, "UtilizationMetricsNetworkTransmitThroughputMaximum", ""},
    {UtilizationMetricsEbsVolumeReadIopsMaximum, "UtilizationMetricsEBSVolumeReadIOPSMaximum", ""},
    {UtilizationMetricsEbsVolumeWriteIopsMaximum, "UtilizationMetricsEBSVolumeWriteIOPSMaximum", ""},
    {UtilizationMetricsEbsVolumeReadThroughputMaximum, "UtilizationMetricsEBSVolumeReadThroughputMaximum", ""},
    {UtilizationMetricsEbsVolumeWriteThroughputMaximum, "UtilizationMetricsEBSVolumeWriteThroughputMaximum", ""},
    {UtilizationMetricsDatabaseConnectionsMaximum, "UtilizationMetricsDatabaseConnectionsMaximum", ""},
    {UtilizationMetricsStorageNetworkReceiveThroughputMaximum, "UtilizationMetricsStorageNetworkReceiveThroughputMaximum", ""},
    {UtilizationMetricsStorageNetworkTransmitThroughputMaximum, "UtilizationMetricsStorageNetworkTransmitThroughputMaximum", ""},
    {UtilizationMetricsAuroraMemoryHealthStateMaximum, "UtilizationMetricsAuroraMemoryHealthStateMaximum", ""},
    {UtilizationMetricsAuroraMemoryNumDeclinedSqlTotalMaximum, "UtilizationMetricsAuroraMemoryNumDeclinedSqlTotalMaximum", ""},
    {UtilizationMetricsAuroraMemoryNumKillConnTotalMaximum, "UtilizationMetricsAuroraMemoryNumKillConnTotalMaximum", ""},
    {UtilizationMetricsAuroraMemoryNumKillQueryTotalMaximum, "UtilizationMetricsAuroraMemoryNumKillQueryTotalMaximum", ""},
    {UtilizationMetricsReadIopsEphemeralStorageMaximum, "UtilizationMetricsReadIOPSEphemeralStorageMaximum", ""},
    {UtilizationMetricsWriteIopsEphemeralStorageMaximum, "UtilizationMetricsWriteIOPSEphemeralStorageMaximum", ""},
    {UtilizationMetricsVolumeBytesUsedAverage, "UtilizationMetricsVolumeBytesUsedAverage", ""},
    {UtilizationMetricsVolumeReadIopsAverage, "UtilizationMetricsVolumeReadIOPsAverage", ""},
    {UtilizationMetricsVolumeWriteIopsAverage, "UtilizationMetricsVolumeWriteIOPsAverage", ""},
    {InstanceFinding, "InstanceFinding", ""},
    {InstanceFindingReasonCodes, "InstanceFindingReasonCodes", ""},
    {StorageFinding, "StorageFinding", ""},
    {StorageFindingReasonCodes, "StorageFindingReasonCodes", ""},
    {InstanceRecommendationOptionsDbInstanceClass, "InstanceRecommendationOptionsDBInstanceClass", ""},
    {InstanceRecommendationOptionsRank, "InstanceRecommendationOptionsRank", ""},
    {InstanceRecommendationOptionsPerformanceRisk, "InstanceRecommendationOptionsPerformanceRisk", ""},
    {InstanceRecommendationOptionsProjectedUtilizationMetricsCpuMaximum, "InstanceRecommendationOptionsProjectedUtilizationMetricsCpuMaximum", ""},
    {StorageRecommendationOptionsStorageType, "StorageRecommendationOptionsStorageType", ""},
    {StorageRecommendationOptionsAllocatedStorage, "StorageRecommendationOptionsAllocatedStorage", ""},
    {StorageRecommendationOptionsMaxAllocatedStorage, "StorageRecommendationOptionsMaxAllocatedStorage", ""},
    {StorageRecommendationOptionsIops, "StorageRecommendationOptionsIOPS", ""},
    {StorageRecommendationOptionsStorageThroughput, "StorageRecommendationOptionsStorageThroughput", ""},
    {StorageRecommendationOptionsRank, "StorageRecommendationOptionsRank", ""},
    {StorageRecommendationOptionsEstimatedMonthlyVolumeIopsCostVariation, "StorageRecommendationOptionsEstimatedMonthlyVolumeIOPsCostVariation", ""},
    {InstanceRecommendationOptionsInstanceOnDemandHourlyPrice, "InstanceRecommendationOptionsInstanceOnDemandHourlyPrice", ""},
    {InstanceRecommendationOptionsSavingsOpportunityPercentage, "InstanceRecommendationOptionsSavingsOpportunityPercentage", ""},
    {InstanceRecommendationOptionsEstimatedMonthlySavingsCurrency, "InstanceRecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {InstanceRecommendationOptionsEstimatedMonthlySavingsValue, "InstanceRecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {InstanceRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "InstanceRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {InstanceRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "InstanceRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {InstanceRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "InstanceRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
    {StorageRecommendationOptionsOnDemandMonthlyPrice, "StorageRecommendationOptionsOnDemandMonthlyPrice", ""},
    {StorageRecommendationOptionsEstimatedClusterInstanceOnDemandMonthlyCost, "StorageRecommendationOptionsEstimatedClusterInstanceOnDemandMonthlyCost", ""},
    {StorageRecommendationOptionsEstimatedClusterStorageOnDemandMonthlyCost, "StorageRecommendationOptionsEstimatedClusterStorageOnDemandMonthlyCost", ""},
    {StorageRecommendationOptionsEstimatedClusterStorageIoOnDemandMonthlyCost, "StorageRecommendationOptionsEstimatedClusterStorageIOOnDemandMonthlyCost", ""},
    {StorageRecommendationOptionsSavingsOpportunityPercentage, "StorageRecommendationOptionsSavingsOpportunityPercentage", ""},
    {StorageRecommendationOptionsEstimatedMonthlySavingsCurrency, "StorageRecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {StorageRecommendationOptionsEstimatedMonthlySavingsValue, "StorageRecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {StorageRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "StorageRecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {StorageRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "StorageRecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {StorageRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "StorageRecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
    {EffectiveRecommendationPreferencesCpuVendorArchitectures, "EffectiveRecommendationPreferencesCpuVendorArchitectures", ""},
    {EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics, "EffectiveRecommendationPreferencesEnhancedInfrastructureMetrics", ""},
    {EffectiveRecommendationPreferencesLookbackPeriod, "EffectiveRecommendationPreferencesLookBackPeriod", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {Tags, "Tags", ""},
    {DbClusterIdentifier, "DBClusterIdentifier", ""},
    {PromotionTier, "PromotionTier", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExportableVolumeField, ExportableVolumeField,
    {AccountId, "AccountId", ""},
    {VolumeArn, "VolumeArn", ""},
    {Finding, "Finding", ""},
    {UtilizationMetricsVolumeReadOpsPerSecondMaximum, "UtilizationMetricsVolumeReadOpsPerSecondMaximum", ""},
    {UtilizationMetricsVolumeWriteOpsPerSecondMaximum, "UtilizationMetricsVolumeWriteOpsPerSecondMaximum", ""},
    {UtilizationMetricsVolumeReadBytesPerSecondMaximum, "UtilizationMetricsVolumeReadBytesPerSecondMaximum", ""},
    {UtilizationMetricsVolumeWriteBytesPerSecondMaximum, "UtilizationMetricsVolumeWriteBytesPerSecondMaximum", ""},
    {UtilizationMetricsVolumeIopsExceededMaximum, "UtilizationMetricsVolumeIOPSExceededMaximum", ""},
    {UtilizationMetricsVolumeThroughputExceededMaximum, "UtilizationMetricsVolumeThroughputExceededMaximum", ""},
    {LookbackPeriodInDays, "LookbackPeriodInDays", ""},
    {CurrentConfigurationVolumeType, "CurrentConfigurationVolumeType", ""},
    {CurrentConfigurationVolumeBaselineIops, "CurrentConfigurationVolumeBaselineIOPS", ""},
    {CurrentConfigurationVolumeBaselineThroughput, "CurrentConfigurationVolumeBaselineThroughput", ""},
    {CurrentConfigurationVolumeBurstIops, "CurrentConfigurationVolumeBurstIOPS", ""},
    {CurrentConfigurationVolumeBurstThroughput, "CurrentConfigurationVolumeBurstThroughput", ""},
    {CurrentConfigurationVolumeSize, "CurrentConfigurationVolumeSize", ""},
    {CurrentMonthlyPrice, "CurrentMonthlyPrice", ""},
    {RecommendationOptionsConfigurationVolumeType, "RecommendationOptionsConfigurationVolumeType", ""},
    {RecommendationOptionsConfigurationVolumeBaselineIops, "RecommendationOptionsConfigurationVolumeBaselineIOPS", ""},
    {RecommendationOptionsConfigurationVolumeBaselineThroughput, "RecommendationOptionsConfigurationVolumeBaselineThroughput", ""},
    {RecommendationOptionsConfigurationVolumeBurstIops, "RecommendationOptionsConfigurationVolumeBurstIOPS", ""},
    {RecommendationOptionsConfigurationVolumeBurstThroughput, "RecommendationOptionsConfigurationVolumeBurstThroughput", ""},
    {RecommendationOptionsConfigurationVolumeSize, "RecommendationOptionsConfigurationVolumeSize", ""},
    {RecommendationOptionsMonthlyPrice, "RecommendationOptionsMonthlyPrice", ""},
    {RecommendationOptionsPerformanceRisk, "RecommendationOptionsPerformanceRisk", ""},
    {LastRefreshTimestamp, "LastRefreshTimestamp", ""},
    {CurrentPerformanceRisk, "CurrentPerformanceRisk", ""},
    {RecommendationOptionsSavingsOpportunityPercentage, "RecommendationOptionsSavingsOpportunityPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrency, "RecommendationOptionsEstimatedMonthlySavingsCurrency", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValue, "RecommendationOptionsEstimatedMonthlySavingsValue", ""},
    {Tags, "Tags", ""},
    {RootVolume, "RootVolume", ""},
    {CurrentConfigurationRootVolume, "CurrentConfigurationRootVolume", ""},
    {EffectiveRecommendationPreferencesSavingsEstimationMode, "EffectiveRecommendationPreferencesSavingsEstimationMode", ""},
    {RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage, "RecommendationOptionsSavingsOpportunityAfterDiscountsPercentage", ""},
    {RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsCurrencyAfterDiscounts", ""},
    {RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts, "RecommendationOptionsEstimatedMonthlySavingsValueAfterDiscounts", ""},
    {EffectiveRecommendationPreferencesLookbackPeriod, "EffectiveRecommendationPreferencesLookBackPeriod", ""},
    {UtilizationMetricsVolumeConsumedBytesMaximum, "UtilizationMetricsVolumeConsumedBytesMaximum", ""},
  )

  # Describes Compute Optimizer's integration status with your chosen
  # external metric provider. For example, Datadog.
  class ExternalMetricStatus
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status code for Compute Optimizer's integration with an external
    # metrics provider.
    member status_code : (AWS::ComputeOptimizer::ExternalMetricStatusCode | ::String), "statusCode", converter: AWS::ComputeOptimizer::Converters::ExternalMetricStatusCode

    # The reason for Compute Optimizer's integration status with your
    # external metric provider.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExternalMetricStatusCode, ExternalMetricStatusCode,
    {NoExternalMetricSet, "NO_EXTERNAL_METRIC_SET", ""},
    {IntegrationSuccess, "INTEGRATION_SUCCESS", ""},
    {DatadogIntegrationError, "DATADOG_INTEGRATION_ERROR", ""},
    {DynatraceIntegrationError, "DYNATRACE_INTEGRATION_ERROR", ""},
    {NewrelicIntegrationError, "NEWRELIC_INTEGRATION_ERROR", ""},
    {InstanaIntegrationError, "INSTANA_INTEGRATION_ERROR", ""},
    {InsufficientDatadogMetrics, "INSUFFICIENT_DATADOG_METRICS", ""},
    {InsufficientDynatraceMetrics, "INSUFFICIENT_DYNATRACE_METRICS", ""},
    {InsufficientNewrelicMetrics, "INSUFFICIENT_NEWRELIC_METRICS", ""},
    {InsufficientInstanaMetrics, "INSUFFICIENT_INSTANA_METRICS", ""},
  )

  # Describes the external metrics preferences for EC2 rightsizing
  # recommendations.
  class ExternalMetricsPreference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Contains the source options for external metrics preferences.
    member source : (AWS::ComputeOptimizer::ExternalMetricsSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::ExternalMetricsSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ExternalMetricsSource, ExternalMetricsSource,
    {Datadog, "Datadog", ""},
    {Dynatrace, "Dynatrace", ""},
    {Newrelic, "NewRelic", ""},
    {Instana, "Instana", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::FileFormat, FileFormat,
    {Csv, "Csv", ""},
  )

  # Describes a filter that returns a more specific list of recommendations.
  # Use this filter with the GetAutoScalingGroupRecommendations and
  # GetEC2InstanceRecommendations actions.
  #
  # You can use `EBSFilter` with the GetEBSVolumeRecommendations action,
  # `LambdaFunctionRecommendationFilter` with the
  # GetLambdaFunctionRecommendations action, and `JobFilter` with the
  # DescribeRecommendationExportJobs action.
  class Filter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification. For example, `Underprovisioned`.
    #
    # Specify `RecommendationSourceType` to return recommendations of a
    # specific resource type. For example, `Ec2Instance`.
    #
    # Specify `FindingReasonCodes` to return recommendations with a specific
    # finding reason code. For example, `CPUUnderprovisioned`.
    #
    # Specify `InferredWorkloadTypes` to return recommendations of a
    # specific inferred workload. For example, `Redis`.
    #
    # You can filter your EC2 instance recommendations by `tag:key` and
    # `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # recommendations. Use the tag key in the filter name and the tag value
    # as the filter value. For example, to find all recommendations that
    # have a tag with the key of `Owner` and the value of `TeamA`, specify
    # `tag:Owner` for the filter name and `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your recommendations. Use
    # this filter to find all of your recommendations that have a tag with a
    # specific key. This doesn’t consider the tag value. For example, you
    # can find your recommendations with a tag key value of `Owner` or
    # without any tag keys assigned.
    member name : (AWS::ComputeOptimizer::FilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::FilterName

    # The value of the filter.
    #
    # The valid values for this parameter are as follows, depending on what
    # you specify for the `name` parameter and the resource type that you
    # wish to filter results for:
    #
    # - Specify `Optimized` or `NotOptimized` if you specify the `name`
    #   parameter as `Finding` and you want to filter results for Auto
    #   Scaling groups.
    # - Specify `Underprovisioned`, `Overprovisioned`, or `Optimized` if you
    #   specify the `name` parameter as `Finding` and you want to filter
    #   results for EC2 instances.
    # - Specify `Ec2Instance` or `AutoScalingGroup` if you specify the
    #   `name` parameter as `RecommendationSourceType`.
    # - Specify one of the following options if you specify the `name`
    #   parameter as `FindingReasonCodes`: **`CPUOverprovisioned`** — The
    #   instance’s CPU configuration can be sized down while still meeting
    #   the performance requirements of your workload.
    # - **`CPUUnderprovisioned`** — The instance’s CPU configuration
    #   doesn't meet the performance requirements of your workload and there
    #   is an alternative instance type that provides better CPU
    #   performance.
    # - **`MemoryOverprovisioned`** — The instance’s memory
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload.
    # - **`MemoryUnderprovisioned`** — The instance’s memory
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better memory performance.
    # - **`EBSThroughputOverprovisioned`** — The instance’s EBS
    #   throughput configuration can be sized down while still meeting the
    #   performance requirements of your workload.
    # - **`EBSThroughputUnderprovisioned`** — The instance’s EBS
    #   throughput configuration doesn't meet the performance requirements
    #   of your workload and there is an alternative instance type that
    #   provides better EBS throughput performance.
    # - **`EBSIOPSOverprovisioned`** — The instance’s EBS IOPS
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload.
    # - **`EBSIOPSUnderprovisioned`** — The instance’s EBS IOPS
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better EBS IOPS performance.
    # - **`NetworkBandwidthOverprovisioned`** — The instance’s network
    #   bandwidth configuration can be sized down while still meeting the
    #   performance requirements of your workload.
    # - **`NetworkBandwidthUnderprovisioned`** — The instance’s network
    #   bandwidth configuration doesn't meet the performance requirements of
    #   your workload and there is an alternative instance type that
    #   provides better network bandwidth performance. This finding reason
    #   happens when the `NetworkIn` or `NetworkOut` performance of an
    #   instance is impacted.
    # - **`NetworkPPSOverprovisioned`** — The instance’s network PPS
    #   (packets per second) configuration can be sized down while still
    #   meeting the performance requirements of your workload.
    # - **`NetworkPPSUnderprovisioned`** — The instance’s network PPS
    #   (packets per second) configuration doesn't meet the performance
    #   requirements of your workload and there is an alternative instance
    #   type that provides better network PPS performance.
    # - **`DiskIOPSOverprovisioned`** — The instance’s disk IOPS
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload.
    # - **`DiskIOPSUnderprovisioned`** — The instance’s disk IOPS
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better disk IOPS performance.
    # - **`DiskThroughputOverprovisioned`** — The instance’s disk
    #   throughput configuration can be sized down while still meeting the
    #   performance requirements of your workload.
    # - **`DiskThroughputUnderprovisioned`** — The instance’s disk
    #   throughput configuration doesn't meet the performance requirements
    #   of your workload and there is an alternative instance type that
    #   provides better disk throughput performance.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::FilterName, FilterName,
    {Finding, "Finding", ""},
    {FindingReasonCodes, "FindingReasonCodes", ""},
    {RecommendationSourceType, "RecommendationSourceType", ""},
    {InferredWorkloadTypes, "InferredWorkloadTypes", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Finding, Finding,
    {UnderProvisioned, "Underprovisioned", ""},
    {OverProvisioned, "Overprovisioned", ""},
    {Optimized, "Optimized", ""},
    {NotOptimized, "NotOptimized", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::FindingReasonCode, FindingReasonCode,
    {MemoryOverProvisioned, "MemoryOverprovisioned", ""},
    {MemoryUnderProvisioned, "MemoryUnderprovisioned", ""},
  )

  class GetAutoScalingGroupRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account for which to return Auto
    # Scaling group recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # Auto Scaling group recommendations.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    # The Amazon Resource Name (ARN) of the Auto Scaling groups for which to
    # return recommendations.
    member auto_scaling_group_arns : ::Array(::String), "autoScalingGroupArns"

    # The token to advance to the next page of Auto Scaling group
    # recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of Auto Scaling group recommendations to return
    # with a single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of Auto Scaling group recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::Filter), "filters"

    # An object to specify the preferences for the Auto Scaling group
    # recommendations to return in the response.
    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class GetAutoScalingGroupRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of Auto Scaling group
    # recommendations.
    #
    # This value is null when there are no more pages of Auto Scaling group
    # recommendations to return.
    member next_token : ::String, "nextToken"

    # An array of objects that describe Auto Scaling group recommendations.
    member auto_scaling_group_recommendations : ::Array(AWS::ComputeOptimizer::AutoScalingGroupRecommendation), "autoScalingGroupRecommendations"

    # An array of objects that describe errors of the request.
    #
    # For example, an error is returned if you request recommendations for
    # an unsupported Auto Scaling group.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  class GetEBSVolumeRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the volumes for which to return
    # recommendations.
    member volume_arns : ::Array(::String), "volumeArns"

    # The token to advance to the next page of volume recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of volume recommendations to return with a single
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of volume recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::EBSFilter), "filters"

    # The ID of the Amazon Web Services account for which to return volume
    # recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # volume recommendations.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class GetEBSVolumeRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of volume
    # recommendations.
    #
    # This value is null when there are no more pages of volume
    # recommendations to return.
    member next_token : ::String, "nextToken"

    # An array of objects that describe volume recommendations.
    member volume_recommendations : ::Array(AWS::ComputeOptimizer::VolumeRecommendation), "volumeRecommendations"

    # An array of objects that describe errors of the request.
    #
    # For example, an error is returned if you request recommendations for
    # an unsupported volume.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  class GetEC2InstanceRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the instances for which to return
    # recommendations.
    member instance_arns : ::Array(::String), "instanceArns"

    # The token to advance to the next page of instance recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of instance recommendations to return with a single
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of instance recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::Filter), "filters"

    # The ID of the Amazon Web Services account for which to return instance
    # recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # instance recommendations.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    # An object to specify the preferences for the Amazon EC2 instance
    # recommendations to return in the response.
    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class GetEC2InstanceRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of instance
    # recommendations.
    #
    # This value is null when there are no more pages of instance
    # recommendations to return.
    member next_token : ::String, "nextToken"

    # An array of objects that describe instance recommendations.
    member instance_recommendations : ::Array(AWS::ComputeOptimizer::InstanceRecommendation), "instanceRecommendations"

    # An array of objects that describe errors of the request.
    #
    # For example, an error is returned if you request recommendations for
    # an instance of an unsupported instance family.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  class GetEC2RecommendationProjectedMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the instances for which to return
    # recommendation projected metrics.
    member instance_arn : ::String, "instanceArn", required: true

    # **Required.**
    # The statistic of the projected metrics.
    member stat : (AWS::ComputeOptimizer::MetricStatistic | ::String), "stat", converter: AWS::ComputeOptimizer::Converters::MetricStatistic, required: true

    # **Required.**
    # The granularity, in seconds, of the projected metrics data points.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The timestamp of the first projected metrics data point to return.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of the last projected metrics data point to return.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An object to specify the preferences for the Amazon EC2 recommendation
    # projected metrics to return in the response.
    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class GetEC2RecommendationProjectedMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describes projected metrics.
    member recommended_option_projected_metrics : ::Array(AWS::ComputeOptimizer::RecommendedOptionProjectedMetric), "recommendedOptionProjectedMetrics"

    define_shape_methods
  end

  class GetECSServiceRecommendationProjectedMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN that identifies the Amazon ECS service.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:ecs:region:aws_account_id:service/cluster-name/service-name`
    member service_arn : ::String, "serviceArn", required: true

    # **Required.**
    # The statistic of the projected metrics.
    member stat : (AWS::ComputeOptimizer::MetricStatistic | ::String), "stat", converter: AWS::ComputeOptimizer::Converters::MetricStatistic, required: true

    # **Required.**
    # The granularity, in seconds, of the projected metrics data points.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The timestamp of the first projected metrics data point to return.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of the last projected metrics data point to return.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetECSServiceRecommendationProjectedMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describes the projected metrics.
    member recommended_option_projected_metrics : ::Array(AWS::ComputeOptimizer::ECSServiceRecommendedOptionProjectedMetric), "recommendedOptionProjectedMetrics"

    define_shape_methods
  end

  class GetECSServiceRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN that identifies the Amazon ECS service.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:ecs:region:aws_account_id:service/cluster-name/service-name`
    member service_arns : ::Array(::String), "serviceArns"

    # The token to advance to the next page of Amazon ECS service
    # recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of Amazon ECS service recommendations to return
    # with a single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of Amazon ECS service recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::ECSServiceRecommendationFilter), "filters"

    # Return the Amazon ECS service recommendations to the specified Amazon
    # Web Services account IDs.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to return the
    # Amazon ECS service recommendations to specific member accounts.
    #
    # You can only specify one account ID per request.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class GetECSServiceRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to advance to the next page of Amazon ECS service
    # recommendations.
    member next_token : ::String, "nextToken"

    # An array of objects that describe the Amazon ECS service
    # recommendations.
    member ecs_service_recommendations : ::Array(AWS::ComputeOptimizer::ECSServiceRecommendation), "ecsServiceRecommendations"

    # An array of objects that describe errors of the request.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  class GetEffectiveRecommendationPreferencesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which to confirm
    # effective recommendation preferences. Only EC2 instance and Auto
    # Scaling group ARNs are currently supported.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  class GetEffectiveRecommendationPreferencesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the enhanced infrastructure metrics recommendation
    # preference. Considers all applicable preferences that you might have
    # set at the resource, account, and organization level.
    #
    # A status of `Active` confirms that the preference is applied in the
    # latest recommendation refresh, and a status of `Inactive` confirms
    # that it's not yet applied to recommendations.
    #
    # To validate whether the preference is applied to your last generated
    # set of recommendations, review the
    # `effectiveRecommendationPreferences` value in the response of the
    # GetAutoScalingGroupRecommendations and GetEC2InstanceRecommendations
    # actions.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member enhanced_infrastructure_metrics : (AWS::ComputeOptimizer::EnhancedInfrastructureMetrics | ::String), "enhancedInfrastructureMetrics", converter: AWS::ComputeOptimizer::Converters::EnhancedInfrastructureMetrics

    # The provider of the external metrics recommendation preference.
    # Considers all applicable preferences that you might have set at the
    # account and organization level.
    #
    # If the preference is applied in the latest recommendation refresh, an
    # object with a valid `source` value appears in the response. If the
    # preference isn't applied to the recommendations already, then this
    # object doesn't appear in the response.
    #
    # To validate whether the preference is applied to your last generated
    # set of recommendations, review the
    # `effectiveRecommendationPreferences` value in the response of the
    # GetEC2InstanceRecommendations actions.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/external-metrics-ingestion.html)
    # in the *Compute Optimizer User Guide*.
    member external_metrics_preference : AWS::ComputeOptimizer::ExternalMetricsPreference, "externalMetricsPreference"

    # The number of days the utilization metrics of the Amazon Web Services
    # resource are analyzed.
    #
    # To validate that the preference is applied to your last generated set
    # of recommendations, review the `effectiveRecommendationPreferences`
    # value in the response of the GetAutoScalingGroupRecommendations,
    # GetEC2InstanceRecommendations, GetEBSVolumeRecommendations,
    # GetECSServiceRecommendations, or GetRDSDatabaseRecommendations
    # actions.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    # The resource’s CPU and memory utilization preferences, such as
    # threshold and headroom, that were used to generate rightsizing
    # recommendations. It considers all applicable preferences that you set
    # at the resource, account, and organization level.
    #
    # To validate that the preference is applied to your last generated set
    # of recommendations, review the `effectiveRecommendationPreferences`
    # value in the response of the GetAutoScalingGroupRecommendations or
    # GetEC2InstanceRecommendations actions.
    member utilization_preferences : ::Array(AWS::ComputeOptimizer::UtilizationPreference), "utilizationPreferences"

    # The resource type values that are considered as candidates when
    # generating rightsizing recommendations. This object resolves any
    # wildcard expressions and returns the effective list of candidate
    # resource type values. It also considers all applicable preferences
    # that you set at the resource, account, and organization level.
    #
    # To validate that the preference is applied to your last generated set
    # of recommendations, review the `effectiveRecommendationPreferences`
    # value in the response of the GetAutoScalingGroupRecommendations or
    # GetEC2InstanceRecommendations actions.
    member preferred_resources : ::Array(AWS::ComputeOptimizer::EffectivePreferredResource), "preferredResources"

    define_shape_methods
  end

  class GetEnrollmentStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetEnrollmentStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The enrollment status of the account.
    member status : (AWS::ComputeOptimizer::Status | ::String), "status", converter: AWS::ComputeOptimizer::Converters::Status

    # The reason for the enrollment status of the account.
    #
    # For example, an account might show a status of `Pending` because
    # member accounts of an organization require more time to be enrolled in
    # the service.
    member status_reason : ::String, "statusReason"

    # Confirms the enrollment status of member accounts of the organization,
    # if the account is a management account of an organization.
    member member_accounts_enrolled : ::Bool, "memberAccountsEnrolled", default: false

    # The Unix epoch timestamp, in seconds, of when the account enrollment
    # status was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The count of organization member accounts that are opted in to the
    # service, if your account is an organization management account.
    member number_of_member_accounts_opted_in : ::Int32, "numberOfMemberAccountsOptedIn"

    define_shape_methods
  end

  class GetEnrollmentStatusesForOrganizationRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects to specify a filter that returns a more specific
    # list of account enrollment statuses.
    member filters : ::Array(AWS::ComputeOptimizer::EnrollmentFilter), "filters"

    # The token to advance to the next page of account enrollment statuses.
    member next_token : ::String, "nextToken"

    # The maximum number of account enrollment statuses to return with a
    # single request. You can specify up to 100 statuses to return with each
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetEnrollmentStatusesForOrganizationResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describe the enrollment statuses of
    # organization member accounts.
    member account_enrollment_statuses : ::Array(AWS::ComputeOptimizer::AccountEnrollmentStatus), "accountEnrollmentStatuses"

    # The token to use to advance to the next page of account enrollment
    # statuses.
    #
    # This value is null when there are no more pages of account enrollment
    # statuses to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class GetIdleRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN that identifies the idle resource.
    member resource_arns : ::Array(::String), "resourceArns"

    # The token to advance to the next page of idle resource
    # recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of idle resource recommendations to return with a
    # single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of idle resource recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::IdleRecommendationFilter), "filters"

    # Return the idle resource recommendations to the specified Amazon Web
    # Services account IDs.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to return the
    # idle resource recommendations to specific member accounts.
    #
    # You can only specify one account ID per request.
    member account_ids : ::Array(::String), "accountIds"

    # The order to sort the idle resource recommendations.
    member order_by : AWS::ComputeOptimizer::OrderBy, "orderBy"

    define_shape_methods
  end

  class GetIdleRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to advance to the next page of idle resource
    # recommendations.
    member next_token : ::String, "nextToken"

    # An array of objects that describe the idle resource recommendations.
    member idle_recommendations : ::Array(AWS::ComputeOptimizer::IdleRecommendation), "idleRecommendations"

    # An array of objects that describe errors of the request.
    member errors : ::Array(AWS::ComputeOptimizer::IdleRecommendationError), "errors"

    define_shape_methods
  end

  class GetLambdaFunctionRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the functions for which to return
    # recommendations.
    #
    # You can specify a qualified or unqualified ARN. If you specify an
    # unqualified ARN without a function version suffix, Compute Optimizer
    # will return recommendations for the latest (`$LATEST`) version of the
    # function. If you specify a qualified ARN with a version suffix,
    # Compute Optimizer will return recommendations for the specified
    # function version. For more information about using function versions,
    # see [Using
    # versions](https://docs.aws.amazon.com/lambda/latest/dg/configuration-versions.html#versioning-versions-using)
    # in the *Lambda Developer Guide*.
    member function_arns : ::Array(::String), "functionArns"

    # The ID of the Amazon Web Services account for which to return function
    # recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # function recommendations.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    # An array of objects to specify a filter that returns a more specific
    # list of function recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::LambdaFunctionRecommendationFilter), "filters"

    # The token to advance to the next page of function recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of function recommendations to return with a single
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetLambdaFunctionRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of function
    # recommendations.
    #
    # This value is null when there are no more pages of function
    # recommendations to return.
    member next_token : ::String, "nextToken"

    # An array of objects that describe function recommendations.
    member lambda_function_recommendations : ::Array(AWS::ComputeOptimizer::LambdaFunctionRecommendation), "lambdaFunctionRecommendations"

    define_shape_methods
  end

  class GetLicenseRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN that identifies the Amazon EC2 instance.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:ec2:region:aws_account_id:instance/instance-id`
    member resource_arns : ::Array(::String), "resourceArns"

    # The token to advance to the next page of license recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of license recommendations to return with a single
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of license recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::LicenseRecommendationFilter), "filters"

    # The ID of the Amazon Web Services account for which to return license
    # recommendations.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # license recommendations.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    define_shape_methods
  end

  class GetLicenseRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of license
    # recommendations.
    member next_token : ::String, "nextToken"

    # An array of objects that describe license recommendations.
    member license_recommendations : ::Array(AWS::ComputeOptimizer::LicenseRecommendation), "licenseRecommendations"

    # An array of objects that describe errors of the request.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  class GetRDSDatabaseRecommendationProjectedMetricsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The ARN that identifies the Amazon Aurora or RDS database.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:rds:{region}:{accountId}:db:{resourceName}`
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The statistic of the projected metrics.
    member stat : (AWS::ComputeOptimizer::MetricStatistic | ::String), "stat", converter: AWS::ComputeOptimizer::Converters::MetricStatistic, required: true

    # **Required.**
    # The granularity, in seconds, of the projected metrics data points.
    member period : ::Int32, "period", required: true

    # **Required.**
    # The timestamp of the first projected metrics data point to return.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The timestamp of the last projected metrics data point to return.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class GetRDSDatabaseRecommendationProjectedMetricsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describes the projected metrics.
    member recommended_option_projected_metrics : ::Array(AWS::ComputeOptimizer::RDSDatabaseRecommendedOptionProjectedMetric), "recommendedOptionProjectedMetrics"

    define_shape_methods
  end

  class GetRDSDatabaseRecommendationsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN that identifies the Amazon Aurora or RDS database.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:rds:{region}:{accountId}:db:{resourceName}`
    #
    # The following is the format of a DB Cluster ARN:
    #
    # `arn:aws:rds:{region}:{accountId}:cluster:{resourceName}`
    member resource_arns : ::Array(::String), "resourceArns"

    # The token to advance to the next page of Amazon Aurora and RDS
    # database recommendations.
    member next_token : ::String, "nextToken"

    # The maximum number of Amazon Aurora and RDS database recommendations
    # to return with a single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    # An array of objects to specify a filter that returns a more specific
    # list of Amazon Aurora and RDS database recommendations.
    member filters : ::Array(AWS::ComputeOptimizer::RDSDBRecommendationFilter), "filters"

    # Return the Amazon Aurora and RDS database recommendations to the
    # specified Amazon Web Services account IDs.
    #
    # If your account is the management account or the delegated
    # administrator of an organization, use this parameter to return the
    # Amazon Aurora and RDS database recommendations to specific member
    # accounts.
    #
    # You can only specify one account ID per request.
    member account_ids : ::Array(::String), "accountIds"

    member recommendation_preferences : AWS::ComputeOptimizer::RecommendationPreferences, "recommendationPreferences"

    define_shape_methods
  end

  class GetRDSDatabaseRecommendationsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to advance to the next page of Amazon Aurora and RDS
    # database recommendations.
    member next_token : ::String, "nextToken"

    # An array of objects that describe the Amazon Aurora and RDS database
    # recommendations.
    member rds_db_recommendations : ::Array(AWS::ComputeOptimizer::RDSDBRecommendation), "rdsDBRecommendations"

    # An array of objects that describe errors of the request.
    member errors : ::Array(AWS::ComputeOptimizer::GetRecommendationError), "errors"

    define_shape_methods
  end

  # Describes an error experienced when getting recommendations.
  #
  # For example, an error is returned if you request recommendations for an
  # unsupported Auto Scaling group, or if you request recommendations for an
  # instance of an unsupported instance family.
  class GetRecommendationError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the error.
    member identifier : ::String, "identifier"

    # The error code.
    member code : ::String, "code"

    # The message, or reason, for the error.
    member message : ::String, "message"

    define_shape_methods
  end

  class GetRecommendationPreferencesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The target resource type of the recommendation preference for which to
    # return preferences.
    #
    # The `Ec2Instance` option encompasses standalone instances and
    # instances that are part of Auto Scaling groups. The `AutoScalingGroup`
    # option encompasses only instances that are part of an Auto Scaling
    # group.
    member resource_type : (AWS::ComputeOptimizer::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::ResourceType, required: true

    # An object that describes the scope of the recommendation preference to
    # return.
    #
    # You can return recommendation preferences that are created at the
    # organization level (for management accounts of an organization only),
    # account level, and resource level. For more information, see
    # [Activating enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member scope : AWS::ComputeOptimizer::Scope, "scope"

    # The token to advance to the next page of recommendation preferences.
    member next_token : ::String, "nextToken"

    # The maximum number of recommendation preferences to return with a
    # single request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetRecommendationPreferencesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of recommendation
    # preferences.
    #
    # This value is null when there are no more pages of recommendation
    # preferences to return.
    member next_token : ::String, "nextToken"

    # An array of objects that describe recommendation preferences.
    member recommendation_preferences_details : ::Array(AWS::ComputeOptimizer::RecommendationPreferencesDetail), "recommendationPreferencesDetails"

    define_shape_methods
  end

  class GetRecommendationSummariesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the Amazon Web Services account for which to return
    # recommendation summaries.
    #
    # If your account is the management account of an organization, use this
    # parameter to specify the member account for which you want to return
    # recommendation summaries.
    #
    # Only one account ID can be specified per request.
    member account_ids : ::Array(::String), "accountIds"

    # The token to advance to the next page of recommendation summaries.
    member next_token : ::String, "nextToken"

    # The maximum number of recommendation summaries to return with a single
    # request.
    #
    # To retrieve the remaining results, make another request with the
    # returned `nextToken` value.
    member max_results : ::Int32, "maxResults"

    define_shape_methods
  end

  class GetRecommendationSummariesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to advance to the next page of recommendation
    # summaries.
    #
    # This value is null when there are no more pages of recommendation
    # summaries to return.
    member next_token : ::String, "nextToken"

    # An array of objects that summarize a recommendation.
    member recommendation_summaries : ::Array(AWS::ComputeOptimizer::RecommendationSummary), "recommendationSummaries"

    define_shape_methods
  end

  # Describes the GPU accelerators for the instance type.
  class Gpu
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The number of GPUs for the instance type.
    member gpu_count : ::Int32, "gpuCount", default: 0

    # The total size of the memory for the GPU accelerators for the instance
    # type, in MiB.
    member gpu_memory_size_in_mi_b : ::Int32, "gpuMemorySizeInMiB", default: 0

    define_shape_methods
  end

  # Describes the GPU accelerator settings for the instance type.
  class GpuInfo
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the GPU accelerators for the instance type.
    member gpus : ::Array(AWS::ComputeOptimizer::Gpu), "gpus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Idle, Idle,
    {True, "True", ""},
    {False, "False", ""},
  )

  # Describes the dimension of an idle resource utilization metric.
  class IdleDimension
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the dimension key.
    member key : ::String, "key"

    # The value of the dimension.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  # Describes the estimated monthly savings possible for idle resources by
  # adopting Compute Optimizer recommendations.
  class IdleEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings for Idle resources.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::IdleFinding, IdleFinding,
    {Idle, "Idle", ""},
    {Unattached, "Unattached", ""},
    {Unused, "Unused", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::IdleMetricName, IdleMetricName,
    {Cpu, "CPU", ""},
    {Memory, "Memory", ""},
    {NetworkOutBytesPerSecond, "NetworkOutBytesPerSecond", ""},
    {NetworkInBytesPerSecond, "NetworkInBytesPerSecond", ""},
    {DatabaseConnections, "DatabaseConnections", ""},
    {EbsVolumeReadIops, "EBSVolumeReadIOPS", ""},
    {EbsVolumeWriteIops, "EBSVolumeWriteIOPS", ""},
    {VolumeReadOpsPerSecond, "VolumeReadOpsPerSecond", ""},
    {VolumeWriteOpsPerSecond, "VolumeWriteOpsPerSecond", ""},
    {ActiveConnectionCount, "ActiveConnectionCount", ""},
    {PacketsInFromSource, "PacketsInFromSource", ""},
    {PacketsInFromDestination, "PacketsInFromDestination", ""},
    {ConsumedReadCapacityUnits, "ConsumedReadCapacityUnits", ""},
    {ConsumedWriteCapacityUnits, "ConsumedWriteCapacityUnits", ""},
    {ConsumedChangeDataCaptureUnits, "ConsumedChangeDataCaptureUnits", ""},
    {NewConnections, "NewConnections", ""},
    {EngineCpuUtilization, "EngineCPUUtilization", ""},
    {CacheHits, "CacheHits", ""},
    {CacheMisses, "CacheMisses", ""},
    {KeyspaceHits, "KeyspaceHits", ""},
    {KeyspaceMisses, "KeyspaceMisses", ""},
    {IsIdle, "IsIdle", ""},
    {UserConnected, "UserConnected", ""},
    {Invocations, "Invocations", ""},
    {GetTypeCmds, "GetTypeCmds", ""},
    {SetTypeCmds, "SetTypeCmds", ""},
    {ElastiCacheProcessingUnits, "ElastiCacheProcessingUnits", ""},
    {CurrConnections, "CurrConnections", ""},
    {VolumeConsumedBytes, "VolumeConsumedBytes", ""},
  )

  # Describes an Idle resource recommendation.
  class IdleRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the current idle resource.
    member resource_arn : ::String, "resourceArn"

    # The unique identifier for the resource.
    member resource_id : ::String, "resourceId"

    # The type of resource that is idle.
    member resource_type : (AWS::ComputeOptimizer::IdleRecommendationResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::IdleRecommendationResourceType

    # The Amazon Web Services account ID of the idle resource.
    member account_id : ::String, "accountId"

    # The finding classification of an idle resource.
    member finding : (AWS::ComputeOptimizer::IdleFinding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::IdleFinding

    # A summary of the findings for the resource.
    member finding_description : ::String, "findingDescription"

    # The savings opportunity for the idle resource.
    member savings_opportunity : AWS::ComputeOptimizer::IdleSavingsOpportunity, "savingsOpportunity"

    # The savings opportunity for the idle resource after any applying
    # discounts.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::IdleSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    # An array of objects that describe the utilization metrics of the idle
    # resource.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::IdleUtilizationMetric), "utilizationMetrics"

    # The number of days the idle resource utilization metrics were
    # analyzed.
    member look_back_period_in_days : ::Float64, "lookBackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # The timestamp of when the idle resource recommendation was last
    # generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A list of tags assigned to your idle resource recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Returns of list of resources that doesn't have idle recommendations.
  class IdleRecommendationError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ID of the error.
    member identifier : ::String, "identifier"

    # The error code.
    member code : ::String, "code"

    # The error message.
    member message : ::String, "message"

    # The type of resource associated with the error.
    member resource_type : (AWS::ComputeOptimizer::IdleRecommendationResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::IdleRecommendationResourceType

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of idle resource
  # recommendations.
  class IdleRecommendationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification.
    #
    # You can filter your idle resource recommendations by `tag:key` and
    # `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # idle resource recommendations. Use the tag key in the filter name and
    # the tag value as the filter value. For example, to find all idle
    # resource service recommendations that have a tag with the key of
    # `Owner` and the value of `TeamA`, specify `tag:Owner` for the filter
    # name and `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your idle resource
    # recommendations. Use this filter to find all of your idle resource
    # recommendations that have a tag with a specific key. This doesn’t
    # consider the tag value. For example, you can find your idle resource
    # service recommendations with a tag key value of `Owner` or without any
    # tag keys assigned.
    member name : (AWS::ComputeOptimizer::IdleRecommendationFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::IdleRecommendationFilterName

    # The value of the filter.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::IdleRecommendationFilterName, IdleRecommendationFilterName,
    {Finding, "Finding", ""},
    {ResourceType, "ResourceType", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::IdleRecommendationResourceType, IdleRecommendationResourceType,
    {Ec2Instance, "EC2Instance", ""},
    {AutoScalingGroup, "AutoScalingGroup", ""},
    {EbsVolume, "EBSVolume", ""},
    {EcsService, "ECSService", ""},
    {RdsDbInstance, "RDSDBInstance", ""},
    {NatGateway, "NatGateway", ""},
    {DynamoDbTable, "DynamoDBTable", ""},
    {ElastiCacheCluster, "ElastiCacheCluster", ""},
    {MemoryDbCluster, "MemoryDBCluster", ""},
    {DocumentDbCluster, "DocumentDBCluster", ""},
    {Workspaces, "WorkSpaces", ""},
    {SageMakerEndpoint, "SageMakerEndpoint", ""},
  )

  # Describes the savings opportunity for idle resource recommendations.
  class IdleSavingsOpportunity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer's idle resource recommendations.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute Optimizer's
    # idle resource recommendations.
    member estimated_monthly_savings : AWS::ComputeOptimizer::IdleEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the savings opportunity for idle resource recommendations
  # after applying discounts.
  #
  # Savings opportunity represents the estimated monthly savings after
  # applying discounts. You can achieve this by implementing a given Compute
  # Optimizer recommendation.
  class IdleSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer's idle resource recommendations. This
    # includes any applicable discounts.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute Optimizer's
    # idle resource recommendations. This includes any applicable discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::IdleEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the findings summary of the idle resources.
  class IdleSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the finding group for the idle resources.
    member name : (AWS::ComputeOptimizer::IdleFinding | ::String), "name", converter: AWS::ComputeOptimizer::Converters::IdleFinding

    # The count of idle resources in the finding group.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the utilization metric of an idle resource.
  class IdleUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    member name : (AWS::ComputeOptimizer::IdleMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::IdleMetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::MetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::MetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    # The dimensions of the utilization metric.
    member dimensions : ::Array(AWS::ComputeOptimizer::IdleDimension), "dimensions"

    define_shape_methods
  end

  # The estimated monthly savings after you adjust the configurations of
  # your instances running on the inferred workload types to the recommended
  # configurations. If the `inferredWorkloadTypes` list contains multiple
  # entries, then the savings are the sum of the monthly savings from
  # instances that run the exact combination of the inferred workload types.
  class InferredWorkloadSaving
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The applications that might be running on the instance as inferred by
    # Compute Optimizer.
    #
    # Compute Optimizer can infer if one of the following applications might
    # be running on the instance:
    #
    # - `AmazonEmr` - Infers that Amazon EMR might be running on the
    #   instance.
    # - `ApacheCassandra` - Infers that Apache Cassandra might be running on
    #   the instance.
    # - `ApacheHadoop` - Infers that Apache Hadoop might be running on the
    #   instance.
    # - `Memcached` - Infers that Memcached might be running on the
    #   instance.
    # - `NGINX` - Infers that NGINX might be running on the instance.
    # - `PostgreSql` - Infers that PostgreSQL might be running on the
    #   instance.
    # - `Redis` - Infers that Redis might be running on the instance.
    # - `Kafka` - Infers that Kafka might be running on the instance.
    # - `SQLServer` - Infers that SQLServer might be running on the
    #   instance.
    member inferred_workload_types : ::Array((AWS::ComputeOptimizer::InferredWorkloadType | ::String)), "inferredWorkloadTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::InferredWorkloadType)

    # An object that describes the estimated monthly savings amount possible
    # by adopting Compute Optimizer recommendations for a given resource.
    # This is based on the On-Demand instance pricing.
    member estimated_monthly_savings : AWS::ComputeOptimizer::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InferredWorkloadType, InferredWorkloadType,
    {AmazonEmr, "AmazonEmr", ""},
    {ApacheCassandra, "ApacheCassandra", ""},
    {ApacheHadoop, "ApacheHadoop", ""},
    {Memcached, "Memcached", ""},
    {Nginx, "Nginx", ""},
    {PostgreSql, "PostgreSql", ""},
    {Redis, "Redis", ""},
    {Kafka, "Kafka", ""},
    {Sqlserver, "SQLServer", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InferredWorkloadTypesPreference, InferredWorkloadTypesPreference,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
  )

  # An object that describes the estimated monthly savings possible by
  # adopting Compute Optimizer’s Amazon EC2 instance recommendations. This
  # is based on the Savings Plans and Reserved Instances pricing discounts.
  class InstanceEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InstanceIdle, InstanceIdle,
    {True, "True", ""},
    {False, "False", ""},
  )

  # Describes an Amazon EC2 instance recommendation.
  class InstanceRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the current instance.
    member instance_arn : ::String, "instanceArn"

    # The Amazon Web Services account ID of the instance.
    member account_id : ::String, "accountId"

    # The name of the current instance.
    member instance_name : ::String, "instanceName"

    # The instance type of the current instance.
    member current_instance_type : ::String, "currentInstanceType"

    # The finding classification of the instance.
    #
    # Findings for instances include:
    #
    # - **`Underprovisioned`**—An instance is considered under-provisioned
    #   when at least one specification of your instance, such as CPU,
    #   memory, or network, does not meet the performance requirements of
    #   your workload. Under-provisioned instances may lead to poor
    #   application performance.
    # - **`Overprovisioned`**—An instance is considered over-provisioned
    #   when at least one specification of your instance, such as CPU,
    #   memory, or network, can be sized down while still meeting the
    #   performance requirements of your workload, and no specification is
    #   under-provisioned. Over-provisioned instances may lead to
    #   unnecessary infrastructure cost.
    # - **`Optimized`**—An instance is considered optimized when all
    #   specifications of your instance, such as CPU, memory, and network,
    #   meet the performance requirements of your workload and is not over
    #   provisioned. For optimized resources, Compute Optimizer might
    #   recommend a new generation instance type.
    #
    # **Note:**
    #
    # The valid values in your API responses appear as OVER_PROVISIONED,
    # UNDER_PROVISIONED, or OPTIMIZED.
    member finding : (AWS::ComputeOptimizer::Finding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::Finding

    # The reason for the finding classification of the instance.
    #
    # Finding reason codes for instances include:
    #
    # - **`CPUOverprovisioned`** — The instance’s CPU configuration can
    #   be sized down while still meeting the performance requirements of
    #   your workload. This is identified by analyzing the `CPUUtilization`
    #   metric of the current instance during the look-back period.
    # - **`CPUUnderprovisioned`** — The instance’s CPU configuration
    #   doesn't meet the performance requirements of your workload and there
    #   is an alternative instance type that provides better CPU
    #   performance. This is identified by analyzing the `CPUUtilization`
    #   metric of the current instance during the look-back period.
    # - **`MemoryOverprovisioned`** — The instance’s memory
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload. This is identified by analyzing the
    #   memory utilization metric of the current instance during the
    #   look-back period.
    # - **`MemoryUnderprovisioned`** — The instance’s memory
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better memory performance. This is identified by analyzing the
    #   memory utilization metric of the current instance during the
    #   look-back period. Memory utilization is analyzed only for resources
    #   that have the unified CloudWatch agent installed on them. For more
    #   information, see [Enabling memory utilization with the Amazon
    #   CloudWatch
    #   Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent)
    #   in the *Compute Optimizer User Guide*. On Linux instances, Compute
    #   Optimizer analyses the `mem_used_percent` metric in the `CWAgent`
    #   namespace, or the legacy `MemoryUtilization` metric in the
    #   `System/Linux` namespace. On Windows instances, Compute Optimizer
    #   analyses the `Memory % Committed Bytes In Use` metric in the
    #   `CWAgent` namespace.
    # - **`EBSThroughputOverprovisioned`** — The instance’s EBS
    #   throughput configuration can be sized down while still meeting the
    #   performance requirements of your workload. This is identified by
    #   analyzing the `VolumeReadBytes` and `VolumeWriteBytes` metrics of
    #   EBS volumes attached to the current instance during the look-back
    #   period.
    # - **`EBSThroughputUnderprovisioned`** — The instance’s EBS
    #   throughput configuration doesn't meet the performance requirements
    #   of your workload and there is an alternative instance type that
    #   provides better EBS throughput performance. This is identified by
    #   analyzing the `VolumeReadBytes` and `VolumeWriteBytes` metrics of
    #   EBS volumes attached to the current instance during the look-back
    #   period.
    # - **`EBSIOPSOverprovisioned`** — The instance’s EBS IOPS
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload. This is identified by analyzing the
    #   `VolumeReadOps` and `VolumeWriteOps` metric of EBS volumes attached
    #   to the current instance during the look-back period.
    # - **`EBSIOPSUnderprovisioned`** — The instance’s EBS IOPS
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better EBS IOPS performance. This is identified by analyzing the
    #   `VolumeReadOps` and `VolumeWriteOps` metric of EBS volumes attached
    #   to the current instance during the look-back period.
    # - **`NetworkBandwidthOverprovisioned`** — The instance’s network
    #   bandwidth configuration can be sized down while still meeting the
    #   performance requirements of your workload. This is identified by
    #   analyzing the `NetworkIn` and `NetworkOut` metrics of the current
    #   instance during the look-back period.
    # - **`NetworkBandwidthUnderprovisioned`** — The instance’s network
    #   bandwidth configuration doesn't meet the performance requirements of
    #   your workload and there is an alternative instance type that
    #   provides better network bandwidth performance. This is identified by
    #   analyzing the `NetworkIn` and `NetworkOut` metrics of the current
    #   instance during the look-back period. This finding reason happens
    #   when the `NetworkIn` or `NetworkOut` performance of an instance is
    #   impacted.
    # - **`NetworkPPSOverprovisioned`** — The instance’s network PPS
    #   (packets per second) configuration can be sized down while still
    #   meeting the performance requirements of your workload. This is
    #   identified by analyzing the `NetworkPacketsIn` and
    #   `NetworkPacketsIn` metrics of the current instance during the
    #   look-back period.
    # - **`NetworkPPSUnderprovisioned`** — The instance’s network PPS
    #   (packets per second) configuration doesn't meet the performance
    #   requirements of your workload and there is an alternative instance
    #   type that provides better network PPS performance. This is
    #   identified by analyzing the `NetworkPacketsIn` and
    #   `NetworkPacketsIn` metrics of the current instance during the
    #   look-back period.
    # - **`DiskIOPSOverprovisioned`** — The instance’s disk IOPS
    #   configuration can be sized down while still meeting the performance
    #   requirements of your workload. This is identified by analyzing the
    #   `DiskReadOps` and `DiskWriteOps` metrics of the current instance
    #   during the look-back period.
    # - **`DiskIOPSUnderprovisioned`** — The instance’s disk IOPS
    #   configuration doesn't meet the performance requirements of your
    #   workload and there is an alternative instance type that provides
    #   better disk IOPS performance. This is identified by analyzing the
    #   `DiskReadOps` and `DiskWriteOps` metrics of the current instance
    #   during the look-back period.
    # - **`DiskThroughputOverprovisioned`** — The instance’s disk
    #   throughput configuration can be sized down while still meeting the
    #   performance requirements of your workload. This is identified by
    #   analyzing the `DiskReadBytes` and `DiskWriteBytes` metrics of the
    #   current instance during the look-back period.
    # - **`DiskThroughputUnderprovisioned`** — The instance’s disk
    #   throughput configuration doesn't meet the performance requirements
    #   of your workload and there is an alternative instance type that
    #   provides better disk throughput performance. This is identified by
    #   analyzing the `DiskReadBytes` and `DiskWriteBytes` metrics of the
    #   current instance during the look-back period.
    #
    # **Note:**
    #
    # For more information about instance metrics, see [List the available
    # CloudWatch metrics for your
    # instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/viewing_metrics_with_cloudwatch.html)
    # in the *Amazon Elastic Compute Cloud User Guide*. For more information
    # about EBS volume metrics, see [Amazon CloudWatch metrics for Amazon
    # EBS](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/using_cloudwatch_ebs.html)
    # in the *Amazon Elastic Compute Cloud User Guide*.
    member finding_reason_codes : ::Array((AWS::ComputeOptimizer::InstanceRecommendationFindingReasonCode | ::String)), "findingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::InstanceRecommendationFindingReasonCode)

    # An array of objects that describe the utilization metrics of the
    # instance.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::UtilizationMetric), "utilizationMetrics"

    # The number of days for which utilization metrics were analyzed for the
    # instance.
    member look_back_period_in_days : ::Float64, "lookBackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # An array of objects that describe the recommendation options for the
    # instance.
    member recommendation_options : ::Array(AWS::ComputeOptimizer::InstanceRecommendationOption), "recommendationOptions"

    # An array of objects that describe the source resource of the
    # recommendation.
    member recommendation_sources : ::Array(AWS::ComputeOptimizer::RecommendationSource), "recommendationSources"

    # The timestamp of when the instance recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The risk of the current instance not meeting the performance needs of
    # its workloads. The higher the risk, the more likely the current
    # instance cannot meet the performance requirements of its workload.
    member current_performance_risk : (AWS::ComputeOptimizer::CurrentPerformanceRisk | ::String), "currentPerformanceRisk", converter: AWS::ComputeOptimizer::Converters::CurrentPerformanceRisk

    # An object that describes the effective recommendation preferences for
    # the instance.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::EffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # The applications that might be running on the instance as inferred by
    # Compute Optimizer.
    #
    # Compute Optimizer can infer if one of the following applications might
    # be running on the instance:
    #
    # - `AmazonEmr` - Infers that Amazon EMR might be running on the
    #   instance.
    # - `ApacheCassandra` - Infers that Apache Cassandra might be running on
    #   the instance.
    # - `ApacheHadoop` - Infers that Apache Hadoop might be running on the
    #   instance.
    # - `Memcached` - Infers that Memcached might be running on the
    #   instance.
    # - `NGINX` - Infers that NGINX might be running on the instance.
    # - `PostgreSql` - Infers that PostgreSQL might be running on the
    #   instance.
    # - `Redis` - Infers that Redis might be running on the instance.
    # - `Kafka` - Infers that Kafka might be running on the instance.
    # - `SQLServer` - Infers that SQLServer might be running on the
    #   instance.
    member inferred_workload_types : ::Array((AWS::ComputeOptimizer::InferredWorkloadType | ::String)), "inferredWorkloadTypes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::InferredWorkloadType)

    # The state of the instance when the recommendation was generated.
    member instance_state : (AWS::ComputeOptimizer::InstanceState | ::String), "instanceState", converter: AWS::ComputeOptimizer::Converters::InstanceState

    # A list of tags assigned to your Amazon EC2 instance recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    # An object that describes Compute Optimizer's integration status with
    # your external metrics provider.
    member external_metric_status : AWS::ComputeOptimizer::ExternalMetricStatus, "externalMetricStatus"

    # Describes the GPU accelerator settings for the current instance type.
    member current_instance_gpu_info : AWS::ComputeOptimizer::GpuInfo, "currentInstanceGpuInfo"

    # Describes if an Amazon EC2 instance is idle.
    member idle : (AWS::ComputeOptimizer::InstanceIdle | ::String), "idle", converter: AWS::ComputeOptimizer::Converters::InstanceIdle

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InstanceRecommendationFindingReasonCode, InstanceRecommendationFindingReasonCode,
    {CpuOverProvisioned, "CPUOverprovisioned", ""},
    {CpuUnderProvisioned, "CPUUnderprovisioned", ""},
    {MemoryOverProvisioned, "MemoryOverprovisioned", ""},
    {MemoryUnderProvisioned, "MemoryUnderprovisioned", ""},
    {EbsThroughputOverProvisioned, "EBSThroughputOverprovisioned", ""},
    {EbsThroughputUnderProvisioned, "EBSThroughputUnderprovisioned", ""},
    {EbsIopsOverProvisioned, "EBSIOPSOverprovisioned", ""},
    {EbsIopsUnderProvisioned, "EBSIOPSUnderprovisioned", ""},
    {NetworkBandwidthOverProvisioned, "NetworkBandwidthOverprovisioned", ""},
    {NetworkBandwidthUnderProvisioned, "NetworkBandwidthUnderprovisioned", ""},
    {NetworkPpsOverProvisioned, "NetworkPPSOverprovisioned", ""},
    {NetworkPpsUnderProvisioned, "NetworkPPSUnderprovisioned", ""},
    {DiskIopsOverProvisioned, "DiskIOPSOverprovisioned", ""},
    {DiskIopsUnderProvisioned, "DiskIOPSUnderprovisioned", ""},
    {DiskThroughputOverProvisioned, "DiskThroughputOverprovisioned", ""},
    {DiskThroughputUnderProvisioned, "DiskThroughputUnderprovisioned", ""},
    {GpuUnderProvisioned, "GPUUnderprovisioned", ""},
    {GpuOverProvisioned, "GPUOverprovisioned", ""},
    {GpuMemoryUnderProvisioned, "GPUMemoryUnderprovisioned", ""},
    {GpuMemoryOverProvisioned, "GPUMemoryOverprovisioned", ""},
  )

  # Describes a recommendation option for an Amazon EC2 instance.
  class InstanceRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The instance type of the instance recommendation.
    member instance_type : ::String, "instanceType"

    # Describes the GPU accelerator settings for the recommended instance
    # type.
    member instance_gpu_info : AWS::ComputeOptimizer::GpuInfo, "instanceGpuInfo"

    # An array of objects that describe the projected utilization metrics of
    # the instance recommendation option.
    #
    # **Note:**
    #
    # The `Cpu` and `Memory` metrics are the only projected utilization
    # metrics returned. Additionally, the `Memory` metric is returned only
    # for resources that have the unified CloudWatch agent installed on
    # them. For more information, see [Enabling Memory Utilization with the
    # CloudWatch
    # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
    member projected_utilization_metrics : ::Array(AWS::ComputeOptimizer::UtilizationMetric), "projectedUtilizationMetrics"

    # Describes the configuration differences between the current instance
    # and the recommended instance type. You should consider the
    # configuration differences before migrating your workloads from the
    # current instance to the recommended instance type. The [Change the
    # instance type guide for
    # Linux](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/ec2-instance-resize.html)
    # and [Change the instance type guide for
    # Windows](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/ec2-instance-resize.html)
    # provide general guidance for getting started with an instance
    # migration.
    #
    # Platform differences include:
    #
    # - **`Hypervisor`** — The hypervisor of the recommended instance type
    #   is different than that of the current instance. For example, the
    #   recommended instance type uses a Nitro hypervisor and the current
    #   instance uses a Xen hypervisor. The differences that you should
    #   consider between these hypervisors are covered in the [Nitro
    #   Hypervisor](http://aws.amazon.com/ec2/faqs/#Nitro_Hypervisor)
    #   section of the Amazon EC2 frequently asked questions. For more
    #   information, see [Instances built on the Nitro
    #   System](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#ec2-nitro-instances)
    #   in the *Amazon EC2 User Guide for Linux*, or [Instances built on the
    #   Nitro
    #   System](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/instance-types.html#ec2-nitro-instances)
    #   in the *Amazon EC2 User Guide for Windows*.
    # - **`NetworkInterface`** — The network interface of the recommended
    #   instance type is different than that of the current instance. For
    #   example, the recommended instance type supports enhanced networking
    #   and the current instance might not. To enable enhanced networking
    #   for the recommended instance type, you must install the Elastic
    #   Network Adapter (ENA) driver or the Intel 82599 Virtual Function
    #   driver. For more information, see [Networking and storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#instance-networking-storage)
    #   and [Enhanced networking on
    #   Linux](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/enhanced-networking.html)
    #   in the *Amazon EC2 User Guide for Linux*, or [Networking and storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/instance-types.html#instance-networking-storage)
    #   and [Enhanced networking on
    #   Windows](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/enhanced-networking.html)
    #   in the *Amazon EC2 User Guide for Windows*.
    # - **`StorageInterface`** — The storage interface of the recommended
    #   instance type is different than that of the current instance. For
    #   example, the recommended instance type uses an NVMe storage
    #   interface and the current instance does not. To access NVMe volumes
    #   for the recommended instance type, you will need to install or
    #   upgrade the NVMe driver. For more information, see [Networking and
    #   storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#instance-networking-storage)
    #   and [Amazon EBS and NVMe on Linux
    #   instances](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nvme-ebs-volumes.html)
    #   in the *Amazon EC2 User Guide for Linux*, or [Networking and storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/instance-types.html#instance-networking-storage)
    #   and [Amazon EBS and NVMe on Windows
    #   instances](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/nvme-ebs-volumes.html)
    #   in the *Amazon EC2 User Guide for Windows*.
    # - **`InstanceStoreAvailability`** — The recommended instance type
    #   does not support instance store volumes and the current instance
    #   does. Before migrating, you might need to back up the data on your
    #   instance store volumes if you want to preserve them. For more
    #   information, see [How do I back up an instance store volume on my
    #   Amazon EC2 instance to Amazon
    #   EBS?](https://aws.amazon.com/premiumsupport/knowledge-center/back-up-instance-store-ebs/)
    #   in the *Amazon Web Services Premium Support Knowledge Base*. For
    #   more information, see [Networking and storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/instance-types.html#instance-networking-storage)
    #   and [Amazon EC2 instance
    #   store](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/InstanceStorage.html)
    #   in the *Amazon EC2 User Guide for Linux*, or see [Networking and
    #   storage
    #   features](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/instance-types.html#instance-networking-storage)
    #   and [Amazon EC2 instance
    #   store](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/InstanceStorage.html)
    #   in the *Amazon EC2 User Guide for Windows*.
    # - **`VirtualizationType`** — The recommended instance type uses the
    #   hardware virtual machine (HVM) virtualization type and the current
    #   instance uses the paravirtual (PV) virtualization type. For more
    #   information about the differences between these virtualization
    #   types, see [Linux AMI virtualization
    #   types](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/virtualization_types.html)
    #   in the *Amazon EC2 User Guide for Linux*, or [Windows AMI
    #   virtualization
    #   types](https://docs.aws.amazon.com/AWSEC2/latest/WindowsGuide/windows-ami-version-history.html#virtualization-types)
    #   in the *Amazon EC2 User Guide for Windows*.
    # - **`Architecture`** — The CPU architecture between the recommended
    #   instance type and the current instance is different. For example,
    #   the recommended instance type might use an Arm CPU architecture and
    #   the current instance type might use a different one, such as x86.
    #   Before migrating, you should consider recompiling the software on
    #   your instance for the new architecture. Alternatively, you might
    #   switch to an Amazon Machine Image (AMI) that supports the new
    #   architecture. For more information about the CPU architecture for
    #   each instance type, see [Amazon EC2 Instance
    #   Types](http://aws.amazon.com/ec2/instance-types/).
    member platform_differences : ::Array((AWS::ComputeOptimizer::PlatformDifference | ::String)), "platformDifferences", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::PlatformDifference)

    # The performance risk of the instance recommendation option.
    #
    # Performance risk indicates the likelihood of the recommended instance
    # type not meeting the resource needs of your workload. Compute
    # Optimizer calculates an individual performance risk score for each
    # specification of the recommended instance, including CPU, memory, EBS
    # throughput, EBS IOPS, disk throughput, disk IOPS, network throughput,
    # and network PPS. The performance risk of the recommended instance is
    # calculated as the maximum performance risk score across the analyzed
    # resource specifications.
    #
    # The value ranges from `0` - `4`, with `0` meaning that the recommended
    # resource is predicted to always provide enough hardware capability.
    # The higher the performance risk is, the more likely you should
    # validate whether the recommendation will meet the performance
    # requirements of your workload before migrating your resource.
    member performance_risk : ::Float64, "performanceRisk", default: 0.0, converter: AWS::JSON::Float64Converter

    # The rank of the instance recommendation option.
    #
    # The top recommendation option is ranked as `1`.
    member rank : ::Int32, "rank", default: 0

    # An object that describes the savings opportunity for the instance
    # recommendation option. Savings opportunity includes the estimated
    # monthly savings amount and percentage.
    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # An object that describes the savings opportunity for the instance
    # recommendation option that includes Savings Plans and Reserved
    # Instances discounts. Savings opportunity includes the estimated
    # monthly savings and percentage.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::InstanceSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    # The level of effort required to migrate from the current instance type
    # to the recommended instance type.
    #
    # For example, the migration effort is `Low` if Amazon EMR is the
    # inferred workload type and an Amazon Web Services Graviton instance
    # type is recommended. The migration effort is `Medium` if a workload
    # type couldn't be inferred but an Amazon Web Services Graviton instance
    # type is recommended. The migration effort is `VeryLow` if both the
    # current and recommended instance types are of the same CPU
    # architecture.
    member migration_effort : (AWS::ComputeOptimizer::MigrationEffort | ::String), "migrationEffort", converter: AWS::ComputeOptimizer::Converters::MigrationEffort

    define_shape_methods
  end

  # Describes the savings estimation mode used for calculating savings
  # opportunity for Amazon EC2 instances.
  class InstanceSavingsEstimationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the source for calculating the savings opportunity for
    # Amazon EC2 instances.
    member source : (AWS::ComputeOptimizer::InstanceSavingsEstimationModeSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::InstanceSavingsEstimationModeSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InstanceSavingsEstimationModeSource, InstanceSavingsEstimationModeSource,
    {PublicPricing, "PublicPricing", ""},
    {CostExplorerRightsizing, "CostExplorerRightsizing", ""},
    {CostOptimizationHub, "CostOptimizationHub", ""},
  )

  # Describes the savings opportunity for instance recommendations after
  # applying the Savings Plans and Reserved Instances discounts.
  #
  # Savings opportunity after discounts represents the estimated monthly
  # savings you can achieve by implementing Compute Optimizer
  # recommendations.
  class InstanceSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # after applying the Savings Plans and Reserved Instances discounts.
    # This saving can be achieved by adopting Compute Optimizer’s EC2
    # instance recommendations.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # An object that describes the estimated monthly savings possible by
    # adopting Compute Optimizer’s Amazon EC2 instance recommendations.
    # This is based on pricing after applying the Savings Plans and Reserved
    # Instances discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::InstanceEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::InstanceState, InstanceState,
    {Pending, "pending", ""},
    {Running, "running", ""},
    {ShuttingDown, "shutting-down", ""},
    {Terminated, "terminated", ""},
    {Stopping, "stopping", ""},
    {Stopped, "stopped", ""},
  )

  struct InternalServerExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # An internal error has occurred. Try your call again.
  class InternalServerException < ServiceError
    cbor_error InternalServerExceptionPayload, message: message
  end

  struct InvalidParameterValueExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The value supplied for the input parameter is out of range or not valid.
  class InvalidParameterValueException < ServiceError
    cbor_error InvalidParameterValueExceptionPayload, message: message
  end

  # Describes a filter that returns a more specific list of recommendation
  # export jobs. Use this filter with the DescribeRecommendationExportJobs
  # action.
  #
  # You can use `EBSFilter` with the GetEBSVolumeRecommendations action,
  # `LambdaFunctionRecommendationFilter` with the
  # GetLambdaFunctionRecommendations action, and `Filter` with the
  # GetAutoScalingGroupRecommendations and GetEC2InstanceRecommendations
  # actions.
  class JobFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `ResourceType` to return export jobs of a specific resource
    # type (for example, `Ec2Instance`).
    #
    # Specify `JobStatus` to return export jobs with a specific status (e.g,
    # `Complete`).
    member name : (AWS::ComputeOptimizer::JobFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::JobFilterName

    # The value of the filter.
    #
    # The valid values for this parameter are as follows, depending on what
    # you specify for the `name` parameter:
    #
    # - Specify `Ec2Instance` or `AutoScalingGroup` if you specify the
    #   `name` parameter as `ResourceType`. There is no filter for EBS
    #   volumes because volume recommendations cannot be exported at this
    #   time.
    # - Specify `Queued`, `InProgress`, `Complete`, or `Failed` if you
    #   specify the `name` parameter as `JobStatus`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::JobFilterName, JobFilterName,
    {ResourceType, "ResourceType", ""},
    {JobStatus, "JobStatus", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::JobStatus, JobStatus,
    {Queued, "Queued", ""},
    {InProgress, "InProgress", ""},
    {Complete, "Complete", ""},
    {Failed, "Failed", ""},
  )

  # Describes the effective recommendation preferences for Lambda functions.
  class LambdaEffectiveRecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the savings estimation mode applied for calculating savings
    # opportunity for Lambda functions.
    member savings_estimation_mode : AWS::ComputeOptimizer::LambdaSavingsEstimationMode, "savingsEstimationMode"

    define_shape_methods
  end

  # Describes the estimated monthly savings possible for Lambda functions by
  # adopting Compute Optimizer recommendations. This is based on Lambda
  # functions pricing after applying Savings Plans discounts.
  class LambdaEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionMemoryMetricName, LambdaFunctionMemoryMetricName,
    {Duration, "Duration", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionMemoryMetricStatistic, LambdaFunctionMemoryMetricStatistic,
    {LowerBound, "LowerBound", ""},
    {UpperBound, "UpperBound", ""},
    {Expected, "Expected", ""},
  )

  # Describes a projected utilization metric of an Lambda function
  # recommendation option.
  class LambdaFunctionMemoryProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the projected utilization metric.
    member name : (AWS::ComputeOptimizer::LambdaFunctionMemoryMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionMemoryMetricName

    # The statistic of the projected utilization metric.
    member statistic : (AWS::ComputeOptimizer::LambdaFunctionMemoryMetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionMemoryMetricStatistic

    # The values of the projected utilization metrics.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes a recommendation option for an Lambda function.
  class LambdaFunctionMemoryRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The rank of the function recommendation option.
    #
    # The top recommendation option is ranked as `1`.
    member rank : ::Int32, "rank", default: 0

    # The memory size, in MB, of the function recommendation option.
    member memory_size : ::Int32, "memorySize", default: 0

    # An array of objects that describe the projected utilization metrics of
    # the function recommendation option.
    member projected_utilization_metrics : ::Array(AWS::ComputeOptimizer::LambdaFunctionMemoryProjectedMetric), "projectedUtilizationMetrics"

    # An object that describes the savings opportunity for the Lambda
    # function recommendation option. Savings opportunity includes the
    # estimated monthly savings amount and percentage.
    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # An object that describes the savings opportunity for the Lambda
    # recommendation option which includes Saving Plans discounts. Savings
    # opportunity includes the estimated monthly savings and percentage.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::LambdaSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionMetricName, LambdaFunctionMetricName,
    {Duration, "Duration", ""},
    {Memory, "Memory", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionMetricStatistic, LambdaFunctionMetricStatistic,
    {Maximum, "Maximum", ""},
    {Average, "Average", ""},
  )

  # Describes an Lambda function recommendation.
  class LambdaFunctionRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the current function.
    member function_arn : ::String, "functionArn"

    # The version number of the current function.
    member function_version : ::String, "functionVersion"

    # The Amazon Web Services account ID of the function.
    member account_id : ::String, "accountId"

    # The amount of memory, in MB, that's allocated to the current function.
    member current_memory_size : ::Int32, "currentMemorySize", default: 0

    # The number of times your function code was applied during the
    # look-back period.
    member number_of_invocations : ::Int64, "numberOfInvocations", default: 0_i64

    # An array of objects that describe the utilization metrics of the
    # function.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::LambdaFunctionUtilizationMetric), "utilizationMetrics"

    # The number of days for which utilization metrics were analyzed for the
    # function.
    member lookback_period_in_days : ::Float64, "lookbackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # The timestamp of when the function recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The finding classification of the function.
    #
    # Findings for functions include:
    #
    # - **`Optimized`** — The function is correctly provisioned to run
    #   your workload based on its current configuration and its utilization
    #   history. This finding classification does not include finding reason
    #   codes.
    # - **`NotOptimized`** — The function is performing at a higher level
    #   (over-provisioned) or at a lower level (under-provisioned) than
    #   required for your workload because its current configuration is not
    #   optimal. Over-provisioned resources might lead to unnecessary
    #   infrastructure cost, and under-provisioned resources might lead to
    #   poor application performance. This finding classification can
    #   include the `MemoryUnderprovisioned` and `MemoryUnderprovisioned`
    #   finding reason codes.
    # - **`Unavailable`** — Compute Optimizer was unable to generate a
    #   recommendation for the function. This could be because the function
    #   has not accumulated sufficient metric data, or the function does not
    #   qualify for a recommendation. This finding classification can
    #   include the `InsufficientData` and `Inconclusive` finding reason
    #   codes. Functions with a finding of unavailable are not returned
    #   unless you specify the `filter` parameter with a value of
    #   `Unavailable` in your `GetLambdaFunctionRecommendations` request.
    member finding : (AWS::ComputeOptimizer::LambdaFunctionRecommendationFinding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionRecommendationFinding

    # The reason for the finding classification of the function.
    #
    # **Note:**
    #
    # Functions that have a finding classification of `Optimized` don't have
    # a finding reason code.
    #
    # Finding reason codes for functions include:
    #
    # - **`MemoryOverprovisioned`** — The function is over-provisioned
    #   when its memory configuration can be sized down while still meeting
    #   the performance requirements of your workload. An over-provisioned
    #   function might lead to unnecessary infrastructure cost. This finding
    #   reason code is part of the `NotOptimized` finding classification.
    # - **`MemoryUnderprovisioned`** — The function is under-provisioned
    #   when its memory configuration doesn't meet the performance
    #   requirements of the workload. An under-provisioned function might
    #   lead to poor application performance. This finding reason code is
    #   part of the `NotOptimized` finding classification.
    # - **`InsufficientData`** — The function does not have sufficient
    #   metric data for Compute Optimizer to generate a recommendation. For
    #   more information, see the [Supported resources and
    #   requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    #   in the *Compute Optimizer User Guide*. This finding reason code is
    #   part of the `Unavailable` finding classification.
    # - **`Inconclusive`** — The function does not qualify for a
    #   recommendation because Compute Optimizer cannot generate a
    #   recommendation with a high degree of confidence. This finding reason
    #   code is part of the `Unavailable` finding classification.
    member finding_reason_codes : ::Array((AWS::ComputeOptimizer::LambdaFunctionRecommendationFindingReasonCode | ::String)), "findingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::LambdaFunctionRecommendationFindingReasonCode)

    # An array of objects that describe the memory configuration
    # recommendation options for the function.
    member memory_size_recommendation_options : ::Array(AWS::ComputeOptimizer::LambdaFunctionMemoryRecommendationOption), "memorySizeRecommendationOptions"

    # The risk of the current Lambda function not meeting the performance
    # needs of its workloads. The higher the risk, the more likely the
    # current Lambda function requires more memory.
    member current_performance_risk : (AWS::ComputeOptimizer::CurrentPerformanceRisk | ::String), "currentPerformanceRisk", converter: AWS::ComputeOptimizer::Converters::CurrentPerformanceRisk

    # Describes the effective recommendation preferences for Lambda
    # functions.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::LambdaEffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # A list of tags assigned to your Lambda function recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of Lambda function
  # recommendations. Use this filter with the
  # GetLambdaFunctionRecommendations action.
  #
  # You can use `EBSFilter` with the GetEBSVolumeRecommendations action,
  # `JobFilter` with the DescribeRecommendationExportJobs action, and
  # `Filter` with the GetAutoScalingGroupRecommendations and
  # GetEC2InstanceRecommendations actions.
  class LambdaFunctionRecommendationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification (for example, `NotOptimized`).
    #
    # Specify `FindingReasonCode` to return recommendations with a specific
    # finding reason code (for example, `MemoryUnderprovisioned`).
    #
    # You can filter your Lambda function recommendations by `tag:key` and
    # `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # Lambda function recommendations. Use the tag key in the filter name
    # and the tag value as the filter value. For example, to find all Lambda
    # function recommendations that have a tag with the key of `Owner` and
    # the value of `TeamA`, specify `tag:Owner` for the filter name and
    # `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your Lambda function
    # recommendations. Use this filter to find all of your Lambda function
    # recommendations that have a tag with a specific key. This doesn’t
    # consider the tag value. For example, you can find your Lambda function
    # recommendations with a tag key value of `Owner` or without any tag
    # keys assigned.
    member name : (AWS::ComputeOptimizer::LambdaFunctionRecommendationFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionRecommendationFilterName

    # The value of the filter.
    #
    # The valid values for this parameter are as follows, depending on what
    # you specify for the `name` parameter:
    #
    # - Specify `Optimized`, `NotOptimized`, or `Unavailable` if you specify
    #   the `name` parameter as `Finding`.
    # - Specify `MemoryOverprovisioned`, `MemoryUnderprovisioned`,
    #   `InsufficientData`, or `Inconclusive` if you specify the `name`
    #   parameter as `FindingReasonCode`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionRecommendationFilterName, LambdaFunctionRecommendationFilterName,
    {Finding, "Finding", ""},
    {FindingReasonCode, "FindingReasonCode", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionRecommendationFinding, LambdaFunctionRecommendationFinding,
    {Optimized, "Optimized", ""},
    {NotOptimized, "NotOptimized", ""},
    {Unavailable, "Unavailable", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaFunctionRecommendationFindingReasonCode, LambdaFunctionRecommendationFindingReasonCode,
    {MemoryOverProvisioned, "MemoryOverprovisioned", ""},
    {MemoryUnderProvisioned, "MemoryUnderprovisioned", ""},
    {InsufficientData, "InsufficientData", ""},
    {Inconclusive, "Inconclusive", ""},
  )

  # Describes a utilization metric of an Lambda function.
  class LambdaFunctionUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    #
    # The following utilization metrics are available:
    #
    # - `Duration` - The amount of time that your function code spends
    #   processing an event.
    # - `Memory` - The amount of memory used per invocation.
    member name : (AWS::ComputeOptimizer::LambdaFunctionMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionMetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::LambdaFunctionMetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::LambdaFunctionMetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the savings estimation used for calculating savings
  # opportunity for Lambda functions.
  class LambdaSavingsEstimationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the source for calculation of savings opportunity for Lambda
    # functions.
    member source : (AWS::ComputeOptimizer::LambdaSavingsEstimationModeSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::LambdaSavingsEstimationModeSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LambdaSavingsEstimationModeSource, LambdaSavingsEstimationModeSource,
    {PublicPricing, "PublicPricing", ""},
    {CostExplorerRightsizing, "CostExplorerRightsizing", ""},
    {CostOptimizationHub, "CostOptimizationHub", ""},
  )

  # Describes the savings opportunity for Lambda functions recommendations
  # after applying Savings Plans discounts.
  #
  # Savings opportunity represents the estimated monthly savings after
  # applying Savings Plans discounts. You can achieve this by implementing a
  # given Compute Optimizer recommendation.
  class LambdaSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer’s Lambda function recommendations.
    # This includes any applicable Savings Plans discounts.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute
    # Optimizer’s Lambda function recommendations. This includes any
    # applicable Savings Plans discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::LambdaEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the configuration of a license for an Amazon EC2 instance.
  class LicenseConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The current number of cores associated with the instance.
    member number_of_cores : ::Int32, "numberOfCores", default: 0

    # The instance type used in the license.
    member instance_type : ::String, "instanceType"

    # The operating system of the instance.
    member operating_system : ::String, "operatingSystem"

    # The edition of the license for the application that runs on the
    # instance.
    member license_edition : (AWS::ComputeOptimizer::LicenseEdition | ::String), "licenseEdition", converter: AWS::ComputeOptimizer::Converters::LicenseEdition

    # The name of the license for the application that runs on the instance.
    member license_name : (AWS::ComputeOptimizer::LicenseName | ::String), "licenseName", converter: AWS::ComputeOptimizer::Converters::LicenseName

    # The license type associated with the instance.
    member license_model : (AWS::ComputeOptimizer::LicenseModel | ::String), "licenseModel", converter: AWS::ComputeOptimizer::Converters::LicenseModel

    # The version of the license for the application that runs on the
    # instance.
    member license_version : ::String, "licenseVersion"

    # The list of metric sources required to generate recommendations for
    # commercial software licenses.
    member metrics_source : ::Array(AWS::ComputeOptimizer::MetricSource), "metricsSource"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseEdition, LicenseEdition,
    {Enterprise, "Enterprise", ""},
    {Standard, "Standard", ""},
    {Free, "Free", ""},
    {NoLicenseEditionFound, "NoLicenseEditionFound", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseFinding, LicenseFinding,
    {InsufficientMetrics, "InsufficientMetrics", ""},
    {Optimized, "Optimized", ""},
    {NotOptimized, "NotOptimized", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseFindingReasonCode, LicenseFindingReasonCode,
    {CwAppInsightsDisabled, "InvalidCloudWatchApplicationInsightsSetup", ""},
    {CwAppInsightsError, "CloudWatchApplicationInsightsError", ""},
    {LicenseOverProvisioned, "LicenseOverprovisioned", ""},
    {Optimized, "Optimized", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseModel, LicenseModel,
    {LicenseIncluded, "LicenseIncluded", ""},
    {BringYourOwnLicense, "BringYourOwnLicense", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseName, LicenseName,
    {Sqlserver, "SQLServer", ""},
  )

  # Describes a license recommendation for an EC2 instance.
  class LicenseRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN that identifies the Amazon EC2 instance.
    member resource_arn : ::String, "resourceArn"

    # The Amazon Web Services account ID of the license.
    member account_id : ::String, "accountId"

    # An object that describes the current configuration of an instance that
    # runs on a license.
    member current_license_configuration : AWS::ComputeOptimizer::LicenseConfiguration, "currentLicenseConfiguration"

    # The number of days for which utilization metrics were analyzed for an
    # instance that runs on a license.
    member lookback_period_in_days : ::Float64, "lookbackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # The timestamp of when the license recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The finding classification for an instance that runs on a license.
    #
    # Findings include:
    #
    # - `InsufficentMetrics` — When Compute Optimizer detects that your
    #   CloudWatch Application Insights isn't enabled or is enabled with
    #   insufficient permissions.
    # - `NotOptimized` — When Compute Optimizer detects that your EC2
    #   infrastructure isn't using any of the SQL server license features
    #   you're paying for, a license is considered not optimized.
    # - `Optimized` — When Compute Optimizer detects that all
    #   specifications of your license meet the performance requirements of
    #   your workload.
    member finding : (AWS::ComputeOptimizer::LicenseFinding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::LicenseFinding

    # The reason for the finding classification for an instance that runs on
    # a license.
    #
    # Finding reason codes include:
    #
    # - `Optimized` — All specifications of your license meet the
    #   performance requirements of your workload.
    # - `LicenseOverprovisioned` — A license is considered
    #   over-provisioned when your license can be downgraded while still
    #   meeting the performance requirements of your workload.
    # - `InvalidCloudwatchApplicationInsights` — CloudWatch Application
    #   Insights isn't configured properly.
    # - `CloudwatchApplicationInsightsError` — There is a CloudWatch
    #   Application Insights error.
    member finding_reason_codes : ::Array((AWS::ComputeOptimizer::LicenseFindingReasonCode | ::String)), "findingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::LicenseFindingReasonCode)

    # An array of objects that describe the license recommendation options.
    member license_recommendation_options : ::Array(AWS::ComputeOptimizer::LicenseRecommendationOption), "licenseRecommendationOptions"

    # A list of tags assigned to an EC2 instance.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of license
  # recommendations. Use this filter with the `GetLicenseRecommendation`
  # action.
  class LicenseRecommendationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification.
    #
    # Specify `FindingReasonCode` to return recommendations with a specific
    # finding reason code.
    #
    # You can filter your license recommendations by `tag:key` and `tag-key`
    # tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # license recommendations. Use the tag key in the filter name and the
    # tag value as the filter value. For example, to find all license
    # recommendations that have a tag with the key of `Owner` and the value
    # of `TeamA`, specify `tag:Owner` for the filter name and `TeamA` for
    # the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your license
    # recommendations. Use this filter to find all of your license
    # recommendations that have a tag with a specific key. This doesn’t
    # consider the tag value. For example, you can find your license
    # recommendations with a tag key value of `Owner` or without any tag
    # keys assigned.
    member name : (AWS::ComputeOptimizer::LicenseRecommendationFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::LicenseRecommendationFilterName

    # The value of the filter.
    #
    # The valid values for this parameter are as follows, depending on what
    # you specify for the `name` parameter:
    #
    # - If you specify the `name` parameter as `Finding`, then specify
    #   `Optimized`, `NotOptimized`, or `InsufficentMetrics`.
    # - If you specify the `name` parameter as `FindingReasonCode`, then
    #   specify `Optimized`, `LicenseOverprovisioned`,
    #   `InvalidCloudwatchApplicationInsights`, or
    #   `CloudwatchApplicationInsightsError`.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LicenseRecommendationFilterName, LicenseRecommendationFilterName,
    {LicenseFinding, "Finding", ""},
    {LicenseFindingReasonCode, "FindingReasonCode", ""},
    {LicenseName, "LicenseName", ""},
  )

  # Describes the recommendation options for licenses.
  class LicenseRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The rank of the license recommendation option.
    #
    # The top recommendation option is ranked as `1`.
    member rank : ::Int32, "rank", default: 0

    # The operating system of a license recommendation option.
    member operating_system : ::String, "operatingSystem"

    # The recommended edition of the license for the application that runs
    # on the instance.
    member license_edition : (AWS::ComputeOptimizer::LicenseEdition | ::String), "licenseEdition", converter: AWS::ComputeOptimizer::Converters::LicenseEdition

    # The recommended license type associated with the instance.
    member license_model : (AWS::ComputeOptimizer::LicenseModel | ::String), "licenseModel", converter: AWS::ComputeOptimizer::Converters::LicenseModel

    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request exceeds a limit of the service.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::LookBackPeriodPreference, LookBackPeriodPreference,
    {Days14, "DAYS_14", ""},
    {Days32, "DAYS_32", ""},
    {Days93, "DAYS_93", ""},
  )

  # The memory size configurations of a container.
  class MemorySizeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The amount of memory in the container.
    member memory : ::Int32, "memory"

    # The limit of memory reserve for the container.
    member memory_reservation : ::Int32, "memoryReservation"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::MetricName, MetricName,
    {Cpu, "Cpu", ""},
    {Memory, "Memory", ""},
    {EbsReadOpsPerSecond, "EBS_READ_OPS_PER_SECOND", ""},
    {EbsWriteOpsPerSecond, "EBS_WRITE_OPS_PER_SECOND", ""},
    {EbsReadBytesPerSecond, "EBS_READ_BYTES_PER_SECOND", ""},
    {EbsWriteBytesPerSecond, "EBS_WRITE_BYTES_PER_SECOND", ""},
    {DiskReadOpsPerSecond, "DISK_READ_OPS_PER_SECOND", ""},
    {DiskWriteOpsPerSecond, "DISK_WRITE_OPS_PER_SECOND", ""},
    {DiskReadBytesPerSecond, "DISK_READ_BYTES_PER_SECOND", ""},
    {DiskWriteBytesPerSecond, "DISK_WRITE_BYTES_PER_SECOND", ""},
    {NetworkInBytesPerSecond, "NETWORK_IN_BYTES_PER_SECOND", ""},
    {NetworkOutBytesPerSecond, "NETWORK_OUT_BYTES_PER_SECOND", ""},
    {NetworkPacketsInPerSecond, "NETWORK_PACKETS_IN_PER_SECOND", ""},
    {NetworkPacketsOutPerSecond, "NETWORK_PACKETS_OUT_PER_SECOND", ""},
    {GpuPercentage, "GPU_PERCENTAGE", ""},
    {GpuMemoryPercentage, "GPU_MEMORY_PERCENTAGE", ""},
  )

  # The list of metric sources required to generate recommendations for
  # commercial software licenses.
  class MetricSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the metric source provider.
    member provider : (AWS::ComputeOptimizer::MetricSourceProvider | ::String), "provider", converter: AWS::ComputeOptimizer::Converters::MetricSourceProvider

    # The ARN of the metric source provider.
    member provider_arn : ::String, "providerArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::MetricSourceProvider, MetricSourceProvider,
    {CloudWatchAppInsights, "CloudWatchApplicationInsights", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::MetricStatistic, MetricStatistic,
    {Maximum, "Maximum", ""},
    {Average, "Average", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::MigrationEffort, MigrationEffort,
    {VeryLow, "VeryLow", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  struct MissingAuthenticationTokenPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request must contain either a valid (registered) Amazon Web Services
  # access key ID or X.509 certificate.
  class MissingAuthenticationToken < ServiceError
    cbor_error MissingAuthenticationTokenPayload, message: message
  end

  struct OptInRequiredExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The account is not opted in to Compute Optimizer.
  class OptInRequiredException < ServiceError
    cbor_error OptInRequiredExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Order, Order,
    {Asc, "Asc", ""},
    {Desc, "Desc", ""},
  )

  # Describes how the recommendations are ordered.
  class OrderBy
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The dimension values to sort the recommendations.
    member dimension : (AWS::ComputeOptimizer::Dimension | ::String), "dimension", converter: AWS::ComputeOptimizer::Converters::Dimension

    # The order to sort the recommendations.
    member order : (AWS::ComputeOptimizer::Order | ::String), "order", converter: AWS::ComputeOptimizer::Converters::Order

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::PlatformDifference, PlatformDifference,
    {Hypervisor, "Hypervisor", ""},
    {NetworkInterface, "NetworkInterface", ""},
    {StorageInterface, "StorageInterface", ""},
    {InstanceStoreAvailability, "InstanceStoreAvailability", ""},
    {VirtualizationType, "VirtualizationType", ""},
    {Architecture, "Architecture", ""},
  )

  # The preference to control which resource type values are considered when
  # generating rightsizing recommendations. You can specify this preference
  # as a combination of include and exclude lists. You must specify either
  # an `includeList` or `excludeList`. If the preference is an empty set of
  # resource type values, an error occurs. For more information, see
  # [Rightsizing recommendation
  # preferences](https://docs.aws.amazon.com/compute-optimizer/latest/ug/rightsizing-preferences.html)
  # in the *Compute Optimizer User Guide*.
  #
  # **Note:**
  #
  # - This preference is only available for the Amazon EC2 instance and Auto
  #   Scaling group resource types.
  # - Compute Optimizer only supports the customization of
  #   `Ec2InstanceTypes`.
  class PreferredResource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of preferred resource to customize.
    #
    # **Note:**
    #
    # Compute Optimizer only supports the customization of
    # `Ec2InstanceTypes`.
    member name : (AWS::ComputeOptimizer::PreferredResourceName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::PreferredResourceName

    # The preferred resource type values to include in the recommendation
    # candidates. You can specify the exact resource type value, such as
    # m5.large, or use wild card expressions, such as m5. If this isn’t
    # specified, all supported resources are included by default. You can
    # specify up to 1000 values in this list.
    member include_list : ::Array(::String), "includeList"

    # The preferred resource type values to exclude from the recommendation
    # candidates. If this isn’t specified, all supported resources are
    # included by default. You can specify up to 1000 values in this list.
    member exclude_list : ::Array(::String), "excludeList"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::PreferredResourceName, PreferredResourceName,
    {Ec2InstanceTypes, "Ec2InstanceTypes", ""},
  )

  # Describes a projected utilization metric of a recommendation option,
  # such as an Amazon EC2 instance. This represents the projected
  # utilization of a recommendation option had you used that resource during
  # the analyzed period.
  #
  # Compare the utilization metric data of your resource against its
  # projected utilization metric data to determine the performance
  # difference between your current resource and the recommended option.
  #
  # **Note:**
  #
  # The `Cpu`, `Memory`, `GPU`, and `GPU_MEMORY` metrics are the only
  # projected utilization metrics returned when you run the
  # GetEC2RecommendationProjectedMetrics action. Additionally, these metrics
  # are only returned for resources with the unified CloudWatch agent
  # installed on them. For more information, see [Enabling Memory
  # Utilization with the CloudWatch
  # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent)
  # and [Enabling NVIDIA GPU utilization with the CloudWatch
  # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#nvidia-cw-agent).
  class ProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the projected utilization metric.
    #
    # The following projected utilization metrics are returned:
    #
    # - `Cpu` - The projected percentage of allocated EC2 compute units that
    #   would be in use on the recommendation option had you used that
    #   resource during the analyzed period. This metric identifies the
    #   processing power required to run an application on the
    #   recommendation option. Depending on the instance type, tools in your
    #   operating system can show a lower percentage than CloudWatch when
    #   the instance is not allocated a full processor core.
    # - `Memory` - The percentage of memory that would be in use on the
    #   recommendation option had you used that resource during the analyzed
    #   period. This metric identifies the amount of memory required to run
    #   an application on the recommendation option. Units: Percent The
    #   `Memory` metric is only returned for resources with the unified
    #   CloudWatch agent installed on them. For more information, see
    #   [Enabling Memory Utilization with the CloudWatch
    #   Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
    # - `GPU` - The projected percentage of allocated GPUs if you adjust
    #   your configurations to Compute Optimizer's recommendation option.
    # - `GPU_MEMORY` - The projected percentage of total GPU memory if you
    #   adjust your configurations to Compute Optimizer's recommendation
    #   option. The `GPU` and `GPU_MEMORY` metrics are only returned for
    #   resources with the unified CloudWatch Agent installed on them. For
    #   more information, see [Enabling NVIDIA GPU utilization with the
    #   CloudWatch
    #   Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#nvidia-cw-agent).
    member name : (AWS::ComputeOptimizer::MetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::MetricName

    # The timestamps of the projected utilization metric.
    member timestamps : ::Array(::Time), "timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The values of the projected utilization metrics.
    member values : ::Array(::Float64), "values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  class PutRecommendationPreferencesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The target resource type of the recommendation preference to create.
    #
    # The `Ec2Instance` option encompasses standalone instances and
    # instances that are part of Auto Scaling groups. The `AutoScalingGroup`
    # option encompasses only instances that are part of an Auto Scaling
    # group.
    member resource_type : (AWS::ComputeOptimizer::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::ResourceType, required: true

    # An object that describes the scope of the recommendation preference to
    # create.
    #
    # You can create recommendation preferences at the organization level
    # (for management accounts of an organization only), account level, and
    # resource level. For more information, see [Activating enhanced
    # infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    #
    # **Note:**
    #
    # You cannot create recommendation preferences for Auto Scaling groups
    # at the organization and account levels. You can create recommendation
    # preferences for Auto Scaling groups only at the resource level by
    # specifying a scope name of `ResourceArn` and a scope value of the Auto
    # Scaling group Amazon Resource Name (ARN). This will configure the
    # preference for all instances that are part of the specified Auto
    # Scaling group. You also cannot create recommendation preferences at
    # the resource level for instances that are part of an Auto Scaling
    # group. You can create recommendation preferences at the resource level
    # only for standalone instances.
    member scope : AWS::ComputeOptimizer::Scope, "scope"

    # The status of the enhanced infrastructure metrics recommendation
    # preference to create or update.
    #
    # Specify the `Active` status to activate the preference, or specify
    # `Inactive` to deactivate the preference.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member enhanced_infrastructure_metrics : (AWS::ComputeOptimizer::EnhancedInfrastructureMetrics | ::String), "enhancedInfrastructureMetrics", converter: AWS::ComputeOptimizer::Converters::EnhancedInfrastructureMetrics

    # The status of the inferred workload types recommendation preference to
    # create or update.
    #
    # **Note:**
    #
    # The inferred workload type feature is active by default. To deactivate
    # it, create a recommendation preference.
    #
    # Specify the `Inactive` status to deactivate the feature, or specify
    # `Active` to activate it.
    #
    # For more information, see [Inferred workload
    # types](https://docs.aws.amazon.com/compute-optimizer/latest/ug/inferred-workload-types.html)
    # in the *Compute Optimizer User Guide*.
    member inferred_workload_types : (AWS::ComputeOptimizer::InferredWorkloadTypesPreference | ::String), "inferredWorkloadTypes", converter: AWS::ComputeOptimizer::Converters::InferredWorkloadTypesPreference

    # The provider of the external metrics recommendation preference to
    # create or update.
    #
    # Specify a valid provider in the `source` field to activate the
    # preference. To delete this preference, see the
    # DeleteRecommendationPreferences action.
    #
    # This preference can only be set for the `Ec2Instance` resource type.
    #
    # For more information, see [External metrics
    # ingestion](https://docs.aws.amazon.com/compute-optimizer/latest/ug/external-metrics-ingestion.html)
    # in the *Compute Optimizer User Guide*.
    member external_metrics_preference : AWS::ComputeOptimizer::ExternalMetricsPreference, "externalMetricsPreference"

    # The preference to control the number of days the utilization metrics
    # of the Amazon Web Services resource are analyzed. When this preference
    # isn't specified, we use the default value `DAYS_14`.
    #
    # You can only set this preference for the Amazon EC2 instance, Auto
    # Scaling group, Amazon EBS volume, Amazon ECS service on Fargate,
    # Amazon RDS DB instance, and Aurora DB cluster storage resource types.
    #
    # **Note:**
    #
    # - Lookback period preferences for Amazon EC2 instances, Amazon EBS
    #   volumes, Amazon ECS services, Amazon RDS DB instances, and Aurora DB
    #   cluster storage resource types can be set at the organization,
    #   account, and resource levels.
    # - Auto Scaling group lookback preferences can only be set at the
    #   resource level.
    # - Amazon EBS volume lookback preferences can be set at the
    #   organization, account, and resource levels.
    # - Amazon ECS service on Fargate lookback preferences can be set at the
    #   organization, account, and resource levels.
    # - Amazon RDS DB instance lookback preferences can be set at the
    #   organization, account, and resource levels.
    # - Aurora DB cluster storage lookback preferences can be set at the
    #   organization, account, and resource levels.
    # - Changing the lookback period for Amazon EBS volumes to 14 days does
    #   not affect the 32-day lookback period used to determine whether an
    #   Amazon EBS volume is unattached.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    # The preference to control the resource’s CPU utilization threshold,
    # CPU utilization headroom, and memory utilization headroom. When this
    # preference isn't specified, we use the following default values.
    #
    # CPU utilization:
    #
    # - `P99_5` for threshold
    # - `PERCENT_20` for headroom
    #
    # Memory utilization:
    #
    # - `PERCENT_20` for headroom
    #
    # **Note:**
    #
    # - You can only set CPU and memory utilization preferences for the
    #   Amazon EC2 instance resource type.
    # - The threshold setting isn’t available for memory utilization.
    member utilization_preferences : ::Array(AWS::ComputeOptimizer::UtilizationPreference), "utilizationPreferences"

    # The preference to control which resource type values are considered
    # when generating rightsizing recommendations. You can specify this
    # preference as a combination of include and exclude lists. You must
    # specify either an `includeList` or `excludeList`. If the preference is
    # an empty set of resource type values, an error occurs.
    #
    # **Note:**
    #
    # You can only set this preference for the Amazon EC2 instance, Auto
    # Scaling group, Amazon EBS volume, Amazon ECS service, Amazon RDS DB
    # instance, and Aurora DB cluster storage resource types.
    member preferred_resources : ::Array(AWS::ComputeOptimizer::PreferredResource), "preferredResources"

    # The status of the savings estimation mode preference to create or
    # update.
    #
    # Specify the `AfterDiscounts` status to activate the preference, or
    # specify `BeforeDiscounts` to deactivate the preference.
    #
    # Only the account manager or delegated administrator of your
    # organization can activate this preference.
    #
    # For more information, see [Savings estimation
    # mode](https://docs.aws.amazon.com/compute-optimizer/latest/ug/savings-estimation-mode.html)
    # in the *Compute Optimizer User Guide*.
    member savings_estimation_mode : (AWS::ComputeOptimizer::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::ComputeOptimizer::Converters::SavingsEstimationMode

    define_shape_methods
  end

  class PutRecommendationPreferencesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSCurrentInstancePerformanceRisk, RDSCurrentInstancePerformanceRisk,
    {VeryLow, "VeryLow", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  # Describes the recommendation options for a DB instance.
  class RDSDBInstanceRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the DB instance class recommendation option for your Amazon
    # Aurora or RDS database.
    member db_instance_class : ::String, "dbInstanceClass"

    # An array of objects that describe the projected utilization metrics of
    # the DB instance recommendation option.
    member projected_utilization_metrics : ::Array(AWS::ComputeOptimizer::RDSDBUtilizationMetric), "projectedUtilizationMetrics"

    # The performance risk of the DB instance recommendation option.
    member performance_risk : ::Float64, "performanceRisk", default: 0.0, converter: AWS::JSON::Float64Converter

    # The rank identifier of the DB instance recommendation option.
    member rank : ::Int32, "rank", default: 0

    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # Describes the savings opportunity for Amazon Aurora and RDS database
    # recommendations or for the recommendation option.
    #
    # Savings opportunity represents the estimated monthly savings after
    # applying Savings Plans discounts. You can achieve this by implementing
    # a given Compute Optimizer recommendation.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::RDSInstanceSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSDBMetricName, RDSDBMetricName,
    {Cpu, "CPU", ""},
    {Memory, "Memory", ""},
    {EbsVolumeStorageSpaceUtilization, "EBSVolumeStorageSpaceUtilization", ""},
    {NetworkReceiveThroughput, "NetworkReceiveThroughput", ""},
    {NetworkTransmitThroughput, "NetworkTransmitThroughput", ""},
    {EbsVolumeReadIops, "EBSVolumeReadIOPS", ""},
    {EbsVolumeWriteIops, "EBSVolumeWriteIOPS", ""},
    {EbsVolumeReadThroughput, "EBSVolumeReadThroughput", ""},
    {EbsVolumeWriteThroughput, "EBSVolumeWriteThroughput", ""},
    {DatabaseConnections, "DatabaseConnections", ""},
    {StorageNetworkReceiveThroughput, "StorageNetworkReceiveThroughput", ""},
    {StorageNetworkTransmitThroughput, "StorageNetworkTransmitThroughput", ""},
    {AuroraMemoryHealthState, "AuroraMemoryHealthState", ""},
    {AuroraMemoryNumDeclinedSql, "AuroraMemoryNumDeclinedSql", ""},
    {AuroraMemoryNumKillConnTotal, "AuroraMemoryNumKillConnTotal", ""},
    {AuroraMemoryNumKillQueryTotal, "AuroraMemoryNumKillQueryTotal", ""},
    {ReadIopsEphemeralStorage, "ReadIOPSEphemeralStorage", ""},
    {WriteIopsEphemeralStorage, "WriteIOPSEphemeralStorage", ""},
    {VolumeReadIops, "VolumeReadIOPs", ""},
    {VolumeBytesUsed, "VolumeBytesUsed", ""},
    {VolumeWriteIops, "VolumeWriteIOPs", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSDBMetricStatistic, RDSDBMetricStatistic,
    {Maximum, "Maximum", ""},
    {Minimum, "Minimum", ""},
    {Average, "Average", ""},
  )

  # Describes an Amazon Aurora and RDS database recommendation.
  class RDSDBRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the current Amazon Aurora or RDS database.
    #
    # The following is the format of the ARN:
    #
    # `arn:aws:rds:{region}:{accountId}:db:{resourceName}`
    member resource_arn : ::String, "resourceArn"

    # The Amazon Web Services account ID of the Amazon Aurora or RDS
    # database.
    member account_id : ::String, "accountId"

    # The engine of the DB instance.
    member engine : ::String, "engine"

    # The database engine version.
    member engine_version : ::String, "engineVersion"

    # The promotion tier for the Aurora instance.
    member promotion_tier : ::Int32, "promotionTier"

    # The DB instance class of the current Aurora or RDS DB instance.
    member current_db_instance_class : ::String, "currentDBInstanceClass"

    # The configuration of the current DB storage.
    member current_storage_configuration : AWS::ComputeOptimizer::DBStorageConfiguration, "currentStorageConfiguration"

    # The identifier for DB cluster.
    member db_cluster_identifier : ::String, "dbClusterIdentifier"

    # This indicates if the DB instance is idle or not.
    member idle : (AWS::ComputeOptimizer::Idle | ::String), "idle", converter: AWS::ComputeOptimizer::Converters::Idle

    # The finding classification of an Amazon Aurora and RDS DB instance.
    #
    # For more information about finding classifications, see [Finding
    # classifications for Aurora and RDS
    # databases](https://docs.aws.amazon.com/compute-optimizer/latest/ug/view-rds-recommendations.html#rds-recommendations-findings)
    # in the *Compute Optimizer User Guide*.
    member instance_finding : (AWS::ComputeOptimizer::RDSInstanceFinding | ::String), "instanceFinding", converter: AWS::ComputeOptimizer::Converters::RDSInstanceFinding

    # The finding classification of Amazon RDS DB instance storage.
    #
    # For more information about finding classifications, see [Finding
    # classifications for Aurora and RDS
    # databases](https://docs.aws.amazon.com/compute-optimizer/latest/ug/view-rds-recommendations.html#rds-recommendations-findings)
    # in the *Compute Optimizer User Guide*.
    member storage_finding : (AWS::ComputeOptimizer::RDSStorageFinding | ::String), "storageFinding", converter: AWS::ComputeOptimizer::Converters::RDSStorageFinding

    # The reason for the finding classification of a DB instance.
    member instance_finding_reason_codes : ::Array((AWS::ComputeOptimizer::RDSInstanceFindingReasonCode | ::String)), "instanceFindingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::RDSInstanceFindingReasonCode)

    # The performance risk for the current DB instance.
    member current_instance_performance_risk : (AWS::ComputeOptimizer::RDSCurrentInstancePerformanceRisk | ::String), "currentInstancePerformanceRisk", converter: AWS::ComputeOptimizer::Converters::RDSCurrentInstancePerformanceRisk

    # The level of variation in monthly I/O costs for the current DB storage
    # configuration.
    member current_storage_estimated_monthly_volume_io_ps_cost_variation : (AWS::ComputeOptimizer::RDSEstimatedMonthlyVolumeIOPsCostVariation | ::String), "currentStorageEstimatedMonthlyVolumeIOPsCostVariation", converter: AWS::ComputeOptimizer::Converters::RDSEstimatedMonthlyVolumeIOPsCostVariation

    # The reason for the finding classification of RDS DB instance storage.
    member storage_finding_reason_codes : ::Array((AWS::ComputeOptimizer::RDSStorageFindingReasonCode | ::String)), "storageFindingReasonCodes", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::RDSStorageFindingReasonCode)

    # An array of objects that describe the recommendation options for the
    # RDS DB instance.
    member instance_recommendation_options : ::Array(AWS::ComputeOptimizer::RDSDBInstanceRecommendationOption), "instanceRecommendationOptions"

    # An array of objects that describe the recommendation options for DB
    # instance storage.
    member storage_recommendation_options : ::Array(AWS::ComputeOptimizer::RDSDBStorageRecommendationOption), "storageRecommendationOptions"

    # An array of objects that describe the utilization metrics of the DB
    # instance.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::RDSDBUtilizationMetric), "utilizationMetrics"

    # Describes the effective recommendation preferences for DB instances.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::RDSEffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # The number of days the DB instance utilization metrics were analyzed.
    member lookback_period_in_days : ::Float64, "lookbackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # The timestamp of when the DB instance recommendation was last
    # generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # A list of tags assigned to your DB instance recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Describes a filter that returns a more specific list of DB instance
  # recommendations. Use this filter with the GetECSServiceRecommendations
  # action.
  class RDSDBRecommendationFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the filter.
    #
    # Specify `Finding` to return recommendations with a specific finding
    # classification.
    #
    # You can filter your DB instance recommendations by `tag:key` and
    # `tag-key` tags.
    #
    # A `tag:key` is a key and value combination of a tag assigned to your
    # DB instance recommendations. Use the tag key in the filter name and
    # the tag value as the filter value. For example, to find all DB
    # instance recommendations that have a tag with the key of `Owner` and
    # the value of `TeamA`, specify `tag:Owner` for the filter name and
    # `TeamA` for the filter value.
    #
    # A `tag-key` is the key of a tag assigned to your DB instance
    # recommendations. Use this filter to find all of your DB instance
    # recommendations that have a tag with a specific key. This doesn’t
    # consider the tag value. For example, you can find your DB instance
    # recommendations with a tag key value of `Owner` or without any tag
    # keys assigned.
    member name : (AWS::ComputeOptimizer::RDSDBRecommendationFilterName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::RDSDBRecommendationFilterName

    # The value of the filter.
    member values : ::Array(::String), "values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSDBRecommendationFilterName, RDSDBRecommendationFilterName,
    {InstanceFinding, "InstanceFinding", ""},
    {InstanceFindingReasonCode, "InstanceFindingReasonCode", ""},
    {StorageFinding, "StorageFinding", ""},
    {StorageFindingReasonCode, "StorageFindingReasonCode", ""},
    {Idle, "Idle", ""},
  )

  # Describes the recommendation options for DB storage.
  class RDSDBStorageRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The recommended storage configuration.
    member storage_configuration : AWS::ComputeOptimizer::DBStorageConfiguration, "storageConfiguration"

    # The rank identifier of the DB storage recommendation option.
    member rank : ::Int32, "rank", default: 0

    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # Describes the savings opportunity for DB storage recommendations or
    # for the recommendation option.
    #
    # Savings opportunity represents the estimated monthly savings after
    # applying Savings Plans discounts. You can achieve this by implementing
    # a given Compute Optimizer recommendation.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::RDSStorageSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    # The projected level of variation in monthly I/O costs for the DB
    # storage recommendation option.
    member estimated_monthly_volume_io_ps_cost_variation : (AWS::ComputeOptimizer::RDSEstimatedMonthlyVolumeIOPsCostVariation | ::String), "estimatedMonthlyVolumeIOPsCostVariation", converter: AWS::ComputeOptimizer::Converters::RDSEstimatedMonthlyVolumeIOPsCostVariation

    define_shape_methods
  end

  # Describes the utilization metric of an Amazon Aurora and RDS database.
  #
  # To determine the performance difference between your current DB instance
  # and the recommended option, compare the utilization metric data of your
  # service against its projected utilization metric data.
  class RDSDBUtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    member name : (AWS::ComputeOptimizer::RDSDBMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::RDSDBMetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::RDSDBMetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::RDSDBMetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes the projected metrics of an Amazon Aurora and RDS database
  # recommendation option.
  #
  # To determine the performance difference between your current Amazon
  # Aurora and RDS database and the recommended option, compare the metric
  # data of your service against its projected metric data.
  class RDSDatabaseProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the projected metric.
    member name : (AWS::ComputeOptimizer::RDSDBMetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::RDSDBMetricName

    # The timestamps of the projected metric.
    member timestamps : ::Array(::Time), "timestamps", converter: ::JSON::ArrayConverter(AWS::JSON::EpochSecondsConverter)

    # The values for the projected metric.
    member values : ::Array(::Float64), "values", converter: ::JSON::ArrayConverter(AWS::JSON::Float64Converter)

    define_shape_methods
  end

  # Describes the projected metrics of an Amazon Aurora and RDS database
  # recommendation option.
  #
  # To determine the performance difference between your current Amazon
  # Aurora and RDS database and the recommended option, compare the metric
  # data of your service against its projected metric data.
  class RDSDatabaseRecommendedOptionProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The recommended DB instance class for the Amazon Aurora or RDS
    # database.
    member recommended_db_instance_class : ::String, "recommendedDBInstanceClass"

    # The rank identifier of the Amazon Aurora or RDS DB instance
    # recommendation option.
    member rank : ::Int32, "rank", default: 0

    # An array of objects that describe the projected metric.
    member projected_metrics : ::Array(AWS::ComputeOptimizer::RDSDatabaseProjectedMetric), "projectedMetrics"

    define_shape_methods
  end

  # Describes the effective recommendation preferences for Amazon Aurora and
  # RDS databases.
  class RDSEffectiveRecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the CPU vendor and architecture for DB instance
    # recommendations.
    member cpu_vendor_architectures : ::Array((AWS::ComputeOptimizer::CpuVendorArchitecture | ::String)), "cpuVendorArchitectures", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::CpuVendorArchitecture)

    # Describes the activation status of the enhanced infrastructure metrics
    # preference.
    #
    # A status of `Active` confirms that the preference is applied in the
    # latest recommendation refresh, and a status of `Inactive` confirms
    # that it's not yet applied to recommendations.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member enhanced_infrastructure_metrics : (AWS::ComputeOptimizer::EnhancedInfrastructureMetrics | ::String), "enhancedInfrastructureMetrics", converter: AWS::ComputeOptimizer::Converters::EnhancedInfrastructureMetrics

    # The number of days the utilization metrics of the DB instance are
    # analyzed.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    # Describes the savings estimation mode preference applied for
    # calculating savings opportunity for DB instances.
    member savings_estimation_mode : AWS::ComputeOptimizer::RDSSavingsEstimationMode, "savingsEstimationMode"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSEstimatedMonthlyVolumeIOPsCostVariation, RDSEstimatedMonthlyVolumeIOPsCostVariation,
    {None, "None", ""},
    {Low, "Low", ""},
    {Medium, "Medium", ""},
    {High, "High", ""},
  )

  # Describes the estimated monthly savings possible for DB instances by
  # adopting Compute Optimizer recommendations. This is based on DB instance
  # pricing after applying Savings Plans discounts.
  class RDSInstanceEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings for DB instances.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSInstanceFinding, RDSInstanceFinding,
    {Optimized, "Optimized", ""},
    {UnderProvisioned, "Underprovisioned", ""},
    {OverProvisioned, "Overprovisioned", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSInstanceFindingReasonCode, RDSInstanceFindingReasonCode,
    {CpuOverProvisioned, "CPUOverprovisioned", ""},
    {NetworkBandwidthOverProvisioned, "NetworkBandwidthOverprovisioned", ""},
    {EbsIopsOverProvisioned, "EBSIOPSOverprovisioned", ""},
    {EbsIopsUnderProvisioned, "EBSIOPSUnderprovisioned", ""},
    {EbsThroughputOverProvisioned, "EBSThroughputOverprovisioned", ""},
    {CpuUnderProvisioned, "CPUUnderprovisioned", ""},
    {NetworkBandwidthUnderProvisioned, "NetworkBandwidthUnderprovisioned", ""},
    {EbsThroughputUnderProvisioned, "EBSThroughputUnderprovisioned", ""},
    {NewGenerationDbInstanceClassAvailable, "NewGenerationDBInstanceClassAvailable", ""},
    {NewEngineVersionAvailable, "NewEngineVersionAvailable", ""},
    {DbClusterWriterUnderProvisioned, "DBClusterWriterUnderprovisioned", ""},
    {MemoryUnderProvisioned, "MemoryUnderprovisioned", ""},
    {InstanceStorageReadIopsUnderProvisioned, "InstanceStorageReadIOPSUnderprovisioned", ""},
    {InstanceStorageWriteIopsUnderProvisioned, "InstanceStorageWriteIOPSUnderprovisioned", ""},
  )

  # Describes the savings opportunity for DB instance recommendations after
  # applying Savings Plans discounts.
  #
  # Savings opportunity represents the estimated monthly savings after
  # applying Savings Plans discounts. You can achieve this by implementing a
  # given Compute Optimizer recommendation.
  class RDSInstanceSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer’s DB instance recommendations. This
    # includes any applicable Savings Plans discounts.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute
    # Optimizer’s DB instance recommendations. This includes any
    # applicable Savings Plans discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::RDSInstanceEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the savings estimation mode used for calculating savings
  # opportunity for DB instances.
  class RDSSavingsEstimationMode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Describes the source for calculating the savings opportunity for DB
    # instances.
    member source : (AWS::ComputeOptimizer::RDSSavingsEstimationModeSource | ::String), "source", converter: AWS::ComputeOptimizer::Converters::RDSSavingsEstimationModeSource

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSSavingsEstimationModeSource, RDSSavingsEstimationModeSource,
    {PublicPricing, "PublicPricing", ""},
    {CostExplorerRightsizing, "CostExplorerRightsizing", ""},
    {CostOptimizationHub, "CostOptimizationHub", ""},
  )

  # Describes the estimated monthly savings possible for DB instance storage
  # by adopting Compute Optimizer recommendations. This is based on DB
  # instance pricing after applying Savings Plans discounts.
  class RDSStorageEstimatedMonthlySavings
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The currency of the estimated monthly savings.
    member currency : (AWS::ComputeOptimizer::Currency | ::String), "currency", converter: AWS::ComputeOptimizer::Converters::Currency

    # The value of the estimated monthly savings for DB instance storage.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSStorageFinding, RDSStorageFinding,
    {Optimized, "Optimized", ""},
    {UnderProvisioned, "Underprovisioned", ""},
    {OverProvisioned, "Overprovisioned", ""},
    {NotOptimized, "NotOptimized", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RDSStorageFindingReasonCode, RDSStorageFindingReasonCode,
    {EbsVolumeAllocatedStorageUnderProvisioned, "EBSVolumeAllocatedStorageUnderprovisioned", ""},
    {EbsVolumeThroughputUnderProvisioned, "EBSVolumeThroughputUnderprovisioned", ""},
    {EbsVolumeIopsOverProvisioned, "EBSVolumeIOPSOverprovisioned", ""},
    {EbsVolumeThroughputOverProvisioned, "EBSVolumeThroughputOverprovisioned", ""},
    {NewGenerationStorageTypeAvailable, "NewGenerationStorageTypeAvailable", ""},
    {DbClusterStorageOptionAvailable, "DBClusterStorageOptionAvailable", ""},
    {DbClusterStorageSavingsAvailable, "DBClusterStorageSavingsAvailable", ""},
  )

  # Describes the savings opportunity for Amazon RDS storage recommendations
  # after applying Savings Plans discounts.
  #
  # Savings opportunity represents the estimated monthly savings after
  # applying Savings Plans discounts. You can achieve this by implementing a
  # given Compute Optimizer recommendation.
  class RDSStorageSavingsOpportunityAfterDiscounts
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer’s DB instance storage recommendations.
    # This includes any applicable Savings Plans discounts.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # The estimated monthly savings possible by adopting Compute
    # Optimizer’s DB instance storage recommendations. This includes any
    # applicable Savings Plans discounts.
    member estimated_monthly_savings : AWS::ComputeOptimizer::RDSStorageEstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # A summary of a finding reason code.
  class ReasonCodeSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the finding reason code.
    member name : (AWS::ComputeOptimizer::FindingReasonCode | ::String), "name", converter: AWS::ComputeOptimizer::Converters::FindingReasonCode

    # The value of the finding reason code summary.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # Describes a recommendation export job.
  #
  # Use the DescribeRecommendationExportJobs action to view your
  # recommendation export jobs.
  #
  # Use the ExportAutoScalingGroupRecommendations or
  # ExportEC2InstanceRecommendations actions to request an export of your
  # recommendations.
  class RecommendationExportJob
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identification number of the export job.
    member job_id : ::String, "jobId"

    # An object that describes the destination of the export file.
    member destination : AWS::ComputeOptimizer::ExportDestination, "destination"

    # The resource type of the exported recommendations.
    member resource_type : (AWS::ComputeOptimizer::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::ResourceType

    # The status of the export job.
    member status : (AWS::ComputeOptimizer::JobStatus | ::String), "status", converter: AWS::ComputeOptimizer::Converters::JobStatus

    # The timestamp of when the export job was created.
    member creation_timestamp : ::Time, "creationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The timestamp of when the export job was last updated.
    member last_updated_timestamp : ::Time, "lastUpdatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The reason for an export job failure.
    member failure_reason : ::String, "failureReason"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RecommendationPreferenceName, RecommendationPreferenceName,
    {EnhancedInfrastructureMetrics, "EnhancedInfrastructureMetrics", ""},
    {InferredWorkloadTypes, "InferredWorkloadTypes", ""},
    {ExternalMetricsPreference, "ExternalMetricsPreference", ""},
    {LookbackPeriodPreference, "LookBackPeriodPreference", ""},
    {PreferredResources, "PreferredResources", ""},
    {UtilizationPreferences, "UtilizationPreferences", ""},
  )

  # Describes the recommendation preferences to return in the response of a
  # GetAutoScalingGroupRecommendations, GetEC2InstanceRecommendations,
  # GetEC2RecommendationProjectedMetrics, GetRDSDatabaseRecommendations, and
  # GetRDSDatabaseRecommendationProjectedMetrics request.
  class RecommendationPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Specifies the CPU vendor and architecture for Amazon EC2 instance and
    # Auto Scaling group recommendations.
    #
    # For example, when you specify `AWS_ARM64` with:
    #
    # - A GetEC2InstanceRecommendations or
    #   GetAutoScalingGroupRecommendations request, Compute Optimizer
    #   returns recommendations that consist of Graviton instance types
    #   only.
    # - A GetEC2RecommendationProjectedMetrics request, Compute Optimizer
    #   returns projected utilization metrics for Graviton instance type
    #   recommendations only.
    # - A ExportEC2InstanceRecommendations or
    #   ExportAutoScalingGroupRecommendations request, Compute Optimizer
    #   exports recommendations that consist of Graviton instance types
    #   only.
    member cpu_vendor_architectures : ::Array((AWS::ComputeOptimizer::CpuVendorArchitecture | ::String)), "cpuVendorArchitectures", converter: ::JSON::ArrayConverter(AWS::ComputeOptimizer::Converters::CpuVendorArchitecture)

    define_shape_methods
  end

  # Describes a recommendation preference.
  class RecommendationPreferencesDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that describes the scope of the recommendation preference.
    #
    # Recommendation preferences can be created at the organization level
    # (for management accounts of an organization only), account level, and
    # resource level. For more information, see [Activating enhanced
    # infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member scope : AWS::ComputeOptimizer::Scope, "scope"

    # The target resource type of the recommendation preference to create.
    #
    # The `Ec2Instance` option encompasses standalone instances and
    # instances that are part of Auto Scaling groups. The `AutoScalingGroup`
    # option encompasses only instances that are part of an Auto Scaling
    # group.
    member resource_type : (AWS::ComputeOptimizer::ResourceType | ::String), "resourceType", converter: AWS::ComputeOptimizer::Converters::ResourceType

    # The status of the enhanced infrastructure metrics recommendation
    # preference.
    #
    # When the recommendations page is refreshed, a status of `Active`
    # confirms that the preference is applied to the recommendations, and a
    # status of `Inactive` confirms that the preference isn't yet applied to
    # recommendations.
    #
    # For more information, see [Enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    member enhanced_infrastructure_metrics : (AWS::ComputeOptimizer::EnhancedInfrastructureMetrics | ::String), "enhancedInfrastructureMetrics", converter: AWS::ComputeOptimizer::Converters::EnhancedInfrastructureMetrics

    # The status of the inferred workload types recommendation preference.
    #
    # When the recommendations page is refreshed, a status of `Active`
    # confirms that the preference is applied to the recommendations, and a
    # status of `Inactive` confirms that the preference isn't yet applied to
    # recommendations.
    member inferred_workload_types : (AWS::ComputeOptimizer::InferredWorkloadTypesPreference | ::String), "inferredWorkloadTypes", converter: AWS::ComputeOptimizer::Converters::InferredWorkloadTypesPreference

    # An object that describes the external metrics recommendation
    # preference.
    #
    # If the preference is applied in the latest recommendation refresh, an
    # object with a valid `source` value appears in the response. If the
    # preference isn't applied to the recommendations already, then this
    # object doesn't appear in the response.
    member external_metrics_preference : AWS::ComputeOptimizer::ExternalMetricsPreference, "externalMetricsPreference"

    # The preference to control the number of days the utilization metrics
    # of the Amazon Web Services resource are analyzed. If the preference
    # isn’t set, this object is null.
    member look_back_period : (AWS::ComputeOptimizer::LookBackPeriodPreference | ::String), "lookBackPeriod", converter: AWS::ComputeOptimizer::Converters::LookBackPeriodPreference

    # The preference to control the resource’s CPU utilization threshold,
    # CPU utilization headroom, and memory utilization headroom. If the
    # preference isn’t set, this object is null.
    #
    # **Note:**
    #
    # This preference is only available for the Amazon EC2 instance resource
    # type.
    member utilization_preferences : ::Array(AWS::ComputeOptimizer::UtilizationPreference), "utilizationPreferences"

    # The preference to control which resource type values are considered
    # when generating rightsizing recommendations. This object resolves any
    # wildcard expressions and returns the effective list of candidate
    # resource type values. If the preference isn’t set, this object is
    # null.
    member preferred_resources : ::Array(AWS::ComputeOptimizer::EffectivePreferredResource), "preferredResources"

    # Describes the savings estimation mode used for calculating savings
    # opportunity.
    #
    # Only the account manager or delegated administrator of your
    # organization can activate this preference.
    member savings_estimation_mode : (AWS::ComputeOptimizer::SavingsEstimationMode | ::String), "savingsEstimationMode", converter: AWS::ComputeOptimizer::Converters::SavingsEstimationMode

    define_shape_methods
  end

  # Describes the source of a recommendation, such as an Amazon EC2 instance
  # or Auto Scaling group.
  class RecommendationSource
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the recommendation source.
    member recommendation_source_arn : ::String, "recommendationSourceArn"

    # The resource type of the recommendation source.
    member recommendation_source_type : (AWS::ComputeOptimizer::RecommendationSourceType | ::String), "recommendationSourceType", converter: AWS::ComputeOptimizer::Converters::RecommendationSourceType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::RecommendationSourceType, RecommendationSourceType,
    {Ec2Instance, "Ec2Instance", ""},
    {AutoScalingGroup, "AutoScalingGroup", ""},
    {EbsVolume, "EbsVolume", ""},
    {LambdaFunction, "LambdaFunction", ""},
    {EcsService, "EcsService", ""},
    {License, "License", ""},
    {RdsDbInstance, "RdsDBInstance", ""},
    {RdsDbInstanceStorage, "RdsDBInstanceStorage", ""},
    {AuroraDbClusterStorage, "AuroraDBClusterStorage", ""},
    {NatGateway, "NatGateway", ""},
    {DynamoDbTable, "DynamoDBTable", ""},
    {ElastiCacheCluster, "ElastiCacheCluster", ""},
    {MemoryDbCluster, "MemoryDBCluster", ""},
    {DocumentDbCluster, "DocumentDBCluster", ""},
    {Workspaces, "WorkSpaces", ""},
    {SageMakerEndpoint, "SageMakerEndpoint", ""},
  )

  # A summary of a recommendation.
  class RecommendationSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describe a recommendation summary.
    member summaries : ::Array(AWS::ComputeOptimizer::Summary), "summaries"

    # Describes the findings summary of the idle resources.
    member idle_summaries : ::Array(AWS::ComputeOptimizer::IdleSummary), "idleSummaries"

    # The resource type that the recommendation summary applies to.
    member recommendation_resource_type : (AWS::ComputeOptimizer::RecommendationSourceType | ::String), "recommendationResourceType", converter: AWS::ComputeOptimizer::Converters::RecommendationSourceType

    # The Amazon Web Services account ID of the recommendation summary.
    member account_id : ::String, "accountId"

    # An object that describes the savings opportunity for a given resource
    # type. Savings opportunity includes the estimated monthly savings
    # amount and percentage.
    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    member idle_savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "idleSavingsOpportunity"

    member aggregated_savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "aggregatedSavingsOpportunity"

    # An object that describes the performance risk ratings for a given
    # resource type.
    member current_performance_risk_ratings : AWS::ComputeOptimizer::CurrentPerformanceRiskRatings, "currentPerformanceRiskRatings"

    # An array of objects that describes the estimated monthly saving
    # amounts for the instances running on the specified
    # `inferredWorkloadTypes`. The array contains the top five savings
    # opportunites for the instances that run inferred workload types.
    member inferred_workload_savings : ::Array(AWS::ComputeOptimizer::InferredWorkloadSaving), "inferredWorkloadSavings"

    define_shape_methods
  end

  # Describes a projected utilization metric of a recommendation option.
  #
  # **Note:**
  #
  # The `Cpu` and `Memory` metrics are the only projected utilization
  # metrics returned when you run the GetEC2RecommendationProjectedMetrics
  # action. Additionally, the `Memory` metric is returned only for resources
  # that have the unified CloudWatch agent installed on them. For more
  # information, see [Enabling Memory Utilization with the CloudWatch
  # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
  class RecommendedOptionProjectedMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The recommended instance type.
    member recommended_instance_type : ::String, "recommendedInstanceType"

    # The rank of the recommendation option projected metric.
    #
    # The top recommendation option is ranked as `1`.
    #
    # The projected metric rank correlates to the recommendation option
    # rank. For example, the projected metric ranked as `1` is related to
    # the recommendation option that is also ranked as `1` in the same
    # response.
    member rank : ::Int32, "rank", default: 0

    # An array of objects that describe a projected utilization metric.
    member projected_metrics : ::Array(AWS::ComputeOptimizer::ProjectedMetric), "projectedMetrics"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # A resource that is required for the action doesn't exist.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ResourceType, ResourceType,
    {Ec2Instance, "Ec2Instance", ""},
    {AutoScalingGroup, "AutoScalingGroup", ""},
    {EbsVolume, "EbsVolume", ""},
    {LambdaFunction, "LambdaFunction", ""},
    {NotApplicable, "NotApplicable", ""},
    {EcsService, "EcsService", ""},
    {License, "License", ""},
    {RdsDbInstance, "RdsDBInstance", ""},
    {AuroraDbClusterStorage, "AuroraDBClusterStorage", ""},
    {Idle, "Idle", ""},
  )

  # Describes the destination Amazon Simple Storage Service (Amazon S3)
  # bucket name and object keys of a recommendations export file, and its
  # associated metadata file.
  class S3Destination
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Amazon S3 bucket used as the destination of an export
    # file.
    member bucket : ::String, "bucket"

    # The Amazon S3 bucket key of an export file.
    #
    # The key uniquely identifies the object, or export file, in the S3
    # bucket.
    member key : ::String, "key"

    # The Amazon S3 bucket key of a metadata file.
    #
    # The key uniquely identifies the object, or metadata file, in the S3
    # bucket.
    member metadata_key : ::String, "metadataKey"

    define_shape_methods
  end

  # Describes the destination Amazon Simple Storage Service (Amazon S3)
  # bucket name and key prefix for a recommendations export job.
  #
  # You must create the destination Amazon S3 bucket for your
  # recommendations export before you create the export job. Compute
  # Optimizer does not create the S3 bucket for you. After you create the S3
  # bucket, ensure that it has the required permission policy to allow
  # Compute Optimizer to write the export file to it. If you plan to specify
  # an object prefix when you create the export job, you must include the
  # object prefix in the policy that you add to the S3 bucket. For more
  # information, see [Amazon S3 Bucket Policy for Compute
  # Optimizer](https://docs.aws.amazon.com/compute-optimizer/latest/ug/create-s3-bucket-policy-for-compute-optimizer.html)
  # in the *Compute Optimizer User Guide*.
  class S3DestinationConfig
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Amazon S3 bucket to use as the destination for an
    # export job.
    member bucket : ::String, "bucket"

    # The Amazon S3 bucket prefix for an export job.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::SavingsEstimationMode, SavingsEstimationMode,
    {AfterDiscounts, "AfterDiscounts", ""},
    {BeforeDiscounts, "BeforeDiscounts", ""},
  )

  # Describes the savings opportunity for recommendations of a given
  # resource type or for the recommendation option of an individual
  # resource.
  #
  # Savings opportunity represents the estimated monthly savings you can
  # achieve by implementing a given Compute Optimizer recommendation.
  #
  # **Important:**
  #
  # Savings opportunity data requires that you opt in to Cost Explorer, as
  # well as activate **Receive Amazon EC2 resource recommendations** in the
  # Cost Explorer preferences page. That creates a connection between Cost
  # Explorer and Compute Optimizer. With this connection, Cost Explorer
  # generates savings estimates considering the price of existing resources,
  # the price of recommended resources, and historical usage data. Estimated
  # monthly savings reflects the projected dollar savings associated with
  # each of the recommendations generated. For more information, see
  # [Enabling Cost
  # Explorer](https://docs.aws.amazon.com/cost-management/latest/userguide/ce-enable.html)
  # and [Optimizing your cost with Rightsizing
  # Recommendations](https://docs.aws.amazon.com/cost-management/latest/userguide/ce-rightsizing.html)
  # in the *Cost Management User Guide*.
  class SavingsOpportunity
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The estimated monthly savings possible as a percentage of monthly cost
    # by adopting Compute Optimizer recommendations for a given resource.
    member savings_opportunity_percentage : ::Float64, "savingsOpportunityPercentage", default: 0.0, converter: AWS::JSON::Float64Converter

    # An object that describes the estimated monthly savings amount possible
    # by adopting Compute Optimizer recommendations for a given resource.
    # This is based on the On-Demand instance pricing..
    member estimated_monthly_savings : AWS::ComputeOptimizer::EstimatedMonthlySavings, "estimatedMonthlySavings"

    define_shape_methods
  end

  # Describes the scope of a recommendation preference.
  #
  # Recommendation preferences can be created at the organization level (for
  # management accounts of an organization only), account level, and
  # resource level. For more information, see [Activating enhanced
  # infrastructure
  # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
  # in the *Compute Optimizer User Guide*.
  #
  # **Note:**
  #
  # You cannot create recommendation preferences for Auto Scaling groups at
  # the organization and account levels. You can create recommendation
  # preferences for Auto Scaling groups only at the resource level by
  # specifying a scope name of `ResourceArn` and a scope value of the Auto
  # Scaling group Amazon Resource Name (ARN). This will configure the
  # preference for all instances that are part of the specified Auto Scaling
  # group. You also cannot create recommendation preferences at the resource
  # level for instances that are part of an Auto Scaling group. You can
  # create recommendation preferences at the resource level only for
  # standalone instances.
  class Scope
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the scope.
    #
    # The following scopes are possible:
    #
    # - `Organization` - Specifies that the recommendation preference
    #   applies at the organization level, for all member accounts of an
    #   organization.
    # - `AccountId` - Specifies that the recommendation preference applies
    #   at the account level, for all resources of a given resource type in
    #   an account.
    # - `ResourceArn` - Specifies that the recommendation preference applies
    #   at the individual resource level.
    member name : (AWS::ComputeOptimizer::ScopeName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::ScopeName

    # The value of the scope.
    #
    # If you specified the `name` of the scope as:
    #
    # - `Organization` - The `value` must be `ALL_ACCOUNTS`.
    # - `AccountId` - The `value` must be a 12-digit Amazon Web Services
    #   account ID.
    # - `ResourceArn` - The `value` must be the Amazon Resource Name (ARN)
    #   of an EC2 instance or an Auto Scaling group.
    #
    # Only EC2 instance and Auto Scaling group ARNs are currently supported.
    member value : ::String, "value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::ScopeName, ScopeName,
    {Organization, "Organization", ""},
    {AccountId, "AccountId", ""},
    {ResourceArn, "ResourceArn", ""},
  )

  # The Amazon ECS service configurations used for recommendations.
  class ServiceConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The amount of memory used by the tasks in the Amazon ECS service.
    member memory : ::Int32, "memory"

    # The number of CPU units used by the tasks in the Amazon ECS service.
    member cpu : ::Int32, "cpu"

    # The container configurations within a task of an Amazon ECS service.
    member container_configurations : ::Array(AWS::ComputeOptimizer::ContainerConfiguration), "containerConfigurations"

    # Describes the Auto Scaling configuration methods for an Amazon ECS
    # service. This affects the generated recommendations. For example, if
    # Auto Scaling is configured on a service’s CPU, then Compute
    # Optimizer doesn’t generate CPU size recommendations.
    #
    # The Auto Scaling configuration methods include:
    #
    # - `TARGET_TRACKING_SCALING_CPU` — If the Amazon ECS service is
    #   configured to use target scaling on CPU, Compute Optimizer doesn't
    #   generate CPU recommendations.
    # - `TARGET_TRACKING_SCALING_MEMORY` — If the Amazon ECS service is
    #   configured to use target scaling on memory, Compute Optimizer
    #   doesn't generate memory recommendations.
    #
    # For more information about step scaling and target scaling, see [Step
    # scaling policies for Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-step-scaling-policies.html)
    # and [Target tracking scaling policies for Application Auto
    # Scaling](https://docs.aws.amazon.com/autoscaling/application/userguide/application-auto-scaling-target-tracking.html)
    # in the *Application Auto Scaling User Guide*.
    member auto_scaling_configuration : (AWS::ComputeOptimizer::AutoScalingConfiguration | ::String), "autoScalingConfiguration", converter: AWS::ComputeOptimizer::Converters::AutoScalingConfiguration

    # The task definition ARN used by the tasks in the Amazon ECS service.
    member task_definition_arn : ::String, "taskDefinitionArn"

    define_shape_methods
  end

  struct ServiceUnavailableExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "message"

    define_shape_methods
  end

  # The request has failed due to a temporary failure of the server.
  class ServiceUnavailableException < ServiceError
    cbor_error ServiceUnavailableExceptionPayload, message: message
  end

  ::AWS::Core.define_aws_enum(::AWS::ComputeOptimizer::Status, Status,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {Pending, "Pending", ""},
    {Failed, "Failed", ""},
  )

  # The summary of a recommendation.
  class Summary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The finding classification of the recommendation.
    member name : (AWS::ComputeOptimizer::Finding | ::String), "name", converter: AWS::ComputeOptimizer::Converters::Finding

    # The value of the recommendation summary.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    # An array of objects that summarize a finding reason code.
    member reason_code_summaries : ::Array(AWS::ComputeOptimizer::ReasonCodeSummary), "reasonCodeSummaries"

    define_shape_methods
  end

  # A list of tag key and value pairs that you define.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One part of a key-value pair that makes up a tag. A key is a general
    # label that acts like a category for more specific tag values.
    member key : ::String, "key"

    # One part of a key-value pair that make up a tag. A value acts as a
    # descriptor within a tag category (key). The value can be empty or
    # null.
    member value : ::String, "value"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    cbor_error ThrottlingExceptionPayload, message: message
  end

  class UpdateEnrollmentStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The new enrollment status of the account.
    #
    # The following status options are available:
    #
    # - `Active` - Opts in your account to the Compute Optimizer service.
    #   Compute Optimizer begins analyzing the configuration and utilization
    #   metrics of your Amazon Web Services resources after you opt in. For
    #   more information, see [Metrics analyzed by Compute
    #   Optimizer](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html)
    #   in the *Compute Optimizer User Guide*.
    # - `Inactive` - Opts out your account from the Compute Optimizer
    #   service. Your account's recommendations and related metrics data
    #   will be deleted from Compute Optimizer after you opt out.
    #
    # **Note:**
    #
    # The `Pending` and `Failed` options cannot be used to update the
    # enrollment status of an account. They are returned in the response of
    # a request to update the enrollment status of an account.
    member status : (AWS::ComputeOptimizer::Status | ::String), "status", converter: AWS::ComputeOptimizer::Converters::Status, required: true

    # Indicates whether to enroll member accounts of the organization if the
    # account is the management account of an organization.
    member include_member_accounts : ::Bool, "includeMemberAccounts"

    define_shape_methods
  end

  class UpdateEnrollmentStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The enrollment status of the account.
    member status : (AWS::ComputeOptimizer::Status | ::String), "status", converter: AWS::ComputeOptimizer::Converters::Status

    # The reason for the enrollment status of the account. For example, an
    # account might show a status of `Pending` because member accounts of an
    # organization require more time to be enrolled in the service.
    member status_reason : ::String, "statusReason"

    define_shape_methods
  end

  # Describes a utilization metric of a resource, such as an Amazon EC2
  # instance.
  #
  # Compare the utilization metric data of your resource against its
  # projected utilization metric data to determine the performance
  # difference between your current resource and the recommended option.
  class UtilizationMetric
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the utilization metric.
    #
    # The following utilization metrics are available:
    #
    # - `Cpu` - The percentage of allocated EC2 compute units that are
    #   currently in use on the instance. This metric identifies the
    #   processing power required to run an application on the instance.
    #   Depending on the instance type, tools in your operating system can
    #   show a lower percentage than CloudWatch when the instance is not
    #   allocated a full processor core. Units: Percent
    # - `Memory` - The percentage of memory that is currently in use on the
    #   instance. This metric identifies the amount of memory required to
    #   run an application on the instance. Units: Percent The `Memory`
    #   metric is returned only for resources that have the unified
    #   CloudWatch agent installed on them. For more information, see
    #   [Enabling Memory Utilization with the CloudWatch
    #   Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
    # - `GPU` - The percentage of allocated GPUs that currently run on the
    #   instance.
    # - `GPU_MEMORY` - The percentage of total GPU memory that currently
    #   runs on the instance. The `GPU` and `GPU_MEMORY` metrics are only
    #   returned for resources with the unified CloudWatch Agent installed
    #   on them. For more information, see [Enabling NVIDIA GPU utilization
    #   with the CloudWatch
    #   Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#nvidia-cw-agent).
    # - `EBS_READ_OPS_PER_SECOND` - The completed read operations from all
    #   EBS volumes attached to the instance in a specified period of time.
    #   Unit: Count
    # - `EBS_WRITE_OPS_PER_SECOND` - The completed write operations to all
    #   EBS volumes attached to the instance in a specified period of time.
    #   Unit: Count
    # - `EBS_READ_BYTES_PER_SECOND` - The bytes read from all EBS volumes
    #   attached to the instance in a specified period of time. Unit: Bytes
    # - `EBS_WRITE_BYTES_PER_SECOND` - The bytes written to all EBS volumes
    #   attached to the instance in a specified period of time. Unit: Bytes
    # - `DISK_READ_OPS_PER_SECOND` - The completed read operations from all
    #   instance store volumes available to the instance in a specified
    #   period of time. If there are no instance store volumes, either the
    #   value is `0` or the metric is not reported.
    # - `DISK_WRITE_OPS_PER_SECOND` - The completed write operations from
    #   all instance store volumes available to the instance in a specified
    #   period of time. If there are no instance store volumes, either the
    #   value is `0` or the metric is not reported.
    # - `DISK_READ_BYTES_PER_SECOND` - The bytes read from all instance
    #   store volumes available to the instance. This metric is used to
    #   determine the volume of the data the application reads from the disk
    #   of the instance. This can be used to determine the speed of the
    #   application. If there are no instance store volumes, either the
    #   value is `0` or the metric is not reported.
    # - `DISK_WRITE_BYTES_PER_SECOND` - The bytes written to all instance
    #   store volumes available to the instance. This metric is used to
    #   determine the volume of the data the application writes onto the
    #   disk of the instance. This can be used to determine the speed of the
    #   application. If there are no instance store volumes, either the
    #   value is `0` or the metric is not reported.
    # - `NETWORK_IN_BYTES_PER_SECOND` - The number of bytes received by the
    #   instance on all network interfaces. This metric identifies the
    #   volume of incoming network traffic to a single instance.
    # - `NETWORK_OUT_BYTES_PER_SECOND` - The number of bytes sent out by the
    #   instance on all network interfaces. This metric identifies the
    #   volume of outgoing network traffic from a single instance.
    # - `NETWORK_PACKETS_IN_PER_SECOND` - The number of packets received by
    #   the instance on all network interfaces. This metric identifies the
    #   volume of incoming traffic in terms of the number of packets on a
    #   single instance.
    # - `NETWORK_PACKETS_OUT_PER_SECOND` - The number of packets sent out by
    #   the instance on all network interfaces. This metric identifies the
    #   volume of outgoing traffic in terms of the number of packets on a
    #   single instance.
    member name : (AWS::ComputeOptimizer::MetricName | ::String), "name", converter: AWS::ComputeOptimizer::Converters::MetricName

    # The statistic of the utilization metric.
    #
    # The Compute Optimizer API, Command Line Interface (CLI), and SDKs
    # return utilization metrics using only the `Maximum` statistic, which
    # is the highest value observed during the specified period.
    #
    # The Compute Optimizer console displays graphs for some utilization
    # metrics using the `Average` statistic, which is the value of `Sum` /
    # `SampleCount` during the specified period. For more information, see
    # [Viewing resource
    # recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/viewing-recommendations.html)
    # in the *Compute Optimizer User Guide*. You can also get averaged
    # utilization metric data for your resources using Amazon CloudWatch.
    # For more information, see the [Amazon CloudWatch User
    # Guide](https://docs.aws.amazon.com/AmazonCloudWatch/latest/monitoring/WhatIsCloudWatch.html).
    member statistic : (AWS::ComputeOptimizer::MetricStatistic | ::String), "statistic", converter: AWS::ComputeOptimizer::Converters::MetricStatistic

    # The value of the utilization metric.
    member value : ::Float64, "value", default: 0.0, converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  # The preference to control the resource’s CPU utilization threshold,
  # CPU utilization headroom, and memory utilization headroom.
  #
  # **Note:**
  #
  # This preference is only available for the Amazon EC2 instance resource
  # type.
  class UtilizationPreference
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the resource utilization metric name to customize.
    member metric_name : (AWS::ComputeOptimizer::CustomizableMetricName | ::String), "metricName", converter: AWS::ComputeOptimizer::Converters::CustomizableMetricName

    # The parameters to set when customizing the resource utilization
    # thresholds.
    member metric_parameters : AWS::ComputeOptimizer::CustomizableMetricParameters, "metricParameters"

    define_shape_methods
  end

  # Describes the configuration of an Amazon Elastic Block Store (Amazon
  # EBS) volume.
  class VolumeConfiguration
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The volume type.
    #
    # The volume types can be the following:
    #
    # - General Purpose SSD `gp2`, `gp3`, and `gp3a`
    # - Provisioned IOPS SSD `io1`, `io2`, `io2 Block Express`, and `io2a`
    # - Throughput Optimized HDD `st1`
    # - Cold HDD `sc1`
    # - Magnetic volumes `standard`
    member volume_type : ::String, "volumeType"

    # The size of the volume, in GiB.
    member volume_size : ::Int32, "volumeSize", default: 0

    # The baseline IOPS of the volume.
    member volume_baseline_iops : ::Int32, "volumeBaselineIOPS", default: 0

    # The burst IOPS of the volume.
    member volume_burst_iops : ::Int32, "volumeBurstIOPS", default: 0

    # The baseline throughput of the volume.
    member volume_baseline_throughput : ::Int32, "volumeBaselineThroughput", default: 0

    # The burst throughput of the volume.
    member volume_burst_throughput : ::Int32, "volumeBurstThroughput", default: 0

    # Contains the image used to boot the instance during launch.
    member root_volume : ::Bool, "rootVolume"

    define_shape_methods
  end

  # Describes an Amazon Elastic Block Store (Amazon EBS) volume
  # recommendation.
  class VolumeRecommendation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The Amazon Resource Name (ARN) of the current volume.
    member volume_arn : ::String, "volumeArn"

    # The Amazon Web Services account ID of the volume.
    member account_id : ::String, "accountId"

    # An array of objects that describe the current configuration of the
    # volume.
    member current_configuration : AWS::ComputeOptimizer::VolumeConfiguration, "currentConfiguration"

    # The finding classification of the volume.
    #
    # Findings for volumes include:
    #
    # - `NotOptimized` - A volume is considered not optimized when Compute
    #   Optimizer identifies a recommendation that can provide better
    #   performance or cost for your workload. If the top recommendation for
    #   a volume is `gp3a` or `io2a`, the finding is `NotOptimized`.
    # - **`Optimized`**—An volume is considered optimized when Compute
    #   Optimizer determines that the volume is correctly provisioned to run
    #   your workload based on the chosen volume type. For optimized
    #   resources, Compute Optimizer might recommend a new generation volume
    #   type.
    member finding : (AWS::ComputeOptimizer::EBSFinding | ::String), "finding", converter: AWS::ComputeOptimizer::Converters::EBSFinding

    # An array of objects that describe the utilization metrics of the
    # volume.
    member utilization_metrics : ::Array(AWS::ComputeOptimizer::EBSUtilizationMetric), "utilizationMetrics"

    # The number of days for which utilization metrics were analyzed for the
    # volume.
    member look_back_period_in_days : ::Float64, "lookBackPeriodInDays", default: 0.0, converter: AWS::JSON::Float64Converter

    # An array of objects that describe the recommendation options for the
    # volume.
    member volume_recommendation_options : ::Array(AWS::ComputeOptimizer::VolumeRecommendationOption), "volumeRecommendationOptions"

    # The timestamp of when the volume recommendation was last generated.
    member last_refresh_timestamp : ::Time, "lastRefreshTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The risk of the current EBS volume not meeting the performance needs
    # of its workloads. The higher the risk, the more likely the current EBS
    # volume doesn't have sufficient capacity.
    member current_performance_risk : (AWS::ComputeOptimizer::CurrentPerformanceRisk | ::String), "currentPerformanceRisk", converter: AWS::ComputeOptimizer::Converters::CurrentPerformanceRisk

    # Describes the effective recommendation preferences for Amazon EBS
    # volume.
    member effective_recommendation_preferences : AWS::ComputeOptimizer::EBSEffectiveRecommendationPreferences, "effectiveRecommendationPreferences"

    # A list of tags assigned to your Amazon EBS volume recommendations.
    member tags : ::Array(AWS::ComputeOptimizer::Tag), "tags"

    define_shape_methods
  end

  # Describes a recommendation option for an Amazon Elastic Block Store
  # (Amazon EBS) instance.
  class VolumeRecommendationOption
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects that describe a volume configuration.
    member configuration : AWS::ComputeOptimizer::VolumeConfiguration, "configuration"

    # The performance risk of the volume recommendation option.
    #
    # Performance risk is the likelihood of the recommended volume type
    # meeting the performance requirement of your workload.
    #
    # The value ranges from `0` - `4`, with `0` meaning that the recommended
    # resource is predicted to always provide enough hardware capability.
    # The higher the performance risk is, the more likely you should
    # validate whether the recommendation will meet the performance
    # requirements of your workload before migrating your resource.
    member performance_risk : ::Float64, "performanceRisk", default: 0.0, converter: AWS::JSON::Float64Converter

    # The rank of the volume recommendation option.
    #
    # The top recommendation option is ranked as `1`.
    member rank : ::Int32, "rank", default: 0

    # An object that describes the savings opportunity for the EBS volume
    # recommendation option. Savings opportunity includes the estimated
    # monthly savings amount and percentage.
    member savings_opportunity : AWS::ComputeOptimizer::SavingsOpportunity, "savingsOpportunity"

    # An object that describes the savings opportunity for the Amazon EBS
    # volume recommendation option with specific discounts. Savings
    # opportunity includes the estimated monthly savings and percentage.
    member savings_opportunity_after_discounts : AWS::ComputeOptimizer::EBSSavingsOpportunityAfterDiscounts, "savingsOpportunityAfterDiscounts"

    define_shape_methods
  end
end
