require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::DirectoryServiceData
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("ds-data", config, sdk_id: "Directory Service Data")
    end

    private RETRYABLE_ERRORS_ADDGROUPMEMBER       = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ADDGROUPMEMBER      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEGROUP          = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEGROUP         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEUSER           = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEUSER          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEGROUP          = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEGROUP         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEUSER           = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEUSER          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEGROUP        = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEGROUP       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DESCRIBEUSER         = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DESCRIBEUSER        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DISABLEUSER          = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DISABLEUSER         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPMEMBERS     = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPMEMBERS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPS           = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPS          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTGROUPSFORMEMBER  = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTGROUPSFORMEMBER = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTUSERS            = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTUSERS           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_REMOVEGROUPMEMBER    = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_REMOVEGROUPMEMBER   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHGROUPS         = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHGROUPS        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SEARCHUSERS          = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SEARCHUSERS         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEGROUP          = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEGROUP         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATEUSER           = ::Set(::String){"DirectoryUnavailableException", "InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATEUSER          = ::Set(::String){"ThrottlingException"}
    # Adds an existing user, group, or computer as a group member.
    rest_operation add_group_member, "AddGroupMember", ::AWS::DirectoryServiceData::AddGroupMemberRequest, ::AWS::DirectoryServiceData::AddGroupMemberResponse, "POST", "/GroupMemberships/AddGroupMember",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ADDGROUPMEMBER, throttling_error_codes: THROTTLING_ERRORS_ADDGROUPMEMBER},
      idempotency_token: true

    # Creates a new group.
    rest_operation create_group, "CreateGroup", ::AWS::DirectoryServiceData::CreateGroupRequest, ::AWS::DirectoryServiceData::CreateGroupResponse, "POST", "/Groups/CreateGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEGROUP, throttling_error_codes: THROTTLING_ERRORS_CREATEGROUP},
      idempotency_token: true

    # Creates a new user.
    rest_operation create_user, "CreateUser", ::AWS::DirectoryServiceData::CreateUserRequest, ::AWS::DirectoryServiceData::CreateUserResponse, "POST", "/Users/CreateUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEUSER, throttling_error_codes: THROTTLING_ERRORS_CREATEUSER},
      idempotency_token: true

    # Deletes a group.
    rest_operation delete_group, "DeleteGroup", ::AWS::DirectoryServiceData::DeleteGroupRequest, ::AWS::DirectoryServiceData::DeleteGroupResponse, "POST", "/Groups/DeleteGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEGROUP, throttling_error_codes: THROTTLING_ERRORS_DELETEGROUP},
      idempotency_token: true

    # Deletes a user.
    rest_operation delete_user, "DeleteUser", ::AWS::DirectoryServiceData::DeleteUserRequest, ::AWS::DirectoryServiceData::DeleteUserResponse, "POST", "/Users/DeleteUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEUSER, throttling_error_codes: THROTTLING_ERRORS_DELETEUSER},
      idempotency_token: true

    # Returns information about a specific group.
    rest_operation describe_group, "DescribeGroup", ::AWS::DirectoryServiceData::DescribeGroupRequest, ::AWS::DirectoryServiceData::DescribeGroupResponse, "POST", "/Groups/DescribeGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEGROUP, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEGROUP}

    # Returns information about a specific user.
    rest_operation describe_user, "DescribeUser", ::AWS::DirectoryServiceData::DescribeUserRequest, ::AWS::DirectoryServiceData::DescribeUserResponse, "POST", "/Users/DescribeUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_DESCRIBEUSER, throttling_error_codes: THROTTLING_ERRORS_DESCRIBEUSER}

    # Deactivates an active user account. For information about how to
    # enable an inactive user account, see
    # [ResetUserPassword](https://docs.aws.amazon.com/directoryservice/latest/devguide/API_ResetUserPassword.html)
    # in the *Directory Service API Reference*.
    rest_operation disable_user, "DisableUser", ::AWS::DirectoryServiceData::DisableUserRequest, ::AWS::DirectoryServiceData::DisableUserResponse, "POST", "/Users/DisableUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DISABLEUSER, throttling_error_codes: THROTTLING_ERRORS_DISABLEUSER},
      idempotency_token: true

    # Returns member information for the specified group.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `ListGroupMembers.NextToken` member contains a token that you pass in
    # the next call to `ListGroupMembers`. This retrieves the next set of
    # items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation list_group_members, "ListGroupMembers", ::AWS::DirectoryServiceData::ListGroupMembersRequest, ::AWS::DirectoryServiceData::ListGroupMembersResponse, "POST", "/GroupMemberships/ListGroupMembers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPMEMBERS, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPMEMBERS}

    # Returns group information for the specified directory.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `ListGroups.NextToken` member contains a token that you pass in the
    # next call to `ListGroups`. This retrieves the next set of items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation list_groups, "ListGroups", ::AWS::DirectoryServiceData::ListGroupsRequest, ::AWS::DirectoryServiceData::ListGroupsResponse, "POST", "/Groups/ListGroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPS, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPS}

    # Returns group information for the specified member.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `ListGroupsForMember.NextToken` member contains a token that you pass
    # in the next call to `ListGroupsForMember`. This retrieves the next set
    # of items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation list_groups_for_member, "ListGroupsForMember", ::AWS::DirectoryServiceData::ListGroupsForMemberRequest, ::AWS::DirectoryServiceData::ListGroupsForMemberResponse, "POST", "/GroupMemberships/ListGroupsForMember",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTGROUPSFORMEMBER, throttling_error_codes: THROTTLING_ERRORS_LISTGROUPSFORMEMBER}

    # Returns user information for the specified directory.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `ListUsers.NextToken` member contains a token that you pass in the
    # next call to `ListUsers`. This retrieves the next set of items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation list_users, "ListUsers", ::AWS::DirectoryServiceData::ListUsersRequest, ::AWS::DirectoryServiceData::ListUsersResponse, "POST", "/Users/ListUsers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTUSERS, throttling_error_codes: THROTTLING_ERRORS_LISTUSERS}

    # Removes a member from a group.
    rest_operation remove_group_member, "RemoveGroupMember", ::AWS::DirectoryServiceData::RemoveGroupMemberRequest, ::AWS::DirectoryServiceData::RemoveGroupMemberResponse, "POST", "/GroupMemberships/RemoveGroupMember",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_REMOVEGROUPMEMBER, throttling_error_codes: THROTTLING_ERRORS_REMOVEGROUPMEMBER},
      idempotency_token: true

    # Searches the specified directory for a group. You can find groups that
    # match the `SearchString` parameter with the value of their attributes
    # included in the `SearchString` parameter.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `SearchGroups.NextToken` member contains a token that you pass in the
    # next call to `SearchGroups`. This retrieves the next set of items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation search_groups, "SearchGroups", ::AWS::DirectoryServiceData::SearchGroupsRequest, ::AWS::DirectoryServiceData::SearchGroupsResponse, "POST", "/Groups/SearchGroups",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHGROUPS, throttling_error_codes: THROTTLING_ERRORS_SEARCHGROUPS}

    # Searches the specified directory for a user. You can find users that
    # match the `SearchString` parameter with the value of their attributes
    # included in the `SearchString` parameter.
    #
    # This operation supports pagination with the use of the `NextToken`
    # request and response parameters. If more results are available, the
    # `SearchUsers.NextToken` member contains a token that you pass in the
    # next call to `SearchUsers`. This retrieves the next set of items.
    #
    # You can also specify a maximum number of return results with the
    # `MaxResults` parameter.
    rest_operation search_users, "SearchUsers", ::AWS::DirectoryServiceData::SearchUsersRequest, ::AWS::DirectoryServiceData::SearchUsersResponse, "POST", "/Users/SearchUsers",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, DirectoryUnavailableException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_SEARCHUSERS, throttling_error_codes: THROTTLING_ERRORS_SEARCHUSERS}

    # Updates group information.
    rest_operation update_group, "UpdateGroup", ::AWS::DirectoryServiceData::UpdateGroupRequest, ::AWS::DirectoryServiceData::UpdateGroupResponse, "POST", "/Groups/UpdateGroup",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEGROUP, throttling_error_codes: THROTTLING_ERRORS_UPDATEGROUP},
      idempotency_token: true

    # Updates user information.
    rest_operation update_user, "UpdateUser", ::AWS::DirectoryServiceData::UpdateUserRequest, ::AWS::DirectoryServiceData::UpdateUserResponse, "POST", "/Users/UpdateUser",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, DirectoryUnavailableException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATEUSER, throttling_error_codes: THROTTLING_ERRORS_UPDATEUSER},
      idempotency_token: true

    def list_group_members_pages(input : ListGroupMembersRequest) : ::Iterator(ListGroupMembersResponse)
      Paginators::ListGroupMembers.new(self, input)
    end

    define_kwargs_overload(:list_group_members_pages, ListGroupMembersRequest, ::Iterator(ListGroupMembersResponse))

    def list_group_members_each_item(input : ListGroupMembersRequest) : ::Iterator(Member)
      list_group_members_pages(input).flat_map do |page|
        page.members || ::Array(Member?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_group_members_each_item, ListGroupMembersRequest, ::Iterator(Member))

    def list_groups_pages(input : ListGroupsRequest) : ::Iterator(ListGroupsResponse)
      Paginators::ListGroups.new(self, input)
    end

    define_kwargs_overload(:list_groups_pages, ListGroupsRequest, ::Iterator(ListGroupsResponse))

    def list_groups_each_item(input : ListGroupsRequest) : ::Iterator(GroupSummary)
      list_groups_pages(input).flat_map do |page|
        page.groups || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_each_item, ListGroupsRequest, ::Iterator(GroupSummary))

    def list_groups_for_member_pages(input : ListGroupsForMemberRequest) : ::Iterator(ListGroupsForMemberResponse)
      Paginators::ListGroupsForMember.new(self, input)
    end

    define_kwargs_overload(:list_groups_for_member_pages, ListGroupsForMemberRequest, ::Iterator(ListGroupsForMemberResponse))

    def list_groups_for_member_each_item(input : ListGroupsForMemberRequest) : ::Iterator(GroupSummary)
      list_groups_for_member_pages(input).flat_map do |page|
        page.groups || ::Array(GroupSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_groups_for_member_each_item, ListGroupsForMemberRequest, ::Iterator(GroupSummary))

    def list_users_pages(input : ListUsersRequest) : ::Iterator(ListUsersResponse)
      Paginators::ListUsers.new(self, input)
    end

    define_kwargs_overload(:list_users_pages, ListUsersRequest, ::Iterator(ListUsersResponse))

    def list_users_each_item(input : ListUsersRequest) : ::Iterator(UserSummary)
      list_users_pages(input).flat_map do |page|
        page.users || ::Array(UserSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_users_each_item, ListUsersRequest, ::Iterator(UserSummary))

    def search_groups_pages(input : SearchGroupsRequest) : ::Iterator(SearchGroupsResponse)
      Paginators::SearchGroups.new(self, input)
    end

    define_kwargs_overload(:search_groups_pages, SearchGroupsRequest, ::Iterator(SearchGroupsResponse))

    def search_groups_each_item(input : SearchGroupsRequest) : ::Iterator(Group)
      search_groups_pages(input).flat_map do |page|
        page.groups || ::Array(Group?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_groups_each_item, SearchGroupsRequest, ::Iterator(Group))

    def search_users_pages(input : SearchUsersRequest) : ::Iterator(SearchUsersResponse)
      Paginators::SearchUsers.new(self, input)
    end

    define_kwargs_overload(:search_users_pages, SearchUsersRequest, ::Iterator(SearchUsersResponse))

    def search_users_each_item(input : SearchUsersRequest) : ::Iterator(User)
      search_users_pages(input).flat_map do |page|
        page.users || ::Array(User?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_users_each_item, SearchUsersRequest, ::Iterator(User))
    OPERATIONS = {
      {name: :add_group_member, input: AddGroupMemberRequest, output: AddGroupMemberResponse, kind: :request},
      {name: :create_group, input: CreateGroupRequest, output: CreateGroupResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_group, input: DeleteGroupRequest, output: DeleteGroupResponse, kind: :request},
      {name: :delete_user, input: DeleteUserRequest, output: DeleteUserResponse, kind: :request},
      {name: :describe_group, input: DescribeGroupRequest, output: DescribeGroupResponse, kind: :request},
      {name: :describe_user, input: DescribeUserRequest, output: DescribeUserResponse, kind: :request},
      {name: :disable_user, input: DisableUserRequest, output: DisableUserResponse, kind: :request},
      {name: :list_group_members, input: ListGroupMembersRequest, output: ListGroupMembersResponse, kind: :request},
      {name: :list_groups, input: ListGroupsRequest, output: ListGroupsResponse, kind: :request},
      {name: :list_groups_for_member, input: ListGroupsForMemberRequest, output: ListGroupsForMemberResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :remove_group_member, input: RemoveGroupMemberRequest, output: RemoveGroupMemberResponse, kind: :request},
      {name: :search_groups, input: SearchGroupsRequest, output: SearchGroupsResponse, kind: :request},
      {name: :search_users, input: SearchUsersRequest, output: SearchUsersResponse, kind: :request},
      {name: :update_group, input: UpdateGroupRequest, output: UpdateGroupResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
    }
  end
end
