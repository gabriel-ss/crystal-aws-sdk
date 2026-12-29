require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::AccessAnalyzer
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "access-analyzer", sdk_id: "AccessAnalyzer")
    end

    private RETRYABLE_ERRORS_APPLYARCHIVERULE               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_APPLYARCHIVERULE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CANCELPOLICYGENERATION         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CANCELPOLICYGENERATION        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CHECKACCESSNOTGRANTED          = ::Set(::String){"InternalServerException", "ThrottlingException", "UnprocessableEntityException"}
    private THROTTLING_ERRORS_CHECKACCESSNOTGRANTED         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CHECKNONEWACCESS               = ::Set(::String){"InternalServerException", "ThrottlingException", "UnprocessableEntityException"}
    private THROTTLING_ERRORS_CHECKNONEWACCESS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CHECKNOPUBLICACCESS            = ::Set(::String){"InternalServerException", "ThrottlingException", "UnprocessableEntityException"}
    private THROTTLING_ERRORS_CHECKNOPUBLICACCESS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEACCESSPREVIEW            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEACCESSPREVIEW           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICELINKEDANALYZER    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICELINKEDANALYZER   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GENERATEFINDINGRECOMMENDATION  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GENERATEFINDINGRECOMMENDATION = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETACCESSPREVIEW               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETACCESSPREVIEW              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETANALYZEDRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETANALYZEDRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDING                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDING                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGRECOMMENDATION       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGRECOMMENDATION      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGSSTATISTICS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGSSTATISTICS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETFINDINGV2                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETFINDINGV2                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGENERATEDPOLICY             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGENERATEDPOLICY            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSPREVIEWFINDINGS      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSPREVIEWFINDINGS     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTACCESSPREVIEWS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTACCESSPREVIEWS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANALYZEDRESOURCES          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANALYZEDRESOURCES         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGS                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINDINGS                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTFINDINGSV2                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTFINDINGSV2                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPOLICYGENERATIONS          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTPOLICYGENERATIONS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTPOLICYGENERATION          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTPOLICYGENERATION         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_STARTRESOURCESCAN              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_STARTRESOURCESCAN             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEFINDINGS                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEFINDINGS                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_VALIDATEPOLICY                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_VALIDATEPOLICY                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETANALYZER                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETANALYZER                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEANALYZER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEANALYZER                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEANALYZER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEANALYZER                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEANALYZER                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEANALYZER                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTANALYZERS                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTANALYZERS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICELINKEDANALYZER    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICELINKEDANALYZER   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETARCHIVERULE                 = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETARCHIVERULE                = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEARCHIVERULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEARCHIVERULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEARCHIVERULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEARCHIVERULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEARCHIVERULE              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEARCHIVERULE             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTARCHIVERULES               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTARCHIVERULES              = ::Set(::String){"ThrottlingException"}
    # Retroactively applies the archive rule to existing findings that meet
    # the archive rule criteria.
    rest_operation apply_archive_rule, "ApplyArchiveRule", ::AWS::AccessAnalyzer::ApplyArchiveRuleRequest, nil, "PUT", "/archive-rule", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_APPLYARCHIVERULE, throttling_error_codes: THROTTLING_ERRORS_APPLYARCHIVERULE},
      idempotency_token: true

    # Cancels the requested policy generation.
    rest_operation cancel_policy_generation, "CancelPolicyGeneration", ::AWS::AccessAnalyzer::CancelPolicyGenerationRequest, ::AWS::AccessAnalyzer::CancelPolicyGenerationResponse, "PUT", "/policy/generation/{jobId}", path_shape: "CancelPolicyGenerationRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CANCELPOLICYGENERATION, throttling_error_codes: THROTTLING_ERRORS_CANCELPOLICYGENERATION}

    # Checks whether the specified access isn't allowed by a policy.
    rest_operation check_access_not_granted, "CheckAccessNotGranted", ::AWS::AccessAnalyzer::CheckAccessNotGrantedRequest, ::AWS::AccessAnalyzer::CheckAccessNotGrantedResponse, "POST", "/policy/check-access-not-granted",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidParameterException, ThrottlingException, UnprocessableEntityException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CHECKACCESSNOTGRANTED, throttling_error_codes: THROTTLING_ERRORS_CHECKACCESSNOTGRANTED}

    # Checks whether new access is allowed for an updated policy when
    # compared to the existing policy.
    #
    # You can find examples for reference policies and learn how to set up
    # and run a custom policy check for new access in the [IAM Access
    # Analyzer custom policy checks
    # samples](https://github.com/aws-samples/iam-access-analyzer-custom-policy-check-samples)
    # repository on GitHub. The reference policies in this repository are
    # meant to be passed to the `existingPolicyDocument` request parameter.
    rest_operation check_no_new_access, "CheckNoNewAccess", ::AWS::AccessAnalyzer::CheckNoNewAccessRequest, ::AWS::AccessAnalyzer::CheckNoNewAccessResponse, "POST", "/policy/check-no-new-access",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidParameterException, ThrottlingException, UnprocessableEntityException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CHECKNONEWACCESS, throttling_error_codes: THROTTLING_ERRORS_CHECKNONEWACCESS}

    # Checks whether a resource policy can grant public access to the
    # specified resource type.
    rest_operation check_no_public_access, "CheckNoPublicAccess", ::AWS::AccessAnalyzer::CheckNoPublicAccessRequest, ::AWS::AccessAnalyzer::CheckNoPublicAccessResponse, "POST", "/policy/check-no-public-access",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, InvalidParameterException, ThrottlingException, UnprocessableEntityException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CHECKNOPUBLICACCESS, throttling_error_codes: THROTTLING_ERRORS_CHECKNOPUBLICACCESS}

    # Creates an access preview that allows you to preview IAM Access
    # Analyzer findings for your resource before deploying resource
    # permissions.
    rest_operation create_access_preview, "CreateAccessPreview", ::AWS::AccessAnalyzer::CreateAccessPreviewRequest, ::AWS::AccessAnalyzer::CreateAccessPreviewResponse, "PUT", "/access-preview",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEACCESSPREVIEW, throttling_error_codes: THROTTLING_ERRORS_CREATEACCESSPREVIEW},
      idempotency_token: true

    # Creates a service-linked analyzer managed by an Amazon Web Services
    # service. This operation can only be invoked by authorized Amazon Web
    # Services services. Direct customer invocation returns
    # `AccessDeniedException`.
    #
    # Service-linked analyzers enable Amazon Web Services services to create
    # and manage analyzers on behalf of customers. The lifecycle of these
    # analyzers is managed by the calling service.
    rest_operation create_service_linked_analyzer, "CreateServiceLinkedAnalyzer", ::AWS::AccessAnalyzer::CreateServiceLinkedAnalyzerRequest, ::AWS::AccessAnalyzer::CreateServiceLinkedAnalyzerResponse, "PUT", "/service-linked-analyzer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICELINKEDANALYZER, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICELINKEDANALYZER},
      idempotency_token: true

    # Creates a recommendation for an unused permissions finding.
    rest_operation generate_finding_recommendation, "GenerateFindingRecommendation", ::AWS::AccessAnalyzer::GenerateFindingRecommendationRequest, nil, "POST", "/recommendation/{id}", return_type: Nil, path_shape: "GenerateFindingRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GENERATEFINDINGRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GENERATEFINDINGRECOMMENDATION}

    # Retrieves information about an access preview for the specified
    # analyzer.
    rest_operation get_access_preview, "GetAccessPreview", ::AWS::AccessAnalyzer::GetAccessPreviewRequest, ::AWS::AccessAnalyzer::GetAccessPreviewResponse, "GET", "/access-preview/{accessPreviewId}", path_shape: "GetAccessPreviewRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETACCESSPREVIEW, throttling_error_codes: THROTTLING_ERRORS_GETACCESSPREVIEW}

    # Retrieves information about a resource that was analyzed.
    #
    # **Note:**
    #
    # This action is supported only for external access analyzers.
    rest_operation get_analyzed_resource, "GetAnalyzedResource", ::AWS::AccessAnalyzer::GetAnalyzedResourceRequest, ::AWS::AccessAnalyzer::GetAnalyzedResourceResponse, "GET", "/analyzed-resource",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETANALYZEDRESOURCE, throttling_error_codes: THROTTLING_ERRORS_GETANALYZEDRESOURCE}

    # Retrieves information about the specified finding. GetFinding and
    # GetFindingV2 both use `access-analyzer:GetFinding` in the `Action`
    # element of an IAM policy statement. You must have permission to
    # perform the `access-analyzer:GetFinding` action.
    #
    # **Note:**
    #
    # GetFinding is supported only for external access analyzers. You must
    # use GetFindingV2 for internal and unused access analyzers.
    rest_operation get_finding, "GetFinding", ::AWS::AccessAnalyzer::GetFindingRequest, ::AWS::AccessAnalyzer::GetFindingResponse, "GET", "/finding/{id}", path_shape: "GetFindingRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDING, throttling_error_codes: THROTTLING_ERRORS_GETFINDING}

    # Retrieves information about a finding recommendation for the specified
    # analyzer.
    rest_operation get_finding_recommendation, "GetFindingRecommendation", ::AWS::AccessAnalyzer::GetFindingRecommendationRequest, ::AWS::AccessAnalyzer::GetFindingRecommendationResponse, "GET", "/recommendation/{id}", path_shape: "GetFindingRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGRECOMMENDATION, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGRECOMMENDATION}

    # Retrieves a list of aggregated finding statistics for an external
    # access or unused access analyzer.
    rest_operation get_findings_statistics, "GetFindingsStatistics", ::AWS::AccessAnalyzer::GetFindingsStatisticsRequest, ::AWS::AccessAnalyzer::GetFindingsStatisticsResponse, "POST", "/analyzer/findings/statistics",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGSSTATISTICS, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGSSTATISTICS}

    # Retrieves information about the specified finding. GetFinding and
    # GetFindingV2 both use `access-analyzer:GetFinding` in the `Action`
    # element of an IAM policy statement. You must have permission to
    # perform the `access-analyzer:GetFinding` action.
    rest_operation get_finding_v2, "GetFindingV2", ::AWS::AccessAnalyzer::GetFindingV2Request, ::AWS::AccessAnalyzer::GetFindingV2Response, "GET", "/findingv2/{id}", path_shape: "GetFindingV2Request",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETFINDINGV2, throttling_error_codes: THROTTLING_ERRORS_GETFINDINGV2}

    # Retrieves the policy that was generated using `StartPolicyGeneration`.
    rest_operation get_generated_policy, "GetGeneratedPolicy", ::AWS::AccessAnalyzer::GetGeneratedPolicyRequest, ::AWS::AccessAnalyzer::GetGeneratedPolicyResponse, "GET", "/policy/generation/{jobId}", path_shape: "GetGeneratedPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGENERATEDPOLICY, throttling_error_codes: THROTTLING_ERRORS_GETGENERATEDPOLICY}

    # Retrieves a list of access preview findings generated by the specified
    # access preview.
    rest_operation list_access_preview_findings, "ListAccessPreviewFindings", ::AWS::AccessAnalyzer::ListAccessPreviewFindingsRequest, ::AWS::AccessAnalyzer::ListAccessPreviewFindingsResponse, "POST", "/access-preview/{accessPreviewId}", path_shape: "ListAccessPreviewFindingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSPREVIEWFINDINGS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSPREVIEWFINDINGS}

    # Retrieves a list of access previews for the specified analyzer.
    rest_operation list_access_previews, "ListAccessPreviews", ::AWS::AccessAnalyzer::ListAccessPreviewsRequest, ::AWS::AccessAnalyzer::ListAccessPreviewsResponse, "GET", "/access-preview",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTACCESSPREVIEWS, throttling_error_codes: THROTTLING_ERRORS_LISTACCESSPREVIEWS}

    # Retrieves a list of resources of the specified type that have been
    # analyzed by the specified analyzer.
    rest_operation list_analyzed_resources, "ListAnalyzedResources", ::AWS::AccessAnalyzer::ListAnalyzedResourcesRequest, ::AWS::AccessAnalyzer::ListAnalyzedResourcesResponse, "POST", "/analyzed-resource",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANALYZEDRESOURCES, throttling_error_codes: THROTTLING_ERRORS_LISTANALYZEDRESOURCES}

    # Retrieves a list of findings generated by the specified analyzer.
    # ListFindings and ListFindingsV2 both use
    # `access-analyzer:ListFindings` in the `Action` element of an IAM
    # policy statement. You must have permission to perform the
    # `access-analyzer:ListFindings` action.
    #
    # To learn about filter keys that you can use to retrieve a list of
    # findings, see [IAM Access Analyzer filter
    # keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html)
    # in the **IAM User Guide**.
    #
    # **Note:**
    #
    # ListFindings is supported only for external access analyzers. You must
    # use ListFindingsV2 for internal and unused access analyzers.
    rest_operation list_findings, "ListFindings", ::AWS::AccessAnalyzer::ListFindingsRequest, ::AWS::AccessAnalyzer::ListFindingsResponse, "POST", "/finding",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGS, throttling_error_codes: THROTTLING_ERRORS_LISTFINDINGS}

    # Retrieves a list of findings generated by the specified analyzer.
    # ListFindings and ListFindingsV2 both use
    # `access-analyzer:ListFindings` in the `Action` element of an IAM
    # policy statement. You must have permission to perform the
    # `access-analyzer:ListFindings` action.
    #
    # To learn about filter keys that you can use to retrieve a list of
    # findings, see [IAM Access Analyzer filter
    # keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html)
    # in the **IAM User Guide**.
    rest_operation list_findings_v2, "ListFindingsV2", ::AWS::AccessAnalyzer::ListFindingsV2Request, ::AWS::AccessAnalyzer::ListFindingsV2Response, "POST", "/findingv2",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTFINDINGSV2, throttling_error_codes: THROTTLING_ERRORS_LISTFINDINGSV2}

    # Lists all of the policy generations requested in the last seven days.
    rest_operation list_policy_generations, "ListPolicyGenerations", ::AWS::AccessAnalyzer::ListPolicyGenerationsRequest, ::AWS::AccessAnalyzer::ListPolicyGenerationsResponse, "GET", "/policy/generation",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTPOLICYGENERATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTPOLICYGENERATIONS}

    # Retrieves a list of tags applied to the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::AccessAnalyzer::ListTagsForResourceRequest, ::AWS::AccessAnalyzer::ListTagsForResourceResponse, "GET", "/tags/{resourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Starts the policy generation request.
    rest_operation start_policy_generation, "StartPolicyGeneration", ::AWS::AccessAnalyzer::StartPolicyGenerationRequest, ::AWS::AccessAnalyzer::StartPolicyGenerationResponse, "PUT", "/policy/generation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTPOLICYGENERATION, throttling_error_codes: THROTTLING_ERRORS_STARTPOLICYGENERATION},
      idempotency_token: true

    # Immediately starts a scan of the policies applied to the specified
    # resource.
    #
    # **Note:**
    #
    # This action is supported only for external access analyzers.
    rest_operation start_resource_scan, "StartResourceScan", ::AWS::AccessAnalyzer::StartResourceScanRequest, nil, "POST", "/resource/scan", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_STARTRESOURCESCAN, throttling_error_codes: THROTTLING_ERRORS_STARTRESOURCESCAN}

    # Adds a tag to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::AccessAnalyzer::TagResourceRequest, ::AWS::AccessAnalyzer::TagResourceResponse, "POST", "/tags/{resourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes a tag from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::AccessAnalyzer::UntagResourceRequest, ::AWS::AccessAnalyzer::UntagResourceResponse, "DELETE", "/tags/{resourceArn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Updates the status for the specified findings.
    rest_operation update_findings, "UpdateFindings", ::AWS::AccessAnalyzer::UpdateFindingsRequest, nil, "PUT", "/finding", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEFINDINGS, throttling_error_codes: THROTTLING_ERRORS_UPDATEFINDINGS},
      idempotency_token: true

    # Requests the validation of a policy and returns a list of findings.
    # The findings help you identify issues and provide actionable
    # recommendations to resolve the issue and enable you to author
    # functional policies that meet security best practices.
    rest_operation validate_policy, "ValidatePolicy", ::AWS::AccessAnalyzer::ValidatePolicyRequest, ::AWS::AccessAnalyzer::ValidatePolicyResponse, "POST", "/policy/validation",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_VALIDATEPOLICY, throttling_error_codes: THROTTLING_ERRORS_VALIDATEPOLICY}

    # Retrieves information about the specified analyzer.
    rest_operation get_analyzer, "GetAnalyzer", ::AWS::AccessAnalyzer::GetAnalyzerRequest, ::AWS::AccessAnalyzer::GetAnalyzerResponse, "GET", "/analyzer/{analyzerName}", path_shape: "GetAnalyzerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETANALYZER, throttling_error_codes: THROTTLING_ERRORS_GETANALYZER}

    # Modifies the configuration of an existing analyzer.
    #
    # **Note:**
    #
    # This action is not supported for external access analyzers.
    rest_operation update_analyzer, "UpdateAnalyzer", ::AWS::AccessAnalyzer::UpdateAnalyzerRequest, ::AWS::AccessAnalyzer::UpdateAnalyzerResponse, "PUT", "/analyzer/{analyzerName}", path_shape: "UpdateAnalyzerRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEANALYZER, throttling_error_codes: THROTTLING_ERRORS_UPDATEANALYZER}

    # Deletes the specified analyzer. When you delete an analyzer, IAM
    # Access Analyzer is disabled for the account or organization in the
    # current or specific Region. All findings that were generated by the
    # analyzer are deleted. You cannot undo this action.
    rest_operation delete_analyzer, "DeleteAnalyzer", ::AWS::AccessAnalyzer::DeleteAnalyzerRequest, nil, "DELETE", "/analyzer/{analyzerName}", return_type: Nil, path_shape: "DeleteAnalyzerRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEANALYZER, throttling_error_codes: THROTTLING_ERRORS_DELETEANALYZER},
      idempotency_token: true

    # Creates an analyzer for your account.
    rest_operation create_analyzer, "CreateAnalyzer", ::AWS::AccessAnalyzer::CreateAnalyzerRequest, ::AWS::AccessAnalyzer::CreateAnalyzerResponse, "PUT", "/analyzer",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEANALYZER, throttling_error_codes: THROTTLING_ERRORS_CREATEANALYZER},
      idempotency_token: true

    # Retrieves a list of analyzers.
    rest_operation list_analyzers, "ListAnalyzers", ::AWS::AccessAnalyzer::ListAnalyzersRequest, ::AWS::AccessAnalyzer::ListAnalyzersResponse, "GET", "/analyzer",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTANALYZERS, throttling_error_codes: THROTTLING_ERRORS_LISTANALYZERS}

    # Deletes a service-linked analyzer. This operation can be invoked by
    # both authorized Amazon Web Services services and customers.
    #
    # When invoked by a customer, IAM Access Analyzer performs a callback to
    # the managing service to verify whether the analyzer is still in use
    # and can be deleted. If the service indicates the analyzer is still in
    # use, the deletion is rejected with `ConflictException`.
    rest_operation delete_service_linked_analyzer, "DeleteServiceLinkedAnalyzer", ::AWS::AccessAnalyzer::DeleteServiceLinkedAnalyzerRequest, nil, "DELETE", "/service-linked-analyzer/{analyzerName}", return_type: Nil, path_shape: "DeleteServiceLinkedAnalyzerRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICELINKEDANALYZER, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICELINKEDANALYZER},
      idempotency_token: true

    # Retrieves information about an archive rule.
    #
    # To learn about filter keys that you can use to create an archive rule,
    # see [IAM Access Analyzer filter
    # keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html)
    # in the **IAM User Guide**.
    rest_operation get_archive_rule, "GetArchiveRule", ::AWS::AccessAnalyzer::GetArchiveRuleRequest, ::AWS::AccessAnalyzer::GetArchiveRuleResponse, "GET", "/analyzer/{analyzerName}/archive-rule/{ruleName}", path_shape: "GetArchiveRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETARCHIVERULE, throttling_error_codes: THROTTLING_ERRORS_GETARCHIVERULE}

    # Updates the criteria and values for the specified archive rule.
    rest_operation update_archive_rule, "UpdateArchiveRule", ::AWS::AccessAnalyzer::UpdateArchiveRuleRequest, nil, "PUT", "/analyzer/{analyzerName}/archive-rule/{ruleName}", return_type: Nil, path_shape: "UpdateArchiveRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEARCHIVERULE, throttling_error_codes: THROTTLING_ERRORS_UPDATEARCHIVERULE},
      idempotency_token: true

    # Deletes the specified archive rule.
    rest_operation delete_archive_rule, "DeleteArchiveRule", ::AWS::AccessAnalyzer::DeleteArchiveRuleRequest, nil, "DELETE", "/analyzer/{analyzerName}/archive-rule/{ruleName}", return_type: Nil, path_shape: "DeleteArchiveRuleRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEARCHIVERULE, throttling_error_codes: THROTTLING_ERRORS_DELETEARCHIVERULE},
      idempotency_token: true

    # Creates an archive rule for the specified analyzer. Archive rules
    # automatically archive new findings that meet the criteria you define
    # when you create the rule.
    #
    # To learn about filter keys that you can use to create an archive rule,
    # see [IAM Access Analyzer filter
    # keys](https://docs.aws.amazon.com/IAM/latest/UserGuide/access-analyzer-reference-filter-keys.html)
    # in the **IAM User Guide**.
    rest_operation create_archive_rule, "CreateArchiveRule", ::AWS::AccessAnalyzer::CreateArchiveRuleRequest, nil, "PUT", "/analyzer/{analyzerName}/archive-rule", return_type: Nil, path_shape: "CreateArchiveRuleRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEARCHIVERULE, throttling_error_codes: THROTTLING_ERRORS_CREATEARCHIVERULE},
      idempotency_token: true

    # Retrieves a list of archive rules created for the specified analyzer.
    rest_operation list_archive_rules, "ListArchiveRules", ::AWS::AccessAnalyzer::ListArchiveRulesRequest, ::AWS::AccessAnalyzer::ListArchiveRulesResponse, "GET", "/analyzer/{analyzerName}/archive-rule", path_shape: "ListArchiveRulesRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTARCHIVERULES, throttling_error_codes: THROTTLING_ERRORS_LISTARCHIVERULES}

    def get_finding_recommendation_pages(input : GetFindingRecommendationRequest) : ::Iterator(GetFindingRecommendationResponse)
      Paginators::GetFindingRecommendation.new(self, input)
    end

    define_kwargs_overload(:get_finding_recommendation_pages, GetFindingRecommendationRequest, ::Iterator(GetFindingRecommendationResponse))

    def get_finding_recommendation_each_item(input : GetFindingRecommendationRequest) : ::Iterator(RecommendedStep::Type)
      get_finding_recommendation_pages(input).flat_map do |page|
        page.recommended_steps || ::Array(RecommendedStep::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_finding_recommendation_each_item, GetFindingRecommendationRequest, ::Iterator(RecommendedStep::Type))

    def get_finding_v2_pages(input : GetFindingV2Request) : ::Iterator(GetFindingV2Response)
      Paginators::GetFindingV2.new(self, input)
    end

    define_kwargs_overload(:get_finding_v2_pages, GetFindingV2Request, ::Iterator(GetFindingV2Response))

    def get_finding_v2_each_item(input : GetFindingV2Request) : ::Iterator(FindingDetails::Type)
      get_finding_v2_pages(input).flat_map do |page|
        page.finding_details || ::Array(FindingDetails::Type?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_finding_v2_each_item, GetFindingV2Request, ::Iterator(FindingDetails::Type))

    def list_access_preview_findings_pages(input : ListAccessPreviewFindingsRequest) : ::Iterator(ListAccessPreviewFindingsResponse)
      Paginators::ListAccessPreviewFindings.new(self, input)
    end

    define_kwargs_overload(:list_access_preview_findings_pages, ListAccessPreviewFindingsRequest, ::Iterator(ListAccessPreviewFindingsResponse))

    def list_access_preview_findings_each_item(input : ListAccessPreviewFindingsRequest) : ::Iterator(AccessPreviewFinding)
      list_access_preview_findings_pages(input).flat_map do |page|
        page.findings || ::Array(AccessPreviewFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_preview_findings_each_item, ListAccessPreviewFindingsRequest, ::Iterator(AccessPreviewFinding))

    def list_access_previews_pages(input : ListAccessPreviewsRequest) : ::Iterator(ListAccessPreviewsResponse)
      Paginators::ListAccessPreviews.new(self, input)
    end

    define_kwargs_overload(:list_access_previews_pages, ListAccessPreviewsRequest, ::Iterator(ListAccessPreviewsResponse))

    def list_access_previews_each_item(input : ListAccessPreviewsRequest) : ::Iterator(AccessPreviewSummary)
      list_access_previews_pages(input).flat_map do |page|
        page.access_previews || ::Array(AccessPreviewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_access_previews_each_item, ListAccessPreviewsRequest, ::Iterator(AccessPreviewSummary))

    def list_analyzed_resources_pages(input : ListAnalyzedResourcesRequest) : ::Iterator(ListAnalyzedResourcesResponse)
      Paginators::ListAnalyzedResources.new(self, input)
    end

    define_kwargs_overload(:list_analyzed_resources_pages, ListAnalyzedResourcesRequest, ::Iterator(ListAnalyzedResourcesResponse))

    def list_analyzed_resources_each_item(input : ListAnalyzedResourcesRequest) : ::Iterator(AnalyzedResourceSummary)
      list_analyzed_resources_pages(input).flat_map do |page|
        page.analyzed_resources || ::Array(AnalyzedResourceSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analyzed_resources_each_item, ListAnalyzedResourcesRequest, ::Iterator(AnalyzedResourceSummary))

    def list_findings_pages(input : ListFindingsRequest) : ::Iterator(ListFindingsResponse)
      Paginators::ListFindings.new(self, input)
    end

    define_kwargs_overload(:list_findings_pages, ListFindingsRequest, ::Iterator(ListFindingsResponse))

    def list_findings_each_item(input : ListFindingsRequest) : ::Iterator(FindingSummary)
      list_findings_pages(input).flat_map do |page|
        page.findings || ::Array(FindingSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_each_item, ListFindingsRequest, ::Iterator(FindingSummary))

    def list_findings_v2_pages(input : ListFindingsV2Request) : ::Iterator(ListFindingsV2Response)
      Paginators::ListFindingsV2.new(self, input)
    end

    define_kwargs_overload(:list_findings_v2_pages, ListFindingsV2Request, ::Iterator(ListFindingsV2Response))

    def list_findings_v2_each_item(input : ListFindingsV2Request) : ::Iterator(FindingSummaryV2)
      list_findings_v2_pages(input).flat_map do |page|
        page.findings || ::Array(FindingSummaryV2?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_findings_v2_each_item, ListFindingsV2Request, ::Iterator(FindingSummaryV2))

    def list_policy_generations_pages(input : ListPolicyGenerationsRequest) : ::Iterator(ListPolicyGenerationsResponse)
      Paginators::ListPolicyGenerations.new(self, input)
    end

    define_kwargs_overload(:list_policy_generations_pages, ListPolicyGenerationsRequest, ::Iterator(ListPolicyGenerationsResponse))

    def list_policy_generations_each_item(input : ListPolicyGenerationsRequest) : ::Iterator(PolicyGeneration)
      list_policy_generations_pages(input).flat_map do |page|
        page.policy_generations || ::Array(PolicyGeneration?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_policy_generations_each_item, ListPolicyGenerationsRequest, ::Iterator(PolicyGeneration))

    def validate_policy_pages(input : ValidatePolicyRequest) : ::Iterator(ValidatePolicyResponse)
      Paginators::ValidatePolicy.new(self, input)
    end

    define_kwargs_overload(:validate_policy_pages, ValidatePolicyRequest, ::Iterator(ValidatePolicyResponse))

    def validate_policy_each_item(input : ValidatePolicyRequest) : ::Iterator(ValidatePolicyFinding)
      validate_policy_pages(input).flat_map do |page|
        page.findings || ::Array(ValidatePolicyFinding?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:validate_policy_each_item, ValidatePolicyRequest, ::Iterator(ValidatePolicyFinding))

    def list_analyzers_pages(input : ListAnalyzersRequest) : ::Iterator(ListAnalyzersResponse)
      Paginators::ListAnalyzers.new(self, input)
    end

    define_kwargs_overload(:list_analyzers_pages, ListAnalyzersRequest, ::Iterator(ListAnalyzersResponse))

    def list_analyzers_each_item(input : ListAnalyzersRequest) : ::Iterator(AnalyzerSummary)
      list_analyzers_pages(input).flat_map do |page|
        page.analyzers || ::Array(AnalyzerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_analyzers_each_item, ListAnalyzersRequest, ::Iterator(AnalyzerSummary))

    def list_archive_rules_pages(input : ListArchiveRulesRequest) : ::Iterator(ListArchiveRulesResponse)
      Paginators::ListArchiveRules.new(self, input)
    end

    define_kwargs_overload(:list_archive_rules_pages, ListArchiveRulesRequest, ::Iterator(ListArchiveRulesResponse))

    def list_archive_rules_each_item(input : ListArchiveRulesRequest) : ::Iterator(ArchiveRuleSummary)
      list_archive_rules_pages(input).flat_map do |page|
        page.archive_rules || ::Array(ArchiveRuleSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_archive_rules_each_item, ListArchiveRulesRequest, ::Iterator(ArchiveRuleSummary))
    OPERATIONS = {
      {name: :apply_archive_rule, input: ApplyArchiveRuleRequest, output: Nil, kind: :request},
      {name: :cancel_policy_generation, input: CancelPolicyGenerationRequest, output: CancelPolicyGenerationResponse, kind: :request},
      {name: :check_access_not_granted, input: CheckAccessNotGrantedRequest, output: CheckAccessNotGrantedResponse, kind: :request},
      {name: :check_no_new_access, input: CheckNoNewAccessRequest, output: CheckNoNewAccessResponse, kind: :request},
      {name: :check_no_public_access, input: CheckNoPublicAccessRequest, output: CheckNoPublicAccessResponse, kind: :request},
      {name: :create_access_preview, input: CreateAccessPreviewRequest, output: CreateAccessPreviewResponse, kind: :request},
      {name: :create_service_linked_analyzer, input: CreateServiceLinkedAnalyzerRequest, output: CreateServiceLinkedAnalyzerResponse, kind: :request},
      {name: :generate_finding_recommendation, input: GenerateFindingRecommendationRequest, output: Nil, kind: :request},
      {name: :get_access_preview, input: GetAccessPreviewRequest, output: GetAccessPreviewResponse, kind: :request},
      {name: :get_analyzed_resource, input: GetAnalyzedResourceRequest, output: GetAnalyzedResourceResponse, kind: :request},
      {name: :get_finding, input: GetFindingRequest, output: GetFindingResponse, kind: :request},
      {name: :get_finding_recommendation, input: GetFindingRecommendationRequest, output: GetFindingRecommendationResponse, kind: :request},
      {name: :get_findings_statistics, input: GetFindingsStatisticsRequest, output: GetFindingsStatisticsResponse, kind: :request},
      {name: :get_finding_v2, input: GetFindingV2Request, output: GetFindingV2Response, kind: :request},
      {name: :get_generated_policy, input: GetGeneratedPolicyRequest, output: GetGeneratedPolicyResponse, kind: :request},
      {name: :list_access_preview_findings, input: ListAccessPreviewFindingsRequest, output: ListAccessPreviewFindingsResponse, kind: :request},
      {name: :list_access_previews, input: ListAccessPreviewsRequest, output: ListAccessPreviewsResponse, kind: :request},
      {name: :list_analyzed_resources, input: ListAnalyzedResourcesRequest, output: ListAnalyzedResourcesResponse, kind: :request},
      {name: :list_findings, input: ListFindingsRequest, output: ListFindingsResponse, kind: :request},
      {name: :list_findings_v2, input: ListFindingsV2Request, output: ListFindingsV2Response, kind: :request},
      {name: :list_policy_generations, input: ListPolicyGenerationsRequest, output: ListPolicyGenerationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :start_policy_generation, input: StartPolicyGenerationRequest, output: StartPolicyGenerationResponse, kind: :request},
      {name: :start_resource_scan, input: StartResourceScanRequest, output: Nil, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_findings, input: UpdateFindingsRequest, output: Nil, kind: :request},
      {name: :validate_policy, input: ValidatePolicyRequest, output: ValidatePolicyResponse, kind: :request},
      {name: :get_analyzer, input: GetAnalyzerRequest, output: GetAnalyzerResponse, kind: :request},
      {name: :update_analyzer, input: UpdateAnalyzerRequest, output: UpdateAnalyzerResponse, kind: :request},
      {name: :delete_analyzer, input: DeleteAnalyzerRequest, output: Nil, kind: :request},
      {name: :create_analyzer, input: CreateAnalyzerRequest, output: CreateAnalyzerResponse, kind: :request},
      {name: :list_analyzers, input: ListAnalyzersRequest, output: ListAnalyzersResponse, kind: :request},
      {name: :delete_service_linked_analyzer, input: DeleteServiceLinkedAnalyzerRequest, output: Nil, kind: :request},
      {name: :get_archive_rule, input: GetArchiveRuleRequest, output: GetArchiveRuleResponse, kind: :request},
      {name: :update_archive_rule, input: UpdateArchiveRuleRequest, output: Nil, kind: :request},
      {name: :delete_archive_rule, input: DeleteArchiveRuleRequest, output: Nil, kind: :request},
      {name: :create_archive_rule, input: CreateArchiveRuleRequest, output: Nil, kind: :request},
      {name: :list_archive_rules, input: ListArchiveRulesRequest, output: ListArchiveRulesResponse, kind: :request},
    }
  end
end
