require "../core/clients/query"
require "../core/codecs/http_field"
require "../core/codecs/query"
require "../core/codecs/xml_cursor"
require "../core/errors"
require "./service_error"

module AWS::SNS
  class Client
    include QueryClient

    def initialize(config = Config.default)
      super("sns", "2010-03-31", config, sdk_id: "SNS")
    end

    # Adds a statement to a topic's access control policy, granting access
    # for the specified Amazon Web Services accounts to the specified
    # actions.
    #
    # **Note:**
    #
    # To remove the ability to change topic permissions, you must deny
    # permissions to the `AddPermission`, `RemovePermission`, and
    # `SetTopicAttributes` actions in your IAM policy.
    query_operation add_permission, "AddPermission", ::AWS::SNS::AddPermissionRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Accepts a phone number and indicates whether the phone holder has
    # opted out of receiving SMS messages from your Amazon Web Services
    # account. You cannot send SMS messages to a number that is opted out.
    #
    # To resume sending messages, you can opt in the number by using the
    # `OptInPhoneNumber` action.
    query_operation check_if_phone_number_is_opted_out, "CheckIfPhoneNumberIsOptedOut", ::AWS::SNS::CheckIfPhoneNumberIsOptedOutRequest, ::AWS::SNS::CheckIfPhoneNumberIsOptedOutResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}]

    # Verifies an endpoint owner's intent to receive messages by validating
    # the token sent to the endpoint by an earlier `Subscribe` action. If
    # the token is valid, the action creates a new subscription and returns
    # its Amazon Resource Name (ARN). This call requires an AWS signature
    # only when the `AuthenticateOnUnsubscribe` flag is set to "true".
    query_operation confirm_subscription, "ConfirmSubscription", ::AWS::SNS::ConfirmSubscriptionRequest, ::AWS::SNS::ConfirmSubscriptionResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {FilterPolicyLimitExceededException, "FilterPolicyLimitExceeded", "FilterPolicyLimitExceededException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}, {ReplayLimitExceededException, "ReplayLimitExceeded", "ReplayLimitExceededException"}, {SubscriptionLimitExceededException, "SubscriptionLimitExceeded", "SubscriptionLimitExceededException"}]

    # Creates a platform application object for one of the supported push
    # notification services, such as APNS and GCM (Firebase Cloud
    # Messaging), to which devices and mobile apps may register. You must
    # specify `PlatformPrincipal` and `PlatformCredential` attributes when
    # using the `CreatePlatformApplication` action.
    #
    # `PlatformPrincipal` and `PlatformCredential` are received from the
    # notification service.
    #
    # - For ADM, `PlatformPrincipal` is `client id` and `PlatformCredential`
    #   is `client secret`.
    # - For APNS and `APNS_SANDBOX` using certificate credentials,
    #   `PlatformPrincipal` is `SSL certificate` and `PlatformCredential` is
    #   `private key`.
    # - For APNS and `APNS_SANDBOX` using token credentials,
    #   `PlatformPrincipal` is `signing key ID` and `PlatformCredential` is
    #   `signing key`.
    # - For Baidu, `PlatformPrincipal` is `API key` and `PlatformCredential`
    #   is `secret key`.
    # - For GCM (Firebase Cloud Messaging) using key credentials, there is
    #   no `PlatformPrincipal`. The `PlatformCredential` is `API key`.
    # - For GCM (Firebase Cloud Messaging) using token credentials, there is
    #   no `PlatformPrincipal`. The `PlatformCredential` is a JSON formatted
    #   private key file. When using the Amazon Web Services CLI or Amazon
    #   Web Services SDKs, the file must be in string format and special
    #   characters must be ignored. To format the file correctly, Amazon SNS
    #   recommends using the following command: `SERVICE_JSON=$(jq @json
    # - For MPNS, `PlatformPrincipal` is `TLS certificate` and
    #   `PlatformCredential` is `private key`.
    # - For WNS, `PlatformPrincipal` is `Package Security Identifier` and
    #   `PlatformCredential` is `secret key`.
    #
    # You can use the returned `PlatformApplicationArn` as an attribute for
    # the `CreatePlatformEndpoint` action.
    query_operation create_platform_application, "CreatePlatformApplication", ::AWS::SNS::CreatePlatformApplicationRequest, ::AWS::SNS::CreatePlatformApplicationResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Creates an endpoint for a device and mobile app on one of the
    # supported push notification services, such as GCM (Firebase Cloud
    # Messaging) and APNS. `CreatePlatformEndpoint` requires the
    # `PlatformApplicationArn` that is returned from
    # `CreatePlatformApplication`. You can use the returned `EndpointArn` to
    # send a message to a mobile app or by the `Subscribe` action for
    # subscription to a topic. The `CreatePlatformEndpoint` action is
    # idempotent, so if the requester already owns an endpoint with the same
    # device token and attributes, that endpoint's ARN is returned without
    # creating a new endpoint. For more information, see [Using Amazon SNS
    # Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    #
    # When using `CreatePlatformEndpoint` with Baidu, two attributes must be
    # provided: ChannelId and UserId. The token field must also contain the
    # ChannelId. For more information, see [Creating an Amazon SNS Endpoint
    # for
    # Baidu](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePushBaiduEndpoint.html).
    query_operation create_platform_endpoint, "CreatePlatformEndpoint", ::AWS::SNS::CreatePlatformEndpointRequest, ::AWS::SNS::CreateEndpointResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Adds a destination phone number to an Amazon Web Services account in
    # the SMS sandbox and sends a one-time password (OTP) to that phone
    # number.
    #
    # When you start using Amazon SNS to send SMS messages, your Amazon Web
    # Services account is in the *SMS sandbox*. The SMS sandbox provides a
    # safe environment for you to try Amazon SNS features without risking
    # your reputation as an SMS sender. While your Amazon Web Services
    # account is in the SMS sandbox, you can use all of the features of
    # Amazon SNS. However, you can send SMS messages only to verified
    # destination phone numbers. For more information, including how to move
    # out of the sandbox to send messages without restrictions, see [SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation create_sms_sandbox_phone_number, "CreateSMSSandboxPhoneNumber", ::AWS::SNS::CreateSMSSandboxPhoneNumberRequest, ::AWS::SNS::CreateSMSSandboxPhoneNumberResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {OptedOutException, "OptedOut", "OptedOutException"}, {ThrottledException, "Throttled", "ThrottledException"}, {UserErrorException, "UserError", "UserErrorException"}]

    # Creates a topic to which notifications can be published. Users can
    # create at most 100,000 standard topics (at most 1,000 FIFO topics).
    # For more information, see [Creating an Amazon SNS
    # topic](https://docs.aws.amazon.com/sns/latest/dg/sns-create-topic.html)
    # in the *Amazon SNS Developer Guide*. This action is idempotent, so if
    # the requester already owns a topic with the specified name, that
    # topic's ARN is returned without creating a new topic.
    query_operation create_topic, "CreateTopic", ::AWS::SNS::CreateTopicRequest, ::AWS::SNS::CreateTopicResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {ConcurrentAccessException, "ConcurrentAccess", "ConcurrentAccessException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {StaleTagException, "StaleTag", "StaleTagException"}, {TagLimitExceededException, "TagLimitExceeded", "TagLimitExceededException"}, {TagPolicyException, "TagPolicy", "TagPolicyException"}, {TopicLimitExceededException, "TopicLimitExceeded", "TopicLimitExceededException"}]

    # Deletes the endpoint for a device and mobile app from Amazon SNS. This
    # action is idempotent. For more information, see [Using Amazon SNS
    # Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    #
    # When you delete an endpoint that is also subscribed to a topic, then
    # you must also unsubscribe the endpoint from the topic.
    query_operation delete_endpoint, "DeleteEndpoint", ::AWS::SNS::DeleteEndpointRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Deletes a platform application object for one of the supported push
    # notification services, such as APNS and GCM (Firebase Cloud
    # Messaging). For more information, see [Using Amazon SNS Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    query_operation delete_platform_application, "DeletePlatformApplication", ::AWS::SNS::DeletePlatformApplicationRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Deletes an Amazon Web Services account's verified or pending phone
    # number from the SMS sandbox.
    #
    # When you start using Amazon SNS to send SMS messages, your Amazon Web
    # Services account is in the *SMS sandbox*. The SMS sandbox provides a
    # safe environment for you to try Amazon SNS features without risking
    # your reputation as an SMS sender. While your Amazon Web Services
    # account is in the SMS sandbox, you can use all of the features of
    # Amazon SNS. However, you can send SMS messages only to verified
    # destination phone numbers. For more information, including how to move
    # out of the sandbox to send messages without restrictions, see [SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation delete_sms_sandbox_phone_number, "DeleteSMSSandboxPhoneNumber", ::AWS::SNS::DeleteSMSSandboxPhoneNumberRequest, ::AWS::SNS::DeleteSMSSandboxPhoneNumberResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {ThrottledException, "Throttled", "ThrottledException"}, {UserErrorException, "UserError", "UserErrorException"}]

    # Deletes a topic and all its subscriptions. Deleting a topic might
    # prevent some messages previously sent to the topic from being
    # delivered to subscribers. This action is idempotent, so deleting a
    # topic that does not exist does not result in an error.
    query_operation delete_topic, "DeleteTopic", ::AWS::SNS::DeleteTopicRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {ConcurrentAccessException, "ConcurrentAccess", "ConcurrentAccessException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidStateException, "InvalidState", "InvalidStateException"}, {NotFoundException, "NotFound", "NotFoundException"}, {StaleTagException, "StaleTag", "StaleTagException"}, {TagPolicyException, "TagPolicy", "TagPolicyException"}]

    # **Important:**
    #
    # Amazon SNS message data protection is no longer available to new
    # customers. For more information and guidance on alternatives, see
    # [Amazon SNS message data protection availability
    # change](https://docs.aws.amazon.com/sns/latest/dg/sns-message-data-protection-availability-change.html).
    #
    # Retrieves the specified inline `DataProtectionPolicy` document that is
    # stored in the specified Amazon SNS topic.
    query_operation get_data_protection_policy, "GetDataProtectionPolicy", ::AWS::SNS::GetDataProtectionPolicyRequest, ::AWS::SNS::GetDataProtectionPolicyResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Retrieves the endpoint attributes for a device on one of the supported
    # push notification services, such as GCM (Firebase Cloud Messaging) and
    # APNS. For more information, see [Using Amazon SNS Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    query_operation get_endpoint_attributes, "GetEndpointAttributes", ::AWS::SNS::GetEndpointAttributesRequest, ::AWS::SNS::GetEndpointAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Retrieves the attributes of the platform application object for the
    # supported push notification services, such as APNS and GCM (Firebase
    # Cloud Messaging). For more information, see [Using Amazon SNS Mobile
    # Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    query_operation get_platform_application_attributes, "GetPlatformApplicationAttributes", ::AWS::SNS::GetPlatformApplicationAttributesRequest, ::AWS::SNS::GetPlatformApplicationAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Returns the settings for sending SMS messages from your Amazon Web
    # Services account.
    #
    # These settings are set with the `SetSMSAttributes` action.
    query_operation get_sms_attributes, "GetSMSAttributes", ::AWS::SNS::GetSMSAttributesRequest, ::AWS::SNS::GetSMSAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}]

    # Retrieves the SMS sandbox status for the calling Amazon Web Services
    # account in the target Amazon Web Services Region.
    #
    # When you start using Amazon SNS to send SMS messages, your Amazon Web
    # Services account is in the *SMS sandbox*. The SMS sandbox provides a
    # safe environment for you to try Amazon SNS features without risking
    # your reputation as an SMS sender. While your Amazon Web Services
    # account is in the SMS sandbox, you can use all of the features of
    # Amazon SNS. However, you can send SMS messages only to verified
    # destination phone numbers. For more information, including how to move
    # out of the sandbox to send messages without restrictions, see [SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation get_sms_sandbox_account_status, "GetSMSSandboxAccountStatus", ::AWS::SNS::GetSMSSandboxAccountStatusRequest, ::AWS::SNS::GetSMSSandboxAccountStatusResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {ThrottledException, "Throttled", "ThrottledException"}]

    # Returns all of the properties of a subscription.
    query_operation get_subscription_attributes, "GetSubscriptionAttributes", ::AWS::SNS::GetSubscriptionAttributesRequest, ::AWS::SNS::GetSubscriptionAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Returns all of the properties of a topic. Topic properties returned
    # might differ based on the authorization of the user.
    query_operation get_topic_attributes, "GetTopicAttributes", ::AWS::SNS::GetTopicAttributesRequest, ::AWS::SNS::GetTopicAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Lists the endpoints and endpoint attributes for devices in a supported
    # push notification service, such as GCM (Firebase Cloud Messaging) and
    # APNS. The results for `ListEndpointsByPlatformApplication` are
    # paginated and return a limited list of endpoints, up to 100. If
    # additional records are available after the first page results, then a
    # NextToken string will be returned. To receive the next page, you call
    # `ListEndpointsByPlatformApplication` again using the NextToken string
    # received from the previous call. When there are no more records to
    # return, NextToken will be null. For more information, see [Using
    # Amazon SNS Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    #
    # This action is throttled at 30 transactions per second (TPS).
    query_operation list_endpoints_by_platform_application, "ListEndpointsByPlatformApplication", ::AWS::SNS::ListEndpointsByPlatformApplicationRequest, ::AWS::SNS::ListEndpointsByPlatformApplicationResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Lists the calling Amazon Web Services account's dedicated origination
    # numbers and their metadata. For more information about origination
    # numbers, see [Origination
    # numbers](https://docs.aws.amazon.com/sns/latest/dg/channels-sms-originating-identities-origination-numbers.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation list_origination_numbers, "ListOriginationNumbers", ::AWS::SNS::ListOriginationNumbersRequest, ::AWS::SNS::ListOriginationNumbersResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}, ValidationException],
      traits: {response_contains_sensitive: true}

    # Returns a list of phone numbers that are opted out, meaning you cannot
    # send SMS messages to them.
    #
    # The results for `ListPhoneNumbersOptedOut` are paginated, and each
    # page returns up to 100 phone numbers. If additional phone numbers are
    # available after the first page of results, then a `NextToken` string
    # will be returned. To receive the next page, you call
    # `ListPhoneNumbersOptedOut` again using the `NextToken` string received
    # from the previous call. When there are no more records to return,
    # `NextToken` will be null.
    query_operation list_phone_numbers_opted_out, "ListPhoneNumbersOptedOut", ::AWS::SNS::ListPhoneNumbersOptedOutRequest, ::AWS::SNS::ListPhoneNumbersOptedOutResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}],
      traits: {response_contains_sensitive: true}

    # Lists the platform application objects for the supported push
    # notification services, such as APNS and GCM (Firebase Cloud
    # Messaging). The results for `ListPlatformApplications` are paginated
    # and return a limited list of applications, up to 100. If additional
    # records are available after the first page results, then a NextToken
    # string will be returned. To receive the next page, you call
    # `ListPlatformApplications` using the NextToken string received from
    # the previous call. When there are no more records to return,
    # `NextToken` will be null. For more information, see [Using Amazon SNS
    # Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    #
    # This action is throttled at 15 transactions per second (TPS).
    query_operation list_platform_applications, "ListPlatformApplications", ::AWS::SNS::ListPlatformApplicationsRequest, ::AWS::SNS::ListPlatformApplicationsResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Lists the calling Amazon Web Services account's current verified and
    # pending destination phone numbers in the SMS sandbox.
    #
    # When you start using Amazon SNS to send SMS messages, your Amazon Web
    # Services account is in the *SMS sandbox*. The SMS sandbox provides a
    # safe environment for you to try Amazon SNS features without risking
    # your reputation as an SMS sender. While your Amazon Web Services
    # account is in the SMS sandbox, you can use all of the features of
    # Amazon SNS. However, you can send SMS messages only to verified
    # destination phone numbers. For more information, including how to move
    # out of the sandbox to send messages without restrictions, see [SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation list_sms_sandbox_phone_numbers, "ListSMSSandboxPhoneNumbers", ::AWS::SNS::ListSMSSandboxPhoneNumbersRequest, ::AWS::SNS::ListSMSSandboxPhoneNumbersResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {ThrottledException, "Throttled", "ThrottledException"}],
      traits: {response_contains_sensitive: true}

    # Returns a list of the requester's subscriptions. Each call returns a
    # limited list of subscriptions, up to 100. If there are more
    # subscriptions, a `NextToken` is also returned. Use the `NextToken`
    # parameter in a new `ListSubscriptions` call to get further results.
    #
    # This action is throttled at 30 transactions per second (TPS).
    query_operation list_subscriptions, "ListSubscriptions", ::AWS::SNS::ListSubscriptionsRequest, ::AWS::SNS::ListSubscriptionsResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Returns a list of the subscriptions to a specific topic. Each call
    # returns a limited list of subscriptions, up to 100. If there are more
    # subscriptions, a `NextToken` is also returned. Use the `NextToken`
    # parameter in a new `ListSubscriptionsByTopic` call to get further
    # results.
    #
    # This action is throttled at 30 transactions per second (TPS).
    query_operation list_subscriptions_by_topic, "ListSubscriptionsByTopic", ::AWS::SNS::ListSubscriptionsByTopicRequest, ::AWS::SNS::ListSubscriptionsByTopicResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # List all tags added to the specified Amazon SNS topic. For an
    # overview, see [Amazon SNS
    # Tags](https://docs.aws.amazon.com/sns/latest/dg/sns-tags.html) in the
    # *Amazon Simple Notification Service Developer Guide*.
    query_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SNS::ListTagsForResourceRequest, ::AWS::SNS::ListTagsForResourceResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {ConcurrentAccessException, "ConcurrentAccess", "ConcurrentAccessException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {TagPolicyException, "TagPolicy", "TagPolicyException"}]

    # Returns a list of the requester's topics. Each call returns a limited
    # list of topics, up to 100. If there are more topics, a `NextToken` is
    # also returned. Use the `NextToken` parameter in a new `ListTopics`
    # call to get further results.
    #
    # This action is throttled at 30 transactions per second (TPS).
    query_operation list_topics, "ListTopics", ::AWS::SNS::ListTopicsRequest, ::AWS::SNS::ListTopicsResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}]

    # Use this request to opt in a phone number that is opted out, which
    # enables you to resume sending SMS messages to the number.
    #
    # You can opt in a phone number only once every 30 days.
    query_operation opt_in_phone_number, "OptInPhoneNumber", ::AWS::SNS::OptInPhoneNumberRequest, ::AWS::SNS::OptInPhoneNumberResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}]

    # Sends a message to an Amazon SNS topic, a text message (SMS message)
    # directly to a phone number, or a message to a mobile platform endpoint
    # (when you specify the `TargetArn`).
    #
    # If you send a message to a topic, Amazon SNS delivers the message to
    # each endpoint that is subscribed to the topic. The format of the
    # message depends on the notification protocol for each subscribed
    # endpoint.
    #
    # When a `messageId` is returned, the message is saved and Amazon SNS
    # immediately delivers it to subscribers.
    #
    # To use the `Publish` action for publishing a message to a mobile
    # endpoint, such as an app on a Kindle device or mobile phone, you must
    # specify the EndpointArn for the TargetArn parameter. The EndpointArn
    # is returned when making a call with the `CreatePlatformEndpoint`
    # action.
    #
    # For more information about formatting messages, see [Send Custom
    # Platform-Specific Payloads in Messages to Mobile
    # Devices](https://docs.aws.amazon.com/sns/latest/dg/mobile-push-send-custommessage.html).
    #
    # **Important:**
    #
    # You can publish messages only to topics and endpoints in the same
    # Amazon Web Services Region.
    query_operation publish, "Publish", ::AWS::SNS::PublishRequest, ::AWS::SNS::PublishResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {EndpointDisabledException, "EndpointDisabled", "EndpointDisabledException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidParameterValueException, "ParameterValueInvalid", "InvalidParameterValueException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {KMSAccessDeniedException, "KMSAccessDenied", "KMSAccessDeniedException"}, {KMSDisabledException, "KMSDisabled", "KMSDisabledException"}, {KMSInvalidStateException, "KMSInvalidState", "KMSInvalidStateException"}, {KMSNotFoundException, "KMSNotFound", "KMSNotFoundException"}, KMSOptInRequired, {KMSThrottlingException, "KMSThrottling", "KMSThrottlingException"}, {NotFoundException, "NotFound", "NotFoundException"}, {PlatformApplicationDisabledException, "PlatformApplicationDisabled", "PlatformApplicationDisabledException"}, ValidationException]

    # Publishes up to 10 messages to the specified topic in a single batch.
    # This is a batch version of the `Publish` API. If you try to send more
    # than 10 messages in a single batch request, you will receive a
    # `TooManyEntriesInBatchRequest` exception.
    #
    # For FIFO topics, multiple messages within a single batch are published
    # in the order they are sent, and messages are deduplicated within the
    # batch and across batches for five minutes.
    #
    # The result of publishing each message is reported individually in the
    # response. Because the batch request can result in a combination of
    # successful and unsuccessful actions, you should check for batch errors
    # even when the call returns an HTTP status code of 200.
    #
    # By default, the maximum allowed individual message size and the
    # maximum total payload size (the sum of the individual lengths of all
    # of the batched messages) are both 256 KiB (262,144 bytes). To publish
    # larger batches, set the topic's `MaximumMessageSize` attribute, which
    # supports values up to 1 MiB (1,048,576 bytes). The combined size of
    # all messages in the batch, including each message's body and
    # attributes, must not exceed the topic's `MaximumMessageSize`.
    #
    # For more information, see [Large message
    # payloads](https://docs.aws.amazon.com/sns/latest/dg/large-message-payloads.html)
    # in the *Amazon SNS Developer Guide.*
    #
    # **Important:**
    #
    # The `PublishBatch` API can send up to 10 messages at a time. If you
    # attempt to send more than 10 messages in one request, you will
    # encounter a `TooManyEntriesInBatchRequest` exception. In such cases,
    # split your messages into multiple requests, each containing no more
    # than 10 messages.
    #
    # Some actions take lists of parameters. These lists are specified using
    # the `param.n` notation. Values of `n` are integers starting from
    # **1**. For example, a parameter list with two elements looks like
    # this:
    #
    # `&AttributeName.1=first`
    #
    # `&AttributeName.2=second`
    #
    # If you send a batch message to a topic, Amazon SNS publishes the batch
    # message to each endpoint that is subscribed to the topic. The format
    # of the batch message depends on the notification protocol for each
    # subscribed endpoint.
    #
    # When a `messageId` is returned, the batch message is saved, and Amazon
    # SNS immediately delivers the message to subscribers.
    query_operation publish_batch, "PublishBatch", ::AWS::SNS::PublishBatchRequest, ::AWS::SNS::PublishBatchResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {BatchEntryIdsNotDistinctException, "BatchEntryIdsNotDistinct", "BatchEntryIdsNotDistinctException"}, {BatchRequestTooLongException, "BatchRequestTooLong", "BatchRequestTooLongException"}, {EmptyBatchRequestException, "EmptyBatchRequest", "EmptyBatchRequestException"}, {EndpointDisabledException, "EndpointDisabled", "EndpointDisabledException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidBatchEntryIdException, "InvalidBatchEntryId", "InvalidBatchEntryIdException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidParameterValueException, "ParameterValueInvalid", "InvalidParameterValueException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {KMSAccessDeniedException, "KMSAccessDenied", "KMSAccessDeniedException"}, {KMSDisabledException, "KMSDisabled", "KMSDisabledException"}, {KMSInvalidStateException, "KMSInvalidState", "KMSInvalidStateException"}, {KMSNotFoundException, "KMSNotFound", "KMSNotFoundException"}, KMSOptInRequired, {KMSThrottlingException, "KMSThrottling", "KMSThrottlingException"}, {NotFoundException, "NotFound", "NotFoundException"}, {PlatformApplicationDisabledException, "PlatformApplicationDisabled", "PlatformApplicationDisabledException"}, {TooManyEntriesInBatchRequestException, "TooManyEntriesInBatchRequest", "TooManyEntriesInBatchRequestException"}, ValidationException]

    # **Important:**
    #
    # Amazon SNS message data protection is no longer available to new
    # customers. For more information and guidance on alternatives, see
    # [Amazon SNS message data protection availability
    # change](https://docs.aws.amazon.com/sns/latest/dg/sns-message-data-protection-availability-change.html).
    #
    # Adds or updates an inline policy document that is stored in the
    # specified Amazon SNS topic.
    query_operation put_data_protection_policy, "PutDataProtectionPolicy", ::AWS::SNS::PutDataProtectionPolicyRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Removes a statement from a topic's access control policy.
    #
    # **Note:**
    #
    # To remove the ability to change topic permissions, you must deny
    # permissions to the `AddPermission`, `RemovePermission`, and
    # `SetTopicAttributes` actions in your IAM policy.
    query_operation remove_permission, "RemovePermission", ::AWS::SNS::RemovePermissionRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Sets the attributes for an endpoint for a device on one of the
    # supported push notification services, such as GCM (Firebase Cloud
    # Messaging) and APNS. For more information, see [Using Amazon SNS
    # Mobile Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    query_operation set_endpoint_attributes, "SetEndpointAttributes", ::AWS::SNS::SetEndpointAttributesRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Sets the attributes of the platform application object for the
    # supported push notification services, such as APNS and GCM (Firebase
    # Cloud Messaging). For more information, see [Using Amazon SNS Mobile
    # Push
    # Notifications](https://docs.aws.amazon.com/sns/latest/dg/SNSMobilePush.html).
    # For information on configuring attributes for message delivery status,
    # see [Using Amazon SNS Application Attributes for Message Delivery
    # Status](https://docs.aws.amazon.com/sns/latest/dg/sns-msg-status.html).
    query_operation set_platform_application_attributes, "SetPlatformApplicationAttributes", ::AWS::SNS::SetPlatformApplicationAttributesRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Use this request to set the default settings for sending SMS messages
    # and receiving daily SMS usage reports.
    #
    # You can override some of these settings for a single message when you
    # use the `Publish` action with the `MessageAttributes.entry.N`
    # parameter. For more information, see [Publishing to a mobile
    # phone](https://docs.aws.amazon.com/sns/latest/dg/sms_publish-to-phone.html)
    # in the *Amazon SNS Developer Guide*.
    #
    # **Note:**
    #
    # To use this operation, you must grant the Amazon SNS service principal
    # (`sns.amazonaws.com`) permission to perform the `s3:ListBucket`
    # action.
    query_operation set_sms_attributes, "SetSMSAttributes", ::AWS::SNS::SetSMSAttributesRequest, ::AWS::SNS::SetSMSAttributesResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ThrottledException, "Throttled", "ThrottledException"}]

    # Allows a subscription owner to set an attribute of the subscription to
    # a new value.
    query_operation set_subscription_attributes, "SetSubscriptionAttributes", ::AWS::SNS::SetSubscriptionAttributesRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {FilterPolicyLimitExceededException, "FilterPolicyLimitExceeded", "FilterPolicyLimitExceededException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {NotFoundException, "NotFound", "NotFoundException"}, {ReplayLimitExceededException, "ReplayLimitExceeded", "ReplayLimitExceededException"}]

    # Allows a topic owner to set an attribute of the topic to a new value.
    #
    # **Note:**
    #
    # To remove the ability to change topic permissions, you must deny
    # permissions to the `AddPermission`, `RemovePermission`, and
    # `SetTopicAttributes` actions in your IAM policy.
    query_operation set_topic_attributes, "SetTopicAttributes", ::AWS::SNS::SetTopicAttributesRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Subscribes an endpoint to an Amazon SNS topic. If the endpoint type is
    # HTTP/S or email, or if the endpoint and the topic are not in the same
    # Amazon Web Services account, the endpoint owner must run the
    # `ConfirmSubscription` action to confirm the subscription.
    #
    # You call the `ConfirmSubscription` action with the token from the
    # subscription response. Confirmation tokens are valid for two days.
    #
    # This action is throttled at 100 transactions per second (TPS).
    query_operation subscribe, "Subscribe", ::AWS::SNS::SubscribeRequest, ::AWS::SNS::SubscribeResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {FilterPolicyLimitExceededException, "FilterPolicyLimitExceeded", "FilterPolicyLimitExceededException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}, {ReplayLimitExceededException, "ReplayLimitExceeded", "ReplayLimitExceededException"}, {SubscriptionLimitExceededException, "SubscriptionLimitExceeded", "SubscriptionLimitExceededException"}]

    # Add tags to the specified Amazon SNS topic. For an overview, see
    # [Amazon SNS
    # Tags](https://docs.aws.amazon.com/sns/latest/dg/sns-tags.html) in the
    # *Amazon SNS Developer Guide*.
    #
    # When you use topic tags, keep the following guidelines in mind:
    #
    # - Adding more than 50 tags to a topic isn't recommended.
    # - Tags don't have any semantic meaning. Amazon SNS interprets tags as
    #   character strings.
    # - Tags are case-sensitive.
    # - A new tag with a key identical to that of an existing tag overwrites
    #   the existing tag.
    # - Tagging actions are limited to 10 TPS per Amazon Web Services
    #   account, per Amazon Web Services Region. If your application
    #   requires a higher throughput, file a [technical support
    #   request](https://console.aws.amazon.com/support/home#/case/create?issueType=technical).
    query_operation tag_resource, "TagResource", ::AWS::SNS::TagResourceRequest, ::AWS::SNS::TagResourceResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {ConcurrentAccessException, "ConcurrentAccess", "ConcurrentAccessException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {StaleTagException, "StaleTag", "StaleTagException"}, {TagLimitExceededException, "TagLimitExceeded", "TagLimitExceededException"}, {TagPolicyException, "TagPolicy", "TagPolicyException"}]

    # Deletes a subscription. If the subscription requires authentication
    # for deletion, only the owner of the subscription or the topic's owner
    # can unsubscribe, and an Amazon Web Services signature is required. If
    # the `Unsubscribe` call does not require authentication and the
    # requester is not the subscription owner, a final cancellation message
    # is delivered to the endpoint, so that the endpoint owner can easily
    # resubscribe to the topic if the `Unsubscribe` request was unintended.
    #
    # This action is throttled at 100 transactions per second (TPS).
    query_operation unsubscribe, "Unsubscribe", ::AWS::SNS::UnsubscribeRequest, nil, return_type: Nil,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {InvalidSecurityException, "InvalidSecurity", "InvalidSecurityException"}, {NotFoundException, "NotFound", "NotFoundException"}]

    # Remove tags from the specified Amazon SNS topic. For an overview, see
    # [Amazon SNS
    # Tags](https://docs.aws.amazon.com/sns/latest/dg/sns-tags.html) in the
    # *Amazon SNS Developer Guide*.
    query_operation untag_resource, "UntagResource", ::AWS::SNS::UntagResourceRequest, ::AWS::SNS::UntagResourceResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {ConcurrentAccessException, "ConcurrentAccess", "ConcurrentAccessException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {StaleTagException, "StaleTag", "StaleTagException"}, {TagLimitExceededException, "TagLimitExceeded", "TagLimitExceededException"}, {TagPolicyException, "TagPolicy", "TagPolicyException"}]

    # Verifies a destination phone number with a one-time password (OTP) for
    # the calling Amazon Web Services account.
    #
    # When you start using Amazon SNS to send SMS messages, your Amazon Web
    # Services account is in the *SMS sandbox*. The SMS sandbox provides a
    # safe environment for you to try Amazon SNS features without risking
    # your reputation as an SMS sender. While your Amazon Web Services
    # account is in the SMS sandbox, you can use all of the features of
    # Amazon SNS. However, you can send SMS messages only to verified
    # destination phone numbers. For more information, including how to move
    # out of the sandbox to send messages without restrictions, see [SMS
    # sandbox](https://docs.aws.amazon.com/sns/latest/dg/sns-sms-sandbox.html)
    # in the *Amazon SNS Developer Guide*.
    query_operation verify_sms_sandbox_phone_number, "VerifySMSSandboxPhoneNumber", ::AWS::SNS::VerifySMSSandboxPhoneNumberRequest, ::AWS::SNS::VerifySMSSandboxPhoneNumberResponse,
      errors: [{AuthorizationErrorException, "AuthorizationError", "AuthorizationErrorException"}, {InternalErrorException, "InternalError", "InternalErrorException"}, {InvalidParameterException, "InvalidParameter", "InvalidParameterException"}, {ResourceNotFoundException, "ResourceNotFound", "ResourceNotFoundException"}, {ThrottledException, "Throttled", "ThrottledException"}, VerificationException]

    def list_endpoints_by_platform_application_pages(input : ListEndpointsByPlatformApplicationRequest) : ::Iterator(ListEndpointsByPlatformApplicationResponse)
      Paginators::ListEndpointsByPlatformApplication.new(self, input)
    end

    define_kwargs_overload(:list_endpoints_by_platform_application_pages, ListEndpointsByPlatformApplicationRequest, ::Iterator(ListEndpointsByPlatformApplicationResponse))

    def list_endpoints_by_platform_application_each_item(input : ListEndpointsByPlatformApplicationRequest) : ::Iterator(Endpoint)
      list_endpoints_by_platform_application_pages(input).flat_map do |page|
        page.endpoints || ::Array(Endpoint?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_endpoints_by_platform_application_each_item, ListEndpointsByPlatformApplicationRequest, ::Iterator(Endpoint))

    def list_origination_numbers_pages(input : ListOriginationNumbersRequest) : ::Iterator(ListOriginationNumbersResponse)
      Paginators::ListOriginationNumbers.new(self, input)
    end

    define_kwargs_overload(:list_origination_numbers_pages, ListOriginationNumbersRequest, ::Iterator(ListOriginationNumbersResponse))

    def list_origination_numbers_each_item(input : ListOriginationNumbersRequest) : ::Iterator(PhoneNumberInformation)
      list_origination_numbers_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(PhoneNumberInformation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_origination_numbers_each_item, ListOriginationNumbersRequest, ::Iterator(PhoneNumberInformation))

    def list_phone_numbers_opted_out_pages(input : ListPhoneNumbersOptedOutRequest) : ::Iterator(ListPhoneNumbersOptedOutResponse)
      Paginators::ListPhoneNumbersOptedOut.new(self, input)
    end

    define_kwargs_overload(:list_phone_numbers_opted_out_pages, ListPhoneNumbersOptedOutRequest, ::Iterator(ListPhoneNumbersOptedOutResponse))

    def list_phone_numbers_opted_out_each_item(input : ListPhoneNumbersOptedOutRequest) : ::Iterator(::String)
      list_phone_numbers_opted_out_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_phone_numbers_opted_out_each_item, ListPhoneNumbersOptedOutRequest, ::Iterator(::String))

    def list_platform_applications_pages(input : ListPlatformApplicationsRequest) : ::Iterator(ListPlatformApplicationsResponse)
      Paginators::ListPlatformApplications.new(self, input)
    end

    define_kwargs_overload(:list_platform_applications_pages, ListPlatformApplicationsRequest, ::Iterator(ListPlatformApplicationsResponse))

    def list_platform_applications_each_item(input : ListPlatformApplicationsRequest) : ::Iterator(PlatformApplication)
      list_platform_applications_pages(input).flat_map do |page|
        page.platform_applications || ::Array(PlatformApplication?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_platform_applications_each_item, ListPlatformApplicationsRequest, ::Iterator(PlatformApplication))

    def list_sms_sandbox_phone_numbers_pages(input : ListSMSSandboxPhoneNumbersRequest) : ::Iterator(ListSMSSandboxPhoneNumbersResponse)
      Paginators::ListSMSSandboxPhoneNumbers.new(self, input)
    end

    define_kwargs_overload(:list_sms_sandbox_phone_numbers_pages, ListSMSSandboxPhoneNumbersRequest, ::Iterator(ListSMSSandboxPhoneNumbersResponse))

    def list_sms_sandbox_phone_numbers_each_item(input : ListSMSSandboxPhoneNumbersRequest) : ::Iterator(SMSSandboxPhoneNumber)
      list_sms_sandbox_phone_numbers_pages(input).flat_map do |page|
        page.phone_numbers || ::Array(SMSSandboxPhoneNumber?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_sms_sandbox_phone_numbers_each_item, ListSMSSandboxPhoneNumbersRequest, ::Iterator(SMSSandboxPhoneNumber))

    def list_subscriptions_pages(input : ListSubscriptionsRequest) : ::Iterator(ListSubscriptionsResponse)
      Paginators::ListSubscriptions.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_pages, ListSubscriptionsRequest, ::Iterator(ListSubscriptionsResponse))

    def list_subscriptions_each_item(input : ListSubscriptionsRequest) : ::Iterator(Subscription)
      list_subscriptions_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_each_item, ListSubscriptionsRequest, ::Iterator(Subscription))

    def list_subscriptions_by_topic_pages(input : ListSubscriptionsByTopicRequest) : ::Iterator(ListSubscriptionsByTopicResponse)
      Paginators::ListSubscriptionsByTopic.new(self, input)
    end

    define_kwargs_overload(:list_subscriptions_by_topic_pages, ListSubscriptionsByTopicRequest, ::Iterator(ListSubscriptionsByTopicResponse))

    def list_subscriptions_by_topic_each_item(input : ListSubscriptionsByTopicRequest) : ::Iterator(Subscription)
      list_subscriptions_by_topic_pages(input).flat_map do |page|
        page.subscriptions || ::Array(Subscription?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_subscriptions_by_topic_each_item, ListSubscriptionsByTopicRequest, ::Iterator(Subscription))

    def list_topics_pages(input : ListTopicsRequest) : ::Iterator(ListTopicsResponse)
      Paginators::ListTopics.new(self, input)
    end

    define_kwargs_overload(:list_topics_pages, ListTopicsRequest, ::Iterator(ListTopicsResponse))

    def list_topics_each_item(input : ListTopicsRequest) : ::Iterator(Topic)
      list_topics_pages(input).flat_map do |page|
        page.topics || ::Array(Topic?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_topics_each_item, ListTopicsRequest, ::Iterator(Topic))
    OPERATIONS = {
      {name: :add_permission, input: AddPermissionRequest, output: Nil, kind: :request},
      {name: :check_if_phone_number_is_opted_out, input: CheckIfPhoneNumberIsOptedOutRequest, output: CheckIfPhoneNumberIsOptedOutResponse, kind: :request},
      {name: :confirm_subscription, input: ConfirmSubscriptionRequest, output: ConfirmSubscriptionResponse, kind: :request},
      {name: :create_platform_application, input: CreatePlatformApplicationRequest, output: CreatePlatformApplicationResponse, kind: :request},
      {name: :create_platform_endpoint, input: CreatePlatformEndpointRequest, output: CreateEndpointResponse, kind: :request},
      {name: :create_sms_sandbox_phone_number, input: CreateSMSSandboxPhoneNumberRequest, output: CreateSMSSandboxPhoneNumberResponse, kind: :request},
      {name: :create_topic, input: CreateTopicRequest, output: CreateTopicResponse, kind: :request},
      {name: :delete_endpoint, input: DeleteEndpointRequest, output: Nil, kind: :request},
      {name: :delete_platform_application, input: DeletePlatformApplicationRequest, output: Nil, kind: :request},
      {name: :delete_sms_sandbox_phone_number, input: DeleteSMSSandboxPhoneNumberRequest, output: DeleteSMSSandboxPhoneNumberResponse, kind: :request},
      {name: :delete_topic, input: DeleteTopicRequest, output: Nil, kind: :request},
      {name: :get_data_protection_policy, input: GetDataProtectionPolicyRequest, output: GetDataProtectionPolicyResponse, kind: :request},
      {name: :get_endpoint_attributes, input: GetEndpointAttributesRequest, output: GetEndpointAttributesResponse, kind: :request},
      {name: :get_platform_application_attributes, input: GetPlatformApplicationAttributesRequest, output: GetPlatformApplicationAttributesResponse, kind: :request},
      {name: :get_sms_attributes, input: GetSMSAttributesRequest, output: GetSMSAttributesResponse, kind: :request},
      {name: :get_sms_sandbox_account_status, input: GetSMSSandboxAccountStatusRequest, output: GetSMSSandboxAccountStatusResponse, kind: :request},
      {name: :get_subscription_attributes, input: GetSubscriptionAttributesRequest, output: GetSubscriptionAttributesResponse, kind: :request},
      {name: :get_topic_attributes, input: GetTopicAttributesRequest, output: GetTopicAttributesResponse, kind: :request},
      {name: :list_endpoints_by_platform_application, input: ListEndpointsByPlatformApplicationRequest, output: ListEndpointsByPlatformApplicationResponse, kind: :request},
      {name: :list_origination_numbers, input: ListOriginationNumbersRequest, output: ListOriginationNumbersResponse, kind: :request},
      {name: :list_phone_numbers_opted_out, input: ListPhoneNumbersOptedOutRequest, output: ListPhoneNumbersOptedOutResponse, kind: :request},
      {name: :list_platform_applications, input: ListPlatformApplicationsRequest, output: ListPlatformApplicationsResponse, kind: :request},
      {name: :list_sms_sandbox_phone_numbers, input: ListSMSSandboxPhoneNumbersRequest, output: ListSMSSandboxPhoneNumbersResponse, kind: :request},
      {name: :list_subscriptions, input: ListSubscriptionsRequest, output: ListSubscriptionsResponse, kind: :request},
      {name: :list_subscriptions_by_topic, input: ListSubscriptionsByTopicRequest, output: ListSubscriptionsByTopicResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_topics, input: ListTopicsRequest, output: ListTopicsResponse, kind: :request},
      {name: :opt_in_phone_number, input: OptInPhoneNumberRequest, output: OptInPhoneNumberResponse, kind: :request},
      {name: :publish, input: PublishRequest, output: PublishResponse, kind: :request},
      {name: :publish_batch, input: PublishBatchRequest, output: PublishBatchResponse, kind: :request},
      {name: :put_data_protection_policy, input: PutDataProtectionPolicyRequest, output: Nil, kind: :request},
      {name: :remove_permission, input: RemovePermissionRequest, output: Nil, kind: :request},
      {name: :set_endpoint_attributes, input: SetEndpointAttributesRequest, output: Nil, kind: :request},
      {name: :set_platform_application_attributes, input: SetPlatformApplicationAttributesRequest, output: Nil, kind: :request},
      {name: :set_sms_attributes, input: SetSMSAttributesRequest, output: SetSMSAttributesResponse, kind: :request},
      {name: :set_subscription_attributes, input: SetSubscriptionAttributesRequest, output: Nil, kind: :request},
      {name: :set_topic_attributes, input: SetTopicAttributesRequest, output: Nil, kind: :request},
      {name: :subscribe, input: SubscribeRequest, output: SubscribeResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :unsubscribe, input: UnsubscribeRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :verify_sms_sandbox_phone_number, input: VerifySMSSandboxPhoneNumberRequest, output: VerifySMSSandboxPhoneNumberResponse, kind: :request},
    }
  end
end
