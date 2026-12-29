require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Chime
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("chime", config, sdk_id: "Chime")
    end

    # Associates a phone number with the specified Amazon Chime user.
    rest_operation associate_phone_number_with_user, "AssociatePhoneNumberWithUser", ::AWS::Chime::AssociatePhoneNumberWithUserRequest, ::AWS::Chime::AssociatePhoneNumberWithUserResponse, "POST", "/accounts/{AccountId}/users/{UserId}?operation=associate-phone-number", path_shape: "AssociatePhoneNumberWithUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Associates the specified sign-in delegate groups with the specified
    # Amazon Chime account.
    rest_operation associate_signin_delegate_groups_with_account, "AssociateSigninDelegateGroupsWithAccount", ::AWS::Chime::AssociateSigninDelegateGroupsWithAccountRequest, ::AWS::Chime::AssociateSigninDelegateGroupsWithAccountResponse, "POST", "/accounts/{AccountId}?operation=associate-signin-delegate-groups", path_shape: "AssociateSigninDelegateGroupsWithAccountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Adds up to 50 members to a chat room in an Amazon Chime Enterprise
    # account. Members can be users or bots. The member role designates
    # whether the member is a chat room administrator or a general chat room
    # member.
    rest_operation batch_create_room_membership, "BatchCreateRoomMembership", ::AWS::Chime::BatchCreateRoomMembershipRequest, ::AWS::Chime::BatchCreateRoomMembershipResponse, "POST", "/accounts/{AccountId}/rooms/{RoomId}/memberships?operation=batch-create", path_shape: "BatchCreateRoomMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Moves phone numbers into the **Deletion queue**. Phone numbers must be
    # disassociated from any users or Amazon Chime Voice Connectors before
    # they can be deleted.
    #
    # Phone numbers remain in the **Deletion queue** for 7 days before they
    # are deleted permanently.
    rest_operation batch_delete_phone_number, "BatchDeletePhoneNumber", ::AWS::Chime::BatchDeletePhoneNumberRequest, ::AWS::Chime::BatchDeletePhoneNumberResponse, "POST", "/phone-numbers?operation=batch-delete",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Suspends up to 50 users from a `Team` or `EnterpriseLWA` Amazon Chime
    # account. For more information about different account types, see
    # [Managing Your Amazon Chime
    # Accounts](https://docs.aws.amazon.com/chime/latest/ag/manage-chime-account.html)
    # in the *Amazon Chime Administration Guide*.
    #
    # Users suspended from a `Team` account are disassociated from the
    # account,but they can continue to use Amazon Chime as free users. To
    # remove the suspension from suspended `Team` account users, invite them
    # to the `Team` account again. You can use the InviteUsers action to do
    # so.
    #
    # Users suspended from an `EnterpriseLWA` account are immediately signed
    # out of Amazon Chime and can no longer sign in. To remove the
    # suspension from suspended `EnterpriseLWA` account users, use the
    # BatchUnsuspendUser action.
    #
    # To sign out users without suspending them, use the LogoutUser action.
    rest_operation batch_suspend_user, "BatchSuspendUser", ::AWS::Chime::BatchSuspendUserRequest, ::AWS::Chime::BatchSuspendUserResponse, "POST", "/accounts/{AccountId}/users?operation=suspend", path_shape: "BatchSuspendUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes the suspension from up to 50 previously suspended users for
    # the specified Amazon Chime `EnterpriseLWA` account. Only users on
    # `EnterpriseLWA` accounts can be unsuspended using this action. For
    # more information about different account types, see [Managing Your
    # Amazon Chime
    # Accounts](https://docs.aws.amazon.com/chime/latest/ag/manage-chime-account.html)
    # in the account types, in the *Amazon Chime Administration Guide*.
    #
    # Previously suspended users who are unsuspended using this action are
    # returned to `Registered` status. Users who are not previously
    # suspended are ignored.
    rest_operation batch_unsuspend_user, "BatchUnsuspendUser", ::AWS::Chime::BatchUnsuspendUserRequest, ::AWS::Chime::BatchUnsuspendUserResponse, "POST", "/accounts/{AccountId}/users?operation=unsuspend", path_shape: "BatchUnsuspendUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates phone number product types or calling names. You can update
    # one attribute at a time for each `UpdatePhoneNumberRequestItem`. For
    # example, you can update the product type or the calling name.
    #
    # For toll-free numbers, you cannot use the Amazon Chime Business
    # Calling product type. For numbers outside the U.S., you must use the
    # Amazon Chime SIP Media Application Dial-In product type.
    #
    # Updates to outbound calling names can take up to 72 hours to complete.
    # Pending updates to outbound calling names must be complete before you
    # can request another update.
    rest_operation batch_update_phone_number, "BatchUpdatePhoneNumber", ::AWS::Chime::BatchUpdatePhoneNumberRequest, ::AWS::Chime::BatchUpdatePhoneNumberResponse, "POST", "/phone-numbers?operation=batch-update",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates user details within the UpdateUserRequestItem object for up to
    # 20 users for the specified Amazon Chime account. Currently, only
    # `LicenseType` updates are supported for this action.
    rest_operation batch_update_user, "BatchUpdateUser", ::AWS::Chime::BatchUpdateUserRequest, ::AWS::Chime::BatchUpdateUserResponse, "POST", "/accounts/{AccountId}/users", path_shape: "BatchUpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates an Amazon Chime account under the administrator's AWS account.
    # Only `Team` account types are currently supported for this action. For
    # more information about different account types, see [Managing Your
    # Amazon Chime
    # Accounts](https://docs.aws.amazon.com/chime/latest/ag/manage-chime-account.html)
    # in the *Amazon Chime Administration Guide*.
    rest_operation create_account, "CreateAccount", ::AWS::Chime::CreateAccountRequest, ::AWS::Chime::CreateAccountResponse, "POST", "/accounts",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates a bot for an Amazon Chime Enterprise account.
    rest_operation create_bot, "CreateBot", ::AWS::Chime::CreateBotRequest, ::AWS::Chime::CreateBotResponse, "POST", "/accounts/{AccountId}/bots", path_shape: "CreateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Uses the join token and call metadata in a meeting request (From
    # number, To number, and so forth) to initiate an outbound call to a
    # public switched telephone network (PSTN) and join them into a Chime
    # meeting. Also ensures that the From number belongs to the customer.
    #
    # To play welcome audio or implement an interactive voice response
    # (IVR), use the `CreateSipMediaApplicationCall` action with the
    # corresponding SIP media application ID.
    #
    # **Important:**
    #
    # **This API is not available in a dedicated namespace.**
    rest_operation create_meeting_dial_out, "CreateMeetingDialOut", ::AWS::Chime::CreateMeetingDialOutRequest, ::AWS::Chime::CreateMeetingDialOutResponse, "POST", "/meetings/{MeetingId}/dial-outs", path_shape: "CreateMeetingDialOutRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates an order for phone numbers to be provisioned. For toll-free
    # numbers, you cannot use the Amazon Chime Business Calling product
    # type. For numbers outside the U.S., you must use the Amazon Chime SIP
    # Media Application Dial-In product type.
    rest_operation create_phone_number_order, "CreatePhoneNumberOrder", ::AWS::Chime::CreatePhoneNumberOrderRequest, ::AWS::Chime::CreatePhoneNumberOrderResponse, "POST", "/phone-number-orders",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a chat room for the specified Amazon Chime Enterprise account.
    rest_operation create_room, "CreateRoom", ::AWS::Chime::CreateRoomRequest, ::AWS::Chime::CreateRoomResponse, "POST", "/accounts/{AccountId}/rooms", path_shape: "CreateRoomRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true},
      idempotency_token: true

    # Adds a member to a chat room in an Amazon Chime Enterprise account. A
    # member can be either a user or a bot. The member role designates
    # whether the member is a chat room administrator or a general chat room
    # member.
    rest_operation create_room_membership, "CreateRoomMembership", ::AWS::Chime::CreateRoomMembershipRequest, ::AWS::Chime::CreateRoomMembershipResponse, "POST", "/accounts/{AccountId}/rooms/{RoomId}/memberships", path_shape: "CreateRoomMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Creates a user under the specified Amazon Chime account.
    rest_operation create_user, "CreateUser", ::AWS::Chime::CreateUserRequest, ::AWS::Chime::CreateUserResponse, "POST", "/accounts/{AccountId}/users?operation=create", path_shape: "CreateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Deletes the specified Amazon Chime account. You must suspend all users
    # before deleting `Team` account. You can use the BatchSuspendUser
    # action to dodo.
    #
    # For `EnterpriseLWA` and `EnterpriseAD` accounts, you must release the
    # claimed domains for your Amazon Chime account before deletion. As soon
    # as you release the domain, all users under that account are suspended.
    #
    # Deleted accounts appear in your `Disabled` accounts list for 90 days.
    # To restore deleted account from your `Disabled` accounts list, you
    # must contact AWS Support.
    #
    # After 90 days, deleted accounts are permanently removed from your
    # `Disabled` accounts list.
    rest_operation delete_account, "DeleteAccount", ::AWS::Chime::DeleteAccountRequest, ::AWS::Chime::DeleteAccountResponse, "DELETE", "/accounts/{AccountId}", path_shape: "DeleteAccountRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException, UnprocessableEntityException]

    # Deletes the events configuration that allows a bot to receive outgoing
    # events.
    rest_operation delete_events_configuration, "DeleteEventsConfiguration", ::AWS::Chime::DeleteEventsConfigurationRequest, nil, "DELETE", "/accounts/{AccountId}/bots/{BotId}/events-configuration", return_type: Nil, path_shape: "DeleteEventsConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException]

    # Moves the specified phone number into the **Deletion queue**. A phone
    # number must be disassociated from any users or Amazon Chime Voice
    # Connectors before it can be deleted.
    #
    # Deleted phone numbers remain in the **Deletion queue** for 7 days
    # before they are deleted permanently.
    rest_operation delete_phone_number, "DeletePhoneNumber", ::AWS::Chime::DeletePhoneNumberRequest, nil, "DELETE", "/phone-numbers/{PhoneNumberId}", return_type: Nil, path_shape: "DeletePhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Deletes a chat room in an Amazon Chime Enterprise account.
    rest_operation delete_room, "DeleteRoom", ::AWS::Chime::DeleteRoomRequest, nil, "DELETE", "/accounts/{AccountId}/rooms/{RoomId}", return_type: Nil, path_shape: "DeleteRoomRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Removes a member from a chat room in an Amazon Chime Enterprise
    # account.
    rest_operation delete_room_membership, "DeleteRoomMembership", ::AWS::Chime::DeleteRoomMembershipRequest, nil, "DELETE", "/accounts/{AccountId}/rooms/{RoomId}/memberships/{MemberId}", return_type: Nil, path_shape: "DeleteRoomMembershipRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Disassociates the primary provisioned phone number from the specified
    # Amazon Chime user.
    rest_operation disassociate_phone_number_from_user, "DisassociatePhoneNumberFromUser", ::AWS::Chime::DisassociatePhoneNumberFromUserRequest, ::AWS::Chime::DisassociatePhoneNumberFromUserResponse, "POST", "/accounts/{AccountId}/users/{UserId}?operation=disassociate-phone-number", path_shape: "DisassociatePhoneNumberFromUserRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Disassociates the specified sign-in delegate groups from the specified
    # Amazon Chime account.
    rest_operation disassociate_signin_delegate_groups_from_account, "DisassociateSigninDelegateGroupsFromAccount", ::AWS::Chime::DisassociateSigninDelegateGroupsFromAccountRequest, ::AWS::Chime::DisassociateSigninDelegateGroupsFromAccountResponse, "POST", "/accounts/{AccountId}?operation=disassociate-signin-delegate-groups", path_shape: "DisassociateSigninDelegateGroupsFromAccountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified Amazon Chime account, such as
    # account type and supported licenses.
    rest_operation get_account, "GetAccount", ::AWS::Chime::GetAccountRequest, ::AWS::Chime::GetAccountResponse, "GET", "/accounts/{AccountId}", path_shape: "GetAccountRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves account settings for the specified Amazon Chime account ID,
    # such as remote control and dialout settings. For more information
    # about these settings, see [Use the Policies
    # Page](https://docs.aws.amazon.com/chime/latest/ag/policies.html) in
    # the *Amazon Chime Administration Guide*.
    rest_operation get_account_settings, "GetAccountSettings", ::AWS::Chime::GetAccountSettingsRequest, ::AWS::Chime::GetAccountSettingsResponse, "GET", "/accounts/{AccountId}/settings", path_shape: "GetAccountSettingsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified bot, such as bot email address,
    # bot type, status, and display name.
    rest_operation get_bot, "GetBot", ::AWS::Chime::GetBotRequest, ::AWS::Chime::GetBotResponse, "GET", "/accounts/{AccountId}/bots/{BotId}", path_shape: "GetBotRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets details for an events configuration that allows a bot to receive
    # outgoing events, such as an HTTPS endpoint or Lambda function ARN.
    rest_operation get_events_configuration, "GetEventsConfiguration", ::AWS::Chime::GetEventsConfigurationRequest, ::AWS::Chime::GetEventsConfigurationResponse, "GET", "/accounts/{AccountId}/bots/{BotId}/events-configuration", path_shape: "GetEventsConfigurationRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves global settings for the administrator's AWS account, such as
    # Amazon Chime Business Calling and Amazon Chime Voice Connector
    # settings.
    rest_operation get_global_settings, "GetGlobalSettings", nil, ::AWS::Chime::GetGlobalSettingsResponse, "GET", "/settings",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves details for the specified phone number ID, such as
    # associations, capabilities, and product type.
    rest_operation get_phone_number, "GetPhoneNumber", ::AWS::Chime::GetPhoneNumberRequest, ::AWS::Chime::GetPhoneNumberResponse, "GET", "/phone-numbers/{PhoneNumberId}", path_shape: "GetPhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves details for the specified phone number order, such as the
    # order creation timestamp, phone numbers in E.164 format, product type,
    # and order status.
    rest_operation get_phone_number_order, "GetPhoneNumberOrder", ::AWS::Chime::GetPhoneNumberOrderRequest, ::AWS::Chime::GetPhoneNumberOrderResponse, "GET", "/phone-number-orders/{PhoneNumberOrderId}", path_shape: "GetPhoneNumberOrderRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves the phone number settings for the administrator's AWS
    # account, such as the default outbound calling name.
    rest_operation get_phone_number_settings, "GetPhoneNumberSettings", nil, ::AWS::Chime::GetPhoneNumberSettingsResponse, "GET", "/settings/phone-number",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Gets the retention settings for the specified Amazon Chime Enterprise
    # account. For more information about retention settings, see [Managing
    # Chat Retention
    # Policies](https://docs.aws.amazon.com/chime/latest/ag/chat-retention.html)
    # in the *Amazon Chime Administration Guide*.
    rest_operation get_retention_settings, "GetRetentionSettings", ::AWS::Chime::GetRetentionSettingsRequest, ::AWS::Chime::GetRetentionSettingsResponse, "GET", "/accounts/{AccountId}/retention-settings", path_shape: "GetRetentionSettingsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Retrieves room details, such as the room name, for a room in an Amazon
    # Chime Enterprise account.
    rest_operation get_room, "GetRoom", ::AWS::Chime::GetRoomRequest, ::AWS::Chime::GetRoomResponse, "GET", "/accounts/{AccountId}/rooms/{RoomId}", path_shape: "GetRoomRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves details for the specified user ID, such as primary email
    # address, license type,and personal meeting PIN.
    #
    # To retrieve user details with an email address instead of a user ID,
    # use the ListUsers action, and then filter by email address.
    rest_operation get_user, "GetUser", ::AWS::Chime::GetUserRequest, ::AWS::Chime::GetUserResponse, "GET", "/accounts/{AccountId}/users/{UserId}", path_shape: "GetUserRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Retrieves settings for the specified user ID, such as any associated
    # phone number settings.
    rest_operation get_user_settings, "GetUserSettings", ::AWS::Chime::GetUserSettingsRequest, ::AWS::Chime::GetUserSettingsResponse, "GET", "/accounts/{AccountId}/users/{UserId}/settings", path_shape: "GetUserSettingsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Sends email to a maximum of 50 users, inviting them to the specified
    # Amazon Chime `Team` account. Only `Team` account types are currently
    # supported for this action.
    rest_operation invite_users, "InviteUsers", ::AWS::Chime::InviteUsersRequest, ::AWS::Chime::InviteUsersResponse, "POST", "/accounts/{AccountId}/users?operation=add", path_shape: "InviteUsersRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the Amazon Chime accounts under the administrator's AWS account.
    # You can filter accounts by account name prefix. To find out which
    # Amazon Chime account a user belongs to, you can filter by the user's
    # email address, which returns one account result.
    rest_operation list_accounts, "ListAccounts", ::AWS::Chime::ListAccountsRequest, ::AWS::Chime::ListAccountsResponse, "GET", "/accounts",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the bots associated with the administrator's Amazon Chime
    # Enterprise account ID.
    rest_operation list_bots, "ListBots", ::AWS::Chime::ListBotsRequest, ::AWS::Chime::ListBotsResponse, "GET", "/accounts/{AccountId}/bots", path_shape: "ListBotsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the phone number orders for the administrator's Amazon Chime
    # account.
    rest_operation list_phone_number_orders, "ListPhoneNumberOrders", ::AWS::Chime::ListPhoneNumberOrdersRequest, ::AWS::Chime::ListPhoneNumberOrdersResponse, "GET", "/phone-number-orders",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the phone numbers for the specified Amazon Chime account, Amazon
    # Chime user, Amazon Chime Voice Connector, or Amazon Chime Voice
    # Connector group.
    rest_operation list_phone_numbers, "ListPhoneNumbers", ::AWS::Chime::ListPhoneNumbersRequest, ::AWS::Chime::ListPhoneNumbersResponse, "GET", "/phone-numbers",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the membership details for the specified room in an Amazon Chime
    # Enterprise account, such as the members' IDs, email addresses, and
    # names.
    rest_operation list_room_memberships, "ListRoomMemberships", ::AWS::Chime::ListRoomMembershipsRequest, ::AWS::Chime::ListRoomMembershipsResponse, "GET", "/accounts/{AccountId}/rooms/{RoomId}/memberships", path_shape: "ListRoomMembershipsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists the room details for the specified Amazon Chime Enterprise
    # account. Optionally, filter the results by a member ID (user ID or bot
    # ID) to see a list of rooms that the member belongs to.
    rest_operation list_rooms, "ListRooms", ::AWS::Chime::ListRoomsRequest, ::AWS::Chime::ListRoomsResponse, "GET", "/accounts/{AccountId}/rooms", path_shape: "ListRoomsRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Lists supported phone number countries.
    rest_operation list_supported_phone_number_countries, "ListSupportedPhoneNumberCountries", ::AWS::Chime::ListSupportedPhoneNumberCountriesRequest, ::AWS::Chime::ListSupportedPhoneNumberCountriesResponse, "GET", "/phone-number-countries",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Lists the users that belong to the specified Amazon Chime account. You
    # can specify an email address to list only the user that the email
    # address belongs to.
    rest_operation list_users, "ListUsers", ::AWS::Chime::ListUsersRequest, ::AWS::Chime::ListUsersResponse, "GET", "/accounts/{AccountId}/users", path_shape: "ListUsersRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Logs out the specified user from all of the devices they are currently
    # logged into.
    rest_operation logout_user, "LogoutUser", ::AWS::Chime::LogoutUserRequest, ::AWS::Chime::LogoutUserResponse, "POST", "/accounts/{AccountId}/users/{UserId}?operation=logout", path_shape: "LogoutUserRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Creates an events configuration that allows a bot to receive outgoing
    # events sent by Amazon Chime. Choose either an HTTPS endpoint or a
    # Lambda function ARN. For more information, see Bot.
    rest_operation put_events_configuration, "PutEventsConfiguration", ::AWS::Chime::PutEventsConfigurationRequest, ::AWS::Chime::PutEventsConfigurationResponse, "PUT", "/accounts/{AccountId}/bots/{BotId}/events-configuration", path_shape: "PutEventsConfigurationRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Puts retention settings for the specified Amazon Chime Enterprise
    # account. We recommend using AWS CloudTrail to monitor usage of this
    # API for your account. For more information, see [Logging Amazon Chime
    # API Calls with AWS
    # CloudTrail](https://docs.aws.amazon.com/chime/latest/ag/cloudtrail.html)
    # in the *Amazon Chime Administration Guide*.
    #
    # To turn off existing retention settings, remove the number of days
    # from the corresponding **RetentionDays** field in the
    # **RetentionSettings** object. For more information about retention
    # settings, see [Managing Chat Retention
    # Policies](https://docs.aws.amazon.com/chime/latest/ag/chat-retention.html)
    # in the *Amazon Chime Administration Guide*.
    rest_operation put_retention_settings, "PutRetentionSettings", ::AWS::Chime::PutRetentionSettingsRequest, ::AWS::Chime::PutRetentionSettingsResponse, "PUT", "/accounts/{AccountId}/retention-settings", path_shape: "PutRetentionSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Redacts the specified message from the specified Amazon Chime
    # conversation.
    rest_operation redact_conversation_message, "RedactConversationMessage", ::AWS::Chime::RedactConversationMessageRequest, ::AWS::Chime::RedactConversationMessageResponse, "POST", "/accounts/{AccountId}/conversations/{ConversationId}/messages/{MessageId}?operation=redact", path_shape: "RedactConversationMessageRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Redacts the specified message from the specified Amazon Chime channel.
    rest_operation redact_room_message, "RedactRoomMessage", ::AWS::Chime::RedactRoomMessageRequest, ::AWS::Chime::RedactRoomMessageResponse, "POST", "/accounts/{AccountId}/rooms/{RoomId}/messages/{MessageId}?operation=redact", path_shape: "RedactRoomMessageRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Regenerates the security token for a bot.
    rest_operation regenerate_security_token, "RegenerateSecurityToken", ::AWS::Chime::RegenerateSecurityTokenRequest, ::AWS::Chime::RegenerateSecurityTokenResponse, "POST", "/accounts/{AccountId}/bots/{BotId}?operation=regenerate-security-token", path_shape: "RegenerateSecurityTokenRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Resets the personal meeting PIN for the specified user on an Amazon
    # Chime account. Returns the User object with the updated personal
    # meeting PIN.
    rest_operation reset_personal_pin, "ResetPersonalPIN", ::AWS::Chime::ResetPersonalPINRequest, ::AWS::Chime::ResetPersonalPINResponse, "POST", "/accounts/{AccountId}/users/{UserId}?operation=reset-personal-pin", path_shape: "ResetPersonalPINRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Moves a phone number from the **Deletion queue** back into the phone
    # number **Inventory**.
    rest_operation restore_phone_number, "RestorePhoneNumber", ::AWS::Chime::RestorePhoneNumberRequest, ::AWS::Chime::RestorePhoneNumberResponse, "POST", "/phone-numbers/{PhoneNumberId}?operation=restore", path_shape: "RestorePhoneNumberRequest",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ResourceLimitExceededException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Searches for phone numbers that can be ordered. For US numbers,
    # provide at least one of the following search filters: `AreaCode`,
    # `City`, `State`, or `TollFreePrefix`. If you provide `City`, you must
    # also provide `State`. Numbers outside the US only support the
    # `PhoneNumberType` filter, which you must use.
    rest_operation search_available_phone_numbers, "SearchAvailablePhoneNumbers", ::AWS::Chime::SearchAvailablePhoneNumbersRequest, ::AWS::Chime::SearchAvailablePhoneNumbersResponse, "GET", "/search?type=phone-numbers",
      errors: [AccessDeniedException, BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates account details for the specified Amazon Chime account.
    # Currently, only account name and default license updates are supported
    # for this action.
    rest_operation update_account, "UpdateAccount", ::AWS::Chime::UpdateAccountRequest, ::AWS::Chime::UpdateAccountResponse, "POST", "/accounts/{AccountId}", path_shape: "UpdateAccountRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the settings for the specified Amazon Chime account. You can
    # update settings for remote control of shared screens, or for the
    # dial-out option. For more information about these settings, see [Use
    # the Policies
    # Page](https://docs.aws.amazon.com/chime/latest/ag/policies.html) in
    # the *Amazon Chime Administration Guide*.
    rest_operation update_account_settings, "UpdateAccountSettings", ::AWS::Chime::UpdateAccountSettingsRequest, ::AWS::Chime::UpdateAccountSettingsResponse, "PUT", "/accounts/{AccountId}/settings", path_shape: "UpdateAccountSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates the status of the specified bot, such as starting or stopping
    # the bot from running in your Amazon Chime Enterprise account.
    rest_operation update_bot, "UpdateBot", ::AWS::Chime::UpdateBotRequest, ::AWS::Chime::UpdateBotResponse, "POST", "/accounts/{AccountId}/bots/{BotId}", path_shape: "UpdateBotRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates global settings for the administrator's AWS account, such as
    # Amazon Chime Business Calling and Amazon Chime Voice Connector
    # settings.
    rest_operation update_global_settings, "UpdateGlobalSettings", ::AWS::Chime::UpdateGlobalSettingsRequest, nil, "PUT", "/settings", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates phone number details, such as product type or calling name,
    # for the specified phone number ID. You can update one phone number
    # detail at a time. For example, you can update either the product type
    # or the calling name in one action.
    #
    # For toll-free numbers, you cannot use the Amazon Chime Business
    # Calling product type. For numbers outside the U.S., you must use the
    # Amazon Chime SIP Media Application Dial-In product type.
    #
    # Updates to outbound calling names can take 72 hours to complete.
    # Pending updates to outbound calling names must be complete before you
    # can request another update.
    rest_operation update_phone_number, "UpdatePhoneNumber", ::AWS::Chime::UpdatePhoneNumberRequest, ::AWS::Chime::UpdatePhoneNumberResponse, "POST", "/phone-numbers/{PhoneNumberId}", path_shape: "UpdatePhoneNumberRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ConflictException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the phone number settings for the administrator's AWS account,
    # such as the default outbound calling name. You can update the default
    # outbound calling name once every seven days. Outbound calling names
    # can take up to 72 hours to update.
    rest_operation update_phone_number_settings, "UpdatePhoneNumberSettings", ::AWS::Chime::UpdatePhoneNumberSettingsRequest, nil, "PUT", "/settings/phone-number", return_type: Nil,
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    # Updates room details, such as the room name, for a room in an Amazon
    # Chime Enterprise account.
    rest_operation update_room, "UpdateRoom", ::AWS::Chime::UpdateRoomRequest, ::AWS::Chime::UpdateRoomResponse, "POST", "/accounts/{AccountId}/rooms/{RoomId}", path_shape: "UpdateRoomRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates room membership details, such as the member role, for a room
    # in an Amazon Chime Enterprise account. The member role designates
    # whether the member is a chat room administrator or a general chat room
    # member. The member role can be updated only for user IDs.
    rest_operation update_room_membership, "UpdateRoomMembership", ::AWS::Chime::UpdateRoomMembershipRequest, ::AWS::Chime::UpdateRoomMembershipResponse, "POST", "/accounts/{AccountId}/rooms/{RoomId}/memberships/{MemberId}", path_shape: "UpdateRoomMembershipRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates user details for a specified user ID. Currently, only
    # `LicenseType` updates are supported for this action.
    rest_operation update_user, "UpdateUser", ::AWS::Chime::UpdateUserRequest, ::AWS::Chime::UpdateUserResponse, "POST", "/accounts/{AccountId}/users/{UserId}", path_shape: "UpdateUserRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException],
      traits: {response_contains_sensitive: true}

    # Updates the settings for the specified user, such as phone number
    # settings.
    rest_operation update_user_settings, "UpdateUserSettings", ::AWS::Chime::UpdateUserSettingsRequest, nil, "PUT", "/accounts/{AccountId}/users/{UserId}/settings", return_type: Nil, path_shape: "UpdateUserSettingsRequest",
      body: input.to_json, content_type: "application/json",
      errors: [BadRequestException, ForbiddenException, NotFoundException, ServiceFailureException, ServiceUnavailableException, ThrottledClientException, UnauthorizedClientException]

    def list_accounts_pages(input : ListAccountsRequest) : ::Iterator(ListAccountsResponse)
      Paginators::ListAccounts.new(self, input)
    end

    define_kwargs_overload(:list_accounts_pages, ListAccountsRequest, ::Iterator(ListAccountsResponse))

    def list_accounts_each_item(input : ListAccountsRequest) : ::Iterator(Account)
      list_accounts_pages(input).flat_map do |page|
        page.accounts || ::Array(Account?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accounts_each_item, ListAccountsRequest, ::Iterator(Account))

    def list_bots_pages(input : ListBotsRequest) : ::Iterator(ListBotsResponse)
      Paginators::ListBots.new(self, input)
    end

    define_kwargs_overload(:list_bots_pages, ListBotsRequest, ::Iterator(ListBotsResponse))

    def list_bots_each_item(input : ListBotsRequest) : ::Iterator(Bot)
      list_bots_pages(input).flat_map do |page|
        page.bots || ::Array(Bot?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_bots_each_item, ListBotsRequest, ::Iterator(Bot))

    def list_phone_number_orders_pages(input : ListPhoneNumberOrdersRequest) : ::Iterator(ListPhoneNumberOrdersResponse)
      Paginators::ListPhoneNumberOrders.new(self, input)
    end

    define_kwargs_overload(:list_phone_number_orders_pages, ListPhoneNumberOrdersRequest, ::Iterator(ListPhoneNumberOrdersResponse))

    def list_phone_number_orders_each_item(input : ListPhoneNumberOrdersRequest) : ::Iterator(PhoneNumberOrder)
      list_phone_number_orders_pages(input).flat_map do |page|
        page.phone_number_orders || ::Array(PhoneNumberOrder?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_number_orders_each_item, ListPhoneNumberOrdersRequest, ::Iterator(PhoneNumberOrder))

    def list_phone_numbers_pages(input : ListPhoneNumbersRequest) : ::Iterator(ListPhoneNumbersResponse)
      Paginators::ListPhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:list_phone_numbers_pages, ListPhoneNumbersRequest, ::Iterator(ListPhoneNumbersResponse))

    def list_phone_numbers_each_item(input : ListPhoneNumbersRequest) : ::Iterator(PhoneNumber)
      list_phone_numbers_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(PhoneNumber?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_numbers_each_item, ListPhoneNumbersRequest, ::Iterator(PhoneNumber))

    def list_room_memberships_pages(input : ListRoomMembershipsRequest) : ::Iterator(ListRoomMembershipsResponse)
      Paginators::ListRoomMemberships.new(self, input)
    end

    define_kwargs_overload(:list_room_memberships_pages, ListRoomMembershipsRequest, ::Iterator(ListRoomMembershipsResponse))

    def list_room_memberships_each_item(input : ListRoomMembershipsRequest) : ::Iterator(RoomMembership)
      list_room_memberships_pages(input).flat_map do |page|
        page.room_memberships || ::Array(RoomMembership?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_room_memberships_each_item, ListRoomMembershipsRequest, ::Iterator(RoomMembership))

    def list_rooms_pages(input : ListRoomsRequest) : ::Iterator(ListRoomsResponse)
      Paginators::ListRooms.new(self, input)
    end

    define_kwargs_overload(:list_rooms_pages, ListRoomsRequest, ::Iterator(ListRoomsResponse))

    def list_rooms_each_item(input : ListRoomsRequest) : ::Iterator(Room)
      list_rooms_pages(input).flat_map do |page|
        page.rooms || ::Array(Room?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rooms_each_item, ListRoomsRequest, ::Iterator(Room))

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

    def search_available_phone_numbers_pages(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(SearchAvailablePhoneNumbersResponse)
      Paginators::SearchAvailablePhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:search_available_phone_numbers_pages, SearchAvailablePhoneNumbersRequest, ::Iterator(SearchAvailablePhoneNumbersResponse))

    def search_available_phone_numbers_each_item(input : SearchAvailablePhoneNumbersRequest) : ::Iterator(::String)
      search_available_phone_numbers_pages(input).flat_map do |page|
        page.e164_phone_numbers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_available_phone_numbers_each_item, SearchAvailablePhoneNumbersRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :associate_phone_number_with_user, input: AssociatePhoneNumberWithUserRequest, output: AssociatePhoneNumberWithUserResponse, kind: :request},
      {name: :associate_signin_delegate_groups_with_account, input: AssociateSigninDelegateGroupsWithAccountRequest, output: AssociateSigninDelegateGroupsWithAccountResponse, kind: :request},
      {name: :batch_create_room_membership, input: BatchCreateRoomMembershipRequest, output: BatchCreateRoomMembershipResponse, kind: :request},
      {name: :batch_delete_phone_number, input: BatchDeletePhoneNumberRequest, output: BatchDeletePhoneNumberResponse, kind: :request},
      {name: :batch_suspend_user, input: BatchSuspendUserRequest, output: BatchSuspendUserResponse, kind: :request},
      {name: :batch_unsuspend_user, input: BatchUnsuspendUserRequest, output: BatchUnsuspendUserResponse, kind: :request},
      {name: :batch_update_phone_number, input: BatchUpdatePhoneNumberRequest, output: BatchUpdatePhoneNumberResponse, kind: :request},
      {name: :batch_update_user, input: BatchUpdateUserRequest, output: BatchUpdateUserResponse, kind: :request},
      {name: :create_account, input: CreateAccountRequest, output: CreateAccountResponse, kind: :request},
      {name: :create_bot, input: CreateBotRequest, output: CreateBotResponse, kind: :request},
      {name: :create_meeting_dial_out, input: CreateMeetingDialOutRequest, output: CreateMeetingDialOutResponse, kind: :request},
      {name: :create_phone_number_order, input: CreatePhoneNumberOrderRequest, output: CreatePhoneNumberOrderResponse, kind: :request},
      {name: :create_room, input: CreateRoomRequest, output: CreateRoomResponse, kind: :request},
      {name: :create_room_membership, input: CreateRoomMembershipRequest, output: CreateRoomMembershipResponse, kind: :request},
      {name: :create_user, input: CreateUserRequest, output: CreateUserResponse, kind: :request},
      {name: :delete_account, input: DeleteAccountRequest, output: DeleteAccountResponse, kind: :request},
      {name: :delete_events_configuration, input: DeleteEventsConfigurationRequest, output: Nil, kind: :request},
      {name: :delete_phone_number, input: DeletePhoneNumberRequest, output: Nil, kind: :request},
      {name: :delete_room, input: DeleteRoomRequest, output: Nil, kind: :request},
      {name: :delete_room_membership, input: DeleteRoomMembershipRequest, output: Nil, kind: :request},
      {name: :disassociate_phone_number_from_user, input: DisassociatePhoneNumberFromUserRequest, output: DisassociatePhoneNumberFromUserResponse, kind: :request},
      {name: :disassociate_signin_delegate_groups_from_account, input: DisassociateSigninDelegateGroupsFromAccountRequest, output: DisassociateSigninDelegateGroupsFromAccountResponse, kind: :request},
      {name: :get_account, input: GetAccountRequest, output: GetAccountResponse, kind: :request},
      {name: :get_account_settings, input: GetAccountSettingsRequest, output: GetAccountSettingsResponse, kind: :request},
      {name: :get_bot, input: GetBotRequest, output: GetBotResponse, kind: :request},
      {name: :get_events_configuration, input: GetEventsConfigurationRequest, output: GetEventsConfigurationResponse, kind: :request},
      {name: :get_global_settings, input: ::Nil, output: GetGlobalSettingsResponse, kind: :unit_input},
      {name: :get_phone_number, input: GetPhoneNumberRequest, output: GetPhoneNumberResponse, kind: :request},
      {name: :get_phone_number_order, input: GetPhoneNumberOrderRequest, output: GetPhoneNumberOrderResponse, kind: :request},
      {name: :get_phone_number_settings, input: ::Nil, output: GetPhoneNumberSettingsResponse, kind: :unit_input},
      {name: :get_retention_settings, input: GetRetentionSettingsRequest, output: GetRetentionSettingsResponse, kind: :request},
      {name: :get_room, input: GetRoomRequest, output: GetRoomResponse, kind: :request},
      {name: :get_user, input: GetUserRequest, output: GetUserResponse, kind: :request},
      {name: :get_user_settings, input: GetUserSettingsRequest, output: GetUserSettingsResponse, kind: :request},
      {name: :invite_users, input: InviteUsersRequest, output: InviteUsersResponse, kind: :request},
      {name: :list_accounts, input: ListAccountsRequest, output: ListAccountsResponse, kind: :request},
      {name: :list_bots, input: ListBotsRequest, output: ListBotsResponse, kind: :request},
      {name: :list_phone_number_orders, input: ListPhoneNumberOrdersRequest, output: ListPhoneNumberOrdersResponse, kind: :request},
      {name: :list_phone_numbers, input: ListPhoneNumbersRequest, output: ListPhoneNumbersResponse, kind: :request},
      {name: :list_room_memberships, input: ListRoomMembershipsRequest, output: ListRoomMembershipsResponse, kind: :request},
      {name: :list_rooms, input: ListRoomsRequest, output: ListRoomsResponse, kind: :request},
      {name: :list_supported_phone_number_countries, input: ListSupportedPhoneNumberCountriesRequest, output: ListSupportedPhoneNumberCountriesResponse, kind: :request},
      {name: :list_users, input: ListUsersRequest, output: ListUsersResponse, kind: :request},
      {name: :logout_user, input: LogoutUserRequest, output: LogoutUserResponse, kind: :request},
      {name: :put_events_configuration, input: PutEventsConfigurationRequest, output: PutEventsConfigurationResponse, kind: :request},
      {name: :put_retention_settings, input: PutRetentionSettingsRequest, output: PutRetentionSettingsResponse, kind: :request},
      {name: :redact_conversation_message, input: RedactConversationMessageRequest, output: RedactConversationMessageResponse, kind: :request},
      {name: :redact_room_message, input: RedactRoomMessageRequest, output: RedactRoomMessageResponse, kind: :request},
      {name: :regenerate_security_token, input: RegenerateSecurityTokenRequest, output: RegenerateSecurityTokenResponse, kind: :request},
      {name: :reset_personal_pin, input: ResetPersonalPINRequest, output: ResetPersonalPINResponse, kind: :request},
      {name: :restore_phone_number, input: RestorePhoneNumberRequest, output: RestorePhoneNumberResponse, kind: :request},
      {name: :search_available_phone_numbers, input: SearchAvailablePhoneNumbersRequest, output: SearchAvailablePhoneNumbersResponse, kind: :request},
      {name: :update_account, input: UpdateAccountRequest, output: UpdateAccountResponse, kind: :request},
      {name: :update_account_settings, input: UpdateAccountSettingsRequest, output: UpdateAccountSettingsResponse, kind: :request},
      {name: :update_bot, input: UpdateBotRequest, output: UpdateBotResponse, kind: :request},
      {name: :update_global_settings, input: UpdateGlobalSettingsRequest, output: Nil, kind: :request},
      {name: :update_phone_number, input: UpdatePhoneNumberRequest, output: UpdatePhoneNumberResponse, kind: :request},
      {name: :update_phone_number_settings, input: UpdatePhoneNumberSettingsRequest, output: Nil, kind: :request},
      {name: :update_room, input: UpdateRoomRequest, output: UpdateRoomResponse, kind: :request},
      {name: :update_room_membership, input: UpdateRoomMembershipRequest, output: UpdateRoomMembershipResponse, kind: :request},
      {name: :update_user, input: UpdateUserRequest, output: UpdateUserResponse, kind: :request},
      {name: :update_user_settings, input: UpdateUserSettingsRequest, output: Nil, kind: :request},
    }
  end
end
