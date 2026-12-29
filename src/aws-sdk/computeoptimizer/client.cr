require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ComputeOptimizer
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("ComputeOptimizerService", "compute-optimizer", config, sdk_id: "Compute Optimizer")
    end

    # Deletes a recommendation preference, such as enhanced infrastructure
    # metrics.
    #
    # For more information, see [Activating enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation delete_recommendation_preferences, "DeleteRecommendationPreferences", ::AWS::ComputeOptimizer::DeleteRecommendationPreferencesRequest, ::AWS::ComputeOptimizer::DeleteRecommendationPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Describes recommendation export jobs created in the last seven days.
    #
    # Use the ExportAutoScalingGroupRecommendations or
    # ExportEC2InstanceRecommendations actions to request an export of your
    # recommendations. Then use the DescribeRecommendationExportJobs action
    # to view your export jobs.
    cbor_operation describe_recommendation_export_jobs, "DescribeRecommendationExportJobs", ::AWS::ComputeOptimizer::DescribeRecommendationExportJobsRequest, ::AWS::ComputeOptimizer::DescribeRecommendationExportJobsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Exports optimization recommendations for Auto Scaling groups.
    #
    # Recommendations are exported in a comma-separated values (.csv) file,
    # and its metadata in a JavaScript Object Notation (JSON) (.json) file,
    # to an existing Amazon Simple Storage Service (Amazon S3) bucket that
    # you specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one Auto Scaling group export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_auto_scaling_group_recommendations, "ExportAutoScalingGroupRecommendations", ::AWS::ComputeOptimizer::ExportAutoScalingGroupRecommendationsRequest, ::AWS::ComputeOptimizer::ExportAutoScalingGroupRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Exports optimization recommendations for Amazon EBS volumes.
    #
    # Recommendations are exported in a comma-separated values (.csv) file,
    # and its metadata in a JavaScript Object Notation (JSON) (.json) file,
    # to an existing Amazon Simple Storage Service (Amazon S3) bucket that
    # you specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one Amazon EBS volume export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_ebs_volume_recommendations, "ExportEBSVolumeRecommendations", ::AWS::ComputeOptimizer::ExportEBSVolumeRecommendationsRequest, ::AWS::ComputeOptimizer::ExportEBSVolumeRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Exports optimization recommendations for Amazon EC2 instances.
    #
    # Recommendations are exported in a comma-separated values (.csv) file,
    # and its metadata in a JavaScript Object Notation (JSON) (.json) file,
    # to an existing Amazon Simple Storage Service (Amazon S3) bucket that
    # you specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one Amazon EC2 instance export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_ec2_instance_recommendations, "ExportEC2InstanceRecommendations", ::AWS::ComputeOptimizer::ExportEC2InstanceRecommendationsRequest, ::AWS::ComputeOptimizer::ExportEC2InstanceRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Exports optimization recommendations for Amazon ECS services on
    # Fargate.
    #
    # Recommendations are exported in a CSV file, and its metadata in a JSON
    # file, to an existing Amazon Simple Storage Service (Amazon S3) bucket
    # that you specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can only have one Amazon ECS service export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_ecs_service_recommendations, "ExportECSServiceRecommendations", ::AWS::ComputeOptimizer::ExportECSServiceRecommendationsRequest, ::AWS::ComputeOptimizer::ExportECSServiceRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Export optimization recommendations for your idle resources.
    #
    # Recommendations are exported in a comma-separated values (CSV) file,
    # and its metadata in a JavaScript Object Notation (JSON) file, to an
    # existing Amazon Simple Storage Service (Amazon S3) bucket that you
    # specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one idle resource export job in progress per Amazon
    # Web Services Region.
    cbor_operation export_idle_recommendations, "ExportIdleRecommendations", ::AWS::ComputeOptimizer::ExportIdleRecommendationsRequest, ::AWS::ComputeOptimizer::ExportIdleRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Exports optimization recommendations for Lambda functions.
    #
    # Recommendations are exported in a comma-separated values (.csv) file,
    # and its metadata in a JavaScript Object Notation (JSON) (.json) file,
    # to an existing Amazon Simple Storage Service (Amazon S3) bucket that
    # you specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one Lambda function export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_lambda_function_recommendations, "ExportLambdaFunctionRecommendations", ::AWS::ComputeOptimizer::ExportLambdaFunctionRecommendationsRequest, ::AWS::ComputeOptimizer::ExportLambdaFunctionRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Export optimization recommendations for your licenses.
    #
    # Recommendations are exported in a comma-separated values (CSV) file,
    # and its metadata in a JavaScript Object Notation (JSON) file, to an
    # existing Amazon Simple Storage Service (Amazon S3) bucket that you
    # specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one license export job in progress per Amazon Web
    # Services Region.
    cbor_operation export_license_recommendations, "ExportLicenseRecommendations", ::AWS::ComputeOptimizer::ExportLicenseRecommendationsRequest, ::AWS::ComputeOptimizer::ExportLicenseRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Export optimization recommendations for your Amazon Aurora and Amazon
    # Relational Database Service (Amazon RDS) databases.
    #
    # Recommendations are exported in a comma-separated values (CSV) file,
    # and its metadata in a JavaScript Object Notation (JSON) file, to an
    # existing Amazon Simple Storage Service (Amazon S3) bucket that you
    # specify. For more information, see [Exporting
    # Recommendations](https://docs.aws.amazon.com/compute-optimizer/latest/ug/exporting-recommendations.html)
    # in the *Compute Optimizer User Guide*.
    #
    # You can have only one Amazon Aurora or RDS export job in progress per
    # Amazon Web Services Region.
    cbor_operation export_rds_database_recommendations, "ExportRDSDatabaseRecommendations", ::AWS::ComputeOptimizer::ExportRDSDatabaseRecommendationsRequest, ::AWS::ComputeOptimizer::ExportRDSDatabaseRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Returns Auto Scaling group recommendations.
    #
    # Compute Optimizer generates recommendations for Amazon EC2 Auto
    # Scaling groups that meet a specific set of requirements. For more
    # information, see the [Supported resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_auto_scaling_group_recommendations, "GetAutoScalingGroupRecommendations", ::AWS::ComputeOptimizer::GetAutoScalingGroupRecommendationsRequest, ::AWS::ComputeOptimizer::GetAutoScalingGroupRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns Amazon Elastic Block Store (Amazon EBS) volume
    # recommendations.
    #
    # Compute Optimizer generates recommendations for Amazon EBS volumes
    # that meet a specific set of requirements. For more information, see
    # the [Supported resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_ebs_volume_recommendations, "GetEBSVolumeRecommendations", ::AWS::ComputeOptimizer::GetEBSVolumeRecommendationsRequest, ::AWS::ComputeOptimizer::GetEBSVolumeRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns Amazon EC2 instance recommendations.
    #
    # Compute Optimizer generates recommendations for Amazon Elastic Compute
    # Cloud (Amazon EC2) instances that meet a specific set of requirements.
    # For more information, see the [Supported resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_ec2_instance_recommendations, "GetEC2InstanceRecommendations", ::AWS::ComputeOptimizer::GetEC2InstanceRecommendationsRequest, ::AWS::ComputeOptimizer::GetEC2InstanceRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the projected utilization metrics of Amazon EC2 instance
    # recommendations.
    #
    # **Note:**
    #
    # The `Cpu` and `Memory` metrics are the only projected utilization
    # metrics returned when you run this action. Additionally, the `Memory`
    # metric is returned only for resources that have the unified CloudWatch
    # agent installed on them. For more information, see [Enabling Memory
    # Utilization with the CloudWatch
    # Agent](https://docs.aws.amazon.com/compute-optimizer/latest/ug/metrics.html#cw-agent).
    cbor_operation get_ec2_recommendation_projected_metrics, "GetEC2RecommendationProjectedMetrics", ::AWS::ComputeOptimizer::GetEC2RecommendationProjectedMetricsRequest, ::AWS::ComputeOptimizer::GetEC2RecommendationProjectedMetricsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the projected metrics of Amazon ECS service recommendations.
    cbor_operation get_ecs_service_recommendation_projected_metrics, "GetECSServiceRecommendationProjectedMetrics", ::AWS::ComputeOptimizer::GetECSServiceRecommendationProjectedMetricsRequest, ::AWS::ComputeOptimizer::GetECSServiceRecommendationProjectedMetricsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns Amazon ECS service recommendations.
    #
    # Compute Optimizer generates recommendations for Amazon ECS services on
    # Fargate that meet a specific set of requirements. For more
    # information, see the [Supported resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_ecs_service_recommendations, "GetECSServiceRecommendations", ::AWS::ComputeOptimizer::GetECSServiceRecommendationsRequest, ::AWS::ComputeOptimizer::GetECSServiceRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the recommendation preferences that are in effect for a given
    # resource, such as enhanced infrastructure metrics. Considers all
    # applicable preferences that you might have set at the resource,
    # account, and organization level.
    #
    # When you create a recommendation preference, you can set its status to
    # `Active` or `Inactive`. Use this action to view the recommendation
    # preferences that are in effect, or `Active`.
    cbor_operation get_effective_recommendation_preferences, "GetEffectiveRecommendationPreferences", ::AWS::ComputeOptimizer::GetEffectiveRecommendationPreferencesRequest, ::AWS::ComputeOptimizer::GetEffectiveRecommendationPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the enrollment (opt in) status of an account to the Compute
    # Optimizer service.
    #
    # If the account is the management account of an organization, this
    # action also confirms the enrollment status of member accounts of the
    # organization. Use the GetEnrollmentStatusesForOrganization action to
    # get detailed information about the enrollment status of member
    # accounts of an organization.
    cbor_operation get_enrollment_status, "GetEnrollmentStatus", ::AWS::ComputeOptimizer::GetEnrollmentStatusRequest, ::AWS::ComputeOptimizer::GetEnrollmentStatusResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, ServiceUnavailableException, ThrottlingException]

    # Returns the Compute Optimizer enrollment (opt-in) status of
    # organization member accounts, if your account is an organization
    # management account.
    #
    # To get the enrollment status of standalone accounts, use the
    # GetEnrollmentStatus action.
    cbor_operation get_enrollment_statuses_for_organization, "GetEnrollmentStatusesForOrganization", ::AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationRequest, ::AWS::ComputeOptimizer::GetEnrollmentStatusesForOrganizationResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, ServiceUnavailableException, ThrottlingException]

    # Returns idle resource recommendations. Compute Optimizer generates
    # recommendations for idle resources that meet a specific set of
    # requirements. For more information, see [Resource
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*
    cbor_operation get_idle_recommendations, "GetIdleRecommendations", ::AWS::ComputeOptimizer::GetIdleRecommendationsRequest, ::AWS::ComputeOptimizer::GetIdleRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns Lambda function recommendations.
    #
    # Compute Optimizer generates recommendations for functions that meet a
    # specific set of requirements. For more information, see the [Supported
    # resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_lambda_function_recommendations, "GetLambdaFunctionRecommendations", ::AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsRequest, ::AWS::ComputeOptimizer::GetLambdaFunctionRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, LimitExceededException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Returns license recommendations for Amazon EC2 instances that run on a
    # specific license.
    #
    # Compute Optimizer generates recommendations for licenses that meet a
    # specific set of requirements. For more information, see the [Supported
    # resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_license_recommendations, "GetLicenseRecommendations", ::AWS::ComputeOptimizer::GetLicenseRecommendationsRequest, ::AWS::ComputeOptimizer::GetLicenseRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the projected metrics of Aurora and RDS database
    # recommendations.
    cbor_operation get_rds_database_recommendation_projected_metrics, "GetRDSDatabaseRecommendationProjectedMetrics", ::AWS::ComputeOptimizer::GetRDSDatabaseRecommendationProjectedMetricsRequest, ::AWS::ComputeOptimizer::GetRDSDatabaseRecommendationProjectedMetricsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns Amazon Aurora and RDS database recommendations.
    #
    # Compute Optimizer generates recommendations for Amazon Aurora and RDS
    # databases that meet a specific set of requirements. For more
    # information, see the [Supported resources and
    # requirements](https://docs.aws.amazon.com/compute-optimizer/latest/ug/requirements.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_rds_database_recommendations, "GetRDSDatabaseRecommendations", ::AWS::ComputeOptimizer::GetRDSDatabaseRecommendationsRequest, ::AWS::ComputeOptimizer::GetRDSDatabaseRecommendationsResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns existing recommendation preferences, such as enhanced
    # infrastructure metrics.
    #
    # Use the `scope` parameter to specify which preferences to return. You
    # can specify to return preferences for an organization, a specific
    # account ID, or a specific EC2 instance or Auto Scaling group Amazon
    # Resource Name (ARN).
    #
    # For more information, see [Activating enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation get_recommendation_preferences, "GetRecommendationPreferences", ::AWS::ComputeOptimizer::GetRecommendationPreferencesRequest, ::AWS::ComputeOptimizer::GetRecommendationPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Returns the optimization findings for an account.
    #
    # It returns the number of:
    #
    # - Amazon EC2 instances in an account that are `Underprovisioned`,
    #   `Overprovisioned`, or `Optimized`.
    # - EC2Auto Scaling groups in an account that are `NotOptimized`, or
    #   `Optimized`.
    # - Amazon EBS volumes in an account that are `NotOptimized`, or
    #   `Optimized`.
    # - Lambda functions in an account that are `NotOptimized`, or
    #   `Optimized`.
    # - Amazon ECS services in an account that are `Underprovisioned`,
    #   `Overprovisioned`, or `Optimized`.
    # - Commercial software licenses in an account that are
    #   `InsufficientMetrics`, `NotOptimized` or `Optimized`.
    # - Amazon Aurora and Amazon RDS databases in an account that are
    #   `Underprovisioned`, `Overprovisioned`, `Optimized`, or
    #   `NotOptimized`.
    cbor_operation get_recommendation_summaries, "GetRecommendationSummaries", ::AWS::ComputeOptimizer::GetRecommendationSummariesRequest, ::AWS::ComputeOptimizer::GetRecommendationSummariesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ServiceUnavailableException, ThrottlingException]

    # Creates a new recommendation preference or updates an existing
    # recommendation preference, such as enhanced infrastructure metrics.
    #
    # For more information, see [Activating enhanced infrastructure
    # metrics](https://docs.aws.amazon.com/compute-optimizer/latest/ug/enhanced-infrastructure-metrics.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation put_recommendation_preferences, "PutRecommendationPreferences", ::AWS::ComputeOptimizer::PutRecommendationPreferencesRequest, ::AWS::ComputeOptimizer::PutRecommendationPreferencesResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, OptInRequiredException, ResourceNotFoundException, ServiceUnavailableException, ThrottlingException]

    # Updates the enrollment (opt in and opt out) status of an account to
    # the Compute Optimizer service.
    #
    # If the account is a management account of an organization, this action
    # can also be used to enroll member accounts of the organization.
    #
    # You must have the appropriate permissions to opt in to Compute
    # Optimizer, to view its recommendations, and to opt out. For more
    # information, see [Controlling access with Amazon Web Services Identity
    # and Access
    # Management](https://docs.aws.amazon.com/compute-optimizer/latest/ug/security-iam.html)
    # in the *Compute Optimizer User Guide*.
    #
    # When you opt in, Compute Optimizer automatically creates a
    # service-linked role in your account to access its data. For more
    # information, see [Using Service-Linked Roles for Compute
    # Optimizer](https://docs.aws.amazon.com/compute-optimizer/latest/ug/using-service-linked-roles.html)
    # in the *Compute Optimizer User Guide*.
    cbor_operation update_enrollment_status, "UpdateEnrollmentStatus", ::AWS::ComputeOptimizer::UpdateEnrollmentStatusRequest, ::AWS::ComputeOptimizer::UpdateEnrollmentStatusResponse,
      errors: [AccessDeniedException, InternalServerException, InvalidParameterValueException, MissingAuthenticationToken, ServiceUnavailableException, ThrottlingException]

    def describe_recommendation_export_jobs_pages(input : DescribeRecommendationExportJobsRequest) : ::Iterator(DescribeRecommendationExportJobsResponse)
      Paginators::DescribeRecommendationExportJobs.new(self, input)
    end

    define_kwargs_overload(:describe_recommendation_export_jobs_pages, DescribeRecommendationExportJobsRequest, ::Iterator(DescribeRecommendationExportJobsResponse))

    def describe_recommendation_export_jobs_each_item(input : DescribeRecommendationExportJobsRequest) : ::Iterator(RecommendationExportJob)
      describe_recommendation_export_jobs_pages(input).flat_map do |page|
        page.recommendation_export_jobs || ::Array(RecommendationExportJob?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_recommendation_export_jobs_each_item, DescribeRecommendationExportJobsRequest, ::Iterator(RecommendationExportJob))

    def get_enrollment_statuses_for_organization_pages(input : GetEnrollmentStatusesForOrganizationRequest) : ::Iterator(GetEnrollmentStatusesForOrganizationResponse)
      Paginators::GetEnrollmentStatusesForOrganization.new(self, input)
    end

    define_kwargs_overload(:get_enrollment_statuses_for_organization_pages, GetEnrollmentStatusesForOrganizationRequest, ::Iterator(GetEnrollmentStatusesForOrganizationResponse))

    def get_enrollment_statuses_for_organization_each_item(input : GetEnrollmentStatusesForOrganizationRequest) : ::Iterator(AccountEnrollmentStatus)
      get_enrollment_statuses_for_organization_pages(input).flat_map do |page|
        page.account_enrollment_statuses || ::Array(AccountEnrollmentStatus?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_enrollment_statuses_for_organization_each_item, GetEnrollmentStatusesForOrganizationRequest, ::Iterator(AccountEnrollmentStatus))

    def get_lambda_function_recommendations_pages(input : GetLambdaFunctionRecommendationsRequest) : ::Iterator(GetLambdaFunctionRecommendationsResponse)
      Paginators::GetLambdaFunctionRecommendations.new(self, input)
    end

    define_kwargs_overload(:get_lambda_function_recommendations_pages, GetLambdaFunctionRecommendationsRequest, ::Iterator(GetLambdaFunctionRecommendationsResponse))

    def get_lambda_function_recommendations_each_item(input : GetLambdaFunctionRecommendationsRequest) : ::Iterator(LambdaFunctionRecommendation)
      get_lambda_function_recommendations_pages(input).flat_map do |page|
        page.lambda_function_recommendations || ::Array(LambdaFunctionRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_lambda_function_recommendations_each_item, GetLambdaFunctionRecommendationsRequest, ::Iterator(LambdaFunctionRecommendation))

    def get_recommendation_preferences_pages(input : GetRecommendationPreferencesRequest) : ::Iterator(GetRecommendationPreferencesResponse)
      Paginators::GetRecommendationPreferences.new(self, input)
    end

    define_kwargs_overload(:get_recommendation_preferences_pages, GetRecommendationPreferencesRequest, ::Iterator(GetRecommendationPreferencesResponse))

    def get_recommendation_preferences_each_item(input : GetRecommendationPreferencesRequest) : ::Iterator(RecommendationPreferencesDetail)
      get_recommendation_preferences_pages(input).flat_map do |page|
        page.recommendation_preferences_details || ::Array(RecommendationPreferencesDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_recommendation_preferences_each_item, GetRecommendationPreferencesRequest, ::Iterator(RecommendationPreferencesDetail))

    def get_recommendation_summaries_pages(input : GetRecommendationSummariesRequest) : ::Iterator(GetRecommendationSummariesResponse)
      Paginators::GetRecommendationSummaries.new(self, input)
    end

    define_kwargs_overload(:get_recommendation_summaries_pages, GetRecommendationSummariesRequest, ::Iterator(GetRecommendationSummariesResponse))

    def get_recommendation_summaries_each_item(input : GetRecommendationSummariesRequest) : ::Iterator(RecommendationSummary)
      get_recommendation_summaries_pages(input).flat_map do |page|
        page.recommendation_summaries || ::Array(RecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_recommendation_summaries_each_item, GetRecommendationSummariesRequest, ::Iterator(RecommendationSummary))
    OPERATIONS = {
      {name: :delete_recommendation_preferences, input: DeleteRecommendationPreferencesRequest, output: DeleteRecommendationPreferencesResponse, kind: :request},
      {name: :describe_recommendation_export_jobs, input: DescribeRecommendationExportJobsRequest, output: DescribeRecommendationExportJobsResponse, kind: :request},
      {name: :export_auto_scaling_group_recommendations, input: ExportAutoScalingGroupRecommendationsRequest, output: ExportAutoScalingGroupRecommendationsResponse, kind: :request},
      {name: :export_ebs_volume_recommendations, input: ExportEBSVolumeRecommendationsRequest, output: ExportEBSVolumeRecommendationsResponse, kind: :request},
      {name: :export_ec2_instance_recommendations, input: ExportEC2InstanceRecommendationsRequest, output: ExportEC2InstanceRecommendationsResponse, kind: :request},
      {name: :export_ecs_service_recommendations, input: ExportECSServiceRecommendationsRequest, output: ExportECSServiceRecommendationsResponse, kind: :request},
      {name: :export_idle_recommendations, input: ExportIdleRecommendationsRequest, output: ExportIdleRecommendationsResponse, kind: :request},
      {name: :export_lambda_function_recommendations, input: ExportLambdaFunctionRecommendationsRequest, output: ExportLambdaFunctionRecommendationsResponse, kind: :request},
      {name: :export_license_recommendations, input: ExportLicenseRecommendationsRequest, output: ExportLicenseRecommendationsResponse, kind: :request},
      {name: :export_rds_database_recommendations, input: ExportRDSDatabaseRecommendationsRequest, output: ExportRDSDatabaseRecommendationsResponse, kind: :request},
      {name: :get_auto_scaling_group_recommendations, input: GetAutoScalingGroupRecommendationsRequest, output: GetAutoScalingGroupRecommendationsResponse, kind: :request},
      {name: :get_ebs_volume_recommendations, input: GetEBSVolumeRecommendationsRequest, output: GetEBSVolumeRecommendationsResponse, kind: :request},
      {name: :get_ec2_instance_recommendations, input: GetEC2InstanceRecommendationsRequest, output: GetEC2InstanceRecommendationsResponse, kind: :request},
      {name: :get_ec2_recommendation_projected_metrics, input: GetEC2RecommendationProjectedMetricsRequest, output: GetEC2RecommendationProjectedMetricsResponse, kind: :request},
      {name: :get_ecs_service_recommendation_projected_metrics, input: GetECSServiceRecommendationProjectedMetricsRequest, output: GetECSServiceRecommendationProjectedMetricsResponse, kind: :request},
      {name: :get_ecs_service_recommendations, input: GetECSServiceRecommendationsRequest, output: GetECSServiceRecommendationsResponse, kind: :request},
      {name: :get_effective_recommendation_preferences, input: GetEffectiveRecommendationPreferencesRequest, output: GetEffectiveRecommendationPreferencesResponse, kind: :request},
      {name: :get_enrollment_status, input: GetEnrollmentStatusRequest, output: GetEnrollmentStatusResponse, kind: :request},
      {name: :get_enrollment_statuses_for_organization, input: GetEnrollmentStatusesForOrganizationRequest, output: GetEnrollmentStatusesForOrganizationResponse, kind: :request},
      {name: :get_idle_recommendations, input: GetIdleRecommendationsRequest, output: GetIdleRecommendationsResponse, kind: :request},
      {name: :get_lambda_function_recommendations, input: GetLambdaFunctionRecommendationsRequest, output: GetLambdaFunctionRecommendationsResponse, kind: :request},
      {name: :get_license_recommendations, input: GetLicenseRecommendationsRequest, output: GetLicenseRecommendationsResponse, kind: :request},
      {name: :get_rds_database_recommendation_projected_metrics, input: GetRDSDatabaseRecommendationProjectedMetricsRequest, output: GetRDSDatabaseRecommendationProjectedMetricsResponse, kind: :request},
      {name: :get_rds_database_recommendations, input: GetRDSDatabaseRecommendationsRequest, output: GetRDSDatabaseRecommendationsResponse, kind: :request},
      {name: :get_recommendation_preferences, input: GetRecommendationPreferencesRequest, output: GetRecommendationPreferencesResponse, kind: :request},
      {name: :get_recommendation_summaries, input: GetRecommendationSummariesRequest, output: GetRecommendationSummariesResponse, kind: :request},
      {name: :put_recommendation_preferences, input: PutRecommendationPreferencesRequest, output: PutRecommendationPreferencesResponse, kind: :request},
      {name: :update_enrollment_status, input: UpdateEnrollmentStatusRequest, output: UpdateEnrollmentStatusResponse, kind: :request},
    }
  end
end
