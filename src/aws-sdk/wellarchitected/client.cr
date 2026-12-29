require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::WellArchitected
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("wellarchitected", config, sdk_id: "WellArchitected")
    end

    # Associate a lens to a workload.
    #
    # Up to 10 lenses can be associated with a workload in a single API
    # operation. A maximum of 20 lenses can be associated with a workload.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By accessing and/or applying custom lenses created by another Amazon
    # Web Services user or account, you acknowledge that custom lenses
    # created by other users and shared with you are Third Party Content as
    # defined in the Amazon Web Services Customer Agreement.
    rest_operation associate_lenses, "AssociateLenses", ::AWS::WellArchitected::AssociateLensesRequest, nil, "PATCH", "/workloads/{WorkloadId}/associateLenses", return_type: Nil, path_shape: "AssociateLensesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Associate a profile with a workload.
    rest_operation associate_profiles, "AssociateProfiles", ::AWS::WellArchitected::AssociateProfilesRequest, nil, "PATCH", "/workloads/{WorkloadId}/associateProfiles", return_type: Nil, path_shape: "AssociateProfilesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates a Basic profile for the calling account. No configuration
    # input is required because the account and region are inferred from the
    # caller. The profile uses the reserved name `basic`. This operation is
    # idempotent. Calling it twice returns the same ARN. Each account can
    # have at most one Basic profile.
    rest_operation create_agent_basic_profile, "CreateAgentBasicProfile", ::AWS::WellArchitected::CreateAgentBasicProfileRequest, ::AWS::WellArchitected::CreateAgentBasicProfileResponse, "POST", "/api/v1/agent-basic-profile",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Creates a context associated with an optimization profile. Contexts
    # provide application and environment information used during
    # recommendation generation.
    rest_operation create_agent_context, "CreateAgentContext", ::AWS::WellArchitected::CreateAgentContextRequest, ::AWS::WellArchitected::CreateAgentContextResponse, "POST", "/api/v1/agent-profiles/{profileArn}/contexts", path_shape: "CreateAgentContextRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Creates an optimization goal associated with a profile. Goals define
    # specific targets and objectives for the optimization process.
    rest_operation create_agent_goal, "CreateAgentGoal", ::AWS::WellArchitected::CreateAgentGoalRequest, ::AWS::WellArchitected::CreateAgentGoalResponse, "POST", "/api/v1/agent-profiles/{profileArn}/goals", path_shape: "CreateAgentGoalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Creates an Organizational Profile for use with AWS Organizations
    # integration. Organizational Profiles are scoped to an AWS Organization
    # and do not require an execution role or aggregation configuration. The
    # organization is inferred from the caller's identity.
    rest_operation create_agent_organizational_profile, "CreateAgentOrganizationalProfile", ::AWS::WellArchitected::CreateAgentOrganizationalProfileRequest, ::AWS::WellArchitected::CreateAgentOrganizationalProfileResponse, "POST", "/api/v1/agent-organizational-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Creates an Organizational Report, which is an
    # asynchronously-materialized, point-in-time snapshot of recommendations
    # across all Agent Profiles within the caller's AWS Organization. You
    # can optionally narrow the scope with filters. The operation is
    # idempotent on the caller-supplied clientToken. The AWS Organization
    # the report belongs to is inferred from the caller's authorization
    # context. Reports are retained for 90 days from creation, after which
    # they are automatically deleted. Use DeleteAgentOrganizationalReport to
    # delete a report earlier.
    rest_operation create_agent_organizational_report, "CreateAgentOrganizationalReport", ::AWS::WellArchitected::CreateAgentOrganizationalReportRequest, ::AWS::WellArchitected::CreateAgentOrganizationalReportResponse, "POST", "/api/v1/agent-organizational-reports",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Creates an optimization profile that defines the scope and
    # configuration for generating recommendations. A profile specifies the
    # execution role, target pillars, and aggregation settings for analyzing
    # your Amazon Web Services resources.
    rest_operation create_agent_profile, "CreateAgentProfile", ::AWS::WellArchitected::CreateAgentProfileRequest, ::AWS::WellArchitected::CreateAgentProfileResponse, "POST", "/api/v1/agent-profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Create a lens share.
    #
    # The owner of a lens can share it with other Amazon Web Services
    # accounts, users, an organization, and organizational units (OUs) in
    # the same Amazon Web Services Region. Lenses provided by Amazon Web
    # Services (Amazon Web Services Official Content) cannot be shared.
    #
    # Shared access to a lens is not removed until the lens invitation is
    # deleted.
    #
    # If you share a lens with an organization or OU, all accounts in the
    # organization or OU are granted access to the lens.
    #
    # For more information, see [Sharing a custom
    # lens](https://docs.aws.amazon.com/wellarchitected/latest/userguide/lenses-sharing.html)
    # in the *Well-Architected Tool User Guide*.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By sharing your custom lenses with other Amazon Web Services accounts,
    # you acknowledge that Amazon Web Services will make your custom lenses
    # available to those other accounts. Those other accounts may continue
    # to access and use your shared custom lenses even if you delete the
    # custom lenses from your own Amazon Web Services account or terminate
    # your Amazon Web Services account.
    rest_operation create_lens_share, "CreateLensShare", ::AWS::WellArchitected::CreateLensShareRequest, ::AWS::WellArchitected::CreateLensShareResponse, "POST", "/lenses/{LensAlias}/shares", path_shape: "CreateLensShareInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a new lens version.
    #
    # A lens can have up to 100 versions.
    #
    # Use this operation to publish a new lens version after you have
    # imported a lens. The `LensAlias` is used to identify the lens to be
    # published. The owner of a lens can share the lens with other Amazon
    # Web Services accounts and users in the same Amazon Web Services
    # Region. Only the owner of a lens can delete it.
    rest_operation create_lens_version, "CreateLensVersion", ::AWS::WellArchitected::CreateLensVersionRequest, ::AWS::WellArchitected::CreateLensVersionResponse, "POST", "/lenses/{LensAlias}/versions", path_shape: "CreateLensVersionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a milestone for an existing workload.
    rest_operation create_milestone, "CreateMilestone", ::AWS::WellArchitected::CreateMilestoneRequest, ::AWS::WellArchitected::CreateMilestoneResponse, "POST", "/workloads/{WorkloadId}/milestones", path_shape: "CreateMilestoneInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a profile.
    rest_operation create_profile, "CreateProfile", ::AWS::WellArchitected::CreateProfileRequest, ::AWS::WellArchitected::CreateProfileResponse, "POST", "/profiles",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a profile share.
    rest_operation create_profile_share, "CreateProfileShare", ::AWS::WellArchitected::CreateProfileShareRequest, ::AWS::WellArchitected::CreateProfileShareResponse, "POST", "/profiles/{ProfileArn}/shares", path_shape: "CreateProfileShareInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a review template.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # Do not include or gather personal identifiable information (PII) of
    # end users or other identifiable individuals in or via your review
    # templates. If your review template or those shared with you and used
    # in your account do include or collect PII you are responsible for:
    # ensuring that the included PII is processed in accordance with
    # applicable law, providing adequate privacy notices, and obtaining
    # necessary consents for processing such data.
    rest_operation create_review_template, "CreateReviewTemplate", ::AWS::WellArchitected::CreateReviewTemplateRequest, ::AWS::WellArchitected::CreateReviewTemplateResponse, "POST", "/reviewTemplates",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a review template share.
    #
    # The owner of a review template can share it with other Amazon Web
    # Services accounts, users, an organization, and organizational units
    # (OUs) in the same Amazon Web Services Region.
    #
    # Shared access to a review template is not removed until the review
    # template share invitation is deleted.
    #
    # If you share a review template with an organization or OU, all
    # accounts in the organization or OU are granted access to the review
    # template.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By sharing your review template with other Amazon Web Services
    # accounts, you acknowledge that Amazon Web Services will make your
    # review template available to those other accounts.
    rest_operation create_template_share, "CreateTemplateShare", ::AWS::WellArchitected::CreateTemplateShareRequest, ::AWS::WellArchitected::CreateTemplateShareResponse, "POST", "/templates/shares/{TemplateArn}", path_shape: "CreateTemplateShareInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a new workload.
    #
    # The owner of a workload can share the workload with other Amazon Web
    # Services accounts, users, an organization, and organizational units
    # (OUs) in the same Amazon Web Services Region. Only the owner of a
    # workload can delete it.
    #
    # For more information, see [Defining a
    # Workload](https://docs.aws.amazon.com/wellarchitected/latest/userguide/define-workload.html)
    # in the *Well-Architected Tool User Guide*.
    #
    # **Important:**
    #
    # Either `AwsRegions`, `NonAwsRegions`, or both must be specified when
    # creating a workload.
    #
    # You also must specify `ReviewOwner`, even though the parameter is
    # listed as not being required in the following section.
    #
    # When creating a workload using a review template, you must have the
    # following IAM permissions:
    #
    # - `wellarchitected:GetReviewTemplate`
    # - `wellarchitected:GetReviewTemplateAnswer`
    # - `wellarchitected:ListReviewTemplateAnswers`
    # - `wellarchitected:GetReviewTemplateLensReview`
    rest_operation create_workload, "CreateWorkload", ::AWS::WellArchitected::CreateWorkloadRequest, ::AWS::WellArchitected::CreateWorkloadResponse, "POST", "/workloads",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Create a workload share.
    #
    # The owner of a workload can share it with other Amazon Web Services
    # accounts and users in the same Amazon Web Services Region. Shared
    # access to a workload is not removed until the workload invitation is
    # deleted.
    #
    # If you share a workload with an organization or OU, all accounts in
    # the organization or OU are granted access to the workload.
    #
    # For more information, see [Sharing a
    # workload](https://docs.aws.amazon.com/wellarchitected/latest/userguide/workloads-sharing.html)
    # in the *Well-Architected Tool User Guide*.
    rest_operation create_workload_share, "CreateWorkloadShare", ::AWS::WellArchitected::CreateWorkloadShareRequest, ::AWS::WellArchitected::CreateWorkloadShareResponse, "POST", "/workloads/{WorkloadId}/shares", path_shape: "CreateWorkloadShareInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Deletes a context associated with a profile.
    rest_operation delete_agent_context, "DeleteAgentContext", ::AWS::WellArchitected::DeleteAgentContextRequest, ::AWS::WellArchitected::DeleteAgentContextResponse, "DELETE", "/api/v1/agent-profiles/{profileArn}/contexts/{id}", path_shape: "DeleteAgentContextRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Deletes an optimization goal from a profile.
    rest_operation delete_agent_goal, "DeleteAgentGoal", ::AWS::WellArchitected::DeleteAgentGoalRequest, ::AWS::WellArchitected::DeleteAgentGoalResponse, "DELETE", "/api/v1/agent-profiles/{profileArn}/goals/{id}", path_shape: "DeleteAgentGoalRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Deletes an Organizational Report and its associated artifacts. The
    # operation is idempotent, so repeated calls for a report that has
    # already been deleted return success.
    rest_operation delete_agent_organizational_report, "DeleteAgentOrganizationalReport", ::AWS::WellArchitected::DeleteAgentOrganizationalReportRequest, ::AWS::WellArchitected::DeleteAgentOrganizationalReportResponse, "DELETE", "/api/v1/agent-organizational-reports/{reportId}", path_shape: "DeleteAgentOrganizationalReportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Deletes an optimization profile and its associated configuration. This
    # action cannot be undone.
    rest_operation delete_agent_profile, "DeleteAgentProfile", ::AWS::WellArchitected::DeleteAgentProfileRequest, ::AWS::WellArchitected::DeleteAgentProfileResponse, "DELETE", "/api/v1/agent-profiles/{profileArn}", path_shape: "DeleteAgentProfileRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Removes the resource-based policy from an Agent Profile. This revokes
    # all cross-account access previously granted by the policy. Only the
    # profile owner can call this operation.
    rest_operation delete_agent_profile_policy, "DeleteAgentProfilePolicy", ::AWS::WellArchitected::DeleteAgentProfilePolicyRequest, ::AWS::WellArchitected::DeleteAgentProfilePolicyResponse, "DELETE", "/api/v1/agent-profiles/{profileArn}/policy", path_shape: "DeleteAgentProfilePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Removes the resource-based policy from an individual Agent
    # Recommendation. This revokes all cross-account access previously
    # granted by the policy. The recommendation owner or any principal with
    # profile write access on the parent profile can call this operation.
    rest_operation delete_agent_recommendation_policy, "DeleteAgentRecommendationPolicy", ::AWS::WellArchitected::DeleteAgentRecommendationPolicyRequest, ::AWS::WellArchitected::DeleteAgentRecommendationPolicyResponse, "DELETE", "/api/v1/agent-recommendations/{recommendationArn}/policy", path_shape: "DeleteAgentRecommendationPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Delete an existing lens.
    #
    # Only the owner of a lens can delete it. After the lens is deleted,
    # Amazon Web Services accounts and users that you shared the lens with
    # can continue to use it, but they will no longer be able to apply it to
    # new workloads.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By sharing your custom lenses with other Amazon Web Services accounts,
    # you acknowledge that Amazon Web Services will make your custom lenses
    # available to those other accounts. Those other accounts may continue
    # to access and use your shared custom lenses even if you delete the
    # custom lenses from your own Amazon Web Services account or terminate
    # your Amazon Web Services account.
    rest_operation delete_lens, "DeleteLens", ::AWS::WellArchitected::DeleteLensRequest, nil, "DELETE", "/lenses/{LensAlias}", return_type: Nil, path_shape: "DeleteLensInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a lens share.
    #
    # After the lens share is deleted, Amazon Web Services accounts, users,
    # organizations, and organizational units (OUs) that you shared the lens
    # with can continue to use it, but they will no longer be able to apply
    # it to new workloads.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By sharing your custom lenses with other Amazon Web Services accounts,
    # you acknowledge that Amazon Web Services will make your custom lenses
    # available to those other accounts. Those other accounts may continue
    # to access and use your shared custom lenses even if you delete the
    # custom lenses from your own Amazon Web Services account or terminate
    # your Amazon Web Services account.
    rest_operation delete_lens_share, "DeleteLensShare", ::AWS::WellArchitected::DeleteLensShareRequest, nil, "DELETE", "/lenses/{LensAlias}/shares/{ShareId}", return_type: Nil, path_shape: "DeleteLensShareInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a profile.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # By sharing your profile with other Amazon Web Services accounts, you
    # acknowledge that Amazon Web Services will make your profile available
    # to those other accounts. Those other accounts may continue to access
    # and use your shared profile even if you delete the profile from your
    # own Amazon Web Services account or terminate your Amazon Web Services
    # account.
    rest_operation delete_profile, "DeleteProfile", ::AWS::WellArchitected::DeleteProfileRequest, nil, "DELETE", "/profiles/{ProfileArn}", return_type: Nil, path_shape: "DeleteProfileInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a profile share.
    rest_operation delete_profile_share, "DeleteProfileShare", ::AWS::WellArchitected::DeleteProfileShareRequest, nil, "DELETE", "/profiles/{ProfileArn}/shares/{ShareId}", return_type: Nil, path_shape: "DeleteProfileShareInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a review template.
    #
    # Only the owner of a review template can delete it.
    #
    # After the review template is deleted, Amazon Web Services accounts,
    # users, organizations, and organizational units (OUs) that you shared
    # the review template with will no longer be able to apply it to new
    # workloads.
    rest_operation delete_review_template, "DeleteReviewTemplate", ::AWS::WellArchitected::DeleteReviewTemplateRequest, nil, "DELETE", "/reviewTemplates/{TemplateArn}", return_type: Nil, path_shape: "DeleteReviewTemplateInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a review template share.
    #
    # After the review template share is deleted, Amazon Web Services
    # accounts, users, organizations, and organizational units (OUs) that
    # you shared the review template with will no longer be able to apply it
    # to new workloads.
    rest_operation delete_template_share, "DeleteTemplateShare", ::AWS::WellArchitected::DeleteTemplateShareRequest, nil, "DELETE", "/templates/shares/{TemplateArn}/{ShareId}", return_type: Nil, path_shape: "DeleteTemplateShareInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete an existing workload.
    rest_operation delete_workload, "DeleteWorkload", ::AWS::WellArchitected::DeleteWorkloadRequest, nil, "DELETE", "/workloads/{WorkloadId}", return_type: Nil, path_shape: "DeleteWorkloadInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Delete a workload share.
    rest_operation delete_workload_share, "DeleteWorkloadShare", ::AWS::WellArchitected::DeleteWorkloadShareRequest, nil, "DELETE", "/workloads/{WorkloadId}/shares/{ShareId}", return_type: Nil, path_shape: "DeleteWorkloadShareInput",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Disassociate a lens from a workload.
    #
    # Up to 10 lenses can be disassociated from a workload in a single API
    # operation.
    #
    # **Note:**
    #
    # The Amazon Web Services Well-Architected Framework lens
    # (`wellarchitected`) cannot be removed from a workload.
    rest_operation disassociate_lenses, "DisassociateLenses", ::AWS::WellArchitected::DisassociateLensesRequest, nil, "PATCH", "/workloads/{WorkloadId}/disassociateLenses", return_type: Nil, path_shape: "DisassociateLensesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Disassociate a profile from a workload.
    rest_operation disassociate_profiles, "DisassociateProfiles", ::AWS::WellArchitected::DisassociateProfilesRequest, nil, "PATCH", "/workloads/{WorkloadId}/disassociateProfiles", return_type: Nil, path_shape: "DisassociateProfilesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Export an existing lens.
    #
    # Only the owner of a lens can export it. Lenses provided by Amazon Web
    # Services (Amazon Web Services Official Content) cannot be exported.
    #
    # Lenses are defined in JSON. For more information, see [JSON format
    # specification](https://docs.aws.amazon.com/wellarchitected/latest/userguide/lenses-format-specification.html)
    # in the *Well-Architected Tool User Guide*.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # Do not include or gather personal identifiable information (PII) of
    # end users or other identifiable individuals in or via your custom
    # lenses. If your custom lens or those shared with you and used in your
    # account do include or collect PII you are responsible for: ensuring
    # that the included PII is processed in accordance with applicable law,
    # providing adequate privacy notices, and obtaining necessary consents
    # for processing such data.
    rest_operation export_lens, "ExportLens", ::AWS::WellArchitected::ExportLensRequest, ::AWS::WellArchitected::ExportLensResponse, "GET", "/lenses/{LensAlias}/export", path_shape: "ExportLensInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves detailed information about a specific context associated
    # with a profile.
    rest_operation get_agent_context, "GetAgentContext", ::AWS::WellArchitected::GetAgentContextRequest, ::AWS::WellArchitected::GetAgentContextResponse, "GET", "/api/v1/agent-profiles/{profileArn}/contexts/{id}", path_shape: "GetAgentContextRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves detailed information about a specific optimization goal.
    rest_operation get_agent_goal, "GetAgentGoal", ::AWS::WellArchitected::GetAgentGoalRequest, ::AWS::WellArchitected::GetAgentGoalResponse, "GET", "/api/v1/agent-profiles/{profileArn}/goals/{id}", path_shape: "GetAgentGoalRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves metadata and current state for a single Organizational
    # Report. The coverageSummary is populated once the report reaches
    # COMPLETED and is absent for reports still in progress or in a failed
    # state.
    rest_operation get_agent_organizational_report, "GetAgentOrganizationalReport", ::AWS::WellArchitected::GetAgentOrganizationalReportRequest, ::AWS::WellArchitected::GetAgentOrganizationalReportResponse, "GET", "/api/v1/agent-organizational-reports/{reportId}", path_shape: "GetAgentOrganizationalReportRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves the data artifact for a completed Organizational Report as a
    # short-lived presigned S3 URL. The response contains the URL in
    # downloadUrl and its expiration in expiresAt. To have the service write
    # the artifact directly into a caller-owned bucket instead, use
    # SendAgentOrganizationalReportDataToS3.
    rest_operation get_agent_organizational_report_data, "GetAgentOrganizationalReportData", ::AWS::WellArchitected::GetAgentOrganizationalReportDataRequest, ::AWS::WellArchitected::GetAgentOrganizationalReportDataResponse, "GET", "/api/v1/agent-organizational-reports/{reportId}/data", path_shape: "GetAgentOrganizationalReportDataRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Returns the caller's complete set of Well-Architected Agent
    # preferences with their current states.
    rest_operation get_agent_preferences, "GetAgentPreferences", ::AWS::WellArchitected::GetAgentPreferencesRequest, ::AWS::WellArchitected::GetAgentPreferencesResponse, "GET", "/api/v1/agent-preferences",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves detailed information about an optimization profile,
    # including its configuration and metadata.
    rest_operation get_agent_profile, "GetAgentProfile", ::AWS::WellArchitected::GetAgentProfileRequest, ::AWS::WellArchitected::GetAgentProfileResponse, "GET", "/api/v1/agent-profiles/{profileArn}", path_shape: "GetAgentProfileRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves the resource-based policy attached to an Agent Profile. Only
    # the profile owner can call this operation.
    rest_operation get_agent_profile_policy, "GetAgentProfilePolicy", ::AWS::WellArchitected::GetAgentProfilePolicyRequest, ::AWS::WellArchitected::GetAgentProfilePolicyResponse, "GET", "/api/v1/agent-profiles/{profileArn}/policy", path_shape: "GetAgentProfilePolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # **Important:**
    #
    # Application-level recommendations are a new recommendation format
    # currently in beta. We are actively seeking customer feedback to
    # improve their quality and relevance. As with any AI-generated content,
    # please thoroughly review each recommendation before taking any action
    # based on it.
    #
    # Retrieves detailed information about a specific optimization
    # recommendation, including its impact analysis, content, and
    # implementation guidance.
    rest_operation get_agent_recommendation, "GetAgentRecommendation", ::AWS::WellArchitected::GetAgentRecommendationRequest, ::AWS::WellArchitected::GetAgentRecommendationResponse, "GET", "/api/v1/agent-recommendations/{recommendationArn}", path_shape: "GetAgentRecommendationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # **Important:**
    #
    # Application-level recommendations are a new recommendation format
    # currently in beta. We are actively seeking customer feedback to
    # improve their quality and relevance. As with any AI-generated content,
    # please thoroughly review each recommendation before taking any action
    # based on it.
    #
    # Retrieves information about a recommendation generation process,
    # including its status, progress, and results. Recommendation generation
    # is asynchronous: poll this operation until status reaches a terminal
    # value of COMPLETED (results are ready) or ERROR (see errorDetails).
    # Intermediate values are QUEUED and IN_PROGRESS.
    rest_operation get_agent_recommendation_generation, "GetAgentRecommendationGeneration", ::AWS::WellArchitected::GetAgentRecommendationGenerationRequest, ::AWS::WellArchitected::GetAgentRecommendationGenerationResponse, "GET", "/api/v1/agent-profiles/{profileArn}/generations/{generationId}", path_shape: "GetAgentRecommendationGenerationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Retrieves the resource-based policy attached to an individual Agent
    # Recommendation. The recommendation owner or any principal with profile
    # write access on the parent profile can call this operation.
    rest_operation get_agent_recommendation_policy, "GetAgentRecommendationPolicy", ::AWS::WellArchitected::GetAgentRecommendationPolicyRequest, ::AWS::WellArchitected::GetAgentRecommendationPolicyResponse, "GET", "/api/v1/agent-recommendations/{recommendationArn}/policy", path_shape: "GetAgentRecommendationPolicyRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Get the answer to a specific question in a workload review.
    rest_operation get_answer, "GetAnswer", ::AWS::WellArchitected::GetAnswerRequest, ::AWS::WellArchitected::GetAnswerResponse, "GET", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/answers/{QuestionId}", path_shape: "GetAnswerInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a consolidated report of your workloads.
    #
    # You can optionally choose to include workloads that have been shared
    # with you.
    rest_operation get_consolidated_report, "GetConsolidatedReport", ::AWS::WellArchitected::GetConsolidatedReportRequest, ::AWS::WellArchitected::GetConsolidatedReportResponse, "GET", "/consolidatedReport",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Global settings for all workloads.
    rest_operation get_global_settings, "GetGlobalSettings", nil, ::AWS::WellArchitected::GetGlobalSettingsResponse, "GET", "/global-settings",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Get an existing lens.
    rest_operation get_lens, "GetLens", ::AWS::WellArchitected::GetLensRequest, ::AWS::WellArchitected::GetLensResponse, "GET", "/lenses/{LensAlias}", path_shape: "GetLensInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get lens review.
    rest_operation get_lens_review, "GetLensReview", ::AWS::WellArchitected::GetLensReviewRequest, ::AWS::WellArchitected::GetLensReviewResponse, "GET", "/workloads/{WorkloadId}/lensReviews/{LensAlias}", path_shape: "GetLensReviewInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get lens review report.
    rest_operation get_lens_review_report, "GetLensReviewReport", ::AWS::WellArchitected::GetLensReviewReportRequest, ::AWS::WellArchitected::GetLensReviewReportResponse, "GET", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/report", path_shape: "GetLensReviewReportInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get lens version differences.
    rest_operation get_lens_version_difference, "GetLensVersionDifference", ::AWS::WellArchitected::GetLensVersionDifferenceRequest, ::AWS::WellArchitected::GetLensVersionDifferenceResponse, "GET", "/lenses/{LensAlias}/versionDifference", path_shape: "GetLensVersionDifferenceInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a milestone for an existing workload.
    rest_operation get_milestone, "GetMilestone", ::AWS::WellArchitected::GetMilestoneRequest, ::AWS::WellArchitected::GetMilestoneResponse, "GET", "/workloads/{WorkloadId}/milestones/{MilestoneNumber}", path_shape: "GetMilestoneInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get profile information.
    rest_operation get_profile, "GetProfile", ::AWS::WellArchitected::GetProfileRequest, ::AWS::WellArchitected::GetProfileResponse, "GET", "/profiles/{ProfileArn}", path_shape: "GetProfileInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get profile template.
    rest_operation get_profile_template, "GetProfileTemplate", ::AWS::WellArchitected::GetProfileTemplateRequest, ::AWS::WellArchitected::GetProfileTemplateResponse, "GET", "/profileTemplate",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get review template.
    rest_operation get_review_template, "GetReviewTemplate", ::AWS::WellArchitected::GetReviewTemplateRequest, ::AWS::WellArchitected::GetReviewTemplateResponse, "GET", "/reviewTemplates/{TemplateArn}", path_shape: "GetReviewTemplateInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get review template answer.
    rest_operation get_review_template_answer, "GetReviewTemplateAnswer", ::AWS::WellArchitected::GetReviewTemplateAnswerRequest, ::AWS::WellArchitected::GetReviewTemplateAnswerResponse, "GET", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}/answers/{QuestionId}", path_shape: "GetReviewTemplateAnswerInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get a lens review associated with a review template.
    rest_operation get_review_template_lens_review, "GetReviewTemplateLensReview", ::AWS::WellArchitected::GetReviewTemplateLensReviewRequest, ::AWS::WellArchitected::GetReviewTemplateLensReviewResponse, "GET", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}", path_shape: "GetReviewTemplateLensReviewInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Get an existing workload.
    rest_operation get_workload, "GetWorkload", ::AWS::WellArchitected::GetWorkloadRequest, ::AWS::WellArchitected::GetWorkloadResponse, "GET", "/workloads/{WorkloadId}", path_shape: "GetWorkloadInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Import a new custom lens or update an existing custom lens.
    #
    # To update an existing custom lens, specify its ARN as the `LensAlias`.
    # If no ARN is specified, a new custom lens is created.
    #
    # The new or updated lens will have a status of `DRAFT`. The lens cannot
    # be applied to workloads or shared with other Amazon Web Services
    # accounts until it's published with CreateLensVersion.
    #
    # Lenses are defined in JSON. For more information, see [JSON format
    # specification](https://docs.aws.amazon.com/wellarchitected/latest/userguide/lenses-format-specification.html)
    # in the *Well-Architected Tool User Guide*.
    #
    # A custom lens cannot exceed 500 KB in size.
    #
    # **Note:**
    #
    # **Disclaimer**
    #
    # Do not include or gather personal identifiable information (PII) of
    # end users or other identifiable individuals in or via your custom
    # lenses. If your custom lens or those shared with you and used in your
    # account do include or collect PII you are responsible for: ensuring
    # that the included PII is processed in accordance with applicable law,
    # providing adequate privacy notices, and obtaining necessary consents
    # for processing such data.
    rest_operation import_lens, "ImportLens", ::AWS::WellArchitected::ImportLensRequest, ::AWS::WellArchitected::ImportLensResponse, "PUT", "/importLens",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Lists contexts associated with a profile.
    rest_operation list_agent_contexts, "ListAgentContexts", ::AWS::WellArchitected::ListAgentContextsRequest, ::AWS::WellArchitected::ListAgentContextsResponse, "GET", "/api/v1/agent-profiles/{profileArn}/contexts", path_shape: "ListAgentContextsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Lists optimization goals associated with a specified profile. Goals
    # define specific targets and objectives for the optimization process.
    rest_operation list_agent_goals, "ListAgentGoals", ::AWS::WellArchitected::ListAgentGoalsRequest, ::AWS::WellArchitected::ListAgentGoalsResponse, "GET", "/api/v1/agent-profiles/{profileArn}/goals", path_shape: "ListAgentGoalsRequest",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Lists Organizational Reports owned by the caller's account within the
    # caller's AWS Organization, ordered by most recently created first.
    # Supports pagination and an optional state filter.
    rest_operation list_agent_organizational_reports, "ListAgentOrganizationalReports", ::AWS::WellArchitected::ListAgentOrganizationalReportsRequest, ::AWS::WellArchitected::ListAgentOrganizationalReportsResponse, "GET", "/api/v1/agent-organizational-reports",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Lists optimization profiles in your account. Profiles define the scope
    # and configuration for generating optimization recommendations.
    rest_operation list_agent_profiles, "ListAgentProfiles", ::AWS::WellArchitected::ListAgentProfilesRequest, ::AWS::WellArchitected::ListAgentProfilesResponse, "GET", "/api/v1/agent-profiles",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # **Important:**
    #
    # Application-level recommendations are a new recommendation format
    # currently in beta. We are actively seeking customer feedback to
    # improve their quality and relevance. As with any AI-generated content,
    # please thoroughly review each recommendation before taking any action
    # based on it.
    #
    # Lists recommendation generation processes for a specified profile.
    rest_operation list_agent_recommendation_generations, "ListAgentRecommendationGenerations", ::AWS::WellArchitected::ListAgentRecommendationGenerationsRequest, ::AWS::WellArchitected::ListAgentRecommendationGenerationsResponse, "GET", "/api/v1/agent-profiles/{profileArn}/generations", path_shape: "ListAgentRecommendationGenerationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # **Important:**
    #
    # Application-level recommendations are a new recommendation format
    # currently in beta. We are actively seeking customer feedback to
    # improve their quality and relevance. As with any AI-generated content,
    # please thoroughly review each recommendation before taking any action
    # based on it.
    #
    # Lists recommendation items for a specific recommendation.
    # Recommendation items provide detailed information about individual
    # optimization opportunities.
    rest_operation list_agent_recommendation_items, "ListAgentRecommendationItems", ::AWS::WellArchitected::ListAgentRecommendationItemsRequest, ::AWS::WellArchitected::ListAgentRecommendationItemsResponse, "GET", "/api/v1/agent-recommendations/{recommendationArn}/items", path_shape: "ListAgentRecommendationItemsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # **Important:**
    #
    # Application-level recommendations are a new recommendation format
    # currently in beta. We are actively seeking customer feedback to
    # improve their quality and relevance. As with any AI-generated content,
    # please thoroughly review each recommendation before taking any action
    # based on it.
    #
    # Lists active optimization recommendations for a specified profile with
    # optional filtering by state.
    rest_operation list_agent_recommendations, "ListAgentRecommendations", ::AWS::WellArchitected::ListAgentRecommendationsRequest, ::AWS::WellArchitected::ListAgentRecommendationsResponse, "GET", "/api/v1/agent-profiles/{profileArn}/recommendations", path_shape: "ListAgentRecommendationsRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # List of answers for a particular workload and lens.
    rest_operation list_answers, "ListAnswers", ::AWS::WellArchitected::ListAnswersRequest, ::AWS::WellArchitected::ListAnswersResponse, "GET", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/answers", path_shape: "ListAnswersInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List of Trusted Advisor check details by account related to the
    # workload.
    rest_operation list_check_details, "ListCheckDetails", ::AWS::WellArchitected::ListCheckDetailsRequest, ::AWS::WellArchitected::ListCheckDetailsResponse, "POST", "/workloads/{WorkloadId}/checks", path_shape: "ListCheckDetailsInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List of Trusted Advisor checks summarized for all accounts related to
    # the workload.
    rest_operation list_check_summaries, "ListCheckSummaries", ::AWS::WellArchitected::ListCheckSummariesRequest, ::AWS::WellArchitected::ListCheckSummariesResponse, "POST", "/workloads/{WorkloadId}/checkSummaries", path_shape: "ListCheckSummariesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the available lenses.
    rest_operation list_lenses, "ListLenses", ::AWS::WellArchitected::ListLensesRequest, ::AWS::WellArchitected::ListLensesResponse, "GET", "/lenses",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the improvements of a particular lens review.
    rest_operation list_lens_review_improvements, "ListLensReviewImprovements", ::AWS::WellArchitected::ListLensReviewImprovementsRequest, ::AWS::WellArchitected::ListLensReviewImprovementsResponse, "GET", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/improvements", path_shape: "ListLensReviewImprovementsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List lens reviews for a particular workload.
    rest_operation list_lens_reviews, "ListLensReviews", ::AWS::WellArchitected::ListLensReviewsRequest, ::AWS::WellArchitected::ListLensReviewsResponse, "GET", "/workloads/{WorkloadId}/lensReviews", path_shape: "ListLensReviewsInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the lens shares associated with the lens.
    rest_operation list_lens_shares, "ListLensShares", ::AWS::WellArchitected::ListLensSharesRequest, ::AWS::WellArchitected::ListLensSharesResponse, "GET", "/lenses/{LensAlias}/shares", path_shape: "ListLensSharesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List all milestones for an existing workload.
    rest_operation list_milestones, "ListMilestones", ::AWS::WellArchitected::ListMilestonesRequest, ::AWS::WellArchitected::ListMilestonesResponse, "POST", "/workloads/{WorkloadId}/milestonesSummaries", path_shape: "ListMilestonesInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List lens notifications.
    rest_operation list_notifications, "ListNotifications", ::AWS::WellArchitected::ListNotificationsRequest, ::AWS::WellArchitected::ListNotificationsResponse, "POST", "/notifications",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List profile notifications.
    rest_operation list_profile_notifications, "ListProfileNotifications", ::AWS::WellArchitected::ListProfileNotificationsRequest, ::AWS::WellArchitected::ListProfileNotificationsResponse, "GET", "/profileNotifications",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List profiles.
    rest_operation list_profiles, "ListProfiles", ::AWS::WellArchitected::ListProfilesRequest, ::AWS::WellArchitected::ListProfilesResponse, "GET", "/profileSummaries",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List profile shares.
    rest_operation list_profile_shares, "ListProfileShares", ::AWS::WellArchitected::ListProfileSharesRequest, ::AWS::WellArchitected::ListProfileSharesResponse, "GET", "/profiles/{ProfileArn}/shares", path_shape: "ListProfileSharesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List the answers of a review template.
    rest_operation list_review_template_answers, "ListReviewTemplateAnswers", ::AWS::WellArchitected::ListReviewTemplateAnswersRequest, ::AWS::WellArchitected::ListReviewTemplateAnswersResponse, "GET", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}/answers", path_shape: "ListReviewTemplateAnswersInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List review templates.
    rest_operation list_review_templates, "ListReviewTemplates", ::AWS::WellArchitected::ListReviewTemplatesRequest, ::AWS::WellArchitected::ListReviewTemplatesResponse, "GET", "/reviewTemplates",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the share invitations.
    #
    # `WorkloadNamePrefix`, `LensNamePrefix`, `ProfileNamePrefix`, and
    # `TemplateNamePrefix` are mutually exclusive. Use the parameter that
    # matches your `ShareResourceType`.
    rest_operation list_share_invitations, "ListShareInvitations", ::AWS::WellArchitected::ListShareInvitationsRequest, ::AWS::WellArchitected::ListShareInvitationsResponse, "GET", "/shareInvitations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the tags for a resource.
    #
    # **Note:**
    #
    # The WorkloadArn parameter can be a workload ARN, a custom lens ARN, a
    # profile ARN, or review template ARN.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::WellArchitected::ListTagsForResourceRequest, ::AWS::WellArchitected::ListTagsForResourceResponse, "GET", "/tags/{WorkloadArn}", path_shape: "ListTagsForResourceInput",
      errors: [InternalServerException, ResourceNotFoundException]

    # List review template shares.
    rest_operation list_template_shares, "ListTemplateShares", ::AWS::WellArchitected::ListTemplateSharesRequest, ::AWS::WellArchitected::ListTemplateSharesResponse, "GET", "/templates/shares/{TemplateArn}", path_shape: "ListTemplateSharesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Paginated list of workloads.
    rest_operation list_workloads, "ListWorkloads", ::AWS::WellArchitected::ListWorkloadsRequest, ::AWS::WellArchitected::ListWorkloadsResponse, "POST", "/workloadsSummaries",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # List the workload shares associated with the workload.
    rest_operation list_workload_shares, "ListWorkloadShares", ::AWS::WellArchitected::ListWorkloadSharesRequest, ::AWS::WellArchitected::ListWorkloadSharesResponse, "GET", "/workloads/{WorkloadId}/shares", path_shape: "ListWorkloadSharesInput",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Creates or replaces the caller's Well-Architected Agent preferences.
    # Each supplied update sets the desired state of one preference.
    # Preferences not named in the request are left unchanged. Enabling or
    # disabling is performed synchronously, so a failure to reach the
    # requested state is returned as a modeled exception rather than a
    # FAILED status. On success the operation returns an empty response.
    # Call GetAgentPreferences to read the resulting state. The account the
    # preferences belong to is inferred from the caller's authorization
    # context.
    rest_operation put_agent_preferences, "PutAgentPreferences", ::AWS::WellArchitected::PutAgentPreferencesRequest, ::AWS::WellArchitected::PutAgentPreferencesResponse, "PUT", "/api/v1/agent-preferences",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Attaches or replaces a resource-based policy on an Agent Profile. The
    # policy controls cross-account access to the profile and its child
    # resources such as recommendations, goals, and contexts. Only the
    # profile owner can call this operation. The policy must be valid IAM
    # JSON with Allow-only statements and no negation condition operators.
    rest_operation put_agent_profile_policy, "PutAgentProfilePolicy", ::AWS::WellArchitected::PutAgentProfilePolicyRequest, ::AWS::WellArchitected::PutAgentProfilePolicyResponse, "PUT", "/api/v1/agent-profiles/{profileArn}/policy", path_shape: "PutAgentProfilePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Submits user feedback on a recommendation to help improve future
    # optimization suggestions and track implementation outcomes.
    rest_operation put_agent_recommendation_feedback, "PutAgentRecommendationFeedback", ::AWS::WellArchitected::PutAgentRecommendationFeedbackRequest, ::AWS::WellArchitected::PutAgentRecommendationFeedbackResponse, "PUT", "/api/v1/agent-recommendations/{recommendationArn}/feedback", path_shape: "PutAgentRecommendationFeedbackRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Attaches or replaces a resource-based policy on an individual Agent
    # Recommendation. The policy controls cross-account access to the
    # recommendation and its child resources such as items and remediations.
    # The recommendation owner or any principal with profile write access on
    # the parent profile can call this operation. The policy must be valid
    # IAM JSON with Allow-only statements and no negation condition
    # operators.
    rest_operation put_agent_recommendation_policy, "PutAgentRecommendationPolicy", ::AWS::WellArchitected::PutAgentRecommendationPolicyRequest, ::AWS::WellArchitected::PutAgentRecommendationPolicyResponse, "PUT", "/api/v1/agent-recommendations/{recommendationArn}/policy", path_shape: "PutAgentRecommendationPolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Writes the data artifact for a completed Organizational Report
    # directly into a caller-owned S3 bucket. The artifact is written in the
    # requested format to the supplied bucketArn and objectKey, and the
    # resulting S3 location is returned in deliveredTo. This operation
    # creates an S3 object and should not be retried indiscriminately. To
    # download the artifact through a short-lived presigned URL instead, use
    # GetAgentOrganizationalReportData.
    rest_operation send_agent_organizational_report_data_to_s3, "SendAgentOrganizationalReportDataToS3", ::AWS::WellArchitected::SendAgentOrganizationalReportDataToS3Request, ::AWS::WellArchitected::SendAgentOrganizationalReportDataToS3Response, "POST", "/api/v1/agent-organizational-reports/{reportId}/send-to-s3", path_shape: "SendAgentOrganizationalReportDataToS3Request",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Starts a recommendation generation process for the specified agent
    # profile. This asynchronous operation returns immediately. Use
    # `GetAgentRecommendationGeneration` to check the status of the
    # generation.
    #
    # Currently, only the `ARCHITECTURE` recommendation type is supported.
    # `RESOURCE` and `APPLICATION` recommendations are generated only by the
    # scheduled generation cycle and cannot be started with this operation.
    #
    # For the `ARCHITECTURE` type, the generation analyzes the
    # infrastructure as code (IaC) template that you specify in
    # `additionalContext`, and returns updated templates with best practice
    # fixes applied. You must specify `scope` and `additionalContext`. You
    # can optionally specify `name`.
    #
    # Architecture review generations are subject to a daily quota for each
    # profile. For more information, see [Quotas and
    # limits](https://docs.aws.amazon.com/wellarchitected/latest/userguide/agent-quotas.html)
    # in the Amazon Web Services Well-Architected User Guide.
    rest_operation start_agent_recommendation_generation, "StartAgentRecommendationGeneration", ::AWS::WellArchitected::StartAgentRecommendationGenerationRequest, ::AWS::WellArchitected::StartAgentRecommendationGenerationResponse, "POST", "/api/v1/agent-profiles/{profileArn}/generations", path_shape: "StartAgentRecommendationGenerationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Adds one or more tags to the specified resource.
    #
    # **Note:**
    #
    # The WorkloadArn parameter can be a workload ARN, a custom lens ARN, a
    # profile ARN, or review template ARN.
    rest_operation tag_resource, "TagResource", ::AWS::WellArchitected::TagResourceRequest, ::AWS::WellArchitected::TagResourceResponse, "POST", "/tags/{WorkloadArn}", path_shape: "TagResourceInput",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, ResourceNotFoundException]

    # Deletes specified tags from a resource.
    #
    # **Note:**
    #
    # The WorkloadArn parameter can be a workload ARN, a custom lens ARN, a
    # profile ARN, or review template ARN.
    #
    # To specify multiple tags, use separate **tagKeys** parameters, for
    # example:
    #
    # `DELETE /tags/WorkloadArn?tagKeys=key1&tagKeys=key2`
    rest_operation untag_resource, "UntagResource", ::AWS::WellArchitected::UntagResourceRequest, ::AWS::WellArchitected::UntagResourceResponse, "DELETE", "/tags/{WorkloadArn}", path_shape: "UntagResourceInput",
      errors: [InternalServerException, ResourceNotFoundException]

    # Updates an existing context associated with a profile.
    rest_operation update_agent_context, "UpdateAgentContext", ::AWS::WellArchitected::UpdateAgentContextRequest, ::AWS::WellArchitected::UpdateAgentContextResponse, "PUT", "/api/v1/agent-profiles/{profileArn}/contexts/{id}", path_shape: "UpdateAgentContextRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Updates the pillars and title of an existing goal associated with a
    # profile.
    rest_operation update_agent_goal, "UpdateAgentGoal", ::AWS::WellArchitected::UpdateAgentGoalRequest, ::AWS::WellArchitected::UpdateAgentGoalResponse, "PUT", "/api/v1/agent-profiles/{profileArn}/goals/{id}", path_shape: "UpdateAgentGoalRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Updates an Organizational Profile. Organizational Profiles are
    # specific to Profiles created using AWS Organizations integration.
    # Include only the fields you want to change; any field you omit from
    # the request keeps its current value.
    #
    # To clear an optional text field, supply an empty string for it; the
    # field is then unset, and a subsequent read omits it rather than
    # returning an empty string. Omitting the field from the request leaves
    # the stored value in place. `description` and `businessOverview` can be
    # cleared this way. `displayName` cannot be cleared because a display
    # name is required, though you can change it. `pillars` cannot be
    # cleared because a profile must target at least one pillar.
    #
    # `organizationalAggregationConfiguration` behaves differently because
    # it is a structure rather than a text field. Supplying it with both its
    # `organizationalUnits` and `accounts` lists empty removes every
    # monitored organizational unit and account, but the field itself
    # remains set: a subsequent read returns the structure with two empty
    # lists rather than omitting it. Omitting the field from the request
    # keeps the stored boundary.
    rest_operation update_agent_organizational_profile, "UpdateAgentOrganizationalProfile", ::AWS::WellArchitected::UpdateAgentOrganizationalProfileRequest, ::AWS::WellArchitected::UpdateAgentOrganizationalProfileResponse, "PUT", "/api/v1/agent-organizational-profiles/{profileArn}", path_shape: "UpdateAgentOrganizationalProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Updates an existing optimization profile's configuration, including
    # its pillars, execution role, and aggregation settings. Include only
    # the fields you want to change. Any field you omit from the request
    # keeps its current value, so you do not need to retrieve the profile
    # first and resend the fields you are not changing.
    #
    # To clear an optional text field, supply an empty string for it; the
    # field is then unset, and a subsequent read omits it rather than
    # returning an empty string. Omitting the field from the request leaves
    # the stored value in place. `description` and `businessOverview` can be
    # cleared this way. `displayName` cannot be cleared because a display
    # name is required, though you can change it. `pillars` cannot be
    # cleared because a profile must target at least one pillar.
    #
    # `aggregationConfiguration` behaves differently because it is a list of
    # per-account configurations rather than a text field. Supplying an
    # empty list removes every account entry, but the field itself remains
    # set: a subsequent read returns an empty list rather than omitting the
    # field. Omitting it from the request keeps the stored entries.
    rest_operation update_agent_profile, "UpdateAgentProfile", ::AWS::WellArchitected::UpdateAgentProfileRequest, ::AWS::WellArchitected::UpdateAgentProfileResponse, "PUT", "/api/v1/agent-profiles/{profileArn}", path_shape: "UpdateAgentProfileRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true},
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT"),
      idempotency_token: true

    # Updates the status of a recommendation to track its progress through
    # the implementation lifecycle.
    rest_operation update_agent_recommendation_status, "UpdateAgentRecommendationStatus", ::AWS::WellArchitected::UpdateAgentRecommendationStatusRequest, ::AWS::WellArchitected::UpdateAgentRecommendationStatusResponse, "PATCH", "/api/v1/agent-recommendations/{recommendationArn}/status", path_shape: "UpdateAgentRecommendationStatusRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      static_endpoint_params: ::AWS::WellArchitected::Client::EndpointParams.new(sub_service_type: "AGENT")

    # Update the answer to a specific question in a workload review.
    rest_operation update_answer, "UpdateAnswer", ::AWS::WellArchitected::UpdateAnswerRequest, ::AWS::WellArchitected::UpdateAnswerResponse, "PATCH", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/answers/{QuestionId}", path_shape: "UpdateAnswerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update whether the Amazon Web Services account is opted into
    # organization sharing and discovery integration features.
    rest_operation update_global_settings, "UpdateGlobalSettings", ::AWS::WellArchitected::UpdateGlobalSettingsRequest, nil, "PATCH", "/global-settings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException]

    # Update integration features.
    rest_operation update_integration, "UpdateIntegration", ::AWS::WellArchitected::UpdateIntegrationRequest, nil, "POST", "/workloads/{WorkloadId}/updateIntegration", return_type: Nil, path_shape: "UpdateIntegrationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Update lens review for a particular workload.
    rest_operation update_lens_review, "UpdateLensReview", ::AWS::WellArchitected::UpdateLensReviewRequest, ::AWS::WellArchitected::UpdateLensReviewResponse, "PATCH", "/workloads/{WorkloadId}/lensReviews/{LensAlias}", path_shape: "UpdateLensReviewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a profile.
    rest_operation update_profile, "UpdateProfile", ::AWS::WellArchitected::UpdateProfileRequest, ::AWS::WellArchitected::UpdateProfileResponse, "PATCH", "/profiles/{ProfileArn}", path_shape: "UpdateProfileInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a review template.
    rest_operation update_review_template, "UpdateReviewTemplate", ::AWS::WellArchitected::UpdateReviewTemplateRequest, ::AWS::WellArchitected::UpdateReviewTemplateResponse, "PATCH", "/reviewTemplates/{TemplateArn}", path_shape: "UpdateReviewTemplateInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a review template answer.
    rest_operation update_review_template_answer, "UpdateReviewTemplateAnswer", ::AWS::WellArchitected::UpdateReviewTemplateAnswerRequest, ::AWS::WellArchitected::UpdateReviewTemplateAnswerResponse, "PATCH", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}/answers/{QuestionId}", path_shape: "UpdateReviewTemplateAnswerInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a lens review associated with a review template.
    rest_operation update_review_template_lens_review, "UpdateReviewTemplateLensReview", ::AWS::WellArchitected::UpdateReviewTemplateLensReviewRequest, ::AWS::WellArchitected::UpdateReviewTemplateLensReviewResponse, "PATCH", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}", path_shape: "UpdateReviewTemplateLensReviewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a workload or custom lens share invitation.
    #
    # **Note:**
    #
    # This API operation can be called independently of any resource.
    # Previous documentation implied that a workload ARN must be specified.
    rest_operation update_share_invitation, "UpdateShareInvitation", ::AWS::WellArchitected::UpdateShareInvitationRequest, ::AWS::WellArchitected::UpdateShareInvitationResponse, "PATCH", "/shareInvitations/{ShareInvitationId}", path_shape: "UpdateShareInvitationInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update an existing workload.
    rest_operation update_workload, "UpdateWorkload", ::AWS::WellArchitected::UpdateWorkloadRequest, ::AWS::WellArchitected::UpdateWorkloadResponse, "PATCH", "/workloads/{WorkloadId}", path_shape: "UpdateWorkloadInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Update a workload share.
    rest_operation update_workload_share, "UpdateWorkloadShare", ::AWS::WellArchitected::UpdateWorkloadShareRequest, ::AWS::WellArchitected::UpdateWorkloadShareResponse, "PATCH", "/workloads/{WorkloadId}/shares/{ShareId}", path_shape: "UpdateWorkloadShareInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Upgrade lens review for a particular workload.
    rest_operation upgrade_lens_review, "UpgradeLensReview", ::AWS::WellArchitected::UpgradeLensReviewRequest, nil, "PUT", "/workloads/{WorkloadId}/lensReviews/{LensAlias}/upgrade", return_type: Nil, path_shape: "UpgradeLensReviewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Upgrade a profile.
    rest_operation upgrade_profile_version, "UpgradeProfileVersion", ::AWS::WellArchitected::UpgradeProfileVersionRequest, nil, "PUT", "/workloads/{WorkloadId}/profiles/{ProfileArn}/upgrade", return_type: Nil, path_shape: "UpgradeProfileVersionInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Upgrade the lens review of a review template.
    rest_operation upgrade_review_template_lens_review, "UpgradeReviewTemplateLensReview", ::AWS::WellArchitected::UpgradeReviewTemplateLensReviewRequest, nil, "PUT", "/reviewTemplates/{TemplateArn}/lensReviews/{LensAlias}/upgrade", return_type: Nil, path_shape: "UpgradeReviewTemplateLensReviewInput",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def get_consolidated_report_pages(input : GetConsolidatedReportRequest) : ::Iterator(GetConsolidatedReportResponse)
      Paginators::GetConsolidatedReport.new(self, input)
    end

    define_kwargs_overload(:get_consolidated_report_pages, GetConsolidatedReportRequest, ::Iterator(GetConsolidatedReportResponse))

    def get_consolidated_report_each_item(input : GetConsolidatedReportRequest) : ::Iterator(ConsolidatedReportMetric)
      get_consolidated_report_pages(input).flat_map do |page|
        page.metrics || ::Array(ConsolidatedReportMetric?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_consolidated_report_each_item, GetConsolidatedReportRequest, ::Iterator(ConsolidatedReportMetric))

    def list_agent_contexts_pages(input : ListAgentContextsRequest) : ::Iterator(ListAgentContextsResponse)
      Paginators::ListAgentContexts.new(self, input)
    end

    define_kwargs_overload(:list_agent_contexts_pages, ListAgentContextsRequest, ::Iterator(ListAgentContextsResponse))

    def list_agent_contexts_each_item(input : ListAgentContextsRequest) : ::Iterator(ContextSummary)
      list_agent_contexts_pages(input).flat_map do |page|
        page.items || ::Array(ContextSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_contexts_each_item, ListAgentContextsRequest, ::Iterator(ContextSummary))

    def list_agent_goals_pages(input : ListAgentGoalsRequest) : ::Iterator(ListAgentGoalsResponse)
      Paginators::ListAgentGoals.new(self, input)
    end

    define_kwargs_overload(:list_agent_goals_pages, ListAgentGoalsRequest, ::Iterator(ListAgentGoalsResponse))

    def list_agent_goals_each_item(input : ListAgentGoalsRequest) : ::Iterator(GoalSummary)
      list_agent_goals_pages(input).flat_map do |page|
        page.items || ::Array(GoalSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_goals_each_item, ListAgentGoalsRequest, ::Iterator(GoalSummary))

    def list_agent_organizational_reports_pages(input : ListAgentOrganizationalReportsRequest) : ::Iterator(ListAgentOrganizationalReportsResponse)
      Paginators::ListAgentOrganizationalReports.new(self, input)
    end

    define_kwargs_overload(:list_agent_organizational_reports_pages, ListAgentOrganizationalReportsRequest, ::Iterator(ListAgentOrganizationalReportsResponse))

    def list_agent_organizational_reports_each_item(input : ListAgentOrganizationalReportsRequest) : ::Iterator(OrganizationalReportSummary)
      list_agent_organizational_reports_pages(input).flat_map do |page|
        page.items || ::Array(OrganizationalReportSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_organizational_reports_each_item, ListAgentOrganizationalReportsRequest, ::Iterator(OrganizationalReportSummary))

    def list_agent_profiles_pages(input : ListAgentProfilesRequest) : ::Iterator(ListAgentProfilesResponse)
      Paginators::ListAgentProfiles.new(self, input)
    end

    define_kwargs_overload(:list_agent_profiles_pages, ListAgentProfilesRequest, ::Iterator(ListAgentProfilesResponse))

    def list_agent_profiles_each_item(input : ListAgentProfilesRequest) : ::Iterator(AgentProfileSummary)
      list_agent_profiles_pages(input).flat_map do |page|
        page.items || ::Array(AgentProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_profiles_each_item, ListAgentProfilesRequest, ::Iterator(AgentProfileSummary))

    def list_agent_recommendation_generations_pages(input : ListAgentRecommendationGenerationsRequest) : ::Iterator(ListAgentRecommendationGenerationsResponse)
      Paginators::ListAgentRecommendationGenerations.new(self, input)
    end

    define_kwargs_overload(:list_agent_recommendation_generations_pages, ListAgentRecommendationGenerationsRequest, ::Iterator(ListAgentRecommendationGenerationsResponse))

    def list_agent_recommendation_generations_each_item(input : ListAgentRecommendationGenerationsRequest) : ::Iterator(AgentRecommendationGenerationSummary)
      list_agent_recommendation_generations_pages(input).flat_map do |page|
        page.items || ::Array(AgentRecommendationGenerationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_recommendation_generations_each_item, ListAgentRecommendationGenerationsRequest, ::Iterator(AgentRecommendationGenerationSummary))

    def list_agent_recommendation_items_pages(input : ListAgentRecommendationItemsRequest) : ::Iterator(ListAgentRecommendationItemsResponse)
      Paginators::ListAgentRecommendationItems.new(self, input)
    end

    define_kwargs_overload(:list_agent_recommendation_items_pages, ListAgentRecommendationItemsRequest, ::Iterator(ListAgentRecommendationItemsResponse))

    def list_agent_recommendation_items_each_item(input : ListAgentRecommendationItemsRequest) : ::Iterator(AgentRecommendationItemSummary)
      list_agent_recommendation_items_pages(input).flat_map do |page|
        page.items || ::Array(AgentRecommendationItemSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_recommendation_items_each_item, ListAgentRecommendationItemsRequest, ::Iterator(AgentRecommendationItemSummary))

    def list_agent_recommendations_pages(input : ListAgentRecommendationsRequest) : ::Iterator(ListAgentRecommendationsResponse)
      Paginators::ListAgentRecommendations.new(self, input)
    end

    define_kwargs_overload(:list_agent_recommendations_pages, ListAgentRecommendationsRequest, ::Iterator(ListAgentRecommendationsResponse))

    def list_agent_recommendations_each_item(input : ListAgentRecommendationsRequest) : ::Iterator(AgentRecommendationSummary)
      list_agent_recommendations_pages(input).flat_map do |page|
        page.items || ::Array(AgentRecommendationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_agent_recommendations_each_item, ListAgentRecommendationsRequest, ::Iterator(AgentRecommendationSummary))

    def list_answers_pages(input : ListAnswersRequest) : ::Iterator(ListAnswersResponse)
      Paginators::ListAnswers.new(self, input)
    end

    define_kwargs_overload(:list_answers_pages, ListAnswersRequest, ::Iterator(ListAnswersResponse))

    def list_answers_each_item(input : ListAnswersRequest) : ::Iterator(AnswerSummary)
      list_answers_pages(input).flat_map do |page|
        page.answer_summaries || ::Array(AnswerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_answers_each_item, ListAnswersRequest, ::Iterator(AnswerSummary))

    def list_check_details_pages(input : ListCheckDetailsRequest) : ::Iterator(ListCheckDetailsResponse)
      Paginators::ListCheckDetails.new(self, input)
    end

    define_kwargs_overload(:list_check_details_pages, ListCheckDetailsRequest, ::Iterator(ListCheckDetailsResponse))

    def list_check_details_each_item(input : ListCheckDetailsRequest) : ::Iterator(CheckDetail)
      list_check_details_pages(input).flat_map do |page|
        page.check_details || ::Array(CheckDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_check_details_each_item, ListCheckDetailsRequest, ::Iterator(CheckDetail))

    def list_check_summaries_pages(input : ListCheckSummariesRequest) : ::Iterator(ListCheckSummariesResponse)
      Paginators::ListCheckSummaries.new(self, input)
    end

    define_kwargs_overload(:list_check_summaries_pages, ListCheckSummariesRequest, ::Iterator(ListCheckSummariesResponse))

    def list_check_summaries_each_item(input : ListCheckSummariesRequest) : ::Iterator(CheckSummary)
      list_check_summaries_pages(input).flat_map do |page|
        page.check_summaries || ::Array(CheckSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_check_summaries_each_item, ListCheckSummariesRequest, ::Iterator(CheckSummary))

    def list_lenses_pages(input : ListLensesRequest) : ::Iterator(ListLensesResponse)
      Paginators::ListLenses.new(self, input)
    end

    define_kwargs_overload(:list_lenses_pages, ListLensesRequest, ::Iterator(ListLensesResponse))

    def list_lenses_each_item(input : ListLensesRequest) : ::Iterator(LensSummary)
      list_lenses_pages(input).flat_map do |page|
        page.lens_summaries || ::Array(LensSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lenses_each_item, ListLensesRequest, ::Iterator(LensSummary))

    def list_lens_review_improvements_pages(input : ListLensReviewImprovementsRequest) : ::Iterator(ListLensReviewImprovementsResponse)
      Paginators::ListLensReviewImprovements.new(self, input)
    end

    define_kwargs_overload(:list_lens_review_improvements_pages, ListLensReviewImprovementsRequest, ::Iterator(ListLensReviewImprovementsResponse))

    def list_lens_review_improvements_each_item(input : ListLensReviewImprovementsRequest) : ::Iterator(ImprovementSummary)
      list_lens_review_improvements_pages(input).flat_map do |page|
        page.improvement_summaries || ::Array(ImprovementSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lens_review_improvements_each_item, ListLensReviewImprovementsRequest, ::Iterator(ImprovementSummary))

    def list_lens_reviews_pages(input : ListLensReviewsRequest) : ::Iterator(ListLensReviewsResponse)
      Paginators::ListLensReviews.new(self, input)
    end

    define_kwargs_overload(:list_lens_reviews_pages, ListLensReviewsRequest, ::Iterator(ListLensReviewsResponse))

    def list_lens_reviews_each_item(input : ListLensReviewsRequest) : ::Iterator(LensReviewSummary)
      list_lens_reviews_pages(input).flat_map do |page|
        page.lens_review_summaries || ::Array(LensReviewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lens_reviews_each_item, ListLensReviewsRequest, ::Iterator(LensReviewSummary))

    def list_lens_shares_pages(input : ListLensSharesRequest) : ::Iterator(ListLensSharesResponse)
      Paginators::ListLensShares.new(self, input)
    end

    define_kwargs_overload(:list_lens_shares_pages, ListLensSharesRequest, ::Iterator(ListLensSharesResponse))

    def list_lens_shares_each_item(input : ListLensSharesRequest) : ::Iterator(LensShareSummary)
      list_lens_shares_pages(input).flat_map do |page|
        page.lens_share_summaries || ::Array(LensShareSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_lens_shares_each_item, ListLensSharesRequest, ::Iterator(LensShareSummary))

    def list_milestones_pages(input : ListMilestonesRequest) : ::Iterator(ListMilestonesResponse)
      Paginators::ListMilestones.new(self, input)
    end

    define_kwargs_overload(:list_milestones_pages, ListMilestonesRequest, ::Iterator(ListMilestonesResponse))

    def list_milestones_each_item(input : ListMilestonesRequest) : ::Iterator(MilestoneSummary)
      list_milestones_pages(input).flat_map do |page|
        page.milestone_summaries || ::Array(MilestoneSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_milestones_each_item, ListMilestonesRequest, ::Iterator(MilestoneSummary))

    def list_notifications_pages(input : ListNotificationsRequest) : ::Iterator(ListNotificationsResponse)
      Paginators::ListNotifications.new(self, input)
    end

    define_kwargs_overload(:list_notifications_pages, ListNotificationsRequest, ::Iterator(ListNotificationsResponse))

    def list_notifications_each_item(input : ListNotificationsRequest) : ::Iterator(NotificationSummary)
      list_notifications_pages(input).flat_map do |page|
        page.notification_summaries || ::Array(NotificationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_notifications_each_item, ListNotificationsRequest, ::Iterator(NotificationSummary))

    def list_profile_notifications_pages(input : ListProfileNotificationsRequest) : ::Iterator(ListProfileNotificationsResponse)
      Paginators::ListProfileNotifications.new(self, input)
    end

    define_kwargs_overload(:list_profile_notifications_pages, ListProfileNotificationsRequest, ::Iterator(ListProfileNotificationsResponse))

    def list_profile_notifications_each_item(input : ListProfileNotificationsRequest) : ::Iterator(ProfileNotificationSummary)
      list_profile_notifications_pages(input).flat_map do |page|
        page.notification_summaries || ::Array(ProfileNotificationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_notifications_each_item, ListProfileNotificationsRequest, ::Iterator(ProfileNotificationSummary))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(ProfileSummary)
      list_profiles_pages(input).flat_map do |page|
        page.profile_summaries || ::Array(ProfileSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(ProfileSummary))

    def list_profile_shares_pages(input : ListProfileSharesRequest) : ::Iterator(ListProfileSharesResponse)
      Paginators::ListProfileShares.new(self, input)
    end

    define_kwargs_overload(:list_profile_shares_pages, ListProfileSharesRequest, ::Iterator(ListProfileSharesResponse))

    def list_profile_shares_each_item(input : ListProfileSharesRequest) : ::Iterator(ProfileShareSummary)
      list_profile_shares_pages(input).flat_map do |page|
        page.profile_share_summaries || ::Array(ProfileShareSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profile_shares_each_item, ListProfileSharesRequest, ::Iterator(ProfileShareSummary))

    def list_review_template_answers_pages(input : ListReviewTemplateAnswersRequest) : ::Iterator(ListReviewTemplateAnswersResponse)
      Paginators::ListReviewTemplateAnswers.new(self, input)
    end

    define_kwargs_overload(:list_review_template_answers_pages, ListReviewTemplateAnswersRequest, ::Iterator(ListReviewTemplateAnswersResponse))

    def list_review_template_answers_each_item(input : ListReviewTemplateAnswersRequest) : ::Iterator(ReviewTemplateAnswerSummary)
      list_review_template_answers_pages(input).flat_map do |page|
        page.answer_summaries || ::Array(ReviewTemplateAnswerSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_review_template_answers_each_item, ListReviewTemplateAnswersRequest, ::Iterator(ReviewTemplateAnswerSummary))

    def list_review_templates_pages(input : ListReviewTemplatesRequest) : ::Iterator(ListReviewTemplatesResponse)
      Paginators::ListReviewTemplates.new(self, input)
    end

    define_kwargs_overload(:list_review_templates_pages, ListReviewTemplatesRequest, ::Iterator(ListReviewTemplatesResponse))

    def list_review_templates_each_item(input : ListReviewTemplatesRequest) : ::Iterator(ReviewTemplateSummary)
      list_review_templates_pages(input).flat_map do |page|
        page.review_templates || ::Array(ReviewTemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_review_templates_each_item, ListReviewTemplatesRequest, ::Iterator(ReviewTemplateSummary))

    def list_share_invitations_pages(input : ListShareInvitationsRequest) : ::Iterator(ListShareInvitationsResponse)
      Paginators::ListShareInvitations.new(self, input)
    end

    define_kwargs_overload(:list_share_invitations_pages, ListShareInvitationsRequest, ::Iterator(ListShareInvitationsResponse))

    def list_share_invitations_each_item(input : ListShareInvitationsRequest) : ::Iterator(ShareInvitationSummary)
      list_share_invitations_pages(input).flat_map do |page|
        page.share_invitation_summaries || ::Array(ShareInvitationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_share_invitations_each_item, ListShareInvitationsRequest, ::Iterator(ShareInvitationSummary))

    def list_template_shares_pages(input : ListTemplateSharesRequest) : ::Iterator(ListTemplateSharesResponse)
      Paginators::ListTemplateShares.new(self, input)
    end

    define_kwargs_overload(:list_template_shares_pages, ListTemplateSharesRequest, ::Iterator(ListTemplateSharesResponse))

    def list_template_shares_each_item(input : ListTemplateSharesRequest) : ::Iterator(TemplateShareSummary)
      list_template_shares_pages(input).flat_map do |page|
        page.template_share_summaries || ::Array(TemplateShareSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_shares_each_item, ListTemplateSharesRequest, ::Iterator(TemplateShareSummary))

    def list_workloads_pages(input : ListWorkloadsRequest) : ::Iterator(ListWorkloadsResponse)
      Paginators::ListWorkloads.new(self, input)
    end

    define_kwargs_overload(:list_workloads_pages, ListWorkloadsRequest, ::Iterator(ListWorkloadsResponse))

    def list_workloads_each_item(input : ListWorkloadsRequest) : ::Iterator(WorkloadSummary)
      list_workloads_pages(input).flat_map do |page|
        page.workload_summaries || ::Array(WorkloadSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workloads_each_item, ListWorkloadsRequest, ::Iterator(WorkloadSummary))

    def list_workload_shares_pages(input : ListWorkloadSharesRequest) : ::Iterator(ListWorkloadSharesResponse)
      Paginators::ListWorkloadShares.new(self, input)
    end

    define_kwargs_overload(:list_workload_shares_pages, ListWorkloadSharesRequest, ::Iterator(ListWorkloadSharesResponse))

    def list_workload_shares_each_item(input : ListWorkloadSharesRequest) : ::Iterator(WorkloadShareSummary)
      list_workload_shares_pages(input).flat_map do |page|
        page.workload_share_summaries || ::Array(WorkloadShareSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_workload_shares_each_item, ListWorkloadSharesRequest, ::Iterator(WorkloadShareSummary))

    def wait_until_agent_organizational_report_completed(input : GetAgentOrganizationalReportRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : GetAgentOrganizationalReportResponse
      AWS::Waiters.poll(
        waiter_name: "AgentOrganizationalReportCompleted",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 15.seconds,
        max_delay: 600.seconds,
      ) do
        __output : GetAgentOrganizationalReportResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = get_agent_organizational_report(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "COMPLETED" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && ((__o.try(&.state).try { |__v| __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end

        case __matched_state
        when "success" then __output.not_nil!
        when "failure" then ::AWS::Waiters::Failure.new(cause: __error_ex)
        when "retry"   then ::AWS::Waiters::State::Retry
        else
          if !__succeeded && (__err = __error_ex)
            raise ::AWS::Waiters::WaiterUnmatchedError.new(__err)
          else
            ::AWS::Waiters::State::Retry
          end
        end
      end.as(GetAgentOrganizationalReportResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_agent_organizational_report_completed, GetAgentOrganizationalReportRequest, GetAgentOrganizationalReportResponse)
    OPERATIONS = {
      {name: :associate_lenses, input: AssociateLensesRequest, output: Nil, kind: :request},
      {name: :associate_profiles, input: AssociateProfilesRequest, output: Nil, kind: :request},
      {name: :create_agent_basic_profile, input: CreateAgentBasicProfileRequest, output: CreateAgentBasicProfileResponse, kind: :request},
      {name: :create_agent_context, input: CreateAgentContextRequest, output: CreateAgentContextResponse, kind: :request},
      {name: :create_agent_goal, input: CreateAgentGoalRequest, output: CreateAgentGoalResponse, kind: :request},
      {name: :create_agent_organizational_profile, input: CreateAgentOrganizationalProfileRequest, output: CreateAgentOrganizationalProfileResponse, kind: :request},
      {name: :create_agent_organizational_report, input: CreateAgentOrganizationalReportRequest, output: CreateAgentOrganizationalReportResponse, kind: :request},
      {name: :create_agent_profile, input: CreateAgentProfileRequest, output: CreateAgentProfileResponse, kind: :request},
      {name: :create_lens_share, input: CreateLensShareRequest, output: CreateLensShareResponse, kind: :request},
      {name: :create_lens_version, input: CreateLensVersionRequest, output: CreateLensVersionResponse, kind: :request},
      {name: :create_milestone, input: CreateMilestoneRequest, output: CreateMilestoneResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :create_profile_share, input: CreateProfileShareRequest, output: CreateProfileShareResponse, kind: :request},
      {name: :create_review_template, input: CreateReviewTemplateRequest, output: CreateReviewTemplateResponse, kind: :request},
      {name: :create_template_share, input: CreateTemplateShareRequest, output: CreateTemplateShareResponse, kind: :request},
      {name: :create_workload, input: CreateWorkloadRequest, output: CreateWorkloadResponse, kind: :request},
      {name: :create_workload_share, input: CreateWorkloadShareRequest, output: CreateWorkloadShareResponse, kind: :request},
      {name: :delete_agent_context, input: DeleteAgentContextRequest, output: DeleteAgentContextResponse, kind: :request},
      {name: :delete_agent_goal, input: DeleteAgentGoalRequest, output: DeleteAgentGoalResponse, kind: :request},
      {name: :delete_agent_organizational_report, input: DeleteAgentOrganizationalReportRequest, output: DeleteAgentOrganizationalReportResponse, kind: :request},
      {name: :delete_agent_profile, input: DeleteAgentProfileRequest, output: DeleteAgentProfileResponse, kind: :request},
      {name: :delete_agent_profile_policy, input: DeleteAgentProfilePolicyRequest, output: DeleteAgentProfilePolicyResponse, kind: :request},
      {name: :delete_agent_recommendation_policy, input: DeleteAgentRecommendationPolicyRequest, output: DeleteAgentRecommendationPolicyResponse, kind: :request},
      {name: :delete_lens, input: DeleteLensRequest, output: Nil, kind: :request},
      {name: :delete_lens_share, input: DeleteLensShareRequest, output: Nil, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: Nil, kind: :request},
      {name: :delete_profile_share, input: DeleteProfileShareRequest, output: Nil, kind: :request},
      {name: :delete_review_template, input: DeleteReviewTemplateRequest, output: Nil, kind: :request},
      {name: :delete_template_share, input: DeleteTemplateShareRequest, output: Nil, kind: :request},
      {name: :delete_workload, input: DeleteWorkloadRequest, output: Nil, kind: :request},
      {name: :delete_workload_share, input: DeleteWorkloadShareRequest, output: Nil, kind: :request},
      {name: :disassociate_lenses, input: DisassociateLensesRequest, output: Nil, kind: :request},
      {name: :disassociate_profiles, input: DisassociateProfilesRequest, output: Nil, kind: :request},
      {name: :export_lens, input: ExportLensRequest, output: ExportLensResponse, kind: :request},
      {name: :get_agent_context, input: GetAgentContextRequest, output: GetAgentContextResponse, kind: :request},
      {name: :get_agent_goal, input: GetAgentGoalRequest, output: GetAgentGoalResponse, kind: :request},
      {name: :get_agent_organizational_report, input: GetAgentOrganizationalReportRequest, output: GetAgentOrganizationalReportResponse, kind: :request},
      {name: :get_agent_organizational_report_data, input: GetAgentOrganizationalReportDataRequest, output: GetAgentOrganizationalReportDataResponse, kind: :request},
      {name: :get_agent_preferences, input: GetAgentPreferencesRequest, output: GetAgentPreferencesResponse, kind: :request},
      {name: :get_agent_profile, input: GetAgentProfileRequest, output: GetAgentProfileResponse, kind: :request},
      {name: :get_agent_profile_policy, input: GetAgentProfilePolicyRequest, output: GetAgentProfilePolicyResponse, kind: :request},
      {name: :get_agent_recommendation, input: GetAgentRecommendationRequest, output: GetAgentRecommendationResponse, kind: :request},
      {name: :get_agent_recommendation_generation, input: GetAgentRecommendationGenerationRequest, output: GetAgentRecommendationGenerationResponse, kind: :request},
      {name: :get_agent_recommendation_policy, input: GetAgentRecommendationPolicyRequest, output: GetAgentRecommendationPolicyResponse, kind: :request},
      {name: :get_answer, input: GetAnswerRequest, output: GetAnswerResponse, kind: :request},
      {name: :get_consolidated_report, input: GetConsolidatedReportRequest, output: GetConsolidatedReportResponse, kind: :request},
      {name: :get_global_settings, input: ::Nil, output: GetGlobalSettingsResponse, kind: :unit_input},
      {name: :get_lens, input: GetLensRequest, output: GetLensResponse, kind: :request},
      {name: :get_lens_review, input: GetLensReviewRequest, output: GetLensReviewResponse, kind: :request},
      {name: :get_lens_review_report, input: GetLensReviewReportRequest, output: GetLensReviewReportResponse, kind: :request},
      {name: :get_lens_version_difference, input: GetLensVersionDifferenceRequest, output: GetLensVersionDifferenceResponse, kind: :request},
      {name: :get_milestone, input: GetMilestoneRequest, output: GetMilestoneResponse, kind: :request},
      {name: :get_profile, input: GetProfileRequest, output: GetProfileResponse, kind: :request},
      {name: :get_profile_template, input: GetProfileTemplateRequest, output: GetProfileTemplateResponse, kind: :request},
      {name: :get_review_template, input: GetReviewTemplateRequest, output: GetReviewTemplateResponse, kind: :request},
      {name: :get_review_template_answer, input: GetReviewTemplateAnswerRequest, output: GetReviewTemplateAnswerResponse, kind: :request},
      {name: :get_review_template_lens_review, input: GetReviewTemplateLensReviewRequest, output: GetReviewTemplateLensReviewResponse, kind: :request},
      {name: :get_workload, input: GetWorkloadRequest, output: GetWorkloadResponse, kind: :request},
      {name: :import_lens, input: ImportLensRequest, output: ImportLensResponse, kind: :request},
      {name: :list_agent_contexts, input: ListAgentContextsRequest, output: ListAgentContextsResponse, kind: :request},
      {name: :list_agent_goals, input: ListAgentGoalsRequest, output: ListAgentGoalsResponse, kind: :request},
      {name: :list_agent_organizational_reports, input: ListAgentOrganizationalReportsRequest, output: ListAgentOrganizationalReportsResponse, kind: :request},
      {name: :list_agent_profiles, input: ListAgentProfilesRequest, output: ListAgentProfilesResponse, kind: :request},
      {name: :list_agent_recommendation_generations, input: ListAgentRecommendationGenerationsRequest, output: ListAgentRecommendationGenerationsResponse, kind: :request},
      {name: :list_agent_recommendation_items, input: ListAgentRecommendationItemsRequest, output: ListAgentRecommendationItemsResponse, kind: :request},
      {name: :list_agent_recommendations, input: ListAgentRecommendationsRequest, output: ListAgentRecommendationsResponse, kind: :request},
      {name: :list_answers, input: ListAnswersRequest, output: ListAnswersResponse, kind: :request},
      {name: :list_check_details, input: ListCheckDetailsRequest, output: ListCheckDetailsResponse, kind: :request},
      {name: :list_check_summaries, input: ListCheckSummariesRequest, output: ListCheckSummariesResponse, kind: :request},
      {name: :list_lenses, input: ListLensesRequest, output: ListLensesResponse, kind: :request},
      {name: :list_lens_review_improvements, input: ListLensReviewImprovementsRequest, output: ListLensReviewImprovementsResponse, kind: :request},
      {name: :list_lens_reviews, input: ListLensReviewsRequest, output: ListLensReviewsResponse, kind: :request},
      {name: :list_lens_shares, input: ListLensSharesRequest, output: ListLensSharesResponse, kind: :request},
      {name: :list_milestones, input: ListMilestonesRequest, output: ListMilestonesResponse, kind: :request},
      {name: :list_notifications, input: ListNotificationsRequest, output: ListNotificationsResponse, kind: :request},
      {name: :list_profile_notifications, input: ListProfileNotificationsRequest, output: ListProfileNotificationsResponse, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :list_profile_shares, input: ListProfileSharesRequest, output: ListProfileSharesResponse, kind: :request},
      {name: :list_review_template_answers, input: ListReviewTemplateAnswersRequest, output: ListReviewTemplateAnswersResponse, kind: :request},
      {name: :list_review_templates, input: ListReviewTemplatesRequest, output: ListReviewTemplatesResponse, kind: :request},
      {name: :list_share_invitations, input: ListShareInvitationsRequest, output: ListShareInvitationsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_template_shares, input: ListTemplateSharesRequest, output: ListTemplateSharesResponse, kind: :request},
      {name: :list_workloads, input: ListWorkloadsRequest, output: ListWorkloadsResponse, kind: :request},
      {name: :list_workload_shares, input: ListWorkloadSharesRequest, output: ListWorkloadSharesResponse, kind: :request},
      {name: :put_agent_preferences, input: PutAgentPreferencesRequest, output: PutAgentPreferencesResponse, kind: :request},
      {name: :put_agent_profile_policy, input: PutAgentProfilePolicyRequest, output: PutAgentProfilePolicyResponse, kind: :request},
      {name: :put_agent_recommendation_feedback, input: PutAgentRecommendationFeedbackRequest, output: PutAgentRecommendationFeedbackResponse, kind: :request},
      {name: :put_agent_recommendation_policy, input: PutAgentRecommendationPolicyRequest, output: PutAgentRecommendationPolicyResponse, kind: :request},
      {name: :send_agent_organizational_report_data_to_s3, input: SendAgentOrganizationalReportDataToS3Request, output: SendAgentOrganizationalReportDataToS3Response, kind: :request},
      {name: :start_agent_recommendation_generation, input: StartAgentRecommendationGenerationRequest, output: StartAgentRecommendationGenerationResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_agent_context, input: UpdateAgentContextRequest, output: UpdateAgentContextResponse, kind: :request},
      {name: :update_agent_goal, input: UpdateAgentGoalRequest, output: UpdateAgentGoalResponse, kind: :request},
      {name: :update_agent_organizational_profile, input: UpdateAgentOrganizationalProfileRequest, output: UpdateAgentOrganizationalProfileResponse, kind: :request},
      {name: :update_agent_profile, input: UpdateAgentProfileRequest, output: UpdateAgentProfileResponse, kind: :request},
      {name: :update_agent_recommendation_status, input: UpdateAgentRecommendationStatusRequest, output: UpdateAgentRecommendationStatusResponse, kind: :request},
      {name: :update_answer, input: UpdateAnswerRequest, output: UpdateAnswerResponse, kind: :request},
      {name: :update_global_settings, input: UpdateGlobalSettingsRequest, output: Nil, kind: :request},
      {name: :update_integration, input: UpdateIntegrationRequest, output: Nil, kind: :request},
      {name: :update_lens_review, input: UpdateLensReviewRequest, output: UpdateLensReviewResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :update_review_template, input: UpdateReviewTemplateRequest, output: UpdateReviewTemplateResponse, kind: :request},
      {name: :update_review_template_answer, input: UpdateReviewTemplateAnswerRequest, output: UpdateReviewTemplateAnswerResponse, kind: :request},
      {name: :update_review_template_lens_review, input: UpdateReviewTemplateLensReviewRequest, output: UpdateReviewTemplateLensReviewResponse, kind: :request},
      {name: :update_share_invitation, input: UpdateShareInvitationRequest, output: UpdateShareInvitationResponse, kind: :request},
      {name: :update_workload, input: UpdateWorkloadRequest, output: UpdateWorkloadResponse, kind: :request},
      {name: :update_workload_share, input: UpdateWorkloadShareRequest, output: UpdateWorkloadShareResponse, kind: :request},
      {name: :upgrade_lens_review, input: UpgradeLensReviewRequest, output: Nil, kind: :request},
      {name: :upgrade_profile_version, input: UpgradeProfileVersionRequest, output: Nil, kind: :request},
      {name: :upgrade_review_template_lens_review, input: UpgradeReviewTemplateLensReviewRequest, output: Nil, kind: :request},
    }
  end
end
