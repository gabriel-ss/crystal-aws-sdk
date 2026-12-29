require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DLM
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("dlm", config, sdk_id: "DLM")
    end

    # Creates an Amazon Data Lifecycle Manager lifecycle policy. Amazon Data
    # Lifecycle Manager supports the following policy types:
    #
    # - Custom EBS snapshot policy
    # - Custom EBS-backed AMI policy
    # - Cross-account copy event policy
    # - Default policy for EBS snapshots
    # - Default policy for EBS-backed AMIs
    # - MultiAvailabilityZone policy for EBS snapshots
    #
    # For more information, see [Default policies vs custom
    # policies](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/policy-differences.html).
    #
    # **Important:**
    #
    # If you create a default policy, you can specify the request parameters
    # either in 				the request body, or in the PolicyDetails request
    # structure, but not both.
    #
    # If you create a MultiAvailabilityZone policy, specify the request
    # parameters in 				the request body. You can't use the PolicyDetails
    # request structure.
    rest_operation create_lifecycle_policy, "CreateLifecyclePolicy", ::AWS::DLM::CreateLifecyclePolicyRequest, ::AWS::DLM::CreateLifecyclePolicyResponse, "POST", "/policies",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException]

    # Deletes the specified lifecycle policy and halts the automated
    # operations that the 			policy specified.
    #
    # For more information about deleting a policy, see [Delete lifecycle
    # 			policies](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/view-modify-delete.html#delete).
    rest_operation delete_lifecycle_policy, "DeleteLifecyclePolicy", ::AWS::DLM::DeleteLifecyclePolicyRequest, ::AWS::DLM::DeleteLifecyclePolicyResponse, "DELETE", "/policies/{PolicyId}", path_shape: "DeleteLifecyclePolicyRequest",
      errors: [InternalServerException, LimitExceededException, ResourceNotFoundException]

    # Gets summary information about all or the specified data lifecycle
    # policies.
    #
    # To get complete information about a policy, use
    # [GetLifecyclePolicy](https://docs.aws.amazon.com/dlm/latest/APIReference/API_GetLifecyclePolicy.html).
    rest_operation get_lifecycle_policies, "GetLifecyclePolicies", ::AWS::DLM::GetLifecyclePoliciesRequest, ::AWS::DLM::GetLifecyclePoliciesResponse, "GET", "/policies",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    # Gets detailed information about the specified lifecycle policy.
    rest_operation get_lifecycle_policy, "GetLifecyclePolicy", ::AWS::DLM::GetLifecyclePolicyRequest, ::AWS::DLM::GetLifecyclePolicyResponse, "GET", "/policies/{PolicyId}", path_shape: "GetLifecyclePolicyRequest",
      errors: [InternalServerException, LimitExceededException, ResourceNotFoundException]

    # Lists the tags for the specified resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::DLM::ListTagsForResourceRequest, ::AWS::DLM::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    # Adds the specified tags to the specified resource.
    rest_operation tag_resource, "TagResource", ::AWS::DLM::TagResourceRequest, ::AWS::DLM::TagResourceResponse, "POST", "/tags/{ResourceArn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    # Removes the specified tags from the specified resource.
    rest_operation untag_resource, "UntagResource", ::AWS::DLM::UntagResourceRequest, ::AWS::DLM::UntagResourceResponse, "DELETE", "/tags/{ResourceArn}", path_shape: "UntagResourceRequest",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    # Updates the specified lifecycle policy.
    #
    # For more information about updating a policy, see [Modify lifecycle
    # 			policies](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/view-modify-delete.html#modify).
    rest_operation update_lifecycle_policy, "UpdateLifecyclePolicy", ::AWS::DLM::UpdateLifecyclePolicyRequest, ::AWS::DLM::UpdateLifecyclePolicyResponse, "PATCH", "/policies/{PolicyId}", path_shape: "UpdateLifecyclePolicyRequest",
      body: input.to_json, content_type: "application/json",
      errors: [InternalServerException, InvalidRequestException, LimitExceededException, ResourceNotFoundException]

    OPERATIONS = {
      {name: :create_lifecycle_policy, input: CreateLifecyclePolicyRequest, output: CreateLifecyclePolicyResponse, kind: :request},
      {name: :delete_lifecycle_policy, input: DeleteLifecyclePolicyRequest, output: DeleteLifecyclePolicyResponse, kind: :request},
      {name: :get_lifecycle_policies, input: GetLifecyclePoliciesRequest, output: GetLifecyclePoliciesResponse, kind: :request},
      {name: :get_lifecycle_policy, input: GetLifecyclePolicyRequest, output: GetLifecyclePolicyResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_lifecycle_policy, input: UpdateLifecyclePolicyRequest, output: UpdateLifecyclePolicyResponse, kind: :request},
    }
  end
end
