require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ResilienceHub
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("resiliencehub", config, sdk_id: "resiliencehub")
    end

    # Accepts the resource grouping recommendations suggested by Resilience
    # Hub for your application.
    rest_operation accept_resource_grouping_recommendations, "AcceptResourceGroupingRecommendations", ::AWS::ResilienceHub::AcceptResourceGroupingRecommendationsRequest, ::AWS::ResilienceHub::AcceptResourceGroupingRecommendationsResponse, "POST", "/accept-resource-grouping-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds the source of resource-maps to the draft version of an
    # application. During assessment, Resilience Hub will use these
    # resource-maps to resolve the latest physical ID for each resource in
    # the application template. For more information about different types
    # of resources supported by Resilience Hub and how to add them in your
    # application, see [Step 2: How is your application
    # managed?](https://docs.aws.amazon.com/resilience-hub/latest/userguide/how-app-manage.html)
    # in the Resilience Hub User Guide.
    rest_operation add_draft_app_version_resource_mappings, "AddDraftAppVersionResourceMappings", ::AWS::ResilienceHub::AddDraftAppVersionResourceMappingsRequest, ::AWS::ResilienceHub::AddDraftAppVersionResourceMappingsResponse, "POST", "/add-draft-app-version-resource-mappings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Enables you to include or exclude one or more operational
    # recommendations.
    rest_operation batch_update_recommendation_status, "BatchUpdateRecommendationStatus", ::AWS::ResilienceHub::BatchUpdateRecommendationStatusRequest, ::AWS::ResilienceHub::BatchUpdateRecommendationStatusResponse, "POST", "/batch-update-recommendation-status",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates an Resilience Hub application. An Resilience Hub application
    # is a collection of Amazon Web Services resources structured to prevent
    # and recover Amazon Web Services application disruptions. To describe a
    # Resilience Hub application, you provide an application name, resources
    # from one or more CloudFormation stacks, Resource Groups, Terraform
    # state files, AppRegistry applications, and an appropriate resiliency
    # policy. In addition, you can also add resources that are located on
    # Amazon Elastic Kubernetes Service (Amazon EKS) clusters as optional
    # resources. For more information about the number of resources
    # supported per application, see [Service
    # quotas](https://docs.aws.amazon.com/general/latest/gr/resiliencehub.html#limits_resiliencehub).
    #
    # After you create an Resilience Hub application, you publish it so that
    # you can run a resiliency assessment on it. You can then use
    # recommendations from the assessment to improve resiliency by running
    # another assessment, comparing results, and then iterating the process
    # until you achieve your goals for recovery time objective (RTO) and
    # recovery point objective (RPO).
    rest_operation create_app, "CreateApp", ::AWS::ResilienceHub::CreateAppRequest, ::AWS::ResilienceHub::CreateAppResponse, "POST", "/create-app",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a new Application Component in the Resilience Hub application.
    #
    # **Note:**
    #
    # This API updates the Resilience Hub application draft version. To use
    # this Application Component for running assessments, you must publish
    # the Resilience Hub application using the `PublishAppVersion` API.
    rest_operation create_app_version_app_component, "CreateAppVersionAppComponent", ::AWS::ResilienceHub::CreateAppVersionAppComponentRequest, ::AWS::ResilienceHub::CreateAppVersionAppComponentResponse, "POST", "/create-app-version-app-component",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Adds a resource to the Resilience Hub application and assigns it to
    # the specified Application Components. If you specify a new Application
    # Component, Resilience Hub will automatically create the Application
    # Component.
    #
    # **Note:**
    #
    # - This action has no effect outside Resilience Hub.
    # - This API updates the Resilience Hub application draft version. To
    #   use this resource for running resiliency assessments, you must
    #   publish the Resilience Hub application using the `PublishAppVersion`
    #   API.
    # - To update application version with new `physicalResourceID`, you
    #   must call `ResolveAppVersionResources` API.
    rest_operation create_app_version_resource, "CreateAppVersionResource", ::AWS::ResilienceHub::CreateAppVersionResourceRequest, ::AWS::ResilienceHub::CreateAppVersionResourceResponse, "POST", "/create-app-version-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a new recommendation template for the Resilience Hub
    # application.
    rest_operation create_recommendation_template, "CreateRecommendationTemplate", ::AWS::ResilienceHub::CreateRecommendationTemplateRequest, ::AWS::ResilienceHub::CreateRecommendationTemplateResponse, "POST", "/create-recommendation-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Creates a resiliency policy for an application.
    #
    # **Note:**
    #
    # Resilience Hub allows you to provide a value of zero for `rtoInSecs`
    # and `rpoInSecs` of your resiliency policy. But, while assessing your
    # application, the lowest possible assessment result is near zero.
    # Hence, if you provide value zero for `rtoInSecs` and `rpoInSecs`, the
    # estimated workload RTO and estimated workload RPO result will be near
    # zero and the **Compliance status** for your application will be set to
    # **Policy breached**.
    rest_operation create_resiliency_policy, "CreateResiliencyPolicy", ::AWS::ResilienceHub::CreateResiliencyPolicyRequest, ::AWS::ResilienceHub::CreateResiliencyPolicyResponse, "POST", "/create-resiliency-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Deletes an Resilience Hub application. This is a destructive action
    # that can't be undone.
    rest_operation delete_app, "DeleteApp", ::AWS::ResilienceHub::DeleteAppRequest, ::AWS::ResilienceHub::DeleteAppResponse, "POST", "/delete-app",
      body: input.to_json, content_type: "application/json",
      errors: [ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an Resilience Hub application assessment. This is a
    # destructive action that can't be undone.
    rest_operation delete_app_assessment, "DeleteAppAssessment", ::AWS::ResilienceHub::DeleteAppAssessmentRequest, ::AWS::ResilienceHub::DeleteAppAssessmentResponse, "POST", "/delete-app-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes the input source and all of its imported resources from the
    # Resilience Hub application.
    rest_operation delete_app_input_source, "DeleteAppInputSource", ::AWS::ResilienceHub::DeleteAppInputSourceRequest, ::AWS::ResilienceHub::DeleteAppInputSourceResponse, "POST", "/delete-app-input-source",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes an Application Component from the Resilience Hub application.
    #
    # **Note:**
    #
    # - This API updates the Resilience Hub application draft version. To
    #   use this Application Component for running assessments, you must
    #   publish the Resilience Hub application using the `PublishAppVersion`
    #   API.
    # - You will not be able to delete an Application Component if it has
    #   resources associated with it.
    rest_operation delete_app_version_app_component, "DeleteAppVersionAppComponent", ::AWS::ResilienceHub::DeleteAppVersionAppComponentRequest, ::AWS::ResilienceHub::DeleteAppVersionAppComponentResponse, "POST", "/delete-app-version-app-component",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a resource from the Resilience Hub application.
    #
    # **Note:**
    #
    # - You can only delete a manually added resource. To exclude
    #   non-manually added resources, use the `UpdateAppVersionResource`
    #   API.
    # - This action has no effect outside Resilience Hub.
    # - This API updates the Resilience Hub application draft version. To
    #   use this resource for running resiliency assessments, you must
    #   publish the Resilience Hub application using the `PublishAppVersion`
    #   API.
    rest_operation delete_app_version_resource, "DeleteAppVersionResource", ::AWS::ResilienceHub::DeleteAppVersionResourceRequest, ::AWS::ResilienceHub::DeleteAppVersionResourceResponse, "POST", "/delete-app-version-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a recommendation template. This is a destructive action that
    # can't be undone.
    rest_operation delete_recommendation_template, "DeleteRecommendationTemplate", ::AWS::ResilienceHub::DeleteRecommendationTemplateRequest, ::AWS::ResilienceHub::DeleteRecommendationTemplateResponse, "POST", "/delete-recommendation-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a resiliency policy. This is a destructive action that can't
    # be undone.
    rest_operation delete_resiliency_policy, "DeleteResiliencyPolicy", ::AWS::ResilienceHub::DeleteResiliencyPolicyRequest, ::AWS::ResilienceHub::DeleteResiliencyPolicyResponse, "POST", "/delete-resiliency-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Describes an Resilience Hub application.
    rest_operation describe_app, "DescribeApp", ::AWS::ResilienceHub::DescribeAppRequest, ::AWS::ResilienceHub::DescribeAppResponse, "POST", "/describe-app",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes an assessment for an Resilience Hub application.
    rest_operation describe_app_assessment, "DescribeAppAssessment", ::AWS::ResilienceHub::DescribeAppAssessmentRequest, ::AWS::ResilienceHub::DescribeAppAssessmentResponse, "POST", "/describe-app-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the Resilience Hub application version.
    rest_operation describe_app_version, "DescribeAppVersion", ::AWS::ResilienceHub::DescribeAppVersionRequest, ::AWS::ResilienceHub::DescribeAppVersionResponse, "POST", "/describe-app-version",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes an Application Component in the Resilience Hub application.
    rest_operation describe_app_version_app_component, "DescribeAppVersionAppComponent", ::AWS::ResilienceHub::DescribeAppVersionAppComponentRequest, ::AWS::ResilienceHub::DescribeAppVersionAppComponentResponse, "POST", "/describe-app-version-app-component",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes a resource of the Resilience Hub application.
    #
    # **Note:**
    #
    # This API accepts only one of the following parameters to describe the
    # resource:
    #
    # - `resourceName`
    # - `logicalResourceId`
    # - `physicalResourceId` (Along with `physicalResourceId`, you can also
    #   provide `awsAccountId`, and `awsRegion`)
    rest_operation describe_app_version_resource, "DescribeAppVersionResource", ::AWS::ResilienceHub::DescribeAppVersionResourceRequest, ::AWS::ResilienceHub::DescribeAppVersionResourceResponse, "POST", "/describe-app-version-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the resolution status for the specified resolution identifier
    # for an application version. If `resolutionId` is not specified, the
    # current resolution status is returned.
    rest_operation describe_app_version_resources_resolution_status, "DescribeAppVersionResourcesResolutionStatus", ::AWS::ResilienceHub::DescribeAppVersionResourcesResolutionStatusRequest, ::AWS::ResilienceHub::DescribeAppVersionResourcesResolutionStatusResponse, "POST", "/describe-app-version-resources-resolution-status",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes details about an Resilience Hub application.
    rest_operation describe_app_version_template, "DescribeAppVersionTemplate", ::AWS::ResilienceHub::DescribeAppVersionTemplateRequest, ::AWS::ResilienceHub::DescribeAppVersionTemplateResponse, "POST", "/describe-app-version-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the status of importing resources to an application version.
    #
    # **Note:**
    #
    # If you get a 404 error with
    # `ResourceImportStatusNotFoundAppMetadataException`, you must call
    # `importResourcesToDraftAppVersion` after creating the application and
    # before calling `describeDraftAppVersionResourcesImportStatus` to
    # obtain the status.
    rest_operation describe_draft_app_version_resources_import_status, "DescribeDraftAppVersionResourcesImportStatus", ::AWS::ResilienceHub::DescribeDraftAppVersionResourcesImportStatusRequest, ::AWS::ResilienceHub::DescribeDraftAppVersionResourcesImportStatusResponse, "POST", "/describe-draft-app-version-resources-import-status",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes the metrics of the application configuration being exported.
    rest_operation describe_metrics_export, "DescribeMetricsExport", ::AWS::ResilienceHub::DescribeMetricsExportRequest, ::AWS::ResilienceHub::DescribeMetricsExportResponse, "POST", "/describe-metrics-export",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Describes a specified resiliency policy for an Resilience Hub
    # application. The returned policy object includes creation time, data
    # location constraints, the Amazon Resource Name (ARN) for the policy,
    # tags, tier, and more.
    rest_operation describe_resiliency_policy, "DescribeResiliencyPolicy", ::AWS::ResilienceHub::DescribeResiliencyPolicyRequest, ::AWS::ResilienceHub::DescribeResiliencyPolicyResponse, "POST", "/describe-resiliency-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Describes the resource grouping recommendation tasks run by Resilience
    # Hub for your application.
    rest_operation describe_resource_grouping_recommendation_task, "DescribeResourceGroupingRecommendationTask", ::AWS::ResilienceHub::DescribeResourceGroupingRecommendationTaskRequest, ::AWS::ResilienceHub::DescribeResourceGroupingRecommendationTaskResponse, "POST", "/describe-resource-grouping-recommendation-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Imports resources to Resilience Hub application draft version from
    # different input sources. For more information about the input sources
    # supported by Resilience Hub, see [Discover the structure and describe
    # your Resilience Hub
    # application](https://docs.aws.amazon.com/resilience-hub/latest/userguide/discover-structure.html).
    rest_operation import_resources_to_draft_app_version, "ImportResourcesToDraftAppVersion", ::AWS::ResilienceHub::ImportResourcesToDraftAppVersionRequest, ::AWS::ResilienceHub::ImportResourcesToDraftAppVersionResponse, "POST", "/import-resources-to-draft-app-version",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Lists the alarm recommendations for an Resilience Hub application.
    rest_operation list_alarm_recommendations, "ListAlarmRecommendations", ::AWS::ResilienceHub::ListAlarmRecommendationsRequest, ::AWS::ResilienceHub::ListAlarmRecommendationsResponse, "POST", "/list-alarm-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List of compliance drifts that were detected while running an
    # assessment.
    rest_operation list_app_assessment_compliance_drifts, "ListAppAssessmentComplianceDrifts", ::AWS::ResilienceHub::ListAppAssessmentComplianceDriftsRequest, ::AWS::ResilienceHub::ListAppAssessmentComplianceDriftsResponse, "POST", "/list-app-assessment-compliance-drifts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List of resource drifts that were detected while running an
    # assessment.
    rest_operation list_app_assessment_resource_drifts, "ListAppAssessmentResourceDrifts", ::AWS::ResilienceHub::ListAppAssessmentResourceDriftsRequest, ::AWS::ResilienceHub::ListAppAssessmentResourceDriftsResponse, "POST", "/list-app-assessment-resource-drifts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the assessments for an Resilience Hub application. You can use
    # request parameters to refine the results for the response object.
    rest_operation list_app_assessments, "ListAppAssessments", ::AWS::ResilienceHub::ListAppAssessmentsRequest, ::AWS::ResilienceHub::ListAppAssessmentsResponse, "GET", "/list-app-assessments",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the compliances for an Resilience Hub Application Component.
    rest_operation list_app_component_compliances, "ListAppComponentCompliances", ::AWS::ResilienceHub::ListAppComponentCompliancesRequest, ::AWS::ResilienceHub::ListAppComponentCompliancesResponse, "POST", "/list-app-component-compliances",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the recommendations for an Resilience Hub Application Component.
    rest_operation list_app_component_recommendations, "ListAppComponentRecommendations", ::AWS::ResilienceHub::ListAppComponentRecommendationsRequest, ::AWS::ResilienceHub::ListAppComponentRecommendationsResponse, "POST", "/list-app-component-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the input sources of the Resilience Hub application. For
    # more information about the input sources supported by Resilience Hub,
    # see [Discover the structure and describe your Resilience Hub
    # application](https://docs.aws.amazon.com/resilience-hub/latest/userguide/discover-structure.html).
    rest_operation list_app_input_sources, "ListAppInputSources", ::AWS::ResilienceHub::ListAppInputSourcesRequest, ::AWS::ResilienceHub::ListAppInputSourcesResponse, "POST", "/list-app-input-sources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists your Resilience Hub applications.
    #
    # **Note:**
    #
    # You can filter applications using only one filter at a time or without
    # using any filter. If you try to filter applications using multiple
    # filters, you will get the following error:
    #
    # `An error occurred (ValidationException) when calling the ListApps
    # operation: Only one filter is supported for this operation.`
    rest_operation list_apps, "ListApps", ::AWS::ResilienceHub::ListAppsRequest, ::AWS::ResilienceHub::ListAppsResponse, "GET", "/list-apps",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all the Application Components in the Resilience Hub
    # application.
    rest_operation list_app_version_app_components, "ListAppVersionAppComponents", ::AWS::ResilienceHub::ListAppVersionAppComponentsRequest, ::AWS::ResilienceHub::ListAppVersionAppComponentsResponse, "POST", "/list-app-version-app-components",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists how the resources in an application version are mapped/sourced
    # from. Mappings can be physical resource identifiers, CloudFormation
    # stacks, resource-groups, or an application registry app.
    rest_operation list_app_version_resource_mappings, "ListAppVersionResourceMappings", ::AWS::ResilienceHub::ListAppVersionResourceMappingsRequest, ::AWS::ResilienceHub::ListAppVersionResourceMappingsResponse, "POST", "/list-app-version-resource-mappings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all the resources in an Resilience Hub application.
    rest_operation list_app_version_resources, "ListAppVersionResources", ::AWS::ResilienceHub::ListAppVersionResourcesRequest, ::AWS::ResilienceHub::ListAppVersionResourcesResponse, "POST", "/list-app-version-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the different versions for the Resilience Hub applications.
    rest_operation list_app_versions, "ListAppVersions", ::AWS::ResilienceHub::ListAppVersionsRequest, ::AWS::ResilienceHub::ListAppVersionsResponse, "POST", "/list-app-versions",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ValidationException]

    # Lists the metrics that can be exported.
    rest_operation list_metrics, "ListMetrics", ::AWS::ResilienceHub::ListMetricsRequest, ::AWS::ResilienceHub::ListMetricsResponse, "POST", "/list-metrics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists the recommendation templates for the Resilience Hub
    # applications.
    rest_operation list_recommendation_templates, "ListRecommendationTemplates", ::AWS::ResilienceHub::ListRecommendationTemplatesRequest, ::AWS::ResilienceHub::ListRecommendationTemplatesResponse, "GET", "/list-recommendation-templates",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the resiliency policies for the Resilience Hub applications.
    rest_operation list_resiliency_policies, "ListResiliencyPolicies", ::AWS::ResilienceHub::ListResiliencyPoliciesRequest, ::AWS::ResilienceHub::ListResiliencyPoliciesResponse, "GET", "/list-resiliency-policies",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the resource grouping recommendations suggested by Resilience
    # Hub for your application.
    rest_operation list_resource_grouping_recommendations, "ListResourceGroupingRecommendations", ::AWS::ResilienceHub::ListResourceGroupingRecommendationsRequest, ::AWS::ResilienceHub::ListResourceGroupingRecommendationsResponse, "GET", "/list-resource-grouping-recommendations",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the standard operating procedure (SOP) recommendations for the
    # Resilience Hub applications.
    rest_operation list_sop_recommendations, "ListSopRecommendations", ::AWS::ResilienceHub::ListSopRecommendationsRequest, ::AWS::ResilienceHub::ListSopRecommendationsResponse, "POST", "/list-sop-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the suggested resiliency policies for the Resilience Hub
    # applications.
    rest_operation list_suggested_resiliency_policies, "ListSuggestedResiliencyPolicies", ::AWS::ResilienceHub::ListSuggestedResiliencyPoliciesRequest, ::AWS::ResilienceHub::ListSuggestedResiliencyPoliciesResponse, "GET", "/list-suggested-resiliency-policies",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the tags for your resources in your Resilience Hub applications.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ResilienceHub::ListTagsForResourceRequest, ::AWS::ResilienceHub::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Lists the test recommendations for the Resilience Hub application.
    rest_operation list_test_recommendations, "ListTestRecommendations", ::AWS::ResilienceHub::ListTestRecommendationsRequest, ::AWS::ResilienceHub::ListTestRecommendationsResponse, "POST", "/list-test-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the resources that are not currently supported in Resilience
    # Hub. An unsupported resource is a resource that exists in the object
    # that was used to create an app, but is not supported by Resilience
    # Hub.
    rest_operation list_unsupported_app_version_resources, "ListUnsupportedAppVersionResources", ::AWS::ResilienceHub::ListUnsupportedAppVersionResourcesRequest, ::AWS::ResilienceHub::ListUnsupportedAppVersionResourcesResponse, "POST", "/list-unsupported-app-version-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Publishes a new version of a specific Resilience Hub application.
    rest_operation publish_app_version, "PublishAppVersion", ::AWS::ResilienceHub::PublishAppVersionRequest, ::AWS::ResilienceHub::PublishAppVersionResponse, "POST", "/publish-app-version",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds or updates the app template for an Resilience Hub application
    # draft version.
    rest_operation put_draft_app_version_template, "PutDraftAppVersionTemplate", ::AWS::ResilienceHub::PutDraftAppVersionTemplateRequest, ::AWS::ResilienceHub::PutDraftAppVersionTemplateResponse, "POST", "/put-draft-app-version-template",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Rejects resource grouping recommendations.
    rest_operation reject_resource_grouping_recommendations, "RejectResourceGroupingRecommendations", ::AWS::ResilienceHub::RejectResourceGroupingRecommendationsRequest, ::AWS::ResilienceHub::RejectResourceGroupingRecommendationsResponse, "POST", "/reject-resource-grouping-recommendations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes resource mappings from a draft application version.
    rest_operation remove_draft_app_version_resource_mappings, "RemoveDraftAppVersionResourceMappings", ::AWS::ResilienceHub::RemoveDraftAppVersionResourceMappingsRequest, ::AWS::ResilienceHub::RemoveDraftAppVersionResourceMappingsResponse, "POST", "/remove-draft-app-version-resource-mappings",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Resolves the resources for an application version.
    rest_operation resolve_app_version_resources, "ResolveAppVersionResources", ::AWS::ResilienceHub::ResolveAppVersionResourcesRequest, ::AWS::ResilienceHub::ResolveAppVersionResourcesResponse, "POST", "/resolve-app-version-resources",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a new application assessment for an application.
    rest_operation start_app_assessment, "StartAppAssessment", ::AWS::ResilienceHub::StartAppAssessmentRequest, ::AWS::ResilienceHub::StartAppAssessmentResponse, "POST", "/start-app-assessment",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Initiates the export task of metrics.
    rest_operation start_metrics_export, "StartMetricsExport", ::AWS::ResilienceHub::StartMetricsExportRequest, ::AWS::ResilienceHub::StartMetricsExportResponse, "POST", "/start-metrics-export",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Starts grouping recommendation task.
    rest_operation start_resource_grouping_recommendation_task, "StartResourceGroupingRecommendationTask", ::AWS::ResilienceHub::StartResourceGroupingRecommendationTaskRequest, ::AWS::ResilienceHub::StartResourceGroupingRecommendationTaskResponse, "POST", "/start-resource-grouping-recommendation-task",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Applies one or more tags to a resource.
    rest_operation tag_resource, "TagResource", ::AWS::ResilienceHub::TagResourceRequest, ::AWS::ResilienceHub::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Removes one or more tags from a resource.
    rest_operation untag_resource, "UntagResource", ::AWS::ResilienceHub::UntagResourceRequest, ::AWS::ResilienceHub::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an application.
    rest_operation update_app, "UpdateApp", ::AWS::ResilienceHub::UpdateAppRequest, ::AWS::ResilienceHub::UpdateAppResponse, "POST", "/update-app",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    # Updates the Resilience Hub application version.
    #
    # **Note:**
    #
    # This API updates the Resilience Hub application draft version. To use
    # this information for running resiliency assessments, you must publish
    # the Resilience Hub application using the `PublishAppVersion` API.
    rest_operation update_app_version, "UpdateAppVersion", ::AWS::ResilienceHub::UpdateAppVersionRequest, ::AWS::ResilienceHub::UpdateAppVersionResponse, "POST", "/update-app-version",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates an existing Application Component in the Resilience Hub
    # application.
    #
    # **Note:**
    #
    # This API updates the Resilience Hub application draft version. To use
    # this Application Component for running assessments, you must publish
    # the Resilience Hub application using the `PublishAppVersion` API.
    rest_operation update_app_version_app_component, "UpdateAppVersionAppComponent", ::AWS::ResilienceHub::UpdateAppVersionAppComponentRequest, ::AWS::ResilienceHub::UpdateAppVersionAppComponentResponse, "POST", "/update-app-version-app-component",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the resource details in the Resilience Hub application.
    #
    # **Note:**
    #
    # - This action has no effect outside Resilience Hub.
    # - This API updates the Resilience Hub application draft version. To
    #   use this resource for running resiliency assessments, you must
    #   publish the Resilience Hub application using the `PublishAppVersion`
    #   API.
    # - To update application version with new `physicalResourceID`, you
    #   must call `ResolveAppVersionResources` API.
    rest_operation update_app_version_resource, "UpdateAppVersionResource", ::AWS::ResilienceHub::UpdateAppVersionResourceRequest, ::AWS::ResilienceHub::UpdateAppVersionResourceResponse, "POST", "/update-app-version-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a resiliency policy.
    #
    # **Note:**
    #
    # Resilience Hub allows you to provide a value of zero for `rtoInSecs`
    # and `rpoInSecs` of your resiliency policy. But, while assessing your
    # application, the lowest possible assessment result is near zero.
    # Hence, if you provide value zero for `rtoInSecs` and `rpoInSecs`, the
    # estimated workload RTO and estimated workload RPO result will be near
    # zero and the **Compliance status** for your application will be set to
    # **Policy breached**.
    rest_operation update_resiliency_policy, "UpdateResiliencyPolicy", ::AWS::ResilienceHub::UpdateResiliencyPolicyRequest, ::AWS::ResilienceHub::UpdateResiliencyPolicyResponse, "POST", "/update-resiliency-policy",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true}

    def list_alarm_recommendations_pages(input : ListAlarmRecommendationsRequest) : ::Iterator(ListAlarmRecommendationsResponse)
      Paginators::ListAlarmRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_alarm_recommendations_pages, ListAlarmRecommendationsRequest, ::Iterator(ListAlarmRecommendationsResponse))

    def list_alarm_recommendations_each_item(input : ListAlarmRecommendationsRequest) : ::Iterator(AlarmRecommendation)
      list_alarm_recommendations_pages(input).flat_map do |page|
        page.alarm_recommendations || ::Array(AlarmRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_alarm_recommendations_each_item, ListAlarmRecommendationsRequest, ::Iterator(AlarmRecommendation))

    def list_app_assessment_compliance_drifts_pages(input : ListAppAssessmentComplianceDriftsRequest) : ::Iterator(ListAppAssessmentComplianceDriftsResponse)
      Paginators::ListAppAssessmentComplianceDrifts.new(self, input)
    end

    define_kwargs_overload(:list_app_assessment_compliance_drifts_pages, ListAppAssessmentComplianceDriftsRequest, ::Iterator(ListAppAssessmentComplianceDriftsResponse))

    def list_app_assessment_compliance_drifts_each_item(input : ListAppAssessmentComplianceDriftsRequest) : ::Iterator(ComplianceDrift)
      list_app_assessment_compliance_drifts_pages(input).flat_map do |page|
        page.compliance_drifts || ::Array(ComplianceDrift?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_assessment_compliance_drifts_each_item, ListAppAssessmentComplianceDriftsRequest, ::Iterator(ComplianceDrift))

    def list_app_assessment_resource_drifts_pages(input : ListAppAssessmentResourceDriftsRequest) : ::Iterator(ListAppAssessmentResourceDriftsResponse)
      Paginators::ListAppAssessmentResourceDrifts.new(self, input)
    end

    define_kwargs_overload(:list_app_assessment_resource_drifts_pages, ListAppAssessmentResourceDriftsRequest, ::Iterator(ListAppAssessmentResourceDriftsResponse))

    def list_app_assessment_resource_drifts_each_item(input : ListAppAssessmentResourceDriftsRequest) : ::Iterator(ResourceDrift)
      list_app_assessment_resource_drifts_pages(input).flat_map do |page|
        page.resource_drifts || ::Array(ResourceDrift?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_assessment_resource_drifts_each_item, ListAppAssessmentResourceDriftsRequest, ::Iterator(ResourceDrift))

    def list_app_assessments_pages(input : ListAppAssessmentsRequest) : ::Iterator(ListAppAssessmentsResponse)
      Paginators::ListAppAssessments.new(self, input)
    end

    define_kwargs_overload(:list_app_assessments_pages, ListAppAssessmentsRequest, ::Iterator(ListAppAssessmentsResponse))

    def list_app_assessments_each_item(input : ListAppAssessmentsRequest) : ::Iterator(AppAssessmentSummary)
      list_app_assessments_pages(input).flat_map do |page|
        page.assessment_summaries || ::Array(AppAssessmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_assessments_each_item, ListAppAssessmentsRequest, ::Iterator(AppAssessmentSummary))

    def list_app_component_compliances_pages(input : ListAppComponentCompliancesRequest) : ::Iterator(ListAppComponentCompliancesResponse)
      Paginators::ListAppComponentCompliances.new(self, input)
    end

    define_kwargs_overload(:list_app_component_compliances_pages, ListAppComponentCompliancesRequest, ::Iterator(ListAppComponentCompliancesResponse))

    def list_app_component_compliances_each_item(input : ListAppComponentCompliancesRequest) : ::Iterator(AppComponentCompliance)
      list_app_component_compliances_pages(input).flat_map do |page|
        page.component_compliances || ::Array(AppComponentCompliance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_component_compliances_each_item, ListAppComponentCompliancesRequest, ::Iterator(AppComponentCompliance))

    def list_app_component_recommendations_pages(input : ListAppComponentRecommendationsRequest) : ::Iterator(ListAppComponentRecommendationsResponse)
      Paginators::ListAppComponentRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_app_component_recommendations_pages, ListAppComponentRecommendationsRequest, ::Iterator(ListAppComponentRecommendationsResponse))

    def list_app_component_recommendations_each_item(input : ListAppComponentRecommendationsRequest) : ::Iterator(ComponentRecommendation)
      list_app_component_recommendations_pages(input).flat_map do |page|
        page.component_recommendations || ::Array(ComponentRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_component_recommendations_each_item, ListAppComponentRecommendationsRequest, ::Iterator(ComponentRecommendation))

    def list_app_input_sources_pages(input : ListAppInputSourcesRequest) : ::Iterator(ListAppInputSourcesResponse)
      Paginators::ListAppInputSources.new(self, input)
    end

    define_kwargs_overload(:list_app_input_sources_pages, ListAppInputSourcesRequest, ::Iterator(ListAppInputSourcesResponse))

    def list_app_input_sources_each_item(input : ListAppInputSourcesRequest) : ::Iterator(AppInputSource)
      list_app_input_sources_pages(input).flat_map do |page|
        page.app_input_sources || ::Array(AppInputSource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_input_sources_each_item, ListAppInputSourcesRequest, ::Iterator(AppInputSource))

    def list_apps_pages(input : ListAppsRequest) : ::Iterator(ListAppsResponse)
      Paginators::ListApps.new(self, input)
    end

    define_kwargs_overload(:list_apps_pages, ListAppsRequest, ::Iterator(ListAppsResponse))

    def list_apps_each_item(input : ListAppsRequest) : ::Iterator(AppSummary)
      list_apps_pages(input).flat_map do |page|
        page.app_summaries || ::Array(AppSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_apps_each_item, ListAppsRequest, ::Iterator(AppSummary))

    def list_app_version_app_components_pages(input : ListAppVersionAppComponentsRequest) : ::Iterator(ListAppVersionAppComponentsResponse)
      Paginators::ListAppVersionAppComponents.new(self, input)
    end

    define_kwargs_overload(:list_app_version_app_components_pages, ListAppVersionAppComponentsRequest, ::Iterator(ListAppVersionAppComponentsResponse))

    def list_app_version_app_components_each_item(input : ListAppVersionAppComponentsRequest) : ::Iterator(AppComponent)
      list_app_version_app_components_pages(input).flat_map do |page|
        page.app_components || ::Array(AppComponent?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_version_app_components_each_item, ListAppVersionAppComponentsRequest, ::Iterator(AppComponent))

    def list_app_version_resource_mappings_pages(input : ListAppVersionResourceMappingsRequest) : ::Iterator(ListAppVersionResourceMappingsResponse)
      Paginators::ListAppVersionResourceMappings.new(self, input)
    end

    define_kwargs_overload(:list_app_version_resource_mappings_pages, ListAppVersionResourceMappingsRequest, ::Iterator(ListAppVersionResourceMappingsResponse))

    def list_app_version_resource_mappings_each_item(input : ListAppVersionResourceMappingsRequest) : ::Iterator(ResourceMapping)
      list_app_version_resource_mappings_pages(input).flat_map do |page|
        page.resource_mappings || ::Array(ResourceMapping?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_version_resource_mappings_each_item, ListAppVersionResourceMappingsRequest, ::Iterator(ResourceMapping))

    def list_app_version_resources_pages(input : ListAppVersionResourcesRequest) : ::Iterator(ListAppVersionResourcesResponse)
      Paginators::ListAppVersionResources.new(self, input)
    end

    define_kwargs_overload(:list_app_version_resources_pages, ListAppVersionResourcesRequest, ::Iterator(ListAppVersionResourcesResponse))

    def list_app_version_resources_each_item(input : ListAppVersionResourcesRequest) : ::Iterator(PhysicalResource)
      list_app_version_resources_pages(input).flat_map do |page|
        page.physical_resources || ::Array(PhysicalResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_version_resources_each_item, ListAppVersionResourcesRequest, ::Iterator(PhysicalResource))

    def list_app_versions_pages(input : ListAppVersionsRequest) : ::Iterator(ListAppVersionsResponse)
      Paginators::ListAppVersions.new(self, input)
    end

    define_kwargs_overload(:list_app_versions_pages, ListAppVersionsRequest, ::Iterator(ListAppVersionsResponse))

    def list_app_versions_each_item(input : ListAppVersionsRequest) : ::Iterator(AppVersionSummary)
      list_app_versions_pages(input).flat_map do |page|
        page.app_versions || ::Array(AppVersionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_app_versions_each_item, ListAppVersionsRequest, ::Iterator(AppVersionSummary))

    def list_metrics_pages(input : ListMetricsRequest) : ::Iterator(ListMetricsResponse)
      Paginators::ListMetrics.new(self, input)
    end

    define_kwargs_overload(:list_metrics_pages, ListMetricsRequest, ::Iterator(ListMetricsResponse))

    def list_metrics_each_item(input : ListMetricsRequest) : ::Iterator(::Array(::String))
      list_metrics_pages(input).flat_map do |page|
        page.rows || ::Array(::Array(::String)?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_metrics_each_item, ListMetricsRequest, ::Iterator(::Array(::String)))

    def list_recommendation_templates_pages(input : ListRecommendationTemplatesRequest) : ::Iterator(ListRecommendationTemplatesResponse)
      Paginators::ListRecommendationTemplates.new(self, input)
    end

    define_kwargs_overload(:list_recommendation_templates_pages, ListRecommendationTemplatesRequest, ::Iterator(ListRecommendationTemplatesResponse))

    def list_recommendation_templates_each_item(input : ListRecommendationTemplatesRequest) : ::Iterator(RecommendationTemplate)
      list_recommendation_templates_pages(input).flat_map do |page|
        page.recommendation_templates || ::Array(RecommendationTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_recommendation_templates_each_item, ListRecommendationTemplatesRequest, ::Iterator(RecommendationTemplate))

    def list_resiliency_policies_pages(input : ListResiliencyPoliciesRequest) : ::Iterator(ListResiliencyPoliciesResponse)
      Paginators::ListResiliencyPolicies.new(self, input)
    end

    define_kwargs_overload(:list_resiliency_policies_pages, ListResiliencyPoliciesRequest, ::Iterator(ListResiliencyPoliciesResponse))

    def list_resiliency_policies_each_item(input : ListResiliencyPoliciesRequest) : ::Iterator(ResiliencyPolicy)
      list_resiliency_policies_pages(input).flat_map do |page|
        page.resiliency_policies || ::Array(ResiliencyPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resiliency_policies_each_item, ListResiliencyPoliciesRequest, ::Iterator(ResiliencyPolicy))

    def list_resource_grouping_recommendations_pages(input : ListResourceGroupingRecommendationsRequest) : ::Iterator(ListResourceGroupingRecommendationsResponse)
      Paginators::ListResourceGroupingRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_resource_grouping_recommendations_pages, ListResourceGroupingRecommendationsRequest, ::Iterator(ListResourceGroupingRecommendationsResponse))

    def list_resource_grouping_recommendations_each_item(input : ListResourceGroupingRecommendationsRequest) : ::Iterator(GroupingRecommendation)
      list_resource_grouping_recommendations_pages(input).flat_map do |page|
        page.grouping_recommendations || ::Array(GroupingRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resource_grouping_recommendations_each_item, ListResourceGroupingRecommendationsRequest, ::Iterator(GroupingRecommendation))

    def list_sop_recommendations_pages(input : ListSopRecommendationsRequest) : ::Iterator(ListSopRecommendationsResponse)
      Paginators::ListSopRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_sop_recommendations_pages, ListSopRecommendationsRequest, ::Iterator(ListSopRecommendationsResponse))

    def list_sop_recommendations_each_item(input : ListSopRecommendationsRequest) : ::Iterator(SopRecommendation)
      list_sop_recommendations_pages(input).flat_map do |page|
        page.sop_recommendations || ::Array(SopRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sop_recommendations_each_item, ListSopRecommendationsRequest, ::Iterator(SopRecommendation))

    def list_suggested_resiliency_policies_pages(input : ListSuggestedResiliencyPoliciesRequest) : ::Iterator(ListSuggestedResiliencyPoliciesResponse)
      Paginators::ListSuggestedResiliencyPolicies.new(self, input)
    end

    define_kwargs_overload(:list_suggested_resiliency_policies_pages, ListSuggestedResiliencyPoliciesRequest, ::Iterator(ListSuggestedResiliencyPoliciesResponse))

    def list_suggested_resiliency_policies_each_item(input : ListSuggestedResiliencyPoliciesRequest) : ::Iterator(ResiliencyPolicy)
      list_suggested_resiliency_policies_pages(input).flat_map do |page|
        page.resiliency_policies || ::Array(ResiliencyPolicy?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_suggested_resiliency_policies_each_item, ListSuggestedResiliencyPoliciesRequest, ::Iterator(ResiliencyPolicy))

    def list_test_recommendations_pages(input : ListTestRecommendationsRequest) : ::Iterator(ListTestRecommendationsResponse)
      Paginators::ListTestRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_test_recommendations_pages, ListTestRecommendationsRequest, ::Iterator(ListTestRecommendationsResponse))

    def list_test_recommendations_each_item(input : ListTestRecommendationsRequest) : ::Iterator(TestRecommendation)
      list_test_recommendations_pages(input).flat_map do |page|
        page.test_recommendations || ::Array(TestRecommendation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_test_recommendations_each_item, ListTestRecommendationsRequest, ::Iterator(TestRecommendation))

    def list_unsupported_app_version_resources_pages(input : ListUnsupportedAppVersionResourcesRequest) : ::Iterator(ListUnsupportedAppVersionResourcesResponse)
      Paginators::ListUnsupportedAppVersionResources.new(self, input)
    end

    define_kwargs_overload(:list_unsupported_app_version_resources_pages, ListUnsupportedAppVersionResourcesRequest, ::Iterator(ListUnsupportedAppVersionResourcesResponse))

    def list_unsupported_app_version_resources_each_item(input : ListUnsupportedAppVersionResourcesRequest) : ::Iterator(UnsupportedResource)
      list_unsupported_app_version_resources_pages(input).flat_map do |page|
        page.unsupported_resources || ::Array(UnsupportedResource?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_unsupported_app_version_resources_each_item, ListUnsupportedAppVersionResourcesRequest, ::Iterator(UnsupportedResource))
    OPERATIONS = {
      {name: :accept_resource_grouping_recommendations, input: AcceptResourceGroupingRecommendationsRequest, output: AcceptResourceGroupingRecommendationsResponse, kind: :request},
      {name: :add_draft_app_version_resource_mappings, input: AddDraftAppVersionResourceMappingsRequest, output: AddDraftAppVersionResourceMappingsResponse, kind: :request},
      {name: :batch_update_recommendation_status, input: BatchUpdateRecommendationStatusRequest, output: BatchUpdateRecommendationStatusResponse, kind: :request},
      {name: :create_app, input: CreateAppRequest, output: CreateAppResponse, kind: :request},
      {name: :create_app_version_app_component, input: CreateAppVersionAppComponentRequest, output: CreateAppVersionAppComponentResponse, kind: :request},
      {name: :create_app_version_resource, input: CreateAppVersionResourceRequest, output: CreateAppVersionResourceResponse, kind: :request},
      {name: :create_recommendation_template, input: CreateRecommendationTemplateRequest, output: CreateRecommendationTemplateResponse, kind: :request},
      {name: :create_resiliency_policy, input: CreateResiliencyPolicyRequest, output: CreateResiliencyPolicyResponse, kind: :request},
      {name: :delete_app, input: DeleteAppRequest, output: DeleteAppResponse, kind: :request},
      {name: :delete_app_assessment, input: DeleteAppAssessmentRequest, output: DeleteAppAssessmentResponse, kind: :request},
      {name: :delete_app_input_source, input: DeleteAppInputSourceRequest, output: DeleteAppInputSourceResponse, kind: :request},
      {name: :delete_app_version_app_component, input: DeleteAppVersionAppComponentRequest, output: DeleteAppVersionAppComponentResponse, kind: :request},
      {name: :delete_app_version_resource, input: DeleteAppVersionResourceRequest, output: DeleteAppVersionResourceResponse, kind: :request},
      {name: :delete_recommendation_template, input: DeleteRecommendationTemplateRequest, output: DeleteRecommendationTemplateResponse, kind: :request},
      {name: :delete_resiliency_policy, input: DeleteResiliencyPolicyRequest, output: DeleteResiliencyPolicyResponse, kind: :request},
      {name: :describe_app, input: DescribeAppRequest, output: DescribeAppResponse, kind: :request},
      {name: :describe_app_assessment, input: DescribeAppAssessmentRequest, output: DescribeAppAssessmentResponse, kind: :request},
      {name: :describe_app_version, input: DescribeAppVersionRequest, output: DescribeAppVersionResponse, kind: :request},
      {name: :describe_app_version_app_component, input: DescribeAppVersionAppComponentRequest, output: DescribeAppVersionAppComponentResponse, kind: :request},
      {name: :describe_app_version_resource, input: DescribeAppVersionResourceRequest, output: DescribeAppVersionResourceResponse, kind: :request},
      {name: :describe_app_version_resources_resolution_status, input: DescribeAppVersionResourcesResolutionStatusRequest, output: DescribeAppVersionResourcesResolutionStatusResponse, kind: :request},
      {name: :describe_app_version_template, input: DescribeAppVersionTemplateRequest, output: DescribeAppVersionTemplateResponse, kind: :request},
      {name: :describe_draft_app_version_resources_import_status, input: DescribeDraftAppVersionResourcesImportStatusRequest, output: DescribeDraftAppVersionResourcesImportStatusResponse, kind: :request},
      {name: :describe_metrics_export, input: DescribeMetricsExportRequest, output: DescribeMetricsExportResponse, kind: :request},
      {name: :describe_resiliency_policy, input: DescribeResiliencyPolicyRequest, output: DescribeResiliencyPolicyResponse, kind: :request},
      {name: :describe_resource_grouping_recommendation_task, input: DescribeResourceGroupingRecommendationTaskRequest, output: DescribeResourceGroupingRecommendationTaskResponse, kind: :request},
      {name: :import_resources_to_draft_app_version, input: ImportResourcesToDraftAppVersionRequest, output: ImportResourcesToDraftAppVersionResponse, kind: :request},
      {name: :list_alarm_recommendations, input: ListAlarmRecommendationsRequest, output: ListAlarmRecommendationsResponse, kind: :request},
      {name: :list_app_assessment_compliance_drifts, input: ListAppAssessmentComplianceDriftsRequest, output: ListAppAssessmentComplianceDriftsResponse, kind: :request},
      {name: :list_app_assessment_resource_drifts, input: ListAppAssessmentResourceDriftsRequest, output: ListAppAssessmentResourceDriftsResponse, kind: :request},
      {name: :list_app_assessments, input: ListAppAssessmentsRequest, output: ListAppAssessmentsResponse, kind: :request},
      {name: :list_app_component_compliances, input: ListAppComponentCompliancesRequest, output: ListAppComponentCompliancesResponse, kind: :request},
      {name: :list_app_component_recommendations, input: ListAppComponentRecommendationsRequest, output: ListAppComponentRecommendationsResponse, kind: :request},
      {name: :list_app_input_sources, input: ListAppInputSourcesRequest, output: ListAppInputSourcesResponse, kind: :request},
      {name: :list_apps, input: ListAppsRequest, output: ListAppsResponse, kind: :request},
      {name: :list_app_version_app_components, input: ListAppVersionAppComponentsRequest, output: ListAppVersionAppComponentsResponse, kind: :request},
      {name: :list_app_version_resource_mappings, input: ListAppVersionResourceMappingsRequest, output: ListAppVersionResourceMappingsResponse, kind: :request},
      {name: :list_app_version_resources, input: ListAppVersionResourcesRequest, output: ListAppVersionResourcesResponse, kind: :request},
      {name: :list_app_versions, input: ListAppVersionsRequest, output: ListAppVersionsResponse, kind: :request},
      {name: :list_metrics, input: ListMetricsRequest, output: ListMetricsResponse, kind: :request},
      {name: :list_recommendation_templates, input: ListRecommendationTemplatesRequest, output: ListRecommendationTemplatesResponse, kind: :request},
      {name: :list_resiliency_policies, input: ListResiliencyPoliciesRequest, output: ListResiliencyPoliciesResponse, kind: :request},
      {name: :list_resource_grouping_recommendations, input: ListResourceGroupingRecommendationsRequest, output: ListResourceGroupingRecommendationsResponse, kind: :request},
      {name: :list_sop_recommendations, input: ListSopRecommendationsRequest, output: ListSopRecommendationsResponse, kind: :request},
      {name: :list_suggested_resiliency_policies, input: ListSuggestedResiliencyPoliciesRequest, output: ListSuggestedResiliencyPoliciesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_test_recommendations, input: ListTestRecommendationsRequest, output: ListTestRecommendationsResponse, kind: :request},
      {name: :list_unsupported_app_version_resources, input: ListUnsupportedAppVersionResourcesRequest, output: ListUnsupportedAppVersionResourcesResponse, kind: :request},
      {name: :publish_app_version, input: PublishAppVersionRequest, output: PublishAppVersionResponse, kind: :request},
      {name: :put_draft_app_version_template, input: PutDraftAppVersionTemplateRequest, output: PutDraftAppVersionTemplateResponse, kind: :request},
      {name: :reject_resource_grouping_recommendations, input: RejectResourceGroupingRecommendationsRequest, output: RejectResourceGroupingRecommendationsResponse, kind: :request},
      {name: :remove_draft_app_version_resource_mappings, input: RemoveDraftAppVersionResourceMappingsRequest, output: RemoveDraftAppVersionResourceMappingsResponse, kind: :request},
      {name: :resolve_app_version_resources, input: ResolveAppVersionResourcesRequest, output: ResolveAppVersionResourcesResponse, kind: :request},
      {name: :start_app_assessment, input: StartAppAssessmentRequest, output: StartAppAssessmentResponse, kind: :request},
      {name: :start_metrics_export, input: StartMetricsExportRequest, output: StartMetricsExportResponse, kind: :request},
      {name: :start_resource_grouping_recommendation_task, input: StartResourceGroupingRecommendationTaskRequest, output: StartResourceGroupingRecommendationTaskResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_app, input: UpdateAppRequest, output: UpdateAppResponse, kind: :request},
      {name: :update_app_version, input: UpdateAppVersionRequest, output: UpdateAppVersionResponse, kind: :request},
      {name: :update_app_version_app_component, input: UpdateAppVersionAppComponentRequest, output: UpdateAppVersionAppComponentResponse, kind: :request},
      {name: :update_app_version_resource, input: UpdateAppVersionResourceRequest, output: UpdateAppVersionResourceResponse, kind: :request},
      {name: :update_resiliency_policy, input: UpdateResiliencyPolicyRequest, output: UpdateResiliencyPolicyResponse, kind: :request},
    }
  end
end
