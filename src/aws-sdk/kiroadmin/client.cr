require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::KiroAdmin
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("KiroControlPlaneQDeveloperService", "q", config, sdk_id: "Kiro Admin")
    end

    private RETRYABLE_ERRORS_CREATEASSIGNMENT            = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_CREATEASSIGNMENT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEASSIGNMENT            = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_DELETEASSIGNMENT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTASSIGNMENTS             = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTASSIGNMENTS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEASSIGNMENT            = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEASSIGNMENT           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCREDITPURCHASES         = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTCREDITPURCHASES        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUSAGELIMITS             = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTUSAGELIMITS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SETUSAGELIMIT               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_SETUSAGELIMIT              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDESCRIBEGROUPS         = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDESCRIBEGROUPS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPS                  = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPS                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETPAYMENTMODELELIGIBILITY  = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_GETPAYMENTMODELELIGIBILITY = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEPROFILE               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_CREATEPROFILE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEPROFILE               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_DELETEPROFILE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTPROFILES                = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTPROFILES               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEPROFILE               = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEPROFILE              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_BATCHDESCRIBEUSERS          = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_BATCHDESCRIBEUSERS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUSERS                   = ::Set(::String){"ThrottlingException"}
    private THROTTLING_ERRORS_LISTUSERS                  = ::Set(::String){"ThrottlingException"}
    # Subscribes a user or group to a Kiro subscription tier, or adds a user
    # or group to your account's credit pool. To subscribe a user or group,
    # set `subscriptionType` to a Kiro tier. To add a user or group to the
    # credit pool, set `subscriptionType` to `CREDIT_POOL`. To create the
    # credit pool, set `assignmentType` to `CREATE_POOL` and
    # `subscriptionType` to `CREDIT_POOL`, and omit `principalId` and
    # `principalType`.
    cbor_operation create_assignment, "CreateAssignment", ::AWS::KiroAdmin::CreateAssignmentRequest, ::AWS::KiroAdmin::CreateAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEASSIGNMENT, throttling_error_codes: THROTTLING_ERRORS_CREATEASSIGNMENT}

    # Unsubscribes a user or group from Kiro, or removes them from the
    # credit pool when `subscriptionType` is `CREDIT_POOL`. Use
    # `deletionMode` to choose whether access ends now or at the end of the
    # billing period.
    cbor_operation delete_assignment, "DeleteAssignment", ::AWS::KiroAdmin::DeleteAssignmentRequest, ::AWS::KiroAdmin::DeleteAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEASSIGNMENT, throttling_error_codes: THROTTLING_ERRORS_DELETEASSIGNMENT}

    # Lists the users and groups subscribed to a Kiro tier, or the users and
    # groups in your account's credit pool.
    #
    # Set `assignmentCategory` to `SUBSCRIPTION` to list subscribed users
    # and groups across all Kiro tiers. Set it to `CREDIT_POOL` to list the
    # users and groups in the credit pool. The results are the assignments
    # you created with CreateAssignment. A group is listed once, not
    # expanded into its members.
    cbor_operation list_assignments, "ListAssignments", ::AWS::KiroAdmin::ListAssignmentsRequest, ::AWS::KiroAdmin::ListAssignmentsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTASSIGNMENTS, throttling_error_codes: THROTTLING_ERRORS_LISTASSIGNMENTS}

    # Changes the Kiro subscription tier of a user or group that already has
    # a Kiro subscription.
    cbor_operation update_assignment, "UpdateAssignment", ::AWS::KiroAdmin::UpdateAssignmentRequest, ::AWS::KiroAdmin::UpdateAssignmentResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEASSIGNMENT, throttling_error_codes: THROTTLING_ERRORS_UPDATEASSIGNMENT}

    # Lists the credit purchases for the credit pool.
    cbor_operation list_credit_purchases, "ListCreditPurchases", ::AWS::KiroAdmin::ListCreditPurchasesRequest, ::AWS::KiroAdmin::ListCreditPurchasesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCREDITPURCHASES, throttling_error_codes: THROTTLING_ERRORS_LISTCREDITPURCHASES}

    # Lists the credit usage limits set for the credit pool, its groups, and
    # its users. Each limit is the one currently in effect for its scope.
    cbor_operation list_usage_limits, "ListUsageLimits", ::AWS::KiroAdmin::ListUsageLimitsRequest, ::AWS::KiroAdmin::ListUsageLimitsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTUSAGELIMITS, throttling_error_codes: THROTTLING_ERRORS_LISTUSAGELIMITS}

    # Sets or removes a credit usage limit for the credit pool, a group, or
    # a user.
    cbor_operation set_usage_limit, "SetUsageLimit", ::AWS::KiroAdmin::SetUsageLimitRequest, ::AWS::KiroAdmin::SetUsageLimitResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SETUSAGELIMIT, throttling_error_codes: THROTTLING_ERRORS_SETUSAGELIMIT},
      idempotency_token: true

    # Returns details for up to 50 groups in the external identity provider
    # connected to your Kiro profile.
    cbor_operation batch_describe_groups, "BatchDescribeGroups", ::AWS::KiroAdmin::BatchDescribeGroupsRequest, ::AWS::KiroAdmin::BatchDescribeGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_BATCHDESCRIBEGROUPS, throttling_error_codes: THROTTLING_ERRORS_BATCHDESCRIBEGROUPS}

    # Lists the groups in the external identity provider connected to your
    # Kiro profile. Pass the ARN of your credit pool instead of the profile
    # ARN to list only the groups in the credit pool. For profiles that use
    # IAM Identity Center, use the Identity Store ListGroups operation
    # instead.
    cbor_operation list_groups, "ListGroups", ::AWS::KiroAdmin::ListGroupsRequest, ::AWS::KiroAdmin::ListGroupsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPS}

    # Returns whether your account uses, or would use, a prepaid or postpaid
    # credit pool. Also returns whether another account pays for your
    # account (for example, a member account in consolidated billing),
    # whether credit pooling is available for your account's seller of
    # record, and whether your account can add individual Kiro
    # subscriptions.
    #
    # The result always applies to the account that makes the request.
    cbor_operation get_payment_model_eligibility, "GetPaymentModelEligibility", ::AWS::KiroAdmin::GetPaymentModelEligibilityRequest, ::AWS::KiroAdmin::GetPaymentModelEligibilityResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETPAYMENTMODELELIGIBILITY, throttling_error_codes: THROTTLING_ERRORS_GETPAYMENTMODELELIGIBILITY}

    # Creates a Kiro profile, which you can then use to give the users and
    # groups of an identity source access to Kiro. Creation is asynchronous:
    # the profile status is `CREATING` until it is `ACTIVE` or
    # `CREATE_FAILED`. An account can have one profile.
    cbor_operation create_profile, "CreateProfile", ::AWS::KiroAdmin::CreateProfileRequest, ::AWS::KiroAdmin::CreateProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_CREATEPROFILE},
      idempotency_token: true

    # Deletes a Kiro profile, its subscriptions and credit pool, and, for a
    # profile that uses IAM Identity Center, the application that Kiro
    # created for it. Deletion is asynchronous: the profile status is
    # `DELETING` until the profile is removed or `DELETE_FAILED`.
    cbor_operation delete_profile, "DeleteProfile", ::AWS::KiroAdmin::DeleteProfileRequest, ::AWS::KiroAdmin::DeleteProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEPROFILE, throttling_error_codes: THROTTLING_ERRORS_DELETEPROFILE}

    # Lists one or more Kiro profiles that you have created.
    cbor_operation list_profiles, "ListProfiles", ::AWS::KiroAdmin::ListProfilesRequest, ::AWS::KiroAdmin::ListProfilesResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTPROFILES, throttling_error_codes: THROTTLING_ERRORS_LISTPROFILES}

    # Updates the name, description, code reference configuration, or
    # encryption key of a Kiro profile. The update is asynchronous: the
    # profile status is `UPDATING` until the update finishes, and then
    # `ACTIVE`.
    cbor_operation update_profile, "UpdateProfile", ::AWS::KiroAdmin::UpdateProfileRequest, ::AWS::KiroAdmin::UpdateProfileResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEPROFILE, throttling_error_codes: THROTTLING_ERRORS_UPDATEPROFILE}

    # Returns details for up to 50 users in the external identity provider
    # connected to your Kiro profile.
    cbor_operation batch_describe_users, "BatchDescribeUsers", ::AWS::KiroAdmin::BatchDescribeUsersRequest, ::AWS::KiroAdmin::BatchDescribeUsersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_BATCHDESCRIBEUSERS, throttling_error_codes: THROTTLING_ERRORS_BATCHDESCRIBEUSERS}

    # Lists the users in the external identity provider connected to your
    # Kiro profile. For profiles that use IAM Identity Center, use the
    # Identity Store ListUsers operation instead.
    cbor_operation list_users, "ListUsers", ::AWS::KiroAdmin::ListUsersRequest, ::AWS::KiroAdmin::ListUsersResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTUSERS, throttling_error_codes: THROTTLING_ERRORS_LISTUSERS}

    def list_assignments_pages(input : ListAssignmentsRequest) : ::Iterator(ListAssignmentsResponse)
      Paginators::ListAssignments.new(self, input)
    end

    define_kwargs_overload(:list_assignments_pages, ListAssignmentsRequest, ::Iterator(ListAssignmentsResponse))

    def list_assignments_each_item(input : ListAssignmentsRequest) : ::Iterator(AssignmentSummary)
      list_assignments_pages(input).flat_map do |page|
        page.assignments || ::Array(AssignmentSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_assignments_each_item, ListAssignmentsRequest, ::Iterator(AssignmentSummary))

    def list_credit_purchases_pages(input : ListCreditPurchasesRequest) : ::Iterator(ListCreditPurchasesResponse)
      Paginators::ListCreditPurchases.new(self, input)
    end

    define_kwargs_overload(:list_credit_purchases_pages, ListCreditPurchasesRequest, ::Iterator(ListCreditPurchasesResponse))

    def list_credit_purchases_each_item(input : ListCreditPurchasesRequest) : ::Iterator(CreditPurchase)
      list_credit_purchases_pages(input).flat_map do |page|
        page.credit_purchases || ::Array(CreditPurchase?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_credit_purchases_each_item, ListCreditPurchasesRequest, ::Iterator(CreditPurchase))

    def list_usage_limits_pages(input : ListUsageLimitsRequest) : ::Iterator(ListUsageLimitsResponse)
      Paginators::ListUsageLimits.new(self, input)
    end

    define_kwargs_overload(:list_usage_limits_pages, ListUsageLimitsRequest, ::Iterator(ListUsageLimitsResponse))

    def list_usage_limits_each_item(input : ListUsageLimitsRequest) : ::Iterator(UsageLimitSummary)
      list_usage_limits_pages(input).flat_map do |page|
        page.usage_limits || ::Array(UsageLimitSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_usage_limits_each_item, ListUsageLimitsRequest, ::Iterator(UsageLimitSummary))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(Group)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(Group))

    def list_profiles_pages(input : ListProfilesRequest) : ::Iterator(ListProfilesResponse)
      Paginators::ListProfiles.new(self, input)
    end

    define_kwargs_overload(:list_profiles_pages, ListProfilesRequest, ::Iterator(ListProfilesResponse))

    def list_profiles_each_item(input : ListProfilesRequest) : ::Iterator(Profile)
      list_profiles_pages(input).flat_map do |page|
        page.profiles || ::Array(Profile?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_profiles_each_item, ListProfilesRequest, ::Iterator(Profile))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(User)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(User))

    # Waits until the account's Kiro profile is ACTIVE. An account has at
    # most one Kiro profile, so the waiter checks the status of the profile
    # that ListProfiles returns. The waiter fails if the profile is
    # CREATE_FAILED, UPDATE_FAILED, DELETING, or DELETE_FAILED. While
    # ListProfiles returns no profile, the waiter keeps polling until it
    # times out.
    def wait_until_profile_active(input : ListProfilesRequest, max_attempts : ::Int32 = ::Int32::MAX, *, max_wait : ::Time::Span) : ListProfilesResponse
      AWS::Waiters.poll(
        waiter_name: "ProfileActive",
        max_attempts: max_attempts,
        max_wait: max_wait,
        min_delay: 2.seconds,
        max_delay: 120.seconds,
      ) do
        __output : ListProfilesResponse? = nil
        __error_code : ::String? = nil
        __error_ex : ::AWS::ServiceError? = nil
        __succeeded = false
        begin
          __output = list_profiles(input)
          __succeeded = true
        rescue ex : ::AWS::Waiters::WaiterFailed
          raise ex
        rescue ex : ::AWS::ServiceError
          __error_code = ex.aws_error_code || ex.class.name.split("::").last
          __error_ex = ex
        end

        __matched_state : ::String? = nil
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.profiles).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && !__arr.empty? && __arr.all? { |__v| !__v.nil? && __v.to_s == "ACTIVE" }))))
          __matched_state = "success"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.profiles).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "CREATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.profiles).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "UPDATE_FAILED" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.profiles).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETING" }))))
          __matched_state = "failure"
        end
        if __matched_state.nil? && ((__succeeded && (__o = __output) && (((__arr = __o.try(&.profiles).try(&.map { |__el| __el.try(&.status) })); !__arr.nil? && __arr.any? { |__v| !__v.nil? && __v.to_s == "DELETE_FAILED" }))))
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
      end.as(ListProfilesResponse)
    end

    define_kwargs_overload_for_waiter(:wait_until_profile_active, ListProfilesRequest, ListProfilesResponse)
    OPERATIONS = {
      {name: :create_assignment, input: CreateAssignmentRequest, output: CreateAssignmentResponse, kind: :request},
      {name: :delete_assignment, input: DeleteAssignmentRequest, output: DeleteAssignmentResponse, kind: :request},
      {name: :list_assignments, input: ListAssignmentsRequest, output: ListAssignmentsResponse, kind: :request},
      {name: :update_assignment, input: UpdateAssignmentRequest, output: UpdateAssignmentResponse, kind: :request},
      {name: :list_credit_purchases, input: ListCreditPurchasesRequest, output: ListCreditPurchasesResponse, kind: :request},
      {name: :list_usage_limits, input: ListUsageLimitsRequest, output: ListUsageLimitsResponse, kind: :request},
      {name: :set_usage_limit, input: SetUsageLimitRequest, output: SetUsageLimitResponse, kind: :request},
      {name: :batch_describe_groups, input: BatchDescribeGroupsRequest, output: BatchDescribeGroupsResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :get_payment_model_eligibility, input: GetPaymentModelEligibilityRequest, output: GetPaymentModelEligibilityResponse, kind: :request},
      {name: :create_profile, input: CreateProfileRequest, output: CreateProfileResponse, kind: :request},
      {name: :delete_profile, input: DeleteProfileRequest, output: DeleteProfileResponse, kind: :request},
      {name: :list_profiles, input: ListProfilesRequest, output: ListProfilesResponse, kind: :request},
      {name: :update_profile, input: UpdateProfileRequest, output: UpdateProfileResponse, kind: :request},
      {name: :batch_describe_users, input: BatchDescribeUsersRequest, output: BatchDescribeUsersResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
    }
  end
end
