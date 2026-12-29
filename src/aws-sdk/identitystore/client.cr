require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::IdentityStore
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSIdentityStore", "identitystore", "1.1", config, sdk_id: "identitystore")
    end

    private RETRYABLE_ERRORS_CREATEGROUPMEMBERSHIP          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGROUPMEMBERSHIP         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEGROUPMEMBERSHIP        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEGROUPMEMBERSHIP       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGROUPMEMBERSHIP          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGROUPMEMBERSHIP         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPMEMBERSHIPS           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPMEMBERSHIPS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGROUPMEMBERSHIPID           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGROUPMEMBERSHIPID          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ISMEMBERINGROUPS               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ISMEMBERINGROUPS              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPMEMBERSHIPSFORMEMBER  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPMEMBERSHIPSFORMEMBER = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGROUP                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGROUP                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEGROUP                  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEGROUP                 = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGROUP                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEGROUP                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGROUP                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGROUP                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPS                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPS                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETGROUPID                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETGROUPID                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEIDENTITYSTORE          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEIDENTITYSTORE         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEIDENTITYSTORE            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEIDENTITYSTORE           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTIDENTITYSTORES             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTIDENTITYSTORES            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEUSER                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEUSER                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEUSER                   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEUSER                  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEUSER                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEUSER                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEUSER                     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEUSER                    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUSERS                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTUSERS                     = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETUSERID                      = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETUSERID                     = ::Set(::String){"ThrottlingException"}
    # Creates a relationship between a member and a group. The following
    # identifiers must be specified: `GroupId`, `IdentityStoreId`, and
    # `MemberId`.
    json_operation create_group_membership, "CreateGroupMembership", ::AWS::IdentityStore::CreateGroupMembershipRequest, ::AWS::IdentityStore::CreateGroupMembershipResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGROUPMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_CREATEGROUPMEMBERSHIP}

    # Retrieves membership metadata and attributes from `MembershipId` in an
    # identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation describe_group_membership, "DescribeGroupMembership", ::AWS::IdentityStore::DescribeGroupMembershipRequest, ::AWS::IdentityStore::DescribeGroupMembershipResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGROUPMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEGROUPMEMBERSHIP}

    # Delete a membership within a group given `MembershipId`.
    json_operation delete_group_membership, "DeleteGroupMembership", ::AWS::IdentityStore::DeleteGroupMembershipRequest, ::AWS::IdentityStore::DeleteGroupMembershipResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGROUPMEMBERSHIP, throttling_error_codes: THROTTLING_ERRORS_DELETEGROUPMEMBERSHIP}

    # For the specified group in the specified identity store, returns the
    # list of all `GroupMembership` objects and returns results in paginated
    # form.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation list_group_memberships, "ListGroupMemberships", ::AWS::IdentityStore::ListGroupMembershipsRequest, ::AWS::IdentityStore::ListGroupMembershipsResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPMEMBERSHIPS, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPMEMBERSHIPS}

    # Retrieves the `MembershipId` in an identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation get_group_membership_id, "GetGroupMembershipId", ::AWS::IdentityStore::GetGroupMembershipIdRequest, ::AWS::IdentityStore::GetGroupMembershipIdResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGROUPMEMBERSHIPID, throttling_error_codes: THROTTLING_ERRORS_GETGROUPMEMBERSHIPID}

    # Checks the user's membership in all requested groups and returns if
    # the member exists in all queried groups.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation is_member_in_groups, "IsMemberInGroups", ::AWS::IdentityStore::IsMemberInGroupsRequest, ::AWS::IdentityStore::IsMemberInGroupsResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ISMEMBERINGROUPS, throttling_error_codes: THROTTLING_ERRORS_ISMEMBERINGROUPS}

    # For the specified member in the specified identity store, returns the
    # list of all `GroupMembership` objects and returns results in paginated
    # form.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation list_group_memberships_for_member, "ListGroupMembershipsForMember", ::AWS::IdentityStore::ListGroupMembershipsForMemberRequest, ::AWS::IdentityStore::ListGroupMembershipsForMemberResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPMEMBERSHIPSFORMEMBER, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPMEMBERSHIPSFORMEMBER}

    # Creates a group within the specified identity store.
    json_operation create_group, "CreateGroup", ::AWS::IdentityStore::CreateGroupRequest, ::AWS::IdentityStore::CreateGroupResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATEGROUP}

    # Retrieves the group metadata and attributes from `GroupId` in an
    # identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation describe_group, "DescribeGroup", ::AWS::IdentityStore::DescribeGroupRequest, ::AWS::IdentityStore::DescribeGroupResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGROUP, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEGROUP}

    # Updates the specified group metadata and attributes in the specified
    # identity store.
    json_operation update_group, "UpdateGroup", ::AWS::IdentityStore::UpdateGroupRequest, ::AWS::IdentityStore::UpdateGroupResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATEGROUP}

    # Delete a group within an identity store given `GroupId`.
    json_operation delete_group, "DeleteGroup", ::AWS::IdentityStore::DeleteGroupRequest, ::AWS::IdentityStore::DeleteGroupResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETEGROUP}

    # Lists all groups in the identity store. Returns a paginated list of
    # complete `Group` objects. Filtering for a `Group` by the `DisplayName`
    # attribute is deprecated. Instead, use the `GetGroupId` API action.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation list_groups, "ListGroups", ::AWS::IdentityStore::ListGroupsRequest, ::AWS::IdentityStore::ListGroupsResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPS}

    # Retrieves `GroupId` in an identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation get_group_id, "GetGroupId", ::AWS::IdentityStore::GetGroupIdRequest, ::AWS::IdentityStore::GetGroupIdResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETGROUPID, throttling_error_codes: THROTTLING_ERRORS_GETGROUPID}

    # Retrieves details about the specified identity store, including its
    # Amazon Resource Name (ARN) and network configuration.
    json_operation describe_identity_store, "DescribeIdentityStore", ::AWS::IdentityStore::DescribeIdentityStoreRequest, ::AWS::IdentityStore::DescribeIdentityStoreResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEIDENTITYSTORE, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEIDENTITYSTORE}

    # Updates the configuration of the specified identity store, including
    # its network configuration.
    json_operation update_identity_store, "UpdateIdentityStore", ::AWS::IdentityStore::UpdateIdentityStoreRequest, ::AWS::IdentityStore::UpdateIdentityStoreResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEIDENTITYSTORE, throttling_error_codes: THROTTLING_ERRORS_UPDATEIDENTITYSTORE}

    # Lists the identity stores that you have access to. This operation
    # returns only the identity store ID and Amazon Resource Name (ARN) of
    # each identity store. To obtain additional information about an
    # identity store, call `DescribeIdentityStore`.
    #
    # This operation returns results in paginated form. Use the `NextToken`
    # parameter to retrieve additional pages of results.
    json_operation list_identity_stores, "ListIdentityStores", ::AWS::IdentityStore::ListIdentityStoresRequest, ::AWS::IdentityStore::ListIdentityStoresResponse,
      errors: [ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTIDENTITYSTORES, throttling_error_codes: THROTTLING_ERRORS_LISTIDENTITYSTORES}

    # Creates a user within the specified identity store.
    json_operation create_user, "CreateUser", ::AWS::IdentityStore::CreateUserRequest, ::AWS::IdentityStore::CreateUserResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEUSER, throttling_error_codes: THROTTLING_ERRORS_CREATEUSER}

    # Retrieves the user metadata and attributes from the `UserId` in an
    # identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation describe_user, "DescribeUser", ::AWS::IdentityStore::DescribeUserRequest, ::AWS::IdentityStore::DescribeUserResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEUSER, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEUSER}

    # Updates the specified user metadata and attributes in the specified
    # identity store.
    json_operation update_user, "UpdateUser", ::AWS::IdentityStore::UpdateUserRequest, ::AWS::IdentityStore::UpdateUserResponse,
      errors: [ConflictException, ResourceNotFoundException, ServiceQuotaExceededException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEUSER, throttling_error_codes: THROTTLING_ERRORS_UPDATEUSER}

    # Deletes a user within an identity store given `UserId`.
    json_operation delete_user, "DeleteUser", ::AWS::IdentityStore::DeleteUserRequest, ::AWS::IdentityStore::DeleteUserResponse,
      errors: [ConflictException, ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEUSER, throttling_error_codes: THROTTLING_ERRORS_DELETEUSER}

    # Lists all users in the identity store. Returns a paginated list of
    # complete `User` objects. Filtering for a `User` by the `UserName`
    # attribute is deprecated. Instead, use the `GetUserId` API action.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation list_users, "ListUsers", ::AWS::IdentityStore::ListUsersRequest, ::AWS::IdentityStore::ListUsersResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTUSERS, throttling_error_codes: THROTTLING_ERRORS_LISTUSERS}

    # Retrieves the `UserId` in an identity store.
    #
    # **Note:**
    #
    # If you have access to a member account, you can use this API operation
    # from the member account. For more information, see [Limiting access to
    # the identity store from member
    # accounts](https://docs.aws.amazon.com/singlesignon/latest/userguide/manage-your-accounts.html#limiting-access-from-member-accounts)
    # in the *IAM Identity Center User Guide*.
    json_operation get_user_id, "GetUserId", ::AWS::IdentityStore::GetUserIdRequest, ::AWS::IdentityStore::GetUserIdResponse,
      errors: [ResourceNotFoundException, ValidationException, AccessDeniedException, InternalServerException, ThrottlingException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETUSERID, throttling_error_codes: THROTTLING_ERRORS_GETUSERID}

    def list_group_memberships_pages(input : ListGroupMembershipsRequest) : ::Iterator(ListGroupMembershipsResponse)
      Paginators::ListGroupMemberships.new(self, input)
    end

    define_kwargs_overload(:list_group_memberships_pages, ListGroupMembershipsRequest, ::Iterator(ListGroupMembershipsResponse))

    def list_group_memberships_each_item(input : ListGroupMembershipsRequest) : ::Iterator(GroupMembership)
      list_group_memberships_pages(input).flat_map do |page|
        page.group_memberships || ::Array(GroupMembership?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_memberships_each_item, ListGroupMembershipsRequest, ::Iterator(GroupMembership))

    def list_group_memberships_for_member_pages(input : ListGroupMembershipsForMemberRequest) : ::Iterator(ListGroupMembershipsForMemberResponse)
      Paginators::ListGroupMembershipsForMember.new(self, input)
    end

    define_kwargs_overload(:list_group_memberships_for_member_pages, ListGroupMembershipsForMemberRequest, ::Iterator(ListGroupMembershipsForMemberResponse))

    def list_group_memberships_for_member_each_item(input : ListGroupMembershipsForMemberRequest) : ::Iterator(GroupMembership)
      list_group_memberships_for_member_pages(input).flat_map do |page|
        page.group_memberships || ::Array(GroupMembership?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_memberships_for_member_each_item, ListGroupMembershipsForMemberRequest, ::Iterator(GroupMembership))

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

    def list_identity_stores_pages(input : ListIdentityStoresRequest) : ::Iterator(ListIdentityStoresResponse)
      Paginators::ListIdentityStores.new(self, input)
    end

    define_kwargs_overload(:list_identity_stores_pages, ListIdentityStoresRequest, ::Iterator(ListIdentityStoresResponse))

    def list_identity_stores_each_item(input : ListIdentityStoresRequest) : ::Iterator(IdentityStore)
      list_identity_stores_pages(input).flat_map do |page|
        page.identity_stores || ::Array(IdentityStore?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_identity_stores_each_item, ListIdentityStoresRequest, ::Iterator(IdentityStore))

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
    OPERATIONS = {
      {name: :create_group_membership, input: CreateGroupMembershipRequest, output: CreateGroupMembershipResponse, kind: :request},
      {name: :describe_group_membership, input: DescribeGroupMembershipRequest, output: DescribeGroupMembershipResponse, kind: :request},
      {name: :delete_group_membership, input: DeleteGroupMembershipRequest, output: DeleteGroupMembershipResponse, kind: :request},
      {name: :list_group_memberships, input: ListGroupMembershipsRequest, output: ListGroupMembershipsResponse, kind: :request},
      {name: :get_group_membership_id, input: GetGroupMembershipIdRequest, output: GetGroupMembershipIdResponse, kind: :request},
      {name: :is_member_in_groups, input: IsMemberInGroupsRequest, output: IsMemberInGroupsResponse, kind: :request},
      {name: :list_group_memberships_for_member, input: ListGroupMembershipsForMemberRequest, output: ListGroupMembershipsForMemberResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :describe_group, input: DescribeGroupRequest, output: DescribeGroupResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :get_group_id, input: GetGroupIdRequest, output: GetGroupIdResponse, kind: :request},
      {name: :describe_identity_store, input: DescribeIdentityStoreRequest, output: DescribeIdentityStoreResponse, kind: :request},
      {name: :update_identity_store, input: UpdateIdentityStoreRequest, output: UpdateIdentityStoreResponse, kind: :request},
      {name: :list_identity_stores, input: ListIdentityStoresRequest, output: ListIdentityStoresResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :get_user_id, input: GetUserIdRequest, output: GetUserIdResponse, kind: :request},
    }
  end
end
