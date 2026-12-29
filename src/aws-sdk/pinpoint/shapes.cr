require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::Pinpoint
  # Specifies the status and settings of the ADM (Amazon Device Messaging)
  # channel for an application.
  class ADMChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Client ID that you received from Amazon to send messages by using
    # ADM.
    member client_id : ::String, "ClientId", required: true

    # **Required.**
    # The Client Secret that you received from Amazon to send messages by
    # using ADM.
    member client_secret : ::String, "ClientSecret", required: true

    # Specifies whether to enable the ADM channel for the application.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Provides information about the status and settings of the ADM (Amazon
  # Device Messaging) channel for an application.
  class ADMChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the ADM channel applies
    # to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the ADM channel was enabled.
    member creation_date : ::String, "CreationDate"

    # Specifies whether the ADM channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the ADM channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the ADM channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the ADM channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the ADM channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the ADM channel, this value is ADM.
    member platform : ::String, "Platform", required: true

    # The current version of the ADM channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the settings for a one-time message that's sent directly to an
  # endpoint through the ADM (Amazon Device Messaging) channel.
  class ADMMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if the recipient taps the push notification. Valid
    # values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This action uses the deep-linking features of the
    #   Android platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The body of the notification message.
    member body : ::String, "Body"

    # An arbitrary string that indicates that multiple messages are
    # logically the same and that Amazon Device Messaging (ADM) can drop
    # previously enqueued messages in favor of this message.
    member consolidation_key : ::String, "ConsolidationKey"

    # The JSON data payload to use for the push notification, if the
    # notification is a silent push notification. This payload is added to
    # the data.pinpoint.jsonBody object of the notification.
    member data : ::Hash(::String, ::String), "Data"

    # The amount of time, in seconds, that ADM should store the message if
    # the recipient's device is offline. Amazon Pinpoint specifies this
    # value in the expiresAfter parameter when it sends the notification
    # message to ADM.
    member expires_after : ::String, "ExpiresAfter"

    # The icon image name of the asset saved in your app.
    member icon_reference : ::String, "IconReference"

    # The URL of the large icon image to display in the content view of the
    # push notification.
    member image_icon_url : ::String, "ImageIconUrl"

    # The URL of an image to display in the push notification.
    member image_url : ::String, "ImageUrl"

    # The base64-encoded, MD5 checksum of the value specified by the Data
    # property. ADM uses the MD5 value to verify the integrity of the data.
    member md5 : ::String, "MD5"

    # The raw, JSON-formatted string to use as the payload for the
    # notification message. If specified, this value overrides all other
    # content for the message.
    member raw_content : ::String, "RawContent"

    # Specifies whether the notification is a silent push notification,
    # which is a push notification that doesn't display on a recipient's
    # device. Silent push notifications can be used for cases such as
    # updating an app's configuration or supporting phone home
    # functionality.
    member silent_push : ::Bool, "SilentPush"

    # The URL of the small icon image to display in the status bar and the
    # content view of the push notification.
    member small_image_icon_url : ::String, "SmallImageIconUrl"

    # The sound to play when the recipient receives the push notification.
    # You can use the default stream or specify the file name of a sound
    # resource that's bundled in your app. On an Android platform, the sound
    # file must reside in /res/raw/.
    member sound : ::String, "Sound"

    # The default message variables to use in the notification message. You
    # can override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The title to display above the notification message on the recipient's
    # device.
    member title : ::String, "Title"

    # The URL to open in the recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Specifies the status and settings of the APNs (Apple Push Notification
  # service) channel for an application.
  class APNSChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bundle identifier that's assigned to your iOS app. This identifier
    # is used for APNs tokens.
    member bundle_id : ::String, "BundleId"

    # The APNs client certificate that you received from Apple, if you want
    # Amazon Pinpoint to communicate with APNs by using an APNs certificate.
    member certificate : ::String, "Certificate"

    # The default authentication method that you want Amazon Pinpoint to use
    # when authenticating with APNs, key or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether to enable the APNs channel for the application.
    member enabled : ::Bool, "Enabled"

    # The private key for the APNs client certificate that you want Amazon
    # Pinpoint to use to communicate with APNs.
    member private_key : ::String, "PrivateKey"

    # The identifier that's assigned to your Apple developer account team.
    # This identifier is used for APNs tokens.
    member team_id : ::String, "TeamId"

    # The authentication key to use for APNs tokens.
    member token_key : ::String, "TokenKey"

    # The key identifier that's assigned to your APNs signing key, if you
    # want Amazon Pinpoint to communicate with APNs by using APNs tokens.
    member token_key_id : ::String, "TokenKeyId"

    define_shape_methods
  end

  # Provides information about the status and settings of the APNs (Apple
  # Push Notification service) channel for an application.
  class APNSChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the APNs channel
    # applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the APNs channel was enabled.
    member creation_date : ::String, "CreationDate"

    # The default authentication method that Amazon Pinpoint uses to
    # authenticate with APNs for this channel, key or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the APNs channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # Specifies whether the APNs channel is configured to communicate with
    # APNs by using APNs tokens. To provide an authentication key for APNs
    # tokens, set the TokenKey property of the channel.
    member has_token_key : ::Bool, "HasTokenKey"

    # (Deprecated) An identifier for the APNs channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the APNs channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the APNs channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the APNs channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the APNs channel, this value is APNS.
    member platform : ::String, "Platform", required: true

    # The current version of the APNs channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the settings for a one-time message that's sent directly to an
  # endpoint through the APNs (Apple Push Notification service) channel.
  class APNSMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of push notification to send. Valid values are:
    #
    # - alert - For a standard notification that's displayed on recipients'
    #   devices and prompts a recipient to interact with the notification.
    # - background - For a silent notification that delivers content in the
    #   background and isn't displayed on recipients' devices.
    # - complication - For a notification that contains update information
    #   for an app’s complication timeline.
    # - fileprovider - For a notification that signals changes to a File
    #   Provider extension.
    # - mdm - For a notification that tells managed devices to contact the
    #   MDM server.
    # - voip - For a notification that provides information about an
    #   incoming VoIP call.
    #
    # Amazon Pinpoint specifies this value in the apns-push-type request
    # header when it sends the notification message to APNs. If you don't
    # specify a value for this property, Amazon Pinpoint sets the value to
    # alert or background automatically, based on the value that you specify
    # for the SilentPush or RawContent property of the message.
    #
    # For more information about the apns-push-type request header, see
    # [Sending Notification Requests to
    # APNs](https://developer.apple.com/documentation/usernotifications/setting_up_a_remote_notification_server/sending_notification_requests_to_apns)
    # on the Apple Developer website.
    member apns_push_type : ::String, "APNSPushType"

    # The action to occur if the recipient taps the push notification. Valid
    # values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This setting uses the deep-linking features of the iOS
    #   platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The key that indicates whether and how to modify the badge of your
    # app's icon when the recipient receives the push notification. If this
    # key isn't included in the dictionary, the badge doesn't change. To
    # remove the badge, set this value to 0.
    member badge : ::Int32, "Badge"

    # The body of the notification message.
    member body : ::String, "Body"

    # The key that indicates the notification type for the push
    # notification. This key is a value that's defined by the identifier
    # property of one of your app's registered categories.
    member category : ::String, "Category"

    # An arbitrary identifier that, if assigned to multiple messages, APNs
    # uses to coalesce the messages into a single push notification instead
    # of delivering each message individually. This value can't exceed 64
    # bytes.
    #
    # Amazon Pinpoint specifies this value in the apns-collapse-id request
    # header when it sends the notification message to APNs.
    member collapse_id : ::String, "CollapseId"

    # The JSON payload to use for a silent push notification. This payload
    # is added to the data.pinpoint.jsonBody object of the notification.
    member data : ::Hash(::String, ::String), "Data"

    # The URL of an image or video to display in the push notification.
    member media_url : ::String, "MediaUrl"

    # The authentication method that you want Amazon Pinpoint to use when
    # authenticating with APNs, CERTIFICATE or TOKEN.
    member preferred_authentication_method : ::String, "PreferredAuthenticationMethod"

    # para>5 - Low priority, the notification might be delayed, delivered as
    # part of a group, or throttled.
    #
    # /listitem>
    #
    # 10 - High priority, the notification is sent immediately. This is the
    # default value. A high priority notification should trigger an alert,
    # play a sound, or badge your app's icon on the recipient's device.
    #
    # /para>
    #
    # Amazon Pinpoint specifies this value in the apns-priority request
    # header when it sends the notification message to APNs.
    #
    # The equivalent values for Firebase Cloud Messaging (FCM), formerly
    # Google Cloud Messaging (GCM), are normal, for 5, and high, for 10. If
    # you specify an FCM value for this property, Amazon Pinpoint accepts
    # and converts the value to the corresponding APNs value.
    member priority : ::String, "Priority"

    # The raw, JSON-formatted string to use as the payload for the
    # notification message. If specified, this value overrides all other
    # content for the message.
    #
    # **Note:**
    #
    # If you specify the raw content of an APNs push notification, the
    # message payload has to include the content-available key. The value of
    # the content-available key has to be an integer, and can only be 0 or
    # 1. If you're sending a standard notification, set the value of
    # content-available to 0. If you're sending a silent (background)
    # notification, set the value of content-available to 1. Additionally,
    # silent notification payloads can't include the alert, badge, or sound
    # keys. For more information, see [Generating a Remote
    # Notification](https://developer.apple.com/documentation/usernotifications/setting_up_a_remote_notification_server/generating_a_remote_notification)
    # and [Pushing Background Updates to Your
    # App](https://developer.apple.com/documentation/usernotifications/setting_up_a_remote_notification_server/pushing_background_updates_to_your_app)
    # on the Apple Developer website.
    member raw_content : ::String, "RawContent"

    # Specifies whether the notification is a silent push notification. A
    # silent (or background) push notification isn't displayed on
    # recipients' devices. You can use silent push notifications to make
    # small updates to your app, or to display messages in an in-app message
    # center.
    #
    # Amazon Pinpoint uses this property to determine the correct value for
    # the apns-push-type request header when it sends the notification
    # message to APNs. If you specify a value of true for this property,
    # Amazon Pinpoint sets the value for the apns-push-type header field to
    # background.
    #
    # **Note:**
    #
    # If you specify the raw content of an APNs push notification, the
    # message payload has to include the content-available key. For silent
    # (background) notifications, set the value of content-available to 1.
    # Additionally, the message payload for a silent notification can't
    # include the alert, badge, or sound keys. For more information, see
    # [Generating a Remote
    # Notification](https://developer.apple.com/documentation/usernotifications/setting_up_a_remote_notification_server/generating_a_remote_notification)
    # and [Pushing Background Updates to Your
    # App](https://developer.apple.com/documentation/usernotifications/setting_up_a_remote_notification_server/pushing_background_updates_to_your_app)
    # on the Apple Developer website.
    #
    # Apple has indicated that they will throttle "excessive" background
    # notifications based on current traffic volumes. To prevent your
    # notifications being throttled, Apple recommends that you send no more
    # than 3 silent push notifications to each recipient per hour.
    member silent_push : ::Bool, "SilentPush"

    # The key for the sound to play when the recipient receives the push
    # notification. The value for this key is the name of a sound file in
    # your app's main bundle or the Library/Sounds folder in your app's data
    # container. If the sound file can't be found or you specify default for
    # the value, the system plays the default alert sound.
    member sound : ::String, "Sound"

    # The default message variables to use in the notification message. You
    # can override these default variables with individual address
    # variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The key that represents your app-specific identifier for grouping
    # notifications. If you provide a Notification Content app extension,
    # you can use this value to group your notifications together.
    member thread_id : ::String, "ThreadId"

    # The amount of time, in seconds, that APNs should store and attempt to
    # deliver the push notification, if the service is unable to deliver the
    # notification the first time. If this value is 0, APNs treats the
    # notification as if it expires immediately and the service doesn't
    # store or try to deliver the notification again.
    #
    # Amazon Pinpoint specifies this value in the apns-expiration request
    # header when it sends the notification message to APNs.
    member time_to_live : ::Int32, "TimeToLive"

    # The title to display above the notification message on the recipient's
    # device.
    member title : ::String, "Title"

    # The URL to open in the recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Specifies channel-specific content and settings for a message template
  # that can be used in push notifications that are sent through the APNs
  # (Apple Push Notification service) channel.
  class APNSPushNotificationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if a recipient taps a push notification that's
    # based on the message template. Valid values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This setting uses the deep-linking features of the iOS
    #   platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The message body to use in push notifications that are based on the
    # message template.
    member body : ::String, "Body"

    # The URL of an image or video to display in push notifications that are
    # based on the message template.
    member media_url : ::String, "MediaUrl"

    # The raw, JSON-formatted string to use as the payload for push
    # notifications that are based on the message template. If specified,
    # this value overrides all other content for the message template.
    member raw_content : ::String, "RawContent"

    # The key for the sound to play when the recipient receives a push
    # notification that's based on the message template. The value for this
    # key is the name of a sound file in your app's main bundle or the
    # Library/Sounds folder in your app's data container. If the sound file
    # can't be found or you specify default for the value, the system plays
    # the default alert sound.
    member sound : ::String, "Sound"

    # The title to use in push notifications that are based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "Title"

    # The URL to open in the recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the Action property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Specifies the status and settings of the APNs (Apple Push Notification
  # service) sandbox channel for an application.
  class APNSSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bundle identifier that's assigned to your iOS app. This identifier
    # is used for APNs tokens.
    member bundle_id : ::String, "BundleId"

    # The APNs client certificate that you received from Apple, if you want
    # Amazon Pinpoint to communicate with the APNs sandbox environment by
    # using an APNs certificate.
    member certificate : ::String, "Certificate"

    # The default authentication method that you want Amazon Pinpoint to use
    # when authenticating with the APNs sandbox environment, key or
    # certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether to enable the APNs sandbox channel for the
    # application.
    member enabled : ::Bool, "Enabled"

    # The private key for the APNs client certificate that you want Amazon
    # Pinpoint to use to communicate with the APNs sandbox environment.
    member private_key : ::String, "PrivateKey"

    # The identifier that's assigned to your Apple developer account team.
    # This identifier is used for APNs tokens.
    member team_id : ::String, "TeamId"

    # The authentication key to use for APNs tokens.
    member token_key : ::String, "TokenKey"

    # The key identifier that's assigned to your APNs signing key, if you
    # want Amazon Pinpoint to communicate with the APNs sandbox environment
    # by using APNs tokens.
    member token_key_id : ::String, "TokenKeyId"

    define_shape_methods
  end

  # Provides information about the status and settings of the APNs (Apple
  # Push Notification service) sandbox channel for an application.
  class APNSSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the APNs sandbox
    # channel applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the APNs sandbox channel was enabled.
    member creation_date : ::String, "CreationDate"

    # The default authentication method that Amazon Pinpoint uses to
    # authenticate with the APNs sandbox environment for this channel, key
    # or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the APNs sandbox channel is enabled for the
    # application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # Specifies whether the APNs sandbox channel is configured to
    # communicate with APNs by using APNs tokens. To provide an
    # authentication key for APNs tokens, set the TokenKey property of the
    # channel.
    member has_token_key : ::Bool, "HasTokenKey"

    # (Deprecated) An identifier for the APNs sandbox channel. This property
    # is retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the APNs sandbox channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the APNs sandbox channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the APNs sandbox channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the APNs sandbox channel, this value is APNS_SANDBOX.
    member platform : ::String, "Platform", required: true

    # The current version of the APNs sandbox channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the status and settings of the APNs (Apple Push Notification
  # service) VoIP channel for an application.
  class APNSVoipChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bundle identifier that's assigned to your iOS app. This identifier
    # is used for APNs tokens.
    member bundle_id : ::String, "BundleId"

    # The APNs client certificate that you received from Apple, if you want
    # Amazon Pinpoint to communicate with APNs by using an APNs certificate.
    member certificate : ::String, "Certificate"

    # The default authentication method that you want Amazon Pinpoint to use
    # when authenticating with APNs, key or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether to enable the APNs VoIP channel for the application.
    member enabled : ::Bool, "Enabled"

    # The private key for the APNs client certificate that you want Amazon
    # Pinpoint to use to communicate with APNs.
    member private_key : ::String, "PrivateKey"

    # The identifier that's assigned to your Apple developer account team.
    # This identifier is used for APNs tokens.
    member team_id : ::String, "TeamId"

    # The authentication key to use for APNs tokens.
    member token_key : ::String, "TokenKey"

    # The key identifier that's assigned to your APNs signing key, if you
    # want Amazon Pinpoint to communicate with APNs by using APNs tokens.
    member token_key_id : ::String, "TokenKeyId"

    define_shape_methods
  end

  # Provides information about the status and settings of the APNs (Apple
  # Push Notification service) VoIP channel for an application.
  class APNSVoipChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the APNs VoIP channel
    # applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the APNs VoIP channel was enabled.
    member creation_date : ::String, "CreationDate"

    # The default authentication method that Amazon Pinpoint uses to
    # authenticate with APNs for this channel, key or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the APNs VoIP channel is enabled for the
    # application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # Specifies whether the APNs VoIP channel is configured to communicate
    # with APNs by using APNs tokens. To provide an authentication key for
    # APNs tokens, set the TokenKey property of the channel.
    member has_token_key : ::Bool, "HasTokenKey"

    # (Deprecated) An identifier for the APNs VoIP channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the APNs VoIP channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the APNs VoIP channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the APNs VoIP channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the APNs VoIP channel, this value is APNS_VOIP.
    member platform : ::String, "Platform", required: true

    # The current version of the APNs VoIP channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the status and settings of the APNs (Apple Push Notification
  # service) VoIP sandbox channel for an application.
  class APNSVoipSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The bundle identifier that's assigned to your iOS app. This identifier
    # is used for APNs tokens.
    member bundle_id : ::String, "BundleId"

    # The APNs client certificate that you received from Apple, if you want
    # Amazon Pinpoint to communicate with the APNs sandbox environment by
    # using an APNs certificate.
    member certificate : ::String, "Certificate"

    # The default authentication method that you want Amazon Pinpoint to use
    # when authenticating with the APNs sandbox environment for this
    # channel, key or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the APNs VoIP sandbox channel is enabled for the
    # application.
    member enabled : ::Bool, "Enabled"

    # The private key for the APNs client certificate that you want Amazon
    # Pinpoint to use to communicate with the APNs sandbox environment.
    member private_key : ::String, "PrivateKey"

    # The identifier that's assigned to your Apple developer account team.
    # This identifier is used for APNs tokens.
    member team_id : ::String, "TeamId"

    # The authentication key to use for APNs tokens.
    member token_key : ::String, "TokenKey"

    # The key identifier that's assigned to your APNs signing key, if you
    # want Amazon Pinpoint to communicate with the APNs sandbox environment
    # by using APNs tokens.
    member token_key_id : ::String, "TokenKeyId"

    define_shape_methods
  end

  # Provides information about the status and settings of the APNs (Apple
  # Push Notification service) VoIP sandbox channel for an application.
  class APNSVoipSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the APNs VoIP sandbox
    # channel applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the APNs VoIP sandbox channel was enabled.
    member creation_date : ::String, "CreationDate"

    # The default authentication method that Amazon Pinpoint uses to
    # authenticate with the APNs sandbox environment for this channel, key
    # or certificate.
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the APNs VoIP sandbox channel is enabled for the
    # application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # Specifies whether the APNs VoIP sandbox channel is configured to
    # communicate with APNs by using APNs tokens. To provide an
    # authentication key for APNs tokens, set the TokenKey property of the
    # channel.
    member has_token_key : ::Bool, "HasTokenKey"

    # (Deprecated) An identifier for the APNs VoIP sandbox channel. This
    # property is retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the APNs VoIP sandbox channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the APNs VoIP sandbox channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the APNs VoIP sandbox channel was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the APNs VoIP sandbox channel, this value is APNS_VOIP_SANDBOX.
    member platform : ::String, "Platform", required: true

    # The current version of the APNs VoIP sandbox channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Action, Action,
    {OpenApp, "OPEN_APP", ""},
    {DeepLink, "DEEP_LINK", ""},
    {Url, "URL", ""},
  )

  # Provides information about the activities that were performed by a
  # campaign.
  class ActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each activity that was performed by the
    # campaign.
    member item : ::Array(AWS::Pinpoint::ActivityResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies the configuration and other settings for an activity in a
  # journey.
  class Activity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings for a custom message activity. This type of activity
    # calls an AWS Lambda function or web hook that sends messages to
    # participants.
    member custom : AWS::Pinpoint::CustomMessageActivity, "CUSTOM"

    # The settings for a yes/no split activity. This type of activity sends
    # participants down one of two paths in a journey, based on conditions
    # that you specify.
    member conditional_split : AWS::Pinpoint::ConditionalSplitActivity, "ConditionalSplit"

    # The custom description of the activity.
    member description : ::String, "Description"

    # The settings for an email activity. This type of activity sends an
    # email message to participants.
    member email : AWS::Pinpoint::EmailMessageActivity, "EMAIL"

    # The settings for a holdout activity. This type of activity stops a
    # journey for a specified percentage of participants.
    member holdout : AWS::Pinpoint::HoldoutActivity, "Holdout"

    # The settings for a multivariate split activity. This type of activity
    # sends participants down one of as many as five paths (including a
    # default *Else* path) in a journey, based on conditions that you
    # specify.
    member multi_condition : AWS::Pinpoint::MultiConditionalSplitActivity, "MultiCondition"

    # The settings for a push notification activity. This type of activity
    # sends a push notification to participants.
    member push : AWS::Pinpoint::PushMessageActivity, "PUSH"

    # The settings for a random split activity. This type of activity
    # randomly sends specified percentages of participants down one of as
    # many as five paths in a journey, based on conditions that you specify.
    member random_split : AWS::Pinpoint::RandomSplitActivity, "RandomSplit"

    # The settings for an SMS activity. This type of activity sends a text
    # message to participants.
    member sms : AWS::Pinpoint::SMSMessageActivity, "SMS"

    # The settings for a wait activity. This type of activity waits for a
    # certain amount of time or until a specific date and time before moving
    # participants to the next activity in a journey.
    member wait : AWS::Pinpoint::WaitActivity, "Wait"

    # The settings for a connect activity. This type of activity initiates a
    # contact center call to participants.
    member contact_center : AWS::Pinpoint::ContactCenterActivity, "ContactCenter"

    define_shape_methods
  end

  # Provides information about an activity that was performed by a campaign.
  class ActivityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the campaign applies
    # to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the campaign that the activity applies to.
    member campaign_id : ::String, "CampaignId", required: true

    # The actual time, in ISO 8601 format, when the activity was marked
    # CANCELLED or COMPLETED.
    member end_ : ::String, "End"

    # **Required.**
    # The unique identifier for the activity.
    member id : ::String, "Id", required: true

    # Specifies whether the activity succeeded. Possible values are SUCCESS
    # and FAIL.
    member result : ::String, "Result"

    # The scheduled start time, in ISO 8601 format, for the activity.
    member scheduled_start : ::String, "ScheduledStart"

    # The actual start time, in ISO 8601 format, of the activity.
    member start : ::String, "Start"

    # The current status of the activity. Possible values are: PENDING,
    # INITIALIZING, RUNNING, PAUSED, CANCELLED, and COMPLETED.
    member state : ::String, "State"

    # The total number of endpoints that the campaign successfully delivered
    # messages to.
    member successful_endpoint_count : ::Int32, "SuccessfulEndpointCount"

    # The total number of time zones that were completed.
    member timezones_completed_count : ::Int32, "TimezonesCompletedCount"

    # The total number of unique time zones that are in the segment for the
    # campaign.
    member timezones_total_count : ::Int32, "TimezonesTotalCount"

    # The total number of endpoints that the campaign attempted to deliver
    # messages to.
    member total_endpoint_count : ::Int32, "TotalEndpointCount"

    # The unique identifier for the campaign treatment that the activity
    # applies to. A treatment is a variation of a campaign that's used for
    # A/B testing of a campaign.
    member treatment_id : ::String, "TreatmentId"

    # A JSON object that contains metrics relating to the campaign execution
    # for this campaign activity. For information about the structure and
    # contents of the results, see [Standard Amazon Pinpoint analytics
    # metrics](https://docs.aws.amazon.com//pinpoint/latest/developerguide/analytics-standard-metrics.html)
    # in the *Amazon Pinpoint Developer Guide*.
    member execution_metrics : ::Hash(::String, ::String), "ExecutionMetrics"

    define_shape_methods
  end

  # Specifies address-based configuration settings for a message that's sent
  # directly to an endpoint.
  class AddressConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message body to use instead of the default message body. This
    # value overrides the default message body.
    member body_override : ::String, "BodyOverride"

    # The channel to use when sending the message.
    member channel_type : (AWS::Pinpoint::ChannelType | ::String), "ChannelType", converter: AWS::Pinpoint::Converters::ChannelType

    # An object that maps custom attributes to attributes for the address
    # and is attached to the message. Attribute names are case sensitive.
    #
    # For a push notification, this payload is added to the data.pinpoint
    # object. For an email or text message, this payload is added to
    # email/SMS delivery receipt event attributes.
    member context : ::Hash(::String, ::String), "Context"

    # The raw, JSON-formatted string to use as the payload for the message.
    # If specified, this value overrides all other values for the message.
    member raw_content : ::String, "RawContent"

    # A map of the message variables to merge with the variables specified
    # by properties of the DefaultMessage object. The variables specified in
    # this map take precedence over all other variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The message title to use instead of the default message title. This
    # value overrides the default message title.
    member title_override : ::String, "TitleOverride"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Alignment, Alignment,
    {Left, "LEFT", ""},
    {Center, "CENTER", ""},
    {Right, "RIGHT", ""},
  )

  # Specifies channel-specific content and settings for a message template
  # that can be used in push notifications that are sent through the ADM
  # (Amazon Device Messaging), Baidu (Baidu Cloud Push), or GCM (Firebase
  # Cloud Messaging, formerly Google Cloud Messaging) channel.
  class AndroidPushNotificationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if a recipient taps a push notification that's
    # based on the message template. Valid values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This action uses the deep-linking features of the
    #   Android platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The message body to use in a push notification that's based on the
    # message template.
    member body : ::String, "Body"

    # The URL of the large icon image to display in the content view of a
    # push notification that's based on the message template.
    member image_icon_url : ::String, "ImageIconUrl"

    # The URL of an image to display in a push notification that's based on
    # the message template.
    member image_url : ::String, "ImageUrl"

    # The raw, JSON-formatted string to use as the payload for a push
    # notification that's based on the message template. If specified, this
    # value overrides all other content for the message template.
    member raw_content : ::String, "RawContent"

    # The URL of the small icon image to display in the status bar and the
    # content view of a push notification that's based on the message
    # template.
    member small_image_icon_url : ::String, "SmallImageIconUrl"

    # The sound to play when a recipient receives a push notification that's
    # based on the message template. You can use the default stream or
    # specify the file name of a sound resource that's bundled in your app.
    # On an Android platform, the sound file must reside in /res/raw/.
    member sound : ::String, "Sound"

    # The title to use in a push notification that's based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "Title"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the Action property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # metric that applies to an application, and provides information about
  # that query.
  class ApplicationDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The last date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, that the data was retrieved for. This value
    # describes the associated metric and consists of two or more terms,
    # which are comprised of lowercase alphanumeric characters, separated by
    # a hyphen. For a list of possible values, see the [Amazon Pinpoint
    # Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", required: true

    # **Required.**
    # An array of objects that contains the results of the query. Each
    # object contains the value for the metric and metadata about that
    # value.
    member kpi_result : AWS::Pinpoint::BaseKpiResult, "KpiResult", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null for the
    # Application Metrics resource because the resource returns all results
    # in a single page.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The first date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Provides information about an application.
  class ApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the application.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member id : ::String, "Id", required: true

    # **Required.**
    # The display name of the application. This name is displayed as the
    # **Project name** on the Amazon Pinpoint console.
    member name : ::String, "Name", required: true

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the application. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The date and time when the Application was created.
    member creation_date : ::String, "CreationDate"

    define_shape_methods
  end

  # The default sending limits for journeys in the application. To override
  # these limits and define custom limits for a specific journey, use the
  # Journey resource.
  class ApplicationSettingsJourneyLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The daily number of messages that an endpoint can receive from all
    # journeys. The maximum value is 100. If set to 0, this limit will not
    # apply.
    member daily_cap : ::Int32, "DailyCap"

    # The default maximum number of messages that can be sent to an endpoint
    # during the specified timeframe for all journeys.
    member timeframe_cap : AWS::Pinpoint::JourneyTimeframeCap, "TimeframeCap"

    # The default maximum number of messages that a single journey can sent
    # to a single endpoint. The maximum value is 100. If set to 0, this
    # limit will not apply.
    member total_cap : ::Int32, "TotalCap"

    define_shape_methods
  end

  # Provides information about an application, including the default
  # settings for an application.
  class ApplicationSettingsResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", required: true

    # The settings for the AWS Lambda function to invoke by default as a
    # code hook for campaigns in the application. You can use this hook to
    # customize segments that are used by campaigns in the application.
    member campaign_hook : AWS::Pinpoint::CampaignHook, "CampaignHook"

    # The date and time, in ISO 8601 format, when the application's settings
    # were last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The default sending limits for campaigns in the application.
    member limits : AWS::Pinpoint::CampaignLimits, "Limits"

    # The default quiet time for campaigns in the application. Quiet time is
    # a specific time range when messages aren't sent to endpoints, if all
    # the following conditions are met:
    #
    # - The EndpointDemographic.Timezone property of the endpoint is set to
    #   a valid value.
    # - The current time in the endpoint's time zone is later than or equal
    #   to the time specified by the QuietTime.Start property for the
    #   application (or a campaign or journey that has custom quiet time
    #   settings).
    # - The current time in the endpoint's time zone is earlier than or
    #   equal to the time specified by the QuietTime.End property for the
    #   application (or a campaign or journey that has custom quiet time
    #   settings).
    #
    # If any of the preceding conditions isn't met, the endpoint will
    # receive messages from a campaign or journey, even if quiet time is
    # enabled.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    # The default sending limits for journeys in the application. These
    # limits apply to each journey for the application but can be
    # overridden, on a per journey basis, with the JourneyLimits resource.
    member journey_limits : AWS::Pinpoint::ApplicationSettingsJourneyLimits, "JourneyLimits"

    define_shape_methods
  end

  # Provides information about all of your applications.
  class ApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of responses, one for each application that was returned.
    member item : ::Array(AWS::Pinpoint::ApplicationResponse), "Item"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies attribute-based criteria for including or excluding endpoints
  # from a segment.
  class AttributeDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of segment dimension to use. Valid values are: INCLUSIVE -
    # endpoints that have attributes matching the values are included in the
    # segment.EXCLUSIVE - endpoints that have attributes matching the values
    # are excluded in the segment.CONTAINS - endpoints that have attributes'
    # substrings match the values are included in the segment.BEFORE -
    # endpoints with attributes read as ISO_INSTANT datetimes before the
    # value are included in the segment.AFTER - endpoints with attributes
    # read as ISO_INSTANT datetimes after the value are included in the
    # segment.ON - endpoints with attributes read as ISO_INSTANT dates on
    # the value are included in the segment. Time is ignored in this
    # comparison.BETWEEN - endpoints with attributes read as ISO_INSTANT
    # datetimes between the values are included in the segment.
    member attribute_type : (AWS::Pinpoint::AttributeType | ::String), "AttributeType", converter: AWS::Pinpoint::Converters::AttributeType

    # **Required.**
    # The criteria values to use for the segment dimension. Depending on the
    # value of the AttributeType property, endpoints are included or
    # excluded from the segment if their attribute values match the criteria
    # values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::AttributeType, AttributeType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
    {Contains, "CONTAINS", ""},
    {Before, "BEFORE", ""},
    {After, "AFTER", ""},
    {On, "ON", ""},
    {Between, "BETWEEN", ""},
  )

  # Provides information about the type and the names of attributes that
  # were removed from all the endpoints that are associated with an
  # application.
  class AttributesResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The type of attribute or attributes that were removed from the
    # endpoints. Valid values are:
    #
    # - endpoint-custom-attributes - Custom attributes that describe
    #   endpoints.
    # - endpoint-metric-attributes - Custom metrics that your app reports to
    #   Amazon Pinpoint for endpoints.
    # - endpoint-user-attributes - Custom attributes that describe users.
    member attribute_type : ::String, "AttributeType", required: true

    # An array that specifies the names of the attributes that were removed
    # from the endpoints.
    member attributes : ::Array(::String), "Attributes"

    define_shape_methods
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the status and settings of the Baidu (Baidu Cloud Push)
  # channel for an application.
  class BaiduChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The API key that you received from the Baidu Cloud Push service to
    # communicate with the service.
    member api_key : ::String, "ApiKey", required: true

    # Specifies whether to enable the Baidu channel for the application.
    member enabled : ::Bool, "Enabled"

    # **Required.**
    # The secret key that you received from the Baidu Cloud Push service to
    # communicate with the service.
    member secret_key : ::String, "SecretKey", required: true

    define_shape_methods
  end

  # Provides information about the status and settings of the Baidu (Baidu
  # Cloud Push) channel for an application.
  class BaiduChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the Baidu channel
    # applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the Baidu channel was enabled.
    member creation_date : ::String, "CreationDate"

    # **Required.**
    # The API key that you received from the Baidu Cloud Push service to
    # communicate with the service.
    member credential : ::String, "Credential", required: true

    # Specifies whether the Baidu channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the Baidu channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the Baidu channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the Baidu channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the Baidu channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the Baidu channel, this value is BAIDU.
    member platform : ::String, "Platform", required: true

    # The current version of the Baidu channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the settings for a one-time message that's sent directly to an
  # endpoint through the Baidu (Baidu Cloud Push) channel.
  class BaiduMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if the recipient taps the push notification. Valid
    # values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This action uses the deep-linking features of the
    #   Android platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The body of the notification message.
    member body : ::String, "Body"

    # The JSON data payload to use for the push notification, if the
    # notification is a silent push notification. This payload is added to
    # the data.pinpoint.jsonBody object of the notification.
    member data : ::Hash(::String, ::String), "Data"

    # The icon image name of the asset saved in your app.
    member icon_reference : ::String, "IconReference"

    # The URL of the large icon image to display in the content view of the
    # push notification.
    member image_icon_url : ::String, "ImageIconUrl"

    # The URL of an image to display in the push notification.
    member image_url : ::String, "ImageUrl"

    # The raw, JSON-formatted string to use as the payload for the
    # notification message. If specified, this value overrides all other
    # content for the message.
    member raw_content : ::String, "RawContent"

    # Specifies whether the notification is a silent push notification,
    # which is a push notification that doesn't display on a recipient's
    # device. Silent push notifications can be used for cases such as
    # updating an app's configuration or supporting phone home
    # functionality.
    member silent_push : ::Bool, "SilentPush"

    # The URL of the small icon image to display in the status bar and the
    # content view of the push notification.
    member small_image_icon_url : ::String, "SmallImageIconUrl"

    # The sound to play when the recipient receives the push notification.
    # You can use the default stream or specify the file name of a sound
    # resource that's bundled in your app. On an Android platform, the sound
    # file must reside in /res/raw/.
    member sound : ::String, "Sound"

    # The default message variables to use in the notification message. You
    # can override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The amount of time, in seconds, that the Baidu Cloud Push service
    # should store the message if the recipient's device is offline. The
    # default value and maximum supported time is 604,800 seconds (7 days).
    member time_to_live : ::Int32, "TimeToLive"

    # The title to display above the notification message on the recipient's
    # device.
    member title : ::String, "Title"

    # The URL to open in the recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # metric that applies to an application, campaign, or journey.
  class BaseKpiResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects that provides the results of a query that
    # retrieved the data for a standard metric that applies to an
    # application, campaign, or journey.
    member rows : ::Array(AWS::Pinpoint::ResultRow), "Rows", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::ButtonAction, ButtonAction,
    {Link, "LINK", ""},
    {DeepLink, "DEEP_LINK", ""},
    {Close, "CLOSE", ""},
  )

  # Specifies the contents of a message that's sent through a custom channel
  # to recipients of a campaign.
  class CampaignCustomMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The raw, JSON-formatted string to use as the payload for the message.
    # The maximum size is 5 KB.
    member data : ::String, "Data"

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # metric that applies to a campaign, and provides information about that
  # query.
  class CampaignDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the campaign that the metric applies to.
    member campaign_id : ::String, "CampaignId", required: true

    # **Required.**
    # The last date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, that the data was retrieved for. This value
    # describes the associated metric and consists of two or more terms,
    # which are comprised of lowercase alphanumeric characters, separated by
    # a hyphen. For a list of possible values, see the [Amazon Pinpoint
    # Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", required: true

    # **Required.**
    # An array of objects that contains the results of the query. Each
    # object contains the value for the metric and metadata about that
    # value.
    member kpi_result : AWS::Pinpoint::BaseKpiResult, "KpiResult", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null for the Campaign
    # Metrics resource because the resource returns all results in a single
    # page.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The first date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Specifies the content and "From" address for an email message that's
  # sent to recipients of a campaign.
  class CampaignEmailMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the email for recipients whose email clients don't render
    # HTML content.
    member body : ::String, "Body"

    # The verified email address to send the email from. The default address
    # is the FromAddress specified for the email channel for the
    # application.
    member from_address : ::String, "FromAddress"

    # The list of
    # [MessageHeaders](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-campaigns-campaign-id.html#apps-application-id-campaigns-campaign-id-model-messageheader)
    # for the email. You can have up to 15 MessageHeaders for each email.
    member headers : ::Array(AWS::Pinpoint::MessageHeader), "Headers"

    # The body of the email, in HTML format, for recipients whose email
    # clients render HTML content.
    member html_body : ::String, "HtmlBody"

    # The subject line, or title, of the email.
    member title : ::String, "Title"

    define_shape_methods
  end

  # Specifies the settings for events that cause a campaign to be sent.
  class CampaignEventFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dimension settings of the event filter for the campaign.
    member dimensions : AWS::Pinpoint::EventDimensions, "Dimensions", required: true

    # **Required.**
    # The type of event that causes the campaign to be sent. Valid values
    # are: SYSTEM, sends the campaign when a system event occurs; and,
    # ENDPOINT, sends the campaign when an endpoint event (Events resource)
    # occurs.
    member filter_type : (AWS::Pinpoint::FilterType | ::String), "FilterType", converter: AWS::Pinpoint::Converters::FilterType, required: true

    define_shape_methods
  end

  # Specifies settings for invoking an AWS Lambda function that customizes a
  # segment for a campaign.
  class CampaignHook
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name or Amazon Resource Name (ARN) of the AWS Lambda function that
    # Amazon Pinpoint invokes to customize a segment for a campaign.
    member lambda_function_name : ::String, "LambdaFunctionName"

    # The mode that Amazon Pinpoint uses to invoke the AWS Lambda function.
    # Possible values are:
    #
    # - FILTER - Invoke the function to customize the segment that's used by
    #   a campaign.
    # - DELIVERY - (Deprecated) Previously, invoked the function to send a
    #   campaign through a custom channel. This functionality is not
    #   supported anymore. To send a campaign through a custom channel, use
    #   the CustomDeliveryConfiguration and CampaignCustomMessage objects of
    #   the campaign.
    member mode : (AWS::Pinpoint::Mode | ::String), "Mode", converter: AWS::Pinpoint::Converters::Mode

    # The web URL that Amazon Pinpoint calls to invoke the AWS Lambda
    # function over HTTPS.
    member web_url : ::String, "WebUrl"

    define_shape_methods
  end

  # In-app message configuration.
  class CampaignInAppMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message body of the notification, the email body or the text
    # message.
    member body : ::String, "Body"

    # In-app message content.
    member content : ::Array(AWS::Pinpoint::InAppMessageContent), "Content"

    # Custom config to be sent to client.
    member custom_config : ::Hash(::String, ::String), "CustomConfig"

    # In-app message layout.
    member layout : (AWS::Pinpoint::Layout | ::String), "Layout", converter: AWS::Pinpoint::Converters::Layout

    define_shape_methods
  end

  # For a campaign, specifies limits on the messages that the campaign can
  # send. For an application, specifies the default limits for messages that
  # campaigns in the application can send.
  class CampaignLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of messages that a campaign can send to a single
    # endpoint during a 24-hour period. For an application, this value
    # specifies the default limit for the number of messages that campaigns
    # and journeys can send to a single endpoint during a 24-hour period.
    # The maximum value is 100.
    member daily : ::Int32, "Daily"

    # The maximum amount of time, in seconds, that a campaign can attempt to
    # deliver a message after the scheduled start time for the campaign. The
    # minimum value is 60 seconds.
    member maximum_duration : ::Int32, "MaximumDuration"

    # The maximum number of messages that a campaign can send each second.
    # For an application, this value specifies the default limit for the
    # number of messages that campaigns can send each second. The minimum
    # value is 1. The maximum value is 20,000.
    member messages_per_second : ::Int32, "MessagesPerSecond"

    # The maximum number of messages that a campaign can send to a single
    # endpoint during the course of the campaign. If a campaign recurs, this
    # setting applies to all runs of the campaign. The maximum value is 100.
    member total : ::Int32, "Total"

    # The maximum total number of messages that the campaign can send per
    # user session.
    member session : ::Int32, "Session"

    define_shape_methods
  end

  # Provides information about the status, configuration, and other settings
  # for a campaign.
  class CampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of responses, one for each treatment that you defined for the
    # campaign, in addition to the default treatment.
    member additional_treatments : ::Array(AWS::Pinpoint::TreatmentResource), "AdditionalTreatments"

    # **Required.**
    # The unique identifier for the application that the campaign applies
    # to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the campaign.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date, in ISO 8601 format, when the campaign was created.
    member creation_date : ::String, "CreationDate", required: true

    # The delivery configuration settings for sending the campaign through a
    # custom channel.
    member custom_delivery_configuration : AWS::Pinpoint::CustomDeliveryConfiguration, "CustomDeliveryConfiguration"

    # The current status of the campaign's default treatment. This value
    # exists only for campaigns that have more than one treatment.
    member default_state : AWS::Pinpoint::CampaignState, "DefaultState"

    # The custom description of the campaign.
    member description : ::String, "Description"

    # The allocated percentage of users (segment members) who shouldn't
    # receive messages from the campaign.
    member holdout_percent : ::Int32, "HoldoutPercent"

    # The settings for the AWS Lambda function to use as a code hook for the
    # campaign. You can use this hook to customize the segment that's used
    # by the campaign.
    member hook : AWS::Pinpoint::CampaignHook, "Hook"

    # **Required.**
    # The unique identifier for the campaign.
    member id : ::String, "Id", required: true

    # Specifies whether the campaign is paused. A paused campaign doesn't
    # run unless you resume it by changing this value to false.
    member is_paused : ::Bool, "IsPaused"

    # **Required.**
    # The date, in ISO 8601 format, when the campaign was last modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The messaging limits for the campaign.
    member limits : AWS::Pinpoint::CampaignLimits, "Limits"

    # The message configuration settings for the campaign.
    member message_configuration : AWS::Pinpoint::MessageConfiguration, "MessageConfiguration"

    # The name of the campaign.
    member name : ::String, "Name"

    # The schedule settings for the campaign.
    member schedule : AWS::Pinpoint::Schedule, "Schedule"

    # **Required.**
    # The unique identifier for the segment that's associated with the
    # campaign.
    member segment_id : ::String, "SegmentId", required: true

    # **Required.**
    # The version number of the segment that's associated with the campaign.
    member segment_version : ::Int32, "SegmentVersion", required: true

    # The current status of the campaign.
    member state : AWS::Pinpoint::CampaignState, "State"

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the campaign. Each tag consists of a required
    # tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The message template that’s used for the campaign.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # The custom description of the default treatment for the campaign.
    member treatment_description : ::String, "TreatmentDescription"

    # The custom name of the default treatment for the campaign, if the
    # campaign has multiple treatments. A *treatment* is a variation of a
    # campaign that's used for A/B testing.
    member treatment_name : ::String, "TreatmentName"

    # The version number of the campaign.
    member version : ::Int32, "Version"

    # Defines the priority of the campaign, used to decide the order of
    # messages displayed to user if there are multiple messages scheduled to
    # be displayed at the same moment.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  # Specifies the content and settings for an SMS message that's sent to
  # recipients of a campaign.
  class CampaignSmsMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the SMS message.
    member body : ::String, "Body"

    # The SMS message type. Valid values are TRANSACTIONAL (for messages
    # that are critical or time-sensitive, such as a one-time passwords) and
    # PROMOTIONAL (for messsages that aren't critical or time-sensitive,
    # such as marketing messages).
    member message_type : (AWS::Pinpoint::MessageType | ::String), "MessageType", converter: AWS::Pinpoint::Converters::MessageType

    # The long code to send the SMS message from. This value should be one
    # of the dedicated long codes that's assigned to your AWS account.
    # Although it isn't required, we recommend that you specify the long
    # code using an E.164 format to ensure prompt and accurate delivery of
    # the message. For example, +12065550100.
    member origination_number : ::String, "OriginationNumber"

    # The sender ID to display on recipients' devices when they receive the
    # SMS message.
    member sender_id : ::String, "SenderId"

    # The entity ID or Principal Entity (PE) id received from the regulatory
    # body for sending SMS in your country.
    member entity_id : ::String, "EntityId"

    # The template ID received from the regulatory body for sending SMS in
    # your country.
    member template_id : ::String, "TemplateId"

    define_shape_methods
  end

  # Provides information about the status of a campaign.
  class CampaignState
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current status of the campaign, or the current status of a
    # treatment that belongs to an A/B test campaign.
    #
    # If a campaign uses A/B testing, the campaign has a status of COMPLETED
    # only if all campaign treatments have a status of COMPLETED. If you
    # delete the segment that's associated with a campaign, the campaign
    # fails and has a status of DELETED.
    member campaign_status : (AWS::Pinpoint::CampaignStatus | ::String), "CampaignStatus", converter: AWS::Pinpoint::Converters::CampaignStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::CampaignStatus, CampaignStatus,
    {Scheduled, "SCHEDULED", ""},
    {Executing, "EXECUTING", ""},
    {PendingNextRun, "PENDING_NEXT_RUN", ""},
    {Completed, "COMPLETED", ""},
    {Paused, "PAUSED", ""},
    {Deleted, "DELETED", ""},
    {Invalid, "INVALID", ""},
  )

  # Provides information about the configuration and other settings for all
  # the campaigns that are associated with an application.
  class CampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each campaign that's associated with
    # the application.
    member item : ::Array(AWS::Pinpoint::CampaignResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Provides information about the general settings and status of a channel
  # for an application.
  class ChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application.
    member application_id : ::String, "ApplicationId"

    # The date and time, in ISO 8601 format, when the channel was enabled.
    member creation_date : ::String, "CreationDate"

    # Specifies whether the channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the channel. This property is retained
    # only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time, in ISO 8601 format, when the channel was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The current version of the channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::ChannelType, ChannelType,
    {Push, "PUSH", ""},
    {Gcm, "GCM", ""},
    {Apns, "APNS", ""},
    {ApnsSandbox, "APNS_SANDBOX", ""},
    {ApnsVoip, "APNS_VOIP", ""},
    {ApnsVoipSandbox, "APNS_VOIP_SANDBOX", ""},
    {Adm, "ADM", ""},
    {Sms, "SMS", ""},
    {Voice, "VOICE", ""},
    {Email, "EMAIL", ""},
    {Baidu, "BAIDU", ""},
    {Custom, "CUSTOM", ""},
    {InApp, "IN_APP", ""},
  )

  # Provides information about the general settings and status of all
  # channels for an application, including channels that aren't enabled for
  # the application.
  class ChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A map that contains a multipart response for each channel. For each
    # item in this object, the ChannelType is the key and the Channel is the
    # value.
    member channels : ::Hash(::String, AWS::Pinpoint::ChannelResponse), "Channels", required: true

    define_shape_methods
  end

  # The time when a journey will not send messages. QuietTime should be
  # configured first and SendingSchedule should be set to true.
  class ClosedDays
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Rules for the Email channel.
    member email : ::Array(AWS::Pinpoint::ClosedDaysRule), "EMAIL"

    # Rules for the SMS channel.
    member sms : ::Array(AWS::Pinpoint::ClosedDaysRule), "SMS"

    # Rules for the Push channel.
    member push : ::Array(AWS::Pinpoint::ClosedDaysRule), "PUSH"

    # Rules for the Voice channel.
    member voice : ::Array(AWS::Pinpoint::ClosedDaysRule), "VOICE"

    # Rules for the Custom channel.
    member custom : ::Array(AWS::Pinpoint::ClosedDaysRule), "CUSTOM"

    define_shape_methods
  end

  # Specifies the rule settings for when messages can't be sent.
  class ClosedDaysRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the closed day rule.
    member name : ::String, "Name"

    # Start DateTime ISO 8601 format
    member start_date_time : ::String, "StartDateTime"

    # End DateTime ISO 8601 format
    member end_date_time : ::String, "EndDateTime"

    define_shape_methods
  end

  # Specifies the conditions to evaluate for an activity in a journey, and
  # how to evaluate those conditions.
  class Condition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The conditions to evaluate for the activity.
    member conditions : ::Array(AWS::Pinpoint::SimpleCondition), "Conditions"

    # Specifies how to handle multiple conditions for the activity. For
    # example, if you specify two conditions for an activity, whether both
    # or only one of the conditions must be met for the activity to be
    # performed.
    member operator : (AWS::Pinpoint::Operator | ::String), "Operator", converter: AWS::Pinpoint::Converters::Operator

    define_shape_methods
  end

  # Specifies the settings for a yes/no split activity in a journey. This
  # type of activity sends participants down one of two paths in a journey,
  # based on conditions that you specify.
  #
  # **Note:**
  #
  # To create yes/no split activities that send participants down different
  # paths based on push notification events (such as Open or Received
  # events), your mobile app has to specify the User ID and Endpoint ID
  # values. For more information, see [Integrating Amazon Pinpoint with your
  # application](https://docs.aws.amazon.com/pinpoint/latest/developerguide/integrate.html)
  # in the *Amazon Pinpoint Developer Guide*.
  class ConditionalSplitActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The conditions that define the paths for the activity, and the
    # relationship between the conditions.
    member condition : AWS::Pinpoint::Condition, "Condition"

    # The amount of time to wait before determining whether the conditions
    # are met, or the date and time when Amazon Pinpoint determines whether
    # the conditions are met.
    member evaluation_wait_time : AWS::Pinpoint::WaitTime, "EvaluationWaitTime"

    # The unique identifier for the activity to perform if the conditions
    # aren't met.
    member false_activity : ::String, "FalseActivity"

    # The unique identifier for the activity to perform if the conditions
    # are met.
    member true_activity : ::String, "TrueActivity"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  class ContactCenterActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the next activity to perform after the this
    # activity.
    member next_activity : ::String, "NextActivity"

    define_shape_methods
  end

  class CreateAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_application_request : AWS::Pinpoint::CreateApplicationRequest, "CreateApplicationRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_response : AWS::Pinpoint::ApplicationResponse, "ApplicationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the display name of an application and the tags to associate
  # with the application.
  class CreateApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The display name of the application. This name is displayed as the
    # **Project name** on the Amazon Pinpoint console.
    member name : ::String, "Name", required: true

    # A string-to-string map of key-value pairs that defines the tags to
    # associate with the application. Each tag consists of a required tag
    # key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  class CreateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member write_campaign_request : AWS::Pinpoint::WriteCampaignRequest, "WriteCampaignRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_response : AWS::Pinpoint::CampaignResponse, "CampaignResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email_template_request : AWS::Pinpoint::EmailTemplateRequest, "EmailTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  class CreateEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_template_message_body : AWS::Pinpoint::CreateTemplateMessageBody, "CreateTemplateMessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member export_job_request : AWS::Pinpoint::ExportJobRequest, "ExportJobRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member export_job_response : AWS::Pinpoint::ExportJobResponse, "ExportJobResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member import_job_request : AWS::Pinpoint::ImportJobRequest, "ImportJobRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member import_job_response : AWS::Pinpoint::ImportJobResponse, "ImportJobResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateInAppTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member in_app_template_request : AWS::Pinpoint::InAppTemplateRequest, "InAppTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  class CreateInAppTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member template_create_message_body : AWS::Pinpoint::TemplateCreateMessageBody, "TemplateCreateMessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member write_journey_request : AWS::Pinpoint::WriteJourneyRequest, "WriteJourneyRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_response : AWS::Pinpoint::JourneyResponse, "JourneyResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreatePushTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member push_notification_template_request : AWS::Pinpoint::PushNotificationTemplateRequest, "PushNotificationTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  class CreatePushTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_template_message_body : AWS::Pinpoint::CreateTemplateMessageBody, "CreateTemplateMessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateRecommenderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_recommender_configuration : AWS::Pinpoint::CreateRecommenderConfigurationShape, "CreateRecommenderConfiguration", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateRecommenderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member recommender_configuration_response : AWS::Pinpoint::RecommenderConfigurationResponse, "RecommenderConfigurationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies Amazon Pinpoint configuration settings for retrieving and
  # processing recommendation data from a recommender model.
  class CreateRecommenderConfigurationShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of key-value pairs that defines 1-10 custom endpoint or user
    # attributes, depending on the value for the
    # RecommendationProviderIdType property. Each of these attributes
    # temporarily stores a recommended item that's retrieved from the
    # recommender model and sent to an AWS Lambda function for additional
    # processing. Each attribute can be used as a message variable in a
    # message template.
    #
    # In the map, the key is the name of a custom attribute and the value is
    # a custom display name for that attribute. The display name appears in
    # the **Attribute finder** of the template editor on the Amazon Pinpoint
    # console. The following restrictions apply to these names:
    #
    # - An attribute name must start with a letter or number and it can
    #   contain up to 50 characters. The characters can be letters, numbers,
    #   underscores (_), or hyphens (-). Attribute names are case sensitive
    #   and must be unique.
    # - An attribute display name must start with a letter or number and it
    #   can contain up to 25 characters. The characters can be letters,
    #   numbers, spaces, underscores (_), or hyphens (-).
    #
    # This object is required if the configuration invokes an AWS Lambda
    # function (RecommendationTransformerUri) to process recommendation
    # data. Otherwise, don't include this object in your request.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # A custom description of the configuration for the recommender model.
    # The description can contain up to 128 characters. The characters can
    # be letters, numbers, spaces, or the following symbols: _ ; () , ‐.
    member description : ::String, "Description"

    # A custom name of the configuration for the recommender model. The name
    # must start with a letter or number and it can contain up to 128
    # characters. The characters can be letters, numbers, spaces,
    # underscores (_), or hyphens (-).
    member name : ::String, "Name"

    # The type of Amazon Pinpoint ID to associate with unique user IDs in
    # the recommender model. This value enables the model to use attribute
    # and event data that’s specific to a particular endpoint or user in
    # an Amazon Pinpoint application. Valid values are:
    #
    # - PINPOINT_ENDPOINT_ID - Associate each user in the model with a
    #   particular endpoint in Amazon Pinpoint. The data is correlated based
    #   on endpoint IDs in Amazon Pinpoint. This is the default value.
    # - PINPOINT_USER_ID - Associate each user in the model with a
    #   particular user and endpoint in Amazon Pinpoint. The data is
    #   correlated based on user IDs in Amazon Pinpoint. If you specify this
    #   value, an endpoint definition in Amazon Pinpoint has to specify both
    #   a user ID (UserId) and an endpoint ID. Otherwise, messages won’t
    #   be sent to the user's endpoint.
    member recommendation_provider_id_type : ::String, "RecommendationProviderIdType"

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to retrieve
    # recommendation data from the recommender model.
    member recommendation_provider_role_arn : ::String, "RecommendationProviderRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommender model to retrieve
    # recommendation data from. This value must match the ARN of an Amazon
    # Personalize campaign.
    member recommendation_provider_uri : ::String, "RecommendationProviderUri", required: true

    # The name or Amazon Resource Name (ARN) of the AWS Lambda function to
    # invoke for additional processing of recommendation data that's
    # retrieved from the recommender model.
    member recommendation_transformer_uri : ::String, "RecommendationTransformerUri"

    # A custom display name for the standard endpoint or user attribute
    # (RecommendationItems) that temporarily stores recommended items for
    # each endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This value is required if the
    # configuration doesn't invoke an AWS Lambda function
    # (RecommendationTransformerUri) to perform additional processing of
    # recommendation data.
    #
    # This name appears in the **Attribute finder** of the template editor
    # on the Amazon Pinpoint console. The name can contain up to 25
    # characters. The characters can be letters, numbers, spaces,
    # underscores (_), or hyphens (-). These restrictions don't apply to
    # attribute values.
    member recommendations_display_name : ::String, "RecommendationsDisplayName"

    # The number of recommended items to retrieve from the model for each
    # endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This number determines how many
    # recommended items are available for use in message variables. The
    # minimum value is 1. The maximum value is 5. The default value is 5.
    #
    # To use multiple recommended items and custom attributes with message
    # variables, you have to use an AWS Lambda function
    # (RecommendationTransformerUri) to perform additional processing of
    # recommendation data.
    member recommendations_per_message : ::Int32, "RecommendationsPerMessage"

    define_shape_methods
  end

  class CreateSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member write_segment_request : AWS::Pinpoint::WriteSegmentRequest, "WriteSegmentRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateSegmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segment_response : AWS::Pinpoint::SegmentResponse, "SegmentResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateSmsTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sms_template_request : AWS::Pinpoint::SMSTemplateRequest, "SMSTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    define_shape_methods
  end

  class CreateSmsTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_template_message_body : AWS::Pinpoint::CreateTemplateMessageBody, "CreateTemplateMessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Provides information about a request to create a message template.
  class CreateTemplateMessageBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template that was
    # created.
    member arn : ::String, "Arn"

    # The message that's returned from the API for the request to create the
    # message template.
    member message : ::String, "Message"

    # The unique identifier for the request to create the message template.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  class CreateVoiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    member voice_template_request : AWS::Pinpoint::VoiceTemplateRequest, "VoiceTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class CreateVoiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member create_template_message_body : AWS::Pinpoint::CreateTemplateMessageBody, "CreateTemplateMessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the delivery configuration settings for sending a campaign or
  # campaign treatment through a custom channel. This object is required if
  # you use the CampaignCustomMessage object to define the message to send
  # for the campaign or campaign treatment.
  class CustomDeliveryConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination to send the campaign or treatment to. This value can
    # be one of the following:
    #
    # - The name or Amazon Resource Name (ARN) of an AWS Lambda function to
    #   invoke to handle delivery of the campaign or treatment.
    # - The URL for a web application or service that supports HTTPS and can
    #   receive the message. The URL has to be a full URL, including the
    #   HTTPS protocol.
    member delivery_uri : ::String, "DeliveryUri", required: true

    # The types of endpoints to send the campaign or treatment to. Each
    # valid value maps to a type of channel that you can associate with an
    # endpoint by using the ChannelType property of an endpoint.
    member endpoint_types : ::Array((AWS::Pinpoint::EndpointTypesElement | ::String)), "EndpointTypes", converter: ::JSON::ArrayConverter(AWS::Pinpoint::Converters::EndpointTypesElement)

    define_shape_methods
  end

  # The settings for a custom message activity. This type of activity calls
  # an AWS Lambda function or web hook that sends messages to participants.
  class CustomMessageActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination to send the campaign or treatment to. This value can
    # be one of the following:
    #
    # - The name or Amazon Resource Name (ARN) of an AWS Lambda function to
    #   invoke to handle delivery of the campaign or treatment.
    # - The URL for a web application or service that supports HTTPS and can
    #   receive the message. The URL has to be a full URL, including the
    #   HTTPS protocol.
    member delivery_uri : ::String, "DeliveryUri"

    # The types of endpoints to send the custom message to. Each valid value
    # maps to a type of channel that you can associate with an endpoint by
    # using the ChannelType property of an endpoint.
    member endpoint_types : ::Array((AWS::Pinpoint::EndpointTypesElement | ::String)), "EndpointTypes", converter: ::JSON::ArrayConverter(AWS::Pinpoint::Converters::EndpointTypesElement)

    # Specifies the message data included in a custom channel message that's
    # sent to participants in a journey.
    member message_config : AWS::Pinpoint::JourneyCustomMessage, "MessageConfig"

    # The unique identifier for the next activity to perform, after Amazon
    # Pinpoint calls the AWS Lambda function or web hook.
    member next_activity : ::String, "NextActivity"

    # The name of the custom message template to use for the message. If
    # specified, this value must match the name of an existing message
    # template.
    member template_name : ::String, "TemplateName"

    # The unique identifier for the version of the message template to use
    # for the message. If specified, this value must match the identifier
    # for an existing template version. To retrieve a list of versions and
    # version identifiers for a template, use the Template Versions
    # resource.
    #
    # If you don't specify a value for this property, Amazon Pinpoint uses
    # the *active version* of the template. The *active version* is
    # typically the version of a template that's been most recently reviewed
    # and approved for use, depending on your workflow. It isn't necessarily
    # the latest version of a template.
    member template_version : ::String, "TemplateVersion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # Default button configuration.
  class DefaultButtonConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The background color of the button.
    member background_color : ::String, "BackgroundColor"

    # The border radius of the button.
    member border_radius : ::Int32, "BorderRadius"

    # **Required.**
    # Action triggered by the button.
    member button_action : (AWS::Pinpoint::ButtonAction | ::String), "ButtonAction", converter: AWS::Pinpoint::Converters::ButtonAction, required: true

    # Button destination.
    member link : ::String, "Link"

    # **Required.**
    # Button text.
    member text : ::String, "Text", required: true

    # The text color of the button.
    member text_color : ::String, "TextColor"

    define_shape_methods
  end

  # Specifies the default message for all channels.
  class DefaultMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default body of the message.
    member body : ::String, "Body"

    # The default message variables to use in the message. You can override
    # these default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    define_shape_methods
  end

  # Specifies the default settings and content for a push notification
  # that's sent directly to an endpoint.
  class DefaultPushNotificationMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default action to occur if a recipient taps the push notification.
    # Valid values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This setting uses the deep-linking features of the iOS
    #   and Android platforms.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The default body of the notification message.
    member body : ::String, "Body"

    # The JSON data payload to use for the default push notification, if the
    # notification is a silent push notification. This payload is added to
    # the data.pinpoint.jsonBody object of the notification.
    member data : ::Hash(::String, ::String), "Data"

    # Specifies whether the default notification is a silent push
    # notification, which is a push notification that doesn't display on a
    # recipient's device. Silent push notifications can be used for cases
    # such as updating an app's configuration or delivering messages to an
    # in-app notification center.
    member silent_push : ::Bool, "SilentPush"

    # The default message variables to use in the notification message. You
    # can override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The default title to display above the notification message on a
    # recipient's device.
    member title : ::String, "Title"

    # The default URL to open in a recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Specifies the default settings and content for a message template that
  # can be used in messages that are sent through a push notification
  # channel.
  class DefaultPushNotificationTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if a recipient taps a push notification that's
    # based on the message template. Valid values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This setting uses the deep-linking features of the iOS
    #   and Android platforms.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The message body to use in push notifications that are based on the
    # message template.
    member body : ::String, "Body"

    # The sound to play when a recipient receives a push notification that's
    # based on the message template. You can use the default stream or
    # specify the file name of a sound resource that's bundled in your app.
    # On an Android platform, the sound file must reside in /res/raw/.
    #
    # For an iOS platform, this value is the key for the name of a sound
    # file in your app's main bundle or the Library/Sounds folder in your
    # app's data container. If the sound file can't be found or you specify
    # default for the value, the system plays the default alert sound.
    member sound : ::String, "Sound"

    # The title to use in push notifications that are based on the message
    # template. This title appears above the notification message on a
    # recipient's device.
    member title : ::String, "Title"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps a push notification that's based on the message
    # template and the value of the Action property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  class DeleteAdmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteAdmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member adm_channel_response : AWS::Pinpoint::ADMChannelResponse, "ADMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteApnsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteApnsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_channel_response : AWS::Pinpoint::APNSChannelResponse, "APNSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteApnsSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteApnsSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_sandbox_channel_response : AWS::Pinpoint::APNSSandboxChannelResponse, "APNSSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteApnsVoipChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteApnsVoipChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_channel_response : AWS::Pinpoint::APNSVoipChannelResponse, "APNSVoipChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteApnsVoipSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteApnsVoipSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_sandbox_channel_response : AWS::Pinpoint::APNSVoipSandboxChannelResponse, "APNSVoipSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_response : AWS::Pinpoint::ApplicationResponse, "ApplicationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteBaiduChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteBaiduChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member baidu_channel_response : AWS::Pinpoint::BaiduChannelResponse, "BaiduChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    define_shape_methods
  end

  class DeleteCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_response : AWS::Pinpoint::CampaignResponse, "CampaignResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteEmailChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteEmailChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email_channel_response : AWS::Pinpoint::EmailChannelResponse, "EmailChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeleteEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The case insensitive unique identifier for the endpoint. The
    # identifier can't contain `$`, `{` or `}`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class DeleteEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint_response : AWS::Pinpoint::EndpointResponse, "EndpointResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event_stream : AWS::Pinpoint::EventStream, "EventStream", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteGcmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteGcmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member gcm_channel_response : AWS::Pinpoint::GCMChannelResponse, "GCMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteInAppTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeleteInAppTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    define_shape_methods
  end

  class DeleteJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_response : AWS::Pinpoint::JourneyResponse, "JourneyResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeletePushTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeletePushTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteRecommenderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the recommender model configuration. This
    # identifier is displayed as the **Recommender ID** on the Amazon
    # Pinpoint console.
    member recommender_id : ::String, "RecommenderId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderId"}

    define_shape_methods
  end

  class DeleteRecommenderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member recommender_configuration_response : AWS::Pinpoint::RecommenderConfigurationResponse, "RecommenderConfigurationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    define_shape_methods
  end

  class DeleteSegmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segment_response : AWS::Pinpoint::SegmentResponse, "SegmentResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteSmsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteSmsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sms_channel_response : AWS::Pinpoint::SMSChannelResponse, "SMSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteSmsTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeleteSmsTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteUserEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class DeleteUserEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoints_response : AWS::Pinpoint::EndpointsResponse, "EndpointsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteVoiceChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class DeleteVoiceChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member voice_channel_response : AWS::Pinpoint::VoiceChannelResponse, "VoiceChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class DeleteVoiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class DeleteVoiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::DeliveryStatus, DeliveryStatus,
    {Successful, "SUCCESSFUL", ""},
    {Throttled, "THROTTLED", ""},
    {TemporaryFailure, "TEMPORARY_FAILURE", ""},
    {PermanentFailure, "PERMANENT_FAILURE", ""},
    {UnknownFailure, "UNKNOWN_FAILURE", ""},
    {OptOut, "OPT_OUT", ""},
    {Duplicate, "DUPLICATE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::DimensionType, DimensionType,
    {Inclusive, "INCLUSIVE", ""},
    {Exclusive, "EXCLUSIVE", ""},
  )

  # Specifies the settings and content for the default message and any
  # default messages that you tailored for specific channels.
  class DirectMessageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The default push notification message for the ADM (Amazon Device
    # Messaging) channel. This message overrides the default push
    # notification message (DefaultPushNotificationMessage).
    member adm_message : AWS::Pinpoint::ADMMessage, "ADMMessage"

    # The default push notification message for the APNs (Apple Push
    # Notification service) channel. This message overrides the default push
    # notification message (DefaultPushNotificationMessage).
    member apns_message : AWS::Pinpoint::APNSMessage, "APNSMessage"

    # The default push notification message for the Baidu (Baidu Cloud Push)
    # channel. This message overrides the default push notification message
    # (DefaultPushNotificationMessage).
    member baidu_message : AWS::Pinpoint::BaiduMessage, "BaiduMessage"

    # The default message for all channels.
    member default_message : AWS::Pinpoint::DefaultMessage, "DefaultMessage"

    # The default push notification message for all push notification
    # channels.
    member default_push_notification_message : AWS::Pinpoint::DefaultPushNotificationMessage, "DefaultPushNotificationMessage"

    # The default message for the email channel. This message overrides the
    # default message (DefaultMessage).
    member email_message : AWS::Pinpoint::EmailMessage, "EmailMessage"

    # The default push notification message for the GCM channel, which is
    # used to send notifications through the Firebase Cloud Messaging (FCM),
    # formerly Google Cloud Messaging (GCM), service. This message overrides
    # the default push notification message
    # (DefaultPushNotificationMessage).
    member gcm_message : AWS::Pinpoint::GCMMessage, "GCMMessage"

    # The default message for the SMS channel. This message overrides the
    # default message (DefaultMessage).
    member sms_message : AWS::Pinpoint::SMSMessage, "SMSMessage"

    # The default message for the voice channel. This message overrides the
    # default message (DefaultMessage).
    member voice_message : AWS::Pinpoint::VoiceMessage, "VoiceMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Duration, Duration,
    {Hr24, "HR_24", ""},
    {Day7, "DAY_7", ""},
    {Day14, "DAY_14", ""},
    {Day30, "DAY_30", ""},
  )

  # Specifies the status and settings of the email channel for an
  # application.
  class EmailChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The [Amazon SES configuration
    # set](https://docs.aws.amazon.com/ses/latest/APIReference/API_ConfigurationSet.html)
    # that you want to apply to messages that you send through the channel.
    member configuration_set : ::String, "ConfigurationSet"

    # Specifies whether to enable the email channel for the application.
    member enabled : ::Bool, "Enabled"

    # **Required.**
    # The verified email address that you want to send email from when you
    # send email through the channel.
    member from_address : ::String, "FromAddress", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the identity, verified with Amazon
    # Simple Email Service (Amazon SES), that you want to use when you send
    # email through the channel.
    member identity : ::String, "Identity", required: true

    # The ARN of the AWS Identity and Access Management (IAM) role that you
    # want Amazon Pinpoint to use when it submits email-related event data
    # for the channel.
    member role_arn : ::String, "RoleArn"

    # The ARN of an IAM role for Amazon Pinpoint to use to send email from
    # your campaigns or journeys through Amazon SES.
    member orchestration_sending_role_arn : ::String, "OrchestrationSendingRoleArn"

    define_shape_methods
  end

  # Provides information about the status and settings of the email channel
  # for an application.
  class EmailChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the email channel
    # applies to.
    member application_id : ::String, "ApplicationId"

    # The [Amazon SES configuration
    # set](https://docs.aws.amazon.com/ses/latest/APIReference/API_ConfigurationSet.html)
    # that's applied to messages that are sent through the channel.
    member configuration_set : ::String, "ConfigurationSet"

    # The date and time, in ISO 8601 format, when the email channel was
    # enabled.
    member creation_date : ::String, "CreationDate"

    # Specifies whether the email channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # The verified email address that email is sent from when you send email
    # through the channel.
    member from_address : ::String, "FromAddress"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the email channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the identity, verified with Amazon
    # Simple Email Service (Amazon SES), that's used when you send email
    # through the channel.
    member identity : ::String, "Identity"

    # Specifies whether the email channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the email channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time, in ISO 8601 format, when the email channel was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The maximum number of emails that can be sent through the channel each
    # second.
    member messages_per_second : ::Int32, "MessagesPerSecond"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the email channel, this value is EMAIL.
    member platform : ::String, "Platform", required: true

    # The ARN of the AWS Identity and Access Management (IAM) role that
    # Amazon Pinpoint uses to submit email-related event data for the
    # channel.
    member role_arn : ::String, "RoleArn"

    # The ARN of an IAM role for Amazon Pinpoint to use to send email from
    # your campaigns or journeys through Amazon SES.
    member orchestration_sending_role_arn : ::String, "OrchestrationSendingRoleArn"

    # The current version of the email channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the default settings and content for a one-time email message
  # that's sent directly to an endpoint.
  class EmailMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the email message.
    member body : ::String, "Body"

    # The email address to forward bounces and complaints to, if feedback
    # forwarding is enabled.
    member feedback_forwarding_address : ::String, "FeedbackForwardingAddress"

    # The verified email address to send the email message from. The default
    # value is the FromAddress specified for the email channel.
    member from_address : ::String, "FromAddress"

    # The email message, represented as a raw MIME message.
    member raw_email : AWS::Pinpoint::RawEmail, "RawEmail"

    # The reply-to email address(es) for the email message. If a recipient
    # replies to the email, each reply-to address receives the reply.
    member reply_to_addresses : ::Array(::String), "ReplyToAddresses"

    # The email message, composed of a subject, a text part, and an HTML
    # part.
    member simple_email : AWS::Pinpoint::SimpleEmail, "SimpleEmail"

    # The default message variables to use in the email message. You can
    # override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    define_shape_methods
  end

  # Specifies the settings for an email activity in a journey. This type of
  # activity sends an email message to participants.
  class EmailMessageActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the sender address for an email message that's sent to
    # participants in the journey.
    member message_config : AWS::Pinpoint::JourneyEmailMessage, "MessageConfig"

    # The unique identifier for the next activity to perform, after the
    # message is sent.
    member next_activity : ::String, "NextActivity"

    # The name of the email message template to use for the message. If
    # specified, this value must match the name of an existing message
    # template.
    member template_name : ::String, "TemplateName"

    # The unique identifier for the version of the email template to use for
    # the message. If specified, this value must match the identifier for an
    # existing template version. To retrieve a list of versions and version
    # identifiers for a template, use the Template Versions resource.
    #
    # If you don't specify a value for this property, Amazon Pinpoint uses
    # the *active version* of the template. The *active version* is
    # typically the version of a template that's been most recently reviewed
    # and approved for use, depending on your workflow. It isn't necessarily
    # the latest version of a template.
    member template_version : ::String, "TemplateVersion"

    define_shape_methods
  end

  # Specifies the content and settings for a message template that can be
  # used in messages that are sent through the email channel.
  class EmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A JSON object that specifies the default values to use for message
    # variables in the message template. This object is a set of key-value
    # pairs. Each key defines a message variable in the template. The
    # corresponding value defines the default value for that variable. When
    # you create a message that's based on the template, you can override
    # these defaults with message-specific and address-specific variables
    # and values.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The message body, in HTML format, to use in email messages that are
    # based on the message template. We recommend using HTML format for
    # email clients that render HTML content. You can include links,
    # formatted text, and more in an HTML message.
    member html_part : ::String, "HtmlPart"

    # The unique identifier for the recommender model to use for the message
    # template. Amazon Pinpoint uses this value to determine how to retrieve
    # and process data from a recommender model when it sends messages that
    # use the template, if the template contains message variables for
    # recommendation data.
    member recommender_id : ::String, "RecommenderId"

    # The subject line, or title, to use in email messages that are based on
    # the message template.
    member subject : ::String, "Subject"

    # The list of
    # [MessageHeaders](https://docs.aws.amazon.com/pinpoint/latest/apireference/templates-template-name-email.html#templates-template-name-email-model-messageheader)
    # for the email. You can have up to 15 Headers.
    member headers : ::Array(AWS::Pinpoint::MessageHeader), "Headers"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the message template. Each tag consists of
    # a required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # A custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # The message body, in plain text format, to use in email messages that
    # are based on the message template. We recommend using plain text
    # format for email clients that don't render HTML content and clients
    # that are connected to high-latency networks, such as mobile devices.
    member text_part : ::String, "TextPart"

    define_shape_methods
  end

  # Provides information about the content and settings for a message
  # template that can be used in messages that are sent through the email
  # channel.
  class EmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template.
    member arn : ::String, "Arn"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was created.
    member creation_date : ::String, "CreationDate", required: true

    # The JSON object that specifies the default values that are used for
    # message variables in the message template. This object is a set of
    # key-value pairs. Each key defines a message variable in the template.
    # The corresponding value defines the default value for that variable.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The message body, in HTML format, that's used in email messages that
    # are based on the message template.
    member html_part : ::String, "HtmlPart"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The unique identifier for the recommender model that's used by the
    # message template.
    member recommender_id : ::String, "RecommenderId"

    # The subject line, or title, that's used in email messages that are
    # based on the message template.
    member subject : ::String, "Subject"

    # The list of
    # [MessageHeaders](https://docs.aws.amazon.com/pinpoint/latest/apireference/templates-template-name-email.html#templates-template-name-email-model-messageheader)
    # for the email. You can have up to 15 Headers.
    member headers : ::Array(AWS::Pinpoint::MessageHeader), "Headers"

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the message template. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for. For an
    # email template, this value is EMAIL.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The message body, in plain text format, that's used in email messages
    # that are based on the message template.
    member text_part : ::String, "TextPart"

    # The unique identifier, as an integer, for the active version of the
    # message template, or the version of the template that you specified by
    # using the version parameter in your request.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Specifies an endpoint to create or update and the settings and
  # attributes to set or change for the endpoint.
  class EndpointBatchItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination address for messages or push notifications that you
    # send to the endpoint. The address varies by channel. For a
    # push-notification channel, use the token provided by the push
    # notification service, such as an Apple Push Notification service
    # (APNs) device token or a Firebase Cloud Messaging (FCM) registration
    # token. For the SMS channel, use a phone number in E.164 format, such
    # as +12065550100. For the email channel, use an email address.
    member address : ::String, "Address"

    # One or more custom attributes that describe the endpoint by
    # associating a name with an array of values. For example, the value of
    # a custom attribute named Interests might be: ["Science", "Music",
    # "Travel"]. You can use these attributes as filter criteria when you
    # create segments. Attribute names are case sensitive.
    #
    # An attribute name can contain up to 50 characters. An attribute value
    # can contain up to 100 characters. When you define the name of a custom
    # attribute, avoid using the following characters: number sign (#),
    # colon (:), question mark (?), backslash (\), and slash (/). The Amazon
    # Pinpoint console can't display attribute names that contain these
    # characters. This restriction doesn't apply to attribute values.
    member attributes : ::Hash(::String, ::Array(::String)), "Attributes"

    # The channel to use when sending messages or push notifications to the
    # endpoint.
    member channel_type : (AWS::Pinpoint::ChannelType | ::String), "ChannelType", converter: AWS::Pinpoint::Converters::ChannelType

    # The demographic information for the endpoint, such as the time zone
    # and platform.
    member demographic : AWS::Pinpoint::EndpointDemographic, "Demographic"

    # The date and time, in ISO 8601 format, when the endpoint was created
    # or updated.
    member effective_date : ::String, "EffectiveDate"

    # Specifies whether to send messages or push notifications to the
    # endpoint. Valid values are: ACTIVE, messages are sent to the endpoint;
    # and, INACTIVE, messages aren’t sent to the endpoint.
    #
    # Amazon Pinpoint automatically sets this value to ACTIVE when you
    # create an endpoint or update an existing endpoint. Amazon Pinpoint
    # automatically sets this value to INACTIVE if you update another
    # endpoint that has the same address specified by the Address property.
    member endpoint_status : ::String, "EndpointStatus"

    # The unique identifier for the endpoint in the context of the batch.
    member id : ::String, "Id"

    # The geographic information for the endpoint.
    member location : AWS::Pinpoint::EndpointLocation, "Location"

    # One or more custom metrics that your app reports to Amazon Pinpoint
    # for the endpoint.
    member metrics : ::Hash(::String, ::Float64), "Metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # Specifies whether the user who's associated with the endpoint has
    # opted out of receiving messages and push notifications from you.
    # Possible values are: ALL, the user has opted out and doesn't want to
    # receive any messages or push notifications; and, NONE, the user hasn't
    # opted out and wants to receive all messages and push notifications.
    member opt_out : ::String, "OptOut"

    # The unique identifier for the request to create or update the
    # endpoint.
    member request_id : ::String, "RequestId"

    # One or more custom attributes that describe the user who's associated
    # with the endpoint.
    member user : AWS::Pinpoint::EndpointUser, "User"

    define_shape_methods
  end

  # Specifies a batch of endpoints to create or update and the settings and
  # attributes to set or change for each endpoint.
  class EndpointBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An array that defines the endpoints to create or update and, for each
    # endpoint, the property values to set or change. An array can contain a
    # maximum of 100 items.
    member item : ::Array(AWS::Pinpoint::EndpointBatchItem), "Item", required: true

    define_shape_methods
  end

  # Specifies demographic information about an endpoint, such as the
  # applicable time zone and platform.
  class EndpointDemographic
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of the app that's associated with the endpoint.
    member app_version : ::String, "AppVersion"

    # The locale of the endpoint, in the following format: the ISO 639-1
    # alpha-2 code, followed by an underscore (_), followed by an ISO 3166-1
    # alpha-2 value.
    member locale : ::String, "Locale"

    # The manufacturer of the endpoint device, such as apple or samsung.
    member make : ::String, "Make"

    # The model name or number of the endpoint device, such as iPhone or
    # SM-G900F.
    member model : ::String, "Model"

    # The model version of the endpoint device.
    member model_version : ::String, "ModelVersion"

    # The platform of the endpoint device, such as ios.
    member platform : ::String, "Platform"

    # The platform version of the endpoint device.
    member platform_version : ::String, "PlatformVersion"

    # The time zone of the endpoint, specified as a tz database name value,
    # such as America/Los_Angeles.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # Provides the status code and message that result from processing data
  # for an endpoint.
  class EndpointItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The custom message that's returned in the response as a result of
    # processing the endpoint data.
    member message : ::String, "Message"

    # The status code that's returned in the response as a result of
    # processing the endpoint data.
    member status_code : ::Int32, "StatusCode"

    define_shape_methods
  end

  # Specifies geographic information about an endpoint.
  class EndpointLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the city where the endpoint is located.
    member city : ::String, "City"

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region where the endpoint is located. For example, US for the
    # United States.
    member country : ::String, "Country"

    # The latitude coordinate of the endpoint location, rounded to one
    # decimal place.
    member latitude : ::Float64, "Latitude", converter: AWS::JSON::Float64Converter

    # The longitude coordinate of the endpoint location, rounded to one
    # decimal place.
    member longitude : ::Float64, "Longitude", converter: AWS::JSON::Float64Converter

    # The postal or ZIP code for the area where the endpoint is located.
    member postal_code : ::String, "PostalCode"

    # The name of the region where the endpoint is located. For locations in
    # the United States, this value is the name of a state.
    member region : ::String, "Region"

    define_shape_methods
  end

  # Provides information about the delivery status and results of sending a
  # message directly to an endpoint.
  class EndpointMessageResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The endpoint address that the message was delivered to.
    member address : ::String, "Address"

    # **Required.**
    # The delivery status of the message. Possible values are:
    #
    # - DUPLICATE - The endpoint address is a duplicate of another endpoint
    #   address. Amazon Pinpoint won't attempt to send the message again.
    # - OPT_OUT - The user who's associated with the endpoint has opted out
    #   of receiving messages from you. Amazon Pinpoint won't attempt to
    #   send the message again.
    # - PERMANENT_FAILURE - An error occurred when delivering the message to
    #   the endpoint. Amazon Pinpoint won't attempt to send the message
    #   again.
    # - SUCCESSFUL - The message was successfully delivered to the endpoint.
    # - TEMPORARY_FAILURE - A temporary error occurred. Amazon Pinpoint
    #   won't attempt to send the message again.
    # - THROTTLED - Amazon Pinpoint throttled the operation to send the
    #   message to the endpoint.
    # - UNKNOWN_FAILURE - An unknown error occurred.
    member delivery_status : (AWS::Pinpoint::DeliveryStatus | ::String), "DeliveryStatus", converter: AWS::Pinpoint::Converters::DeliveryStatus, required: true

    # The unique identifier for the message that was sent.
    member message_id : ::String, "MessageId"

    # **Required.**
    # The downstream service status code for delivering the message.
    member status_code : ::Int32, "StatusCode", required: true

    # The status message for delivering the message.
    member status_message : ::String, "StatusMessage"

    # For push notifications that are sent through the GCM channel,
    # specifies whether the endpoint's device registration token was updated
    # as part of delivering the message.
    member updated_token : ::String, "UpdatedToken"

    define_shape_methods
  end

  # Specifies the channel type and other settings for an endpoint.
  class EndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The destination address for messages or push notifications that you
    # send to the endpoint. The address varies by channel. For a
    # push-notification channel, use the token provided by the push
    # notification service, such as an Apple Push Notification service
    # (APNs) device token or a Firebase Cloud Messaging (FCM) registration
    # token. For the SMS channel, use a phone number in E.164 format, such
    # as +12065550100. For the email channel, use an email address.
    member address : ::String, "Address"

    # One or more custom attributes that describe the endpoint by
    # associating a name with an array of values. For example, the value of
    # a custom attribute named Interests might be: ["Science", "Music",
    # "Travel"]. You can use these attributes as filter criteria when you
    # create segments. Attribute names are case sensitive.
    #
    # An attribute name can contain up to 50 characters. An attribute value
    # can contain up to 100 characters. When you define the name of a custom
    # attribute, avoid using the following characters: number sign (#),
    # colon (:), question mark (?), backslash (\), and slash (/). The Amazon
    # Pinpoint console can't display attribute names that contain these
    # characters. This restriction doesn't apply to attribute values.
    member attributes : ::Hash(::String, ::Array(::String)), "Attributes"

    # The channel to use when sending messages or push notifications to the
    # endpoint.
    member channel_type : (AWS::Pinpoint::ChannelType | ::String), "ChannelType", converter: AWS::Pinpoint::Converters::ChannelType

    # The demographic information for the endpoint, such as the time zone
    # and platform.
    member demographic : AWS::Pinpoint::EndpointDemographic, "Demographic"

    # The date and time, in ISO 8601 format, when the endpoint is updated.
    member effective_date : ::String, "EffectiveDate"

    # Specifies whether to send messages or push notifications to the
    # endpoint. Valid values are: ACTIVE, messages are sent to the endpoint;
    # and, INACTIVE, messages aren’t sent to the endpoint.
    #
    # Amazon Pinpoint automatically sets this value to ACTIVE when you
    # create an endpoint or update an existing endpoint. Amazon Pinpoint
    # automatically sets this value to INACTIVE if you update another
    # endpoint that has the same address specified by the Address property.
    member endpoint_status : ::String, "EndpointStatus"

    # The geographic information for the endpoint.
    member location : AWS::Pinpoint::EndpointLocation, "Location"

    # One or more custom metrics that your app reports to Amazon Pinpoint
    # for the endpoint.
    member metrics : ::Hash(::String, ::Float64), "Metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # Specifies whether the user who's associated with the endpoint has
    # opted out of receiving messages and push notifications from you.
    # Possible values are: ALL, the user has opted out and doesn't want to
    # receive any messages or push notifications; and, NONE, the user hasn't
    # opted out and wants to receive all messages and push notifications.
    member opt_out : ::String, "OptOut"

    # The unique identifier for the most recent request to update the
    # endpoint.
    member request_id : ::String, "RequestId"

    # One or more custom attributes that describe the user who's associated
    # with the endpoint.
    member user : AWS::Pinpoint::EndpointUser, "User"

    define_shape_methods
  end

  # Provides information about the channel type and other settings for an
  # endpoint.
  class EndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The destination address for messages or push notifications that you
    # send to the endpoint. The address varies by channel. For example, the
    # address for a push-notification channel is typically the token
    # provided by a push notification service, such as an Apple Push
    # Notification service (APNs) device token or a Firebase Cloud Messaging
    # (FCM) registration token. The address for the SMS channel is a phone
    # number in E.164 format, such as +12065550100. The address for the
    # email channel is an email address.
    member address : ::String, "Address"

    # The unique identifier for the application that's associated with the
    # endpoint.
    member application_id : ::String, "ApplicationId"

    # One or more custom attributes that describe the endpoint by
    # associating a name with an array of values. For example, the value of
    # a custom attribute named Interests might be: ["Science", "Music",
    # "Travel"]. You can use these attributes as filter criteria when you
    # create segments.
    member attributes : ::Hash(::String, ::Array(::String)), "Attributes"

    # The channel that's used when sending messages or push notifications to
    # the endpoint.
    member channel_type : (AWS::Pinpoint::ChannelType | ::String), "ChannelType", converter: AWS::Pinpoint::Converters::ChannelType

    # A number from 0-99 that represents the cohort that the endpoint is
    # assigned to. Endpoints are grouped into cohorts randomly, and each
    # cohort contains approximately 1 percent of the endpoints for an
    # application. Amazon Pinpoint assigns cohorts to the holdout or
    # treatment allocations for campaigns.
    member cohort_id : ::String, "CohortId"

    # The date and time, in ISO 8601 format, when the endpoint was created.
    member creation_date : ::String, "CreationDate"

    # The demographic information for the endpoint, such as the time zone
    # and platform.
    member demographic : AWS::Pinpoint::EndpointDemographic, "Demographic"

    # The date and time, in ISO 8601 format, when the endpoint was last
    # updated.
    member effective_date : ::String, "EffectiveDate"

    # Specifies whether messages or push notifications are sent to the
    # endpoint. Possible values are: ACTIVE, messages are sent to the
    # endpoint; and, INACTIVE, messages aren’t sent to the endpoint.
    #
    # Amazon Pinpoint automatically sets this value to ACTIVE when you
    # create an endpoint or update an existing endpoint. Amazon Pinpoint
    # automatically sets this value to INACTIVE if you update another
    # endpoint that has the same address specified by the Address property.
    member endpoint_status : ::String, "EndpointStatus"

    # The unique identifier that you assigned to the endpoint. The
    # identifier should be a globally unique identifier (GUID) to ensure
    # that it doesn't conflict with other endpoint identifiers that are
    # associated with the application.
    member id : ::String, "Id"

    # The geographic information for the endpoint.
    member location : AWS::Pinpoint::EndpointLocation, "Location"

    # One or more custom metrics that your app reports to Amazon Pinpoint
    # for the endpoint.
    member metrics : ::Hash(::String, ::Float64), "Metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # Specifies whether the user who's associated with the endpoint has
    # opted out of receiving messages and push notifications from you.
    # Possible values are: ALL, the user has opted out and doesn't want to
    # receive any messages or push notifications; and, NONE, the user hasn't
    # opted out and wants to receive all messages and push notifications.
    member opt_out : ::String, "OptOut"

    # The unique identifier for the most recent request to update the
    # endpoint.
    member request_id : ::String, "RequestId"

    # One or more custom user attributes that your app reports to Amazon
    # Pinpoint for the user who's associated with the endpoint.
    member user : AWS::Pinpoint::EndpointUser, "User"

    define_shape_methods
  end

  # Specifies the content, including message variables and attributes, to
  # use in a message that's sent directly to an endpoint.
  class EndpointSendConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the message. If specified, this value overrides the
    # default message body.
    member body_override : ::String, "BodyOverride"

    # A map of custom attributes to attach to the message for the address.
    # Attribute names are case sensitive.
    #
    # For a push notification, this payload is added to the data.pinpoint
    # object. For an email or text message, this payload is added to
    # email/SMS delivery receipt event attributes.
    member context : ::Hash(::String, ::String), "Context"

    # The raw, JSON-formatted string to use as the payload for the message.
    # If specified, this value overrides all other values for the message.
    member raw_content : ::String, "RawContent"

    # A map of the message variables to merge with the variables specified
    # for the default message (DefaultMessage.Substitutions). The variables
    # specified in this map take precedence over all other variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The title or subject line of the message. If specified, this value
    # overrides the default message title or subject line.
    member title_override : ::String, "TitleOverride"

    define_shape_methods
  end

  # Specifies data for one or more attributes that describe the user who's
  # associated with an endpoint.
  class EndpointUser
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more custom attributes that describe the user by associating a
    # name with an array of values. For example, the value of an attribute
    # named Interests might be: ["Science", "Music", "Travel"]. You can use
    # these attributes as filter criteria when you create segments.
    # Attribute names are case sensitive.
    #
    # An attribute name can contain up to 50 characters. An attribute value
    # can contain up to 100 characters. When you define the name of a custom
    # attribute, avoid using the following characters: number sign (#),
    # colon (:), question mark (?), backslash (\), and slash (/). The Amazon
    # Pinpoint console can't display attribute names that contain these
    # characters. This restriction doesn't apply to attribute values.
    member user_attributes : ::Hash(::String, ::Array(::String)), "UserAttributes"

    # The unique identifier for the user.
    member user_id : ::String, "UserId"

    define_shape_methods
  end

  # Provides information about all the endpoints that are associated with a
  # user ID.
  class EndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each endpoint that's associated with
    # the user ID.
    member item : ::Array(AWS::Pinpoint::EndpointResponse), "Item", required: true

    define_shape_methods
  end

  # Specifies information about an event that reports data to Amazon
  # Pinpoint.
  class Event
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The package name of the app that's recording the event.
    member app_package_name : ::String, "AppPackageName"

    # The title of the app that's recording the event.
    member app_title : ::String, "AppTitle"

    # The version number of the app that's recording the event.
    member app_version_code : ::String, "AppVersionCode"

    # One or more custom attributes that are associated with the event.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # The version of the SDK that's running on the client device.
    member client_sdk_version : ::String, "ClientSdkVersion"

    # **Required.**
    # The name of the event.
    member event_type : ::String, "EventType", required: true

    # One or more custom metrics that are associated with the event.
    member metrics : ::Hash(::String, ::Float64), "Metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # The name of the SDK that's being used to record the event.
    member sdk_name : ::String, "SdkName"

    # Information about the session in which the event occurred.
    member session : AWS::Pinpoint::Session, "Session"

    # **Required.**
    # The date and time, in ISO 8601 format, when the event occurred.
    member timestamp : ::String, "Timestamp", required: true

    define_shape_methods
  end

  # Specifies the conditions to evaluate for an event that applies to an
  # activity in a journey.
  class EventCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dimensions for the event filter to use for the activity.
    member dimensions : AWS::Pinpoint::EventDimensions, "Dimensions"

    # The message identifier (message_id) for the message to use when
    # determining whether message events meet the condition.
    member message_activity : ::String, "MessageActivity"

    define_shape_methods
  end

  # Specifies the dimensions for an event filter that determines when a
  # campaign is sent or a journey activity is performed.
  class EventDimensions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more custom attributes that your application reports to Amazon
    # Pinpoint. You can use these attributes as selection criteria when you
    # create an event filter.
    member attributes : ::Hash(::String, AWS::Pinpoint::AttributeDimension), "Attributes"

    # The name of the event that causes the campaign to be sent or the
    # journey activity to be performed. This can be a standard event that
    # Amazon Pinpoint generates, such as _email.delivered. For campaigns,
    # this can also be a custom event that's specific to your application.
    # For information about standard events, see [Streaming Amazon Pinpoint
    # Events](https://docs.aws.amazon.com/pinpoint/latest/developerguide/event-streams.html)
    # in the *Amazon Pinpoint Developer Guide*.
    member event_type : AWS::Pinpoint::SetDimension, "EventType"

    # One or more custom metrics that your application reports to Amazon
    # Pinpoint. You can use these metrics as selection criteria when you
    # create an event filter.
    member metrics : ::Hash(::String, AWS::Pinpoint::MetricDimension), "Metrics"

    define_shape_methods
  end

  # Specifies the settings for an event that causes a campaign to be sent or
  # a journey activity to be performed.
  class EventFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The dimensions for the event filter to use for the campaign or the
    # journey activity.
    member dimensions : AWS::Pinpoint::EventDimensions, "Dimensions", required: true

    # **Required.**
    # The type of event that causes the campaign to be sent or the journey
    # activity to be performed. Valid values are: SYSTEM, sends the campaign
    # or performs the activity when a system event occurs; and, ENDPOINT,
    # sends the campaign or performs the activity when an endpoint event
    # (Events resource) occurs.
    member filter_type : (AWS::Pinpoint::FilterType | ::String), "FilterType", converter: AWS::Pinpoint::Converters::FilterType, required: true

    define_shape_methods
  end

  # Provides the status code and message that result from processing an
  # event.
  class EventItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A custom message that's returned in the response as a result of
    # processing the event.
    member message : ::String, "Message"

    # The status code that's returned in the response as a result of
    # processing the event. Possible values are: 202, for events that were
    # accepted; and, 400, for events that weren't valid.
    member status_code : ::Int32, "StatusCode"

    define_shape_methods
  end

  # Specifies the settings for an event that causes a journey activity to
  # start.
  class EventStartCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member event_filter : AWS::Pinpoint::EventFilter, "EventFilter"

    member segment_id : ::String, "SegmentId"

    define_shape_methods
  end

  # Specifies settings for publishing event data to an Amazon Kinesis data
  # stream or an Amazon Kinesis Data Firehose delivery stream.
  class EventStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application to publish event data for.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kinesis data stream or
    # Amazon Kinesis Data Firehose delivery stream to publish event data to.
    #
    # For a Kinesis data stream, the ARN format is:
    # arn:aws:kinesis:region:account-id:stream/stream_name
    #
    # For a Kinesis Data Firehose delivery stream, the ARN format is:
    # arn:aws:firehose:region:account-id:deliverystream/stream_name
    member destination_stream_arn : ::String, "DestinationStreamArn", required: true

    # (Deprecated) Your AWS account ID, which you assigned to an external ID
    # key in an IAM trust policy. Amazon Pinpoint previously used this value
    # to assume an IAM role when publishing event data, but we removed this
    # requirement. We don't recommend use of external IDs for IAM roles that
    # are assumed by Amazon Pinpoint.
    member external_id : ::String, "ExternalId"

    # The date, in ISO 8601 format, when the event stream was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The IAM user who last modified the event stream.
    member last_updated_by : ::String, "LastUpdatedBy"

    # **Required.**
    # The AWS Identity and Access Management (IAM) role that authorizes
    # Amazon Pinpoint to publish event data to the stream in your AWS
    # account.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Specifies a batch of endpoints and events to process.
  class EventsBatch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A set of properties and attributes that are associated with the
    # endpoint.
    member endpoint : AWS::Pinpoint::PublicEndpoint, "Endpoint", required: true

    # **Required.**
    # A set of properties that are associated with the event.
    member events : ::Hash(::String, AWS::Pinpoint::Event), "Events", required: true

    define_shape_methods
  end

  # Specifies a batch of events to process.
  class EventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The batch of events to process. For each item in a batch, the endpoint
    # ID acts as a key that has an EventsBatch object as its value.
    member batch_item : ::Hash(::String, AWS::Pinpoint::EventsBatch), "BatchItem", required: true

    define_shape_methods
  end

  # Provides information about endpoints and the events that they're
  # associated with.
  class EventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map that contains a multipart response for each endpoint. For each
    # item in this object, the endpoint ID is the key and the item response
    # is the value. If no item response exists, the value can also be one of
    # the following: 202, the request was processed successfully; or 400,
    # the payload wasn't valid or required fields were missing.
    member results : ::Hash(::String, AWS::Pinpoint::ItemResponse), "Results"

    define_shape_methods
  end

  # Specifies the settings for a job that exports endpoint definitions to an
  # Amazon Simple Storage Service (Amazon S3) bucket.
  class ExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to access the
    # Amazon S3 location where you want to export endpoint definitions to.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the location in an Amazon Simple Storage Service (Amazon
    # S3) bucket where you want to export endpoint definitions to. This
    # location is typically a folder that contains multiple files. The URL
    # should be in the following format: s3://bucket-name/folder-name/.
    member s3_url_prefix : ::String, "S3UrlPrefix", required: true

    # The identifier for the segment to export endpoint definitions from. If
    # you don't specify this value, Amazon Pinpoint exports definitions for
    # all the endpoints that are associated with the application.
    member segment_id : ::String, "SegmentId"

    # The version of the segment to export endpoint definitions from, if
    # specified.
    member segment_version : ::Int32, "SegmentVersion"

    define_shape_methods
  end

  # Provides information about the resource settings for a job that exports
  # endpoint definitions to a file. The file can be added directly to an
  # Amazon Simple Storage Service (Amazon S3) bucket by using the Amazon
  # Pinpoint API or downloaded directly to a computer by using the Amazon
  # Pinpoint console.
  class ExportJobResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorized Amazon Pinpoint to access the
    # Amazon S3 location where the endpoint definitions were exported to.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the location in an Amazon Simple Storage Service (Amazon
    # S3) bucket where the endpoint definitions were exported to. This
    # location is typically a folder that contains multiple files. The URL
    # should be in the following format: s3://bucket-name/folder-name/.
    member s3_url_prefix : ::String, "S3UrlPrefix", required: true

    # The identifier for the segment that the endpoint definitions were
    # exported from. If this value isn't present, Amazon Pinpoint exported
    # definitions for all the endpoints that are associated with the
    # application.
    member segment_id : ::String, "SegmentId"

    # The version of the segment that the endpoint definitions were exported
    # from.
    member segment_version : ::Int32, "SegmentVersion"

    define_shape_methods
  end

  # Provides information about the status and settings of a job that exports
  # endpoint definitions to a file. The file can be added directly to an
  # Amazon Simple Storage Service (Amazon S3) bucket by using the Amazon
  # Pinpoint API or downloaded directly to a computer by using the Amazon
  # Pinpoint console.
  class ExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that's associated with the
    # export job.
    member application_id : ::String, "ApplicationId", required: true

    # The number of pieces that were processed successfully (completed) by
    # the export job, as of the time of the request.
    member completed_pieces : ::Int32, "CompletedPieces"

    # The date, in ISO 8601 format, when the export job was completed.
    member completion_date : ::String, "CompletionDate"

    # **Required.**
    # The date, in ISO 8601 format, when the export job was created.
    member creation_date : ::String, "CreationDate", required: true

    # **Required.**
    # The resource settings that apply to the export job.
    member definition : AWS::Pinpoint::ExportJobResource, "Definition", required: true

    # The number of pieces that weren't processed successfully (failed) by
    # the export job, as of the time of the request.
    member failed_pieces : ::Int32, "FailedPieces"

    # An array of entries, one for each of the first 100 entries that
    # weren't processed successfully (failed) by the export job, if any.
    member failures : ::Array(::String), "Failures"

    # **Required.**
    # The unique identifier for the export job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The status of the export job. The job status is FAILED if Amazon
    # Pinpoint wasn't able to process one or more pieces in the job.
    member job_status : (AWS::Pinpoint::JobStatus | ::String), "JobStatus", converter: AWS::Pinpoint::Converters::JobStatus, required: true

    # The total number of endpoint definitions that weren't processed
    # successfully (failed) by the export job, typically because an error,
    # such as a syntax error, occurred.
    member total_failures : ::Int32, "TotalFailures"

    # The total number of pieces that must be processed to complete the
    # export job. Each piece consists of an approximately equal portion of
    # the endpoint definitions that are part of the export job.
    member total_pieces : ::Int32, "TotalPieces"

    # The total number of endpoint definitions that were processed by the
    # export job.
    member total_processed : ::Int32, "TotalProcessed"

    # **Required.**
    # The job type. This value is EXPORT for export jobs.
    member type_ : ::String, "Type", required: true

    define_shape_methods
  end

  # Provides information about all the export jobs that are associated with
  # an application or segment. An export job is a job that exports endpoint
  # definitions to a file.
  class ExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each export job that's associated with
    # the application (Export Jobs resource) or segment (Segment Export Jobs
    # resource).
    member item : ::Array(AWS::Pinpoint::ExportJobResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::FilterType, FilterType,
    {System, "SYSTEM", ""},
    {Endpoint, "ENDPOINT", ""},
  )

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Format, Format,
    {Csv, "CSV", ""},
    {Json, "JSON", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Frequency, Frequency,
    {Once, "ONCE", ""},
    {Hourly, "HOURLY", ""},
    {Daily, "DAILY", ""},
    {Weekly, "WEEKLY", ""},
    {Monthly, "MONTHLY", ""},
    {Event, "EVENT", ""},
    {InAppEvent, "IN_APP_EVENT", ""},
  )

  # Specifies the status and settings of the GCM channel for an application.
  # This channel enables Amazon Pinpoint to send push notifications through
  # the Firebase Cloud Messaging (FCM), formerly Google Cloud Messaging
  # (GCM), service.
  class GCMChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Web API Key, also referred to as an *API_KEY* or *server key*,
    # that you received from Google to communicate with Google services.
    member api_key : ::String, "ApiKey"

    # The default authentication method used for GCM. Values are either
    # "TOKEN" or "KEY". Defaults to "KEY".
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether to enable the GCM channel for the application.
    member enabled : ::Bool, "Enabled"

    # The contents of the JSON file provided by Google during registration
    # in order to generate an access token for authentication. For more
    # information see [Migrate from legacy FCM APIs to HTTP
    # v1](https://firebase.google.com/docs/cloud-messaging/migrate-v1).
    member service_json : ::String, "ServiceJson"

    define_shape_methods
  end

  # Provides information about the status and settings of the GCM channel
  # for an application. The GCM channel enables Amazon Pinpoint to send push
  # notifications through the Firebase Cloud Messaging (FCM), formerly
  # Google Cloud Messaging (GCM), service.
  class GCMChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the GCM channel applies
    # to.
    member application_id : ::String, "ApplicationId"

    # The date and time when the GCM channel was enabled.
    member creation_date : ::String, "CreationDate"

    # The Web API Key, also referred to as an *API_KEY* or *server key*,
    # that you received from Google to communicate with Google services.
    member credential : ::String, "Credential"

    # The default authentication method used for GCM. Values are either
    # "TOKEN" or "KEY". Defaults to "KEY".
    member default_authentication_method : ::String, "DefaultAuthenticationMethod"

    # Specifies whether the GCM channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # Returns true if the JSON file provided by Google during registration
    # process was used in the **ServiceJson** field of the request.
    member has_fcm_service_credentials : ::Bool, "HasFcmServiceCredentials"

    # (Deprecated) An identifier for the GCM channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the GCM channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the GCM channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time when the GCM channel was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the GCM channel, this value is GCM.
    member platform : ::String, "Platform", required: true

    # The current version of the GCM channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the settings for a one-time message that's sent directly to an
  # endpoint through the GCM channel. The GCM channel enables Amazon
  # Pinpoint to send messages to the Firebase Cloud Messaging (FCM),
  # formerly Google Cloud Messaging (GCM), service.
  class GCMMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if the recipient taps the push notification. Valid
    # values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This action uses the deep-linking features of the
    #   Android platform.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The body of the notification message.
    member body : ::String, "Body"

    # An arbitrary string that identifies a group of messages that can be
    # collapsed to ensure that only the last message is sent when delivery
    # can resume. This helps avoid sending too many instances of the same
    # messages when the recipient's device comes online again or becomes
    # active.
    #
    # Amazon Pinpoint specifies this value in the Firebase Cloud Messaging
    # (FCM) collapse_key parameter when it sends the notification message to
    # FCM.
    member collapse_key : ::String, "CollapseKey"

    # The JSON data payload to use for the push notification, if the
    # notification is a silent push notification. This payload is added to
    # the data.pinpoint.jsonBody object of the notification.
    member data : ::Hash(::String, ::String), "Data"

    # The icon image name of the asset saved in your app.
    member icon_reference : ::String, "IconReference"

    # The URL of the large icon image to display in the content view of the
    # push notification.
    member image_icon_url : ::String, "ImageIconUrl"

    # The URL of an image to display in the push notification.
    member image_url : ::String, "ImageUrl"

    # The preferred authentication method, with valid values "KEY" or
    # "TOKEN". If a value isn't provided then the
    # **DefaultAuthenticationMethod** is used.
    member preferred_authentication_method : ::String, "PreferredAuthenticationMethod"

    # para>normal – The notification might be delayed. Delivery is
    # optimized for battery usage on the recipient's device. Use this value
    # unless immediate delivery is required.
    #
    # /listitem>
    #
    # high – The notification is sent immediately and might wake a
    # sleeping device.
    #
    # /para>
    #
    # Amazon Pinpoint specifies this value in the FCM priority parameter
    # when it sends the notification message to FCM.
    #
    # The equivalent values for Apple Push Notification service (APNs) are
    # 5, for normal, and 10, for high. If you specify an APNs value for this
    # property, Amazon Pinpoint accepts and converts the value to the
    # corresponding FCM value.
    member priority : ::String, "Priority"

    # The raw, JSON-formatted string to use as the payload for the
    # notification message. If specified, this value overrides all other
    # content for the message.
    member raw_content : ::String, "RawContent"

    # The package name of the application where registration tokens must
    # match in order for the recipient to receive the message.
    member restricted_package_name : ::String, "RestrictedPackageName"

    # Specifies whether the notification is a silent push notification,
    # which is a push notification that doesn't display on a recipient's
    # device. Silent push notifications can be used for cases such as
    # updating an app's configuration or supporting phone home
    # functionality.
    member silent_push : ::Bool, "SilentPush"

    # The URL of the small icon image to display in the status bar and the
    # content view of the push notification.
    member small_image_icon_url : ::String, "SmallImageIconUrl"

    # The sound to play when the recipient receives the push notification.
    # You can use the default stream or specify the file name of a sound
    # resource that's bundled in your app. On an Android platform, the sound
    # file must reside in /res/raw/.
    member sound : ::String, "Sound"

    # The default message variables to use in the notification message. You
    # can override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The amount of time, in seconds, that FCM should store and attempt to
    # deliver the push notification, if the service is unable to deliver the
    # notification the first time. If you don't specify this value, FCM
    # defaults to the maximum value, which is 2,419,200 seconds (28 days).
    #
    # Amazon Pinpoint specifies this value in the FCM time_to_live parameter
    # when it sends the notification message to FCM.
    member time_to_live : ::Int32, "TimeToLive"

    # The title to display above the notification message on the recipient's
    # device.
    member title : ::String, "Title"

    # The URL to open in the recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Specifies the GPS coordinates of a location.
  class GPSCoordinates
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The latitude coordinate of the location.
    member latitude : ::Float64, "Latitude", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The longitude coordinate of the location.
    member longitude : ::Float64, "Longitude", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  # Specifies GPS-based criteria for including or excluding endpoints from a
  # segment.
  class GPSPointDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The GPS coordinates to measure distance from.
    member coordinates : AWS::Pinpoint::GPSCoordinates, "Coordinates", required: true

    # The range, in kilometers, from the GPS coordinates.
    member range_in_kilometers : ::Float64, "RangeInKilometers", converter: AWS::JSON::Float64Converter

    define_shape_methods
  end

  class GetAdmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetAdmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member adm_channel_response : AWS::Pinpoint::ADMChannelResponse, "ADMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApnsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApnsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_channel_response : AWS::Pinpoint::APNSChannelResponse, "APNSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApnsSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApnsSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_sandbox_channel_response : AWS::Pinpoint::APNSSandboxChannelResponse, "APNSSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApnsVoipChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApnsVoipChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_channel_response : AWS::Pinpoint::APNSVoipChannelResponse, "APNSVoipChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApnsVoipSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApnsVoipSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_sandbox_channel_response : AWS::Pinpoint::APNSVoipSandboxChannelResponse, "APNSVoipSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetAppRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetAppResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_response : AWS::Pinpoint::ApplicationResponse, "ApplicationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApplicationDateRangeKpiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The last date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-26T20:00:00Z for 8:00 PM UTC July 26, 2019.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "end-time", format: "date-time"}

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, to retrieve data for. This value describes the
    # associated metric and consists of two or more terms, which are
    # comprised of lowercase alphanumeric characters, separated by a hyphen.
    # Examples are email-open-rate and successful-delivery-rate. For a list
    # of valid values, see the [Amazon Pinpoint Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", ignore_serialize: true, required: true, http: {location: :label, wire: "KpiName"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The first date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-19T20:00:00Z for 8:00 PM UTC July 19, 2019. This
    # value should also be fewer than 90 days from the current day.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "start-time", format: "date-time"}

    define_shape_methods
  end

  class GetApplicationDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_date_range_kpi_response : AWS::Pinpoint::ApplicationDateRangeKpiResponse, "ApplicationDateRangeKpiResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetApplicationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetApplicationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_settings_resource : AWS::Pinpoint::ApplicationSettingsResource, "ApplicationSettingsResource", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetAppsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetAppsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member applications_response : AWS::Pinpoint::ApplicationsResponse, "ApplicationsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetBaiduChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetBaiduChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member baidu_channel_response : AWS::Pinpoint::BaiduChannelResponse, "BaiduChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignActivitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetCampaignActivitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member activities_response : AWS::Pinpoint::ActivitiesResponse, "ActivitiesResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignDateRangeKpiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    # The last date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-26T20:00:00Z for 8:00 PM UTC July 26, 2019.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "end-time", format: "date-time"}

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, to retrieve data for. This value describes the
    # associated metric and consists of two or more terms, which are
    # comprised of lowercase alphanumeric characters, separated by a hyphen.
    # Examples are email-open-rate and successful-delivery-rate. For a list
    # of valid values, see the [Amazon Pinpoint Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", ignore_serialize: true, required: true, http: {location: :label, wire: "KpiName"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The first date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-19T20:00:00Z for 8:00 PM UTC July 19, 2019. This
    # value should also be fewer than 90 days from the current day.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "start-time", format: "date-time"}

    define_shape_methods
  end

  class GetCampaignDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_date_range_kpi_response : AWS::Pinpoint::CampaignDateRangeKpiResponse, "CampaignDateRangeKpiResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    define_shape_methods
  end

  class GetCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_response : AWS::Pinpoint::CampaignResponse, "CampaignResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    # **Required.**
    # The unique version number (Version property) for the campaign version.
    member version : ::String, "Version", ignore_serialize: true, required: true, http: {location: :label, wire: "Version"}

    define_shape_methods
  end

  class GetCampaignVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_response : AWS::Pinpoint::CampaignResponse, "CampaignResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetCampaignVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaigns_response : AWS::Pinpoint::CampaignsResponse, "CampaignsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetCampaignsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetCampaignsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaigns_response : AWS::Pinpoint::CampaignsResponse, "CampaignsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member channels_response : AWS::Pinpoint::ChannelsResponse, "ChannelsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetEmailChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetEmailChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email_channel_response : AWS::Pinpoint::EmailChannelResponse, "EmailChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email_template_response : AWS::Pinpoint::EmailTemplateResponse, "EmailTemplateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The case insensitive unique identifier for the endpoint. The
    # identifier can't contain `$`, `{` or `}`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class GetEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoint_response : AWS::Pinpoint::EndpointResponse, "EndpointResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event_stream : AWS::Pinpoint::EventStream, "EventStream", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetExportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetExportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member export_job_response : AWS::Pinpoint::ExportJobResponse, "ExportJobResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member export_jobs_response : AWS::Pinpoint::ExportJobsResponse, "ExportJobsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetGcmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetGcmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member gcm_channel_response : AWS::Pinpoint::GCMChannelResponse, "GCMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the job.
    member job_id : ::String, "JobId", ignore_serialize: true, required: true, http: {location: :label, wire: "JobId"}

    define_shape_methods
  end

  class GetImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member import_job_response : AWS::Pinpoint::ImportJobResponse, "ImportJobResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member import_jobs_response : AWS::Pinpoint::ImportJobsResponse, "ImportJobsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetInAppMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the endpoint.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    define_shape_methods
  end

  class GetInAppMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member in_app_messages_response : AWS::Pinpoint::InAppMessagesResponse, "InAppMessagesResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetInAppTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetInAppTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member in_app_template_response : AWS::Pinpoint::InAppTemplateResponse, "InAppTemplateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyDateRangeKpiRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The last date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-26T20:00:00Z for 8:00 PM UTC July 26, 2019.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "end-time", format: "date-time"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, to retrieve data for. This value describes the
    # associated metric and consists of two or more terms, which are
    # comprised of lowercase alphanumeric characters, separated by a hyphen.
    # Examples are email-open-rate and successful-delivery-rate. For a list
    # of valid values, see the [Amazon Pinpoint Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", ignore_serialize: true, required: true, http: {location: :label, wire: "KpiName"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The first date and time to retrieve data for, as part of an inclusive
    # date range that filters the query results. This value should be in
    # extended ISO 8601 format and use Coordinated Universal Time (UTC), for
    # example: 2019-07-19T20:00:00Z for 8:00 PM UTC July 19, 2019. This
    # value should also be fewer than 90 days from the current day.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, ignore_serialize: true, http: {location: :query, wire: "start-time", format: "date-time"}

    define_shape_methods
  end

  class GetJourneyDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_date_range_kpi_response : AWS::Pinpoint::JourneyDateRangeKpiResponse, "JourneyDateRangeKpiResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyExecutionActivityMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey activity.
    member journey_activity_id : ::String, "JourneyActivityId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyActivityId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    define_shape_methods
  end

  class GetJourneyExecutionActivityMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_execution_activity_metrics_response : AWS::Pinpoint::JourneyExecutionActivityMetricsResponse, "JourneyExecutionActivityMetricsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyExecutionMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    define_shape_methods
  end

  class GetJourneyExecutionMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_execution_metrics_response : AWS::Pinpoint::JourneyExecutionMetricsResponse, "JourneyExecutionMetricsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    define_shape_methods
  end

  class GetJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_response : AWS::Pinpoint::JourneyResponse, "JourneyResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyRunExecutionActivityMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey activity.
    member journey_activity_id : ::String, "JourneyActivityId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyActivityId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The unique identifier for the journey run.
    member run_id : ::String, "RunId", ignore_serialize: true, required: true, http: {location: :label, wire: "RunId"}

    define_shape_methods
  end

  class GetJourneyRunExecutionActivityMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_run_execution_activity_metrics_response : AWS::Pinpoint::JourneyRunExecutionActivityMetricsResponse, "JourneyRunExecutionActivityMetricsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyRunExecutionMetricsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The unique identifier for the journey run.
    member run_id : ::String, "RunId", ignore_serialize: true, required: true, http: {location: :label, wire: "RunId"}

    define_shape_methods
  end

  class GetJourneyRunExecutionMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_run_execution_metrics_response : AWS::Pinpoint::JourneyRunExecutionMetricsResponse, "JourneyRunExecutionMetricsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetJourneyRunsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetJourneyRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_runs_response : AWS::Pinpoint::JourneyRunsResponse, "JourneyRunsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetPushTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetPushTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member push_notification_template_response : AWS::Pinpoint::PushNotificationTemplateResponse, "PushNotificationTemplateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetRecommenderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the recommender model configuration. This
    # identifier is displayed as the **Recommender ID** on the Amazon
    # Pinpoint console.
    member recommender_id : ::String, "RecommenderId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderId"}

    define_shape_methods
  end

  class GetRecommenderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member recommender_configuration_response : AWS::Pinpoint::RecommenderConfigurationResponse, "RecommenderConfigurationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetRecommenderConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetRecommenderConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member list_recommender_configurations_response : AWS::Pinpoint::ListRecommenderConfigurationsResponse, "ListRecommenderConfigurationsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentExportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetSegmentExportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member export_jobs_response : AWS::Pinpoint::ExportJobsResponse, "ExportJobsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentImportJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetSegmentImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member import_jobs_response : AWS::Pinpoint::ImportJobsResponse, "ImportJobsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    define_shape_methods
  end

  class GetSegmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segment_response : AWS::Pinpoint::SegmentResponse, "SegmentResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    # **Required.**
    # The unique version number (Version property) for the campaign version.
    member version : ::String, "Version", ignore_serialize: true, required: true, http: {location: :label, wire: "Version"}

    define_shape_methods
  end

  class GetSegmentVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segment_response : AWS::Pinpoint::SegmentResponse, "SegmentResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetSegmentVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segments_response : AWS::Pinpoint::SegmentsResponse, "SegmentsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSegmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class GetSegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segments_response : AWS::Pinpoint::SegmentsResponse, "SegmentsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSmsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetSmsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sms_channel_response : AWS::Pinpoint::SMSChannelResponse, "SMSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetSmsTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetSmsTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sms_template_response : AWS::Pinpoint::SMSTemplateResponse, "SMSTemplateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetUserEndpointsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the user.
    member user_id : ::String, "UserId", ignore_serialize: true, required: true, http: {location: :label, wire: "UserId"}

    define_shape_methods
  end

  class GetUserEndpointsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member endpoints_response : AWS::Pinpoint::EndpointsResponse, "EndpointsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetVoiceChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class GetVoiceChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member voice_channel_response : AWS::Pinpoint::VoiceChannelResponse, "VoiceChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class GetVoiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class GetVoiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member voice_template_response : AWS::Pinpoint::VoiceTemplateResponse, "VoiceTemplateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the settings for a holdout activity in a journey. This type of
  # activity stops a journey for a specified percentage of participants.
  class HoldoutActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the next activity to perform, after
    # performing the holdout activity.
    member next_activity : ::String, "NextActivity"

    # **Required.**
    # The percentage of participants who shouldn't continue the journey.
    #
    # To determine which participants are held out, Amazon Pinpoint applies
    # a probability-based algorithm to the percentage that you specify.
    # Therefore, the actual percentage of participants who are held out may
    # not be equal to the percentage that you specify.
    member percentage : ::Int32, "Percentage", required: true

    define_shape_methods
  end

  # Specifies the settings for a job that imports endpoint definitions from
  # an Amazon Simple Storage Service (Amazon S3) bucket.
  class ImportJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to create a segment that contains the endpoints,
    # when the endpoint definitions are imported.
    member define_segment : ::Bool, "DefineSegment"

    # (Deprecated) Your AWS account ID, which you assigned to an external ID
    # key in an IAM trust policy. Amazon Pinpoint previously used this value
    # to assume an IAM role when importing endpoint definitions, but we
    # removed this requirement. We don't recommend use of external IDs for
    # IAM roles that are assumed by Amazon Pinpoint.
    member external_id : ::String, "ExternalId"

    # **Required.**
    # The format of the files that contain the endpoint definitions to
    # import. Valid values are: CSV, for comma-separated values format; and,
    # JSON, for newline-delimited JSON format. If the Amazon S3 location
    # stores multiple files that use different formats, Amazon Pinpoint
    # imports data only from the files that use the specified format.
    member format : (AWS::Pinpoint::Format | ::String), "Format", converter: AWS::Pinpoint::Converters::Format, required: true

    # Specifies whether to register the endpoints with Amazon Pinpoint, when
    # the endpoint definitions are imported.
    member register_endpoints : ::Bool, "RegisterEndpoints"

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to access the
    # Amazon S3 location to import endpoint definitions from.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the Amazon Simple Storage Service (Amazon S3) bucket that
    # contains the endpoint definitions to import. This location can be a
    # folder or a single file. If the location is a folder, Amazon Pinpoint
    # imports endpoint definitions from the files in this location,
    # including any subfolders that the folder contains.
    #
    # The URL should be in the following format:
    # s3://bucket-name/folder-name/file-name. The location can end with the
    # key for an individual object or a prefix that qualifies multiple
    # objects.
    member s3_url : ::String, "S3Url", required: true

    # The identifier for the segment to update or add the imported endpoint
    # definitions to, if the import job is meant to update an existing
    # segment.
    member segment_id : ::String, "SegmentId"

    # A custom name for the segment that's created by the import job, if the
    # value of the DefineSegment property is true.
    member segment_name : ::String, "SegmentName"

    define_shape_methods
  end

  # Provides information about the resource settings for a job that imports
  # endpoint definitions from one or more files. The files can be stored in
  # an Amazon Simple Storage Service (Amazon S3) bucket or uploaded directly
  # from a computer by using the Amazon Pinpoint console.
  class ImportJobResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the import job creates a segment that contains the
    # endpoints, when the endpoint definitions are imported.
    member define_segment : ::Bool, "DefineSegment"

    # (Deprecated) Your AWS account ID, which you assigned to an external ID
    # key in an IAM trust policy. Amazon Pinpoint previously used this value
    # to assume an IAM role when importing endpoint definitions, but we
    # removed this requirement. We don't recommend use of external IDs for
    # IAM roles that are assumed by Amazon Pinpoint.
    member external_id : ::String, "ExternalId"

    # **Required.**
    # The format of the files that contain the endpoint definitions to
    # import. Valid values are: CSV, for comma-separated values format; and,
    # JSON, for newline-delimited JSON format.
    #
    # If the files are stored in an Amazon S3 location and that location
    # contains multiple files that use different formats, Amazon Pinpoint
    # imports data only from the files that use the specified format.
    member format : (AWS::Pinpoint::Format | ::String), "Format", converter: AWS::Pinpoint::Converters::Format, required: true

    # Specifies whether the import job registers the endpoints with Amazon
    # Pinpoint, when the endpoint definitions are imported.
    member register_endpoints : ::Bool, "RegisterEndpoints"

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to access the
    # Amazon S3 location to import endpoint definitions from.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the Amazon Simple Storage Service (Amazon S3) bucket that
    # contains the endpoint definitions to import. This location can be a
    # folder or a single file. If the location is a folder, Amazon Pinpoint
    # imports endpoint definitions from the files in this location,
    # including any subfolders that the folder contains.
    #
    # The URL should be in the following format:
    # s3://bucket-name/folder-name/file-name. The location can end with the
    # key for an individual object or a prefix that qualifies multiple
    # objects.
    member s3_url : ::String, "S3Url", required: true

    # The identifier for the segment that the import job updates or adds
    # endpoint definitions to, if the import job updates an existing
    # segment.
    member segment_id : ::String, "SegmentId"

    # The custom name for the segment that's created by the import job, if
    # the value of the DefineSegment property is true.
    member segment_name : ::String, "SegmentName"

    define_shape_methods
  end

  # Provides information about the status and settings of a job that imports
  # endpoint definitions from one or more files. The files can be stored in
  # an Amazon Simple Storage Service (Amazon S3) bucket or uploaded directly
  # from a computer by using the Amazon Pinpoint console.
  class ImportJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that's associated with the
    # import job.
    member application_id : ::String, "ApplicationId", required: true

    # The number of pieces that were processed successfully (completed) by
    # the import job, as of the time of the request.
    member completed_pieces : ::Int32, "CompletedPieces"

    # The date, in ISO 8601 format, when the import job was completed.
    member completion_date : ::String, "CompletionDate"

    # **Required.**
    # The date, in ISO 8601 format, when the import job was created.
    member creation_date : ::String, "CreationDate", required: true

    # **Required.**
    # The resource settings that apply to the import job.
    member definition : AWS::Pinpoint::ImportJobResource, "Definition", required: true

    # The number of pieces that weren't processed successfully (failed) by
    # the import job, as of the time of the request.
    member failed_pieces : ::Int32, "FailedPieces"

    # An array of entries, one for each of the first 100 entries that
    # weren't processed successfully (failed) by the import job, if any.
    member failures : ::Array(::String), "Failures"

    # **Required.**
    # The unique identifier for the import job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The status of the import job. The job status is FAILED if Amazon
    # Pinpoint wasn't able to process one or more pieces in the job.
    member job_status : (AWS::Pinpoint::JobStatus | ::String), "JobStatus", converter: AWS::Pinpoint::Converters::JobStatus, required: true

    # The total number of endpoint definitions that weren't processed
    # successfully (failed) by the import job, typically because an error,
    # such as a syntax error, occurred.
    member total_failures : ::Int32, "TotalFailures"

    # The total number of pieces that must be processed to complete the
    # import job. Each piece consists of an approximately equal portion of
    # the endpoint definitions that are part of the import job.
    member total_pieces : ::Int32, "TotalPieces"

    # The total number of endpoint definitions that were processed by the
    # import job.
    member total_processed : ::Int32, "TotalProcessed"

    # **Required.**
    # The job type. This value is IMPORT for import jobs.
    member type_ : ::String, "Type", required: true

    define_shape_methods
  end

  # Provides information about the status and settings of all the import
  # jobs that are associated with an application or segment. An import job
  # is a job that imports endpoint definitions from one or more files.
  class ImportJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each import job that's associated with
    # the application (Import Jobs resource) or segment (Segment Import Jobs
    # resource).
    member item : ::Array(AWS::Pinpoint::ImportJobResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Schedule of the campaign.
  class InAppCampaignSchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The scheduled time after which the in-app message should not be shown.
    # Timestamp is in ISO 8601 format.
    member end_date : ::String, "EndDate"

    # The event filter the SDK has to use to show the in-app message in the
    # application.
    member event_filter : AWS::Pinpoint::CampaignEventFilter, "EventFilter"

    # Time during which the in-app message should not be shown to the user.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    define_shape_methods
  end

  # Provides all fields required for building an in-app message.
  class InAppMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # In-app message content.
    member content : ::Array(AWS::Pinpoint::InAppMessageContent), "Content"

    # Custom config to be sent to SDK.
    member custom_config : ::Hash(::String, ::String), "CustomConfig"

    # The layout of the message.
    member layout : (AWS::Pinpoint::Layout | ::String), "Layout", converter: AWS::Pinpoint::Converters::Layout

    define_shape_methods
  end

  # Text config for Message Body.
  class InAppMessageBodyConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The alignment of the text. Valid values: LEFT, CENTER, RIGHT.
    member alignment : (AWS::Pinpoint::Alignment | ::String), "Alignment", converter: AWS::Pinpoint::Converters::Alignment, required: true

    # **Required.**
    # Message Body.
    member body : ::String, "Body", required: true

    # **Required.**
    # The text color.
    member text_color : ::String, "TextColor", required: true

    define_shape_methods
  end

  # Button Config for an in-app message.
  class InAppMessageButton
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Default button content.
    member android : AWS::Pinpoint::OverrideButtonConfiguration, "Android"

    # Default button content.
    member default_config : AWS::Pinpoint::DefaultButtonConfiguration, "DefaultConfig"

    # Default button content.
    member ios : AWS::Pinpoint::OverrideButtonConfiguration, "IOS"

    # Default button content.
    member web : AWS::Pinpoint::OverrideButtonConfiguration, "Web"

    define_shape_methods
  end

  # Targeted in-app message campaign.
  class InAppMessageCampaign
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Campaign id of the corresponding campaign.
    member campaign_id : ::String, "CampaignId"

    # Daily cap which controls the number of times any in-app messages can
    # be shown to the endpoint during a day.
    member daily_cap : ::Int32, "DailyCap"

    # In-app message content with all fields required for rendering an
    # in-app message.
    member in_app_message : AWS::Pinpoint::InAppMessage, "InAppMessage"

    # Priority of the in-app message.
    member priority : ::Int32, "Priority"

    # Schedule of the campaign.
    member schedule : AWS::Pinpoint::InAppCampaignSchedule, "Schedule"

    # Session cap which controls the number of times an in-app message can
    # be shown to the endpoint during an application session.
    member session_cap : ::Int32, "SessionCap"

    # Total cap which controls the number of times an in-app message can be
    # shown to the endpoint.
    member total_cap : ::Int32, "TotalCap"

    # Treatment id of the campaign.
    member treatment_id : ::String, "TreatmentId"

    define_shape_methods
  end

  # The configuration for the message content.
  class InAppMessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The background color for the message.
    member background_color : ::String, "BackgroundColor"

    # The configuration for the message body.
    member body_config : AWS::Pinpoint::InAppMessageBodyConfig, "BodyConfig"

    # The configuration for the message header.
    member header_config : AWS::Pinpoint::InAppMessageHeaderConfig, "HeaderConfig"

    # The image url for the background of message.
    member image_url : ::String, "ImageUrl"

    # The first button inside the message.
    member primary_btn : AWS::Pinpoint::InAppMessageButton, "PrimaryBtn"

    # The second button inside message.
    member secondary_btn : AWS::Pinpoint::InAppMessageButton, "SecondaryBtn"

    define_shape_methods
  end

  # Text config for Message Header.
  class InAppMessageHeaderConfig
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The alignment of the text. Valid values: LEFT, CENTER, RIGHT.
    member alignment : (AWS::Pinpoint::Alignment | ::String), "Alignment", converter: AWS::Pinpoint::Converters::Alignment, required: true

    # **Required.**
    # Message Header.
    member header : ::String, "Header", required: true

    # **Required.**
    # The text color.
    member text_color : ::String, "TextColor", required: true

    define_shape_methods
  end

  # Get in-app messages response object.
  class InAppMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # List of targeted in-app message campaigns.
    member in_app_message_campaigns : ::Array(AWS::Pinpoint::InAppMessageCampaign), "InAppMessageCampaigns"

    define_shape_methods
  end

  # InApp Template Request.
  class InAppTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The content of the message, can include up to 5 modals. Each modal
    # must contain a message, a header, and background color. ImageUrl and
    # buttons are optional.
    member content : ::Array(AWS::Pinpoint::InAppMessageContent), "Content"

    # Custom config to be sent to client.
    member custom_config : ::Hash(::String, ::String), "CustomConfig"

    # The layout of the message.
    member layout : (AWS::Pinpoint::Layout | ::String), "Layout", converter: AWS::Pinpoint::Converters::Layout

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the message template. Each tag consists of
    # a required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the template.
    member template_description : ::String, "TemplateDescription"

    define_shape_methods
  end

  # In-App Template Response.
  class InAppTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The resource arn of the template.
    member arn : ::String, "Arn"

    # The content of the message, can include up to 5 modals. Each modal
    # must contain a message, a header, and background color. ImageUrl and
    # buttons are optional.
    member content : ::Array(AWS::Pinpoint::InAppMessageContent), "Content"

    # **Required.**
    # The creation date of the template.
    member creation_date : ::String, "CreationDate", required: true

    # Custom config to be sent to client.
    member custom_config : ::Hash(::String, ::String), "CustomConfig"

    # **Required.**
    # The last modified date of the template.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The layout of the message.
    member layout : (AWS::Pinpoint::Layout | ::String), "Layout", converter: AWS::Pinpoint::Converters::Layout

    # A string-to-string map of key-value pairs that defines the tags to
    # associate with the message template. Each tag consists of a required
    # tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The description of the template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of the template.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The version id of the template.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Include, Include,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  struct InternalServerErrorExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class InternalServerErrorException < ServiceError
    json_error InternalServerErrorExceptionPayload, message: message, message_key: "Message"
  end

  # Provides information about the results of a request to create or update
  # an endpoint that's associated with an event.
  class ItemResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The response that was received after the endpoint data was accepted.
    member endpoint_item_response : AWS::Pinpoint::EndpointItemResponse, "EndpointItemResponse"

    # A multipart response object that contains a key and a value for each
    # event in the request. In each object, the event ID is the key and an
    # EventItemResponse object is the value.
    member events_item_response : ::Hash(::String, AWS::Pinpoint::EventItemResponse), "EventsItemResponse"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::JobStatus, JobStatus,
    {Created, "CREATED", ""},
    {PreparingForInitialization, "PREPARING_FOR_INITIALIZATION", ""},
    {Initializing, "INITIALIZING", ""},
    {Processing, "PROCESSING", ""},
    {PendingJob, "PENDING_JOB", ""},
    {Completing, "COMPLETING", ""},
    {Completed, "COMPLETED", ""},
    {Failing, "FAILING", ""},
    {Failed, "FAILED", ""},
  )

  # The channel-specific configurations for the journey.
  class JourneyChannelSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Amazon Resource Name (ARN) of the Connect Campaign.
    member connect_campaign_arn : ::String, "ConnectCampaignArn"

    # IAM role ARN to be assumed when invoking Connect campaign execution
    # APIs for dialing.
    member connect_campaign_execution_role_arn : ::String, "ConnectCampaignExecutionRoleArn"

    define_shape_methods
  end

  # Specifies the message content for a custom channel message that's sent
  # to participants in a journey.
  class JourneyCustomMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message content that's passed to an AWS Lambda function or to a
    # web hook.
    member data : ::String, "Data"

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # engagement metric that applies to a journey, and provides information
  # about that query.
  class JourneyDateRangeKpiResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The last date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier for the journey that the metric applies to.
    member journey_id : ::String, "JourneyId", required: true

    # **Required.**
    # The name of the metric, also referred to as a *key performance
    # indicator (KPI)*, that the data was retrieved for. This value
    # describes the associated metric and consists of two or more terms,
    # which are comprised of lowercase alphanumeric characters, separated by
    # a hyphen. For a list of possible values, see the [Amazon Pinpoint
    # Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member kpi_name : ::String, "KpiName", required: true

    # **Required.**
    # An array of objects that contains the results of the query. Each
    # object contains the value for the metric and metadata about that
    # value.
    member kpi_result : AWS::Pinpoint::BaseKpiResult, "KpiResult", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null for the Journey
    # Engagement Metrics resource because the resource returns all results
    # in a single page.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The first date and time of the date range that was used to filter the
    # query results, in extended ISO 8601 format. The date range is
    # inclusive.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Specifies the "From" address for an email message that's sent to
  # participants in a journey.
  class JourneyEmailMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The verified email address to send the email message from. The default
    # address is the FromAddress specified for the email channel for the
    # application.
    member from_address : ::String, "FromAddress"

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # execution metric that applies to a journey activity, and provides
  # information about that query.
  class JourneyExecutionActivityMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of activity that the metric applies to. Possible values are:
    #
    # - CONDITIONAL_SPLIT – For a yes/no split activity, which is an
    #   activity that sends participants down one of two paths in a journey.
    # - HOLDOUT – For a holdout activity, which is an activity that stops
    #   a journey for a specified percentage of participants.
    # - MESSAGE – For an email activity, which is an activity that sends
    #   an email message to participants.
    # - MULTI_CONDITIONAL_SPLIT – For a multivariate split activity, which
    #   is an activity that sends participants down one of as many as five
    #   paths in a journey.
    # - RANDOM_SPLIT – For a random split activity, which is an activity
    #   that sends specified percentages of participants down one of as many
    #   as five paths in a journey.
    # - WAIT – For a wait activity, which is an activity that waits for a
    #   certain amount of time or until a specific date and time before
    #   moving participants to the next activity in a journey.
    member activity_type : ::String, "ActivityType", required: true

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the activity that the metric applies to.
    member journey_activity_id : ::String, "JourneyActivityId", required: true

    # **Required.**
    # The unique identifier for the journey that the metric applies to.
    member journey_id : ::String, "JourneyId", required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when Amazon Pinpoint last
    # evaluated the execution status of the activity and updated the data
    # for the metric.
    member last_evaluated_time : ::String, "LastEvaluatedTime", required: true

    # **Required.**
    # A JSON object that contains the results of the query. The results vary
    # depending on the type of activity (ActivityType). For information
    # about the structure and contents of the results, see the [Amazon
    # Pinpoint Developer
    # Guide](https://docs.aws.amazon.com/pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member metrics : ::Hash(::String, ::String), "Metrics", required: true

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # execution metric that applies to a journey, and provides information
  # about that query.
  class JourneyExecutionMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the journey that the metric applies to.
    member journey_id : ::String, "JourneyId", required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when Amazon Pinpoint last
    # evaluated the journey and updated the data for the metric.
    member last_evaluated_time : ::String, "LastEvaluatedTime", required: true

    # **Required.**
    # A JSON object that contains the results of the query. For information
    # about the structure and contents of the results, see the [Amazon
    # Pinpoint Developer
    # Guide](https://docs.aws.amazon.com//pinpoint/latest/developerguide/analytics-standard-metrics.html).
    member metrics : ::Hash(::String, ::String), "Metrics", required: true

    define_shape_methods
  end

  # Specifies limits on the messages that a journey can send and the number
  # of times participants can enter a journey.
  class JourneyLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of messages that the journey can send to a single
    # participant during a 24-hour period. The maximum value is 100.
    member daily_cap : ::Int32, "DailyCap"

    # The maximum number of times that a participant can enter the journey.
    # The maximum value is 100. To allow participants to enter the journey
    # an unlimited number of times, set this value to 0.
    member endpoint_reentry_cap : ::Int32, "EndpointReentryCap"

    # The maximum number of messages that the journey can send each second.
    member messages_per_second : ::Int32, "MessagesPerSecond"

    # Minimum time that must pass before an endpoint can re-enter a given
    # journey. The duration should use an ISO 8601 format, such as PT1H.
    member endpoint_reentry_interval : ::String, "EndpointReentryInterval"

    # The number of messages that an endpoint can receive during the
    # specified timeframe.
    member timeframe_cap : AWS::Pinpoint::JourneyTimeframeCap, "TimeframeCap"

    # The maximum number of messages a journey can sent to a single
    # endpoint. The maximum value is 100. If set to 0, this limit will not
    # apply.
    member total_cap : ::Int32, "TotalCap"

    define_shape_methods
  end

  # Specifies the message configuration for a push notification that's sent
  # to participants in a journey.
  class JourneyPushMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The number of seconds that the push notification service should keep
    # the message, if the service is unable to deliver the notification the
    # first time. This value is converted to an expiration value when it's
    # sent to a push-notification service. If this value is 0, the service
    # treats the notification as if it expires immediately and the service
    # doesn't store or try to deliver the notification again.
    #
    # This value doesn't apply to messages that are sent through the Amazon
    # Device Messaging (ADM) service.
    member time_to_live : ::String, "TimeToLive"

    define_shape_methods
  end

  # Provides information about the status, configuration, and other settings
  # for a journey.
  class JourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map that contains a set of Activity objects, one object for each
    # activity in the journey. For each Activity object, the key is the
    # unique identifier (string) for an activity and the value is the
    # settings for the activity.
    member activities : ::Hash(::String, AWS::Pinpoint::Activity), "Activities"

    # **Required.**
    # The unique identifier for the application that the journey applies to.
    member application_id : ::String, "ApplicationId", required: true

    # The date, in ISO 8601 format, when the journey was created.
    member creation_date : ::String, "CreationDate"

    # **Required.**
    # The unique identifier for the journey.
    member id : ::String, "Id", required: true

    # The date, in ISO 8601 format, when the journey was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The messaging and entry limits for the journey.
    member limits : AWS::Pinpoint::JourneyLimits, "Limits"

    # Specifies whether the journey's scheduled start and end times use each
    # participant's local time. If this value is true, the schedule uses
    # each participant's local time.
    member local_time : ::Bool, "LocalTime"

    # **Required.**
    # The name of the journey.
    member name : ::String, "Name", required: true

    # The quiet time settings for the journey. Quiet time is a specific time
    # range when a journey doesn't send messages to participants, if all the
    # following conditions are met:
    #
    # - The EndpointDemographic.Timezone property of the endpoint for the
    #   participant is set to a valid value.
    # - The current time in the participant's time zone is later than or
    #   equal to the time specified by the QuietTime.Start property for the
    #   journey.
    # - The current time in the participant's time zone is earlier than or
    #   equal to the time specified by the QuietTime.End property for the
    #   journey.
    #
    # If any of the preceding conditions isn't met, the participant will
    # receive messages from the journey, even if quiet time is enabled.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    # The frequency with which Amazon Pinpoint evaluates segment and event
    # data for the journey, as a duration in ISO 8601 format.
    member refresh_frequency : ::String, "RefreshFrequency"

    # The schedule settings for the journey.
    member schedule : AWS::Pinpoint::JourneySchedule, "Schedule"

    # The unique identifier for the first activity in the journey.
    member start_activity : ::String, "StartActivity"

    # The segment that defines which users are participants in the journey.
    member start_condition : AWS::Pinpoint::StartCondition, "StartCondition"

    # The current status of the journey. Possible values are:
    #
    # - DRAFT - The journey is being developed and hasn't been published
    #   yet.
    # - ACTIVE - The journey has been developed and published. Depending on
    #   the journey's schedule, the journey may currently be running or
    #   scheduled to start running at a later time. If a journey's status is
    #   ACTIVE, you can't add, change, or remove activities from it.
    # - COMPLETED - The journey has been published and has finished running.
    #   All participants have entered the journey and no participants are
    #   waiting to complete the journey or any activities in the journey.
    # - CANCELLED - The journey has been stopped. If a journey's status is
    #   CANCELLED, you can't add, change, or remove activities or segment
    #   settings from the journey.
    # - CLOSED - The journey has been published and has started running. It
    #   may have also passed its scheduled end time, or passed its scheduled
    #   start time and a refresh frequency hasn't been specified for it. If
    #   a journey's status is CLOSED, you can't add participants to it, and
    #   no existing participants can enter the journey for the first time.
    #   However, any existing participants who are currently waiting to
    #   start an activity may continue the journey.
    member state : (AWS::Pinpoint::State | ::String), "State", converter: AWS::Pinpoint::Converters::State

    # This object is not used or supported.
    member tags : ::Hash(::String, ::String), "tags"

    # Indicates whether endpoints in quiet hours should enter a wait
    # activity until quiet hours have elapsed.
    member wait_for_quiet_time : ::Bool, "WaitForQuietTime"

    # Indicates whether the journey participants should be refreshed when a
    # segment is updated.
    member refresh_on_segment_update : ::Bool, "RefreshOnSegmentUpdate"

    # The channel-specific configurations for the journey.
    member journey_channel_settings : AWS::Pinpoint::JourneyChannelSettings, "JourneyChannelSettings"

    # Indicates if journey has Advance Quiet Time enabled. This flag should
    # be set to true in order to allow using OpenHours and ClosedDays.
    member sending_schedule : ::Bool, "SendingSchedule"

    # The time when a journey can send messages. QuietTime should be
    # configured first and SendingSchedule should be set to true.
    member open_hours : AWS::Pinpoint::OpenHours, "OpenHours"

    # The time when a journey will not send messages. QuietTime should be
    # configured first and SendingSchedule should be set to true.
    member closed_days : AWS::Pinpoint::ClosedDays, "ClosedDays"

    # An array of time zone estimation methods, if any, to use for
    # determining an
    # [Endpoints](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-endpoints-endpoint-id.html)
    # time zone if the Endpoint does not have a value for the
    # Demographic.Timezone attribute.
    #
    # - PHONE_NUMBER - A time zone is determined based on the
    #   Endpoint.Address and Endpoint.Location.Country.
    # - POSTAL_CODE - A time zone is determined based on the
    #   Endpoint.Location.PostalCode and Endpoint.Location.Country.
    #   POSTAL_CODE detection is only supported in the United States, United
    #   Kingdom, Australia, New Zealand, Canada, France, Italy, Spain,
    #   Germany and in regions where Amazon Pinpoint is available.
    member timezone_estimation_methods : ::Array((AWS::Pinpoint::TimezoneEstimationMethodsElement | ::String)), "TimezoneEstimationMethods", converter: ::JSON::ArrayConverter(AWS::Pinpoint::Converters::TimezoneEstimationMethodsElement)

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # execution metric that applies to a journey activity for a particular
  # journey run, and provides information about that query.
  class JourneyRunExecutionActivityMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of activity that the metric applies to. Possible values are:
    #
    # - CONDITIONAL_SPLIT – For a yes/no split activity, which is an
    #   activity that sends participants down one of two paths in a journey.
    # - HOLDOUT – For a holdout activity, which is an activity that stops
    #   a journey for a specified percentage of participants.
    # - MESSAGE – For an email activity, which is an activity that sends
    #   an email message to participants.
    # - MULTI_CONDITIONAL_SPLIT – For a multivariate split activity, which
    #   is an activity that sends participants down one of as many as five
    #   paths in a journey.
    # - RANDOM_SPLIT – For a random split activity, which is an activity
    #   that sends specified percentages of participants down one of as many
    #   as five paths in a journey.
    # - WAIT – For a wait activity, which is an activity that waits for a
    #   certain amount of time or until a specific date and time before
    #   moving participants to the next activity in a journey.
    member activity_type : ::String, "ActivityType", required: true

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the activity that the metric applies to.
    member journey_activity_id : ::String, "JourneyActivityId", required: true

    # **Required.**
    # The unique identifier for the journey that the metric applies to.
    member journey_id : ::String, "JourneyId", required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when Amazon Pinpoint last
    # evaluated the execution status of the activity for this journey run
    # and updated the data for the metric.
    member last_evaluated_time : ::String, "LastEvaluatedTime", required: true

    # **Required.**
    # A JSON object that contains the results of the query. For information
    # about the structure and contents of the results, see see [Standard
    # Amazon Pinpoint analytics
    # metrics](https://docs.aws.amazon.com//pinpoint/latest/developerguide/analytics-standard-metrics.html)
    # in the *Amazon Pinpoint Developer Guide*.
    member metrics : ::Hash(::String, ::String), "Metrics", required: true

    # **Required.**
    # The unique identifier for the journey run that the metric applies to.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # execution metric that applies to a journey run, and provides information
  # about that query.
  class JourneyRunExecutionMetricsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the metric applies to.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The unique identifier for the journey that the metric applies to.
    member journey_id : ::String, "JourneyId", required: true

    # **Required.**
    # The date and time, in ISO 8601 format, when Amazon Pinpoint last
    # evaluated the journey run and updated the data for the metric.
    member last_evaluated_time : ::String, "LastEvaluatedTime", required: true

    # **Required.**
    # A JSON object that contains the results of the query. For information
    # about the structure and contents of the results, see the [Standard
    # Amazon Pinpoint analytics
    # metrics](https://docs.aws.amazon.com//pinpoint/latest/developerguide/analytics-standard-metrics.html)
    # in the *Amazon Pinpoint Developer Guide*.
    member metrics : ::Hash(::String, ::String), "Metrics", required: true

    # **Required.**
    # The unique identifier for the journey run that the metric applies to.
    member run_id : ::String, "RunId", required: true

    define_shape_methods
  end

  # Provides information from a specified run of a journey.
  class JourneyRunResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the journey run was created or scheduled, in ISO 8601
    # format.
    member creation_time : ::String, "CreationTime", required: true

    # **Required.**
    # The last time the journey run was updated, in ISO 8601 format..
    member last_update_time : ::String, "LastUpdateTime", required: true

    # **Required.**
    # The unique identifier for the run.
    member run_id : ::String, "RunId", required: true

    # **Required.**
    # The current status of the journey run.
    member status : (AWS::Pinpoint::JourneyRunStatus | ::String), "Status", converter: AWS::Pinpoint::Converters::JourneyRunStatus, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::JourneyRunStatus, JourneyRunStatus,
    {Scheduled, "SCHEDULED", ""},
    {Running, "RUNNING", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
  )

  # Provides information from all runs of a journey.
  class JourneyRunsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each run of the journey
    member item : ::Array(AWS::Pinpoint::JourneyRunResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies the sender ID and message type for an SMS message that's sent
  # to participants in a journey.
  class JourneySMSMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SMS message type. Valid values are TRANSACTIONAL (for messages
    # that are critical or time-sensitive, such as a one-time passwords) and
    # PROMOTIONAL (for messsages that aren't critical or time-sensitive,
    # such as marketing messages).
    member message_type : (AWS::Pinpoint::MessageType | ::String), "MessageType", converter: AWS::Pinpoint::Converters::MessageType

    # The long code to send the SMS message from. This value should be one
    # of the dedicated long codes that's assigned to your AWS account.
    # Although it isn't required, we recommend that you specify the long
    # code using an E.164 format to ensure prompt and accurate delivery of
    # the message. For example, +12065550100.
    member origination_number : ::String, "OriginationNumber"

    # The sender ID to display as the sender of the message on a recipient's
    # device. Support for sender IDs varies by country or region. For more
    # information, see [Supported Countries and
    # Regions](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-sms-countries.html)
    # in the Amazon Pinpoint User Guide.
    member sender_id : ::String, "SenderId"

    # The entity ID or Principal Entity (PE) id received from the regulatory
    # body for sending SMS in your country.
    member entity_id : ::String, "EntityId"

    # The template ID received from the regulatory body for sending SMS in
    # your country.
    member template_id : ::String, "TemplateId"

    define_shape_methods
  end

  # Specifies the schedule settings for a journey.
  class JourneySchedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scheduled time, in ISO 8601 format, when the journey ended or will
    # end.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter

    # The scheduled time, in ISO 8601 format, when the journey began or will
    # begin.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # The starting UTC offset for the journey schedule, if the value of the
    # journey's LocalTime property is true. Valid values are: UTC, UTC+01,
    # UTC+02, UTC+03, UTC+03:30, UTC+04, UTC+04:30, UTC+05, UTC+05:30,
    # UTC+05:45, UTC+06, UTC+06:30, UTC+07, UTC+08, UTC+08:45, UTC+09,
    # UTC+09:30, UTC+10, UTC+10:30, UTC+11, UTC+12, UTC+12:45, UTC+13,
    # UTC+13:45, UTC-02, UTC-02:30, UTC-03, UTC-03:30, UTC-04, UTC-05,
    # UTC-06, UTC-07, UTC-08, UTC-09, UTC-09:30, UTC-10, and UTC-11.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # Changes the status of a journey.
  class JourneyStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of the journey. Currently, Supported values are ACTIVE,
    # PAUSED, and CANCELLED
    #
    # If you cancel a journey, Amazon Pinpoint continues to perform
    # activities that are currently in progress, until those activities are
    # complete. Amazon Pinpoint also continues to collect and aggregate
    # analytics data for those activities, until they are complete, and any
    # activities that were complete when you cancelled the journey.
    #
    # After you cancel a journey, you can't add, change, or remove any
    # activities from the journey. In addition, Amazon Pinpoint stops
    # evaluating the journey and doesn't perform any activities that haven't
    # started.
    #
    # When the journey is paused, Amazon Pinpoint continues to perform
    # activities that are currently in progress, until those activities are
    # complete. Endpoints will stop entering journeys when the journey is
    # paused and will resume entering the journey after the journey is
    # resumed. For wait activities, wait time is paused when the journey is
    # paused. Currently, PAUSED only supports journeys with a segment
    # refresh interval.
    member state : (AWS::Pinpoint::State | ::String), "State", converter: AWS::Pinpoint::Converters::State

    define_shape_methods
  end

  # The number of messages that can be sent to an endpoint during the
  # specified timeframe for all journeys.
  class JourneyTimeframeCap
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of messages that all journeys can send to an
    # endpoint during the specified timeframe. The maximum value is 100. If
    # set to 0, this limit will not apply.
    member cap : ::Int32, "Cap"

    # The length of the timeframe in days. The maximum value is 30. If set
    # to 0, this limit will not apply.
    member days : ::Int32, "Days"

    define_shape_methods
  end

  # Provides information about the status, configuration, and other settings
  # for all the journeys that are associated with an application.
  class JourneysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each journey that's associated with the
    # application.
    member item : ::Array(AWS::Pinpoint::JourneyResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Layout, Layout,
    {BottomBanner, "BOTTOM_BANNER", ""},
    {TopBanner, "TOP_BANNER", ""},
    {Overlays, "OVERLAYS", ""},
    {MobileFeed, "MOBILE_FEED", ""},
    {MiddleBanner, "MIDDLE_BANNER", ""},
    {Carousel, "CAROUSEL", ""},
  )

  class ListJourneysRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The NextToken string that specifies which page of results to return in
    # a paginated response.
    member token : ::String, "Token", ignore_serialize: true, http: {location: :query, wire: "token"}

    define_shape_methods
  end

  class ListJourneysResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journeys_response : AWS::Pinpoint::JourneysResponse, "JourneysResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Provides information about all the recommender model configurations that
  # are associated with your Amazon Pinpoint account.
  class ListRecommenderConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each recommender model configuration
    # that's associated with your Amazon Pinpoint account.
    member item : ::Array(AWS::Pinpoint::RecommenderConfigurationResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member tags_model : AWS::Pinpoint::TagsModel, "TagsModel", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class ListTemplateVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    # The type of channel that the message template is designed for. Valid
    # values are: EMAIL, PUSH, SMS, and VOICE.
    member template_type : ::String, "TemplateType", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateType"}

    define_shape_methods
  end

  class ListTemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member template_versions_response : AWS::Pinpoint::TemplateVersionsResponse, "TemplateVersionsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class ListTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The string that specifies which page of results to return in a
    # paginated response. This parameter is not supported for application,
    # campaign, and journey metrics.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of items to include in each page of a paginated
    # response. This parameter is not supported for application, campaign,
    # and journey metrics.
    member page_size : ::String, "PageSize", ignore_serialize: true, http: {location: :query, wire: "page-size"}

    # The substring to match in the names of the message templates to
    # include in the results. If you specify this value, Amazon Pinpoint
    # returns only those templates whose names begin with the value that you
    # specify.
    member prefix : ::String, "Prefix", ignore_serialize: true, http: {location: :query, wire: "prefix"}

    # The type of message template to include in the results. Valid values
    # are: EMAIL, PUSH, SMS, and VOICE. To include all types of templates in
    # the results, don't include this parameter in your request.
    member template_type : ::String, "TemplateType", ignore_serialize: true, http: {location: :query, wire: "template-type"}

    define_shape_methods
  end

  class ListTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member templates_response : AWS::Pinpoint::TemplatesResponse, "TemplatesResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the content and settings for a push notification that's sent
  # to recipients of a campaign.
  class Message
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The action to occur if a recipient taps the push notification. Valid
    # values are:
    #
    # - OPEN_APP - Your app opens or it becomes the foreground app if it was
    #   sent to the background. This is the default action.
    # - DEEP_LINK - Your app opens and displays a designated user interface
    #   in the app. This setting uses the deep-linking features of iOS and
    #   Android.
    # - URL - The default mobile browser on the recipient's device opens and
    #   loads the web page at a URL that you specify.
    member action : (AWS::Pinpoint::Action | ::String), "Action", converter: AWS::Pinpoint::Converters::Action

    # The body of the notification message. The maximum number of characters
    # is 200.
    member body : ::String, "Body"

    # The URL of the image to display as the push-notification icon, such as
    # the icon for the app.
    member image_icon_url : ::String, "ImageIconUrl"

    # The URL of the image to display as the small, push-notification icon,
    # such as a small version of the icon for the app.
    member image_small_icon_url : ::String, "ImageSmallIconUrl"

    # The URL of an image to display in the push notification.
    member image_url : ::String, "ImageUrl"

    # The JSON payload to use for a silent push notification.
    member json_body : ::String, "JsonBody"

    # The URL of the image or video to display in the push notification.
    member media_url : ::String, "MediaUrl"

    # The raw, JSON-formatted string to use as the payload for the
    # notification message. If specified, this value overrides all other
    # content for the message.
    member raw_content : ::String, "RawContent"

    # Specifies whether the notification is a silent push notification,
    # which is a push notification that doesn't display on a recipient's
    # device. Silent push notifications can be used for cases such as
    # updating an app's configuration, displaying messages in an in-app
    # message center, or supporting phone home functionality.
    member silent_push : ::Bool, "SilentPush"

    # The number of seconds that the push-notification service should keep
    # the message, if the service is unable to deliver the notification the
    # first time. This value is converted to an expiration value when it's
    # sent to a push-notification service. If this value is 0, the service
    # treats the notification as if it expires immediately and the service
    # doesn't store or try to deliver the notification again.
    #
    # This value doesn't apply to messages that are sent through the Amazon
    # Device Messaging (ADM) service.
    member time_to_live : ::Int32, "TimeToLive"

    # The title to display above the notification message on a recipient's
    # device.
    member title : ::String, "Title"

    # The URL to open in a recipient's default mobile browser, if a
    # recipient taps the push notification and the value of the Action
    # property is URL.
    member url : ::String, "Url"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class MessageBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Specifies the message configuration settings for a campaign.
  class MessageConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message that the campaign sends through the ADM (Amazon Device
    # Messaging) channel. If specified, this message overrides the default
    # message.
    member adm_message : AWS::Pinpoint::Message, "ADMMessage"

    # The message that the campaign sends through the APNs (Apple Push
    # Notification service) channel. If specified, this message overrides
    # the default message.
    member apns_message : AWS::Pinpoint::Message, "APNSMessage"

    # The message that the campaign sends through the Baidu (Baidu Cloud
    # Push) channel. If specified, this message overrides the default
    # message.
    member baidu_message : AWS::Pinpoint::Message, "BaiduMessage"

    # The message that the campaign sends through a custom channel, as
    # specified by the delivery configuration (CustomDeliveryConfiguration)
    # settings for the campaign. If specified, this message overrides the
    # default message.
    member custom_message : AWS::Pinpoint::CampaignCustomMessage, "CustomMessage"

    # The default message that the campaign sends through all the channels
    # that are configured for the campaign.
    member default_message : AWS::Pinpoint::Message, "DefaultMessage"

    # The message that the campaign sends through the email channel. If
    # specified, this message overrides the default message.
    member email_message : AWS::Pinpoint::CampaignEmailMessage, "EmailMessage"

    # The message that the campaign sends through the GCM channel, which
    # enables Amazon Pinpoint to send push notifications through the
    # Firebase Cloud Messaging (FCM), formerly Google Cloud Messaging (GCM),
    # service. If specified, this message overrides the default message.
    member gcm_message : AWS::Pinpoint::Message, "GCMMessage"

    # The message that the campaign sends through the SMS channel. If
    # specified, this message overrides the default message.
    member sms_message : AWS::Pinpoint::CampaignSmsMessage, "SMSMessage"

    # The in-app message configuration.
    member in_app_message : AWS::Pinpoint::CampaignInAppMessage, "InAppMessage"

    define_shape_methods
  end

  # Contains the name and value pair of an email header to add to your
  # email. You can have up to 15 MessageHeaders. A header can contain
  # information such as the sender, receiver, route, or timestamp.
  class MessageHeader
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the message header. The header name can contain up to 126
    # characters.
    member name : ::String, "Name"

    # The value of the message header. The header value can contain up to
    # 870 characters, including the length of any rendered attributes. For
    # example if you add the {CreationDate} attribute, it renders as
    # YYYY-MM-DDTHH:MM:SS.SSSZ and is 24 characters in length.
    member value : ::String, "Value"

    define_shape_methods
  end

  # Specifies the configuration and other settings for a message.
  class MessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of key-value pairs, where each key is an address and each value
    # is an
    # [AddressConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-addressconfiguration)
    # object. An address can be a push notification token, a phone number,
    # or an email address. You can use an
    # [AddressConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-addressconfiguration)
    # object to tailor the message for an address by specifying settings
    # such as content overrides and message variables.
    member addresses : ::Hash(::String, AWS::Pinpoint::AddressConfiguration), "Addresses"

    # A map of custom attributes to attach to the message. For a push
    # notification, this payload is added to the data.pinpoint object. For
    # an email or text message, this payload is added to email/SMS delivery
    # receipt event attributes.
    member context : ::Hash(::String, ::String), "Context"

    # A map of key-value pairs, where each key is an endpoint ID and each
    # value is an
    # [EndpointSendConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-endpointsendconfiguration)
    # object. You can use an
    # [EndpointSendConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-endpointsendconfiguration)
    # object to tailor the message for an endpoint by specifying settings
    # such as content overrides and message variables.
    member endpoints : ::Hash(::String, AWS::Pinpoint::EndpointSendConfiguration), "Endpoints"

    # **Required.**
    # The settings and content for the default message and any default
    # messages that you defined for specific channels.
    member message_configuration : AWS::Pinpoint::DirectMessageConfiguration, "MessageConfiguration", required: true

    # The message template to use for the message.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # The unique identifier for tracing the message. This identifier is
    # visible to message recipients.
    member trace_id : ::String, "TraceId"

    define_shape_methods
  end

  # Provides information about the results of a request to send a message to
  # an endpoint address.
  class MessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that was used to send the
    # message.
    member application_id : ::String, "ApplicationId", required: true

    # A map that contains a multipart response for each address that the
    # message was sent to. In the map, the endpoint ID is the key and the
    # result is the value.
    member endpoint_result : ::Hash(::String, AWS::Pinpoint::EndpointMessageResult), "EndpointResult"

    # The identifier for the original request that the message was delivered
    # for.
    member request_id : ::String, "RequestId"

    # A map that contains a multipart response for each address (email
    # address, phone number, or push notification token) that the message
    # was sent to. In the map, the address is the key and the result is the
    # value.
    member result : ::Hash(::String, AWS::Pinpoint::MessageResult), "Result"

    define_shape_methods
  end

  # Provides information about the results of sending a message directly to
  # an endpoint address.
  class MessageResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The delivery status of the message. Possible values are:
    #
    # - DUPLICATE - The endpoint address is a duplicate of another endpoint
    #   address. Amazon Pinpoint won't attempt to send the message again.
    # - OPT_OUT - The user who's associated with the endpoint address has
    #   opted out of receiving messages from you. Amazon Pinpoint won't
    #   attempt to send the message again.
    # - PERMANENT_FAILURE - An error occurred when delivering the message to
    #   the endpoint address. Amazon Pinpoint won't attempt to send the
    #   message again.
    # - SUCCESSFUL - The message was successfully delivered to the endpoint
    #   address.
    # - TEMPORARY_FAILURE - A temporary error occurred. Amazon Pinpoint
    #   won't attempt to send the message again.
    # - THROTTLED - Amazon Pinpoint throttled the operation to send the
    #   message to the endpoint address.
    # - UNKNOWN_FAILURE - An unknown error occurred.
    member delivery_status : (AWS::Pinpoint::DeliveryStatus | ::String), "DeliveryStatus", converter: AWS::Pinpoint::Converters::DeliveryStatus, required: true

    # The unique identifier for the message that was sent.
    member message_id : ::String, "MessageId"

    # **Required.**
    # The downstream service status code for delivering the message.
    member status_code : ::Int32, "StatusCode", required: true

    # The status message for delivering the message.
    member status_message : ::String, "StatusMessage"

    # For push notifications that are sent through the GCM channel,
    # specifies whether the endpoint's device registration token was updated
    # as part of delivering the message.
    member updated_token : ::String, "UpdatedToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::MessageType, MessageType,
    {Transactional, "TRANSACTIONAL", ""},
    {Promotional, "PROMOTIONAL", ""},
  )

  struct MethodNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class MethodNotAllowedException < ServiceError
    json_error MethodNotAllowedExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies metric-based criteria for including or excluding endpoints
  # from a segment. These criteria derive from custom metrics that you
  # define for endpoints.
  class MetricDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The operator to use when comparing metric values. Valid values are:
    # GREATER_THAN, LESS_THAN, GREATER_THAN_OR_EQUAL, LESS_THAN_OR_EQUAL,
    # and EQUAL.
    member comparison_operator : ::String, "ComparisonOperator", required: true

    # **Required.**
    # The value to compare.
    member value : ::Float64, "Value", converter: AWS::JSON::Float64Converter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Mode, Mode,
    {Delivery, "DELIVERY", ""},
    {Filter, "FILTER", ""},
  )

  # Specifies a condition to evaluate for an activity path in a journey.
  class MultiConditionalBranch
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The condition to evaluate for the activity path.
    member condition : AWS::Pinpoint::SimpleCondition, "Condition"

    # The unique identifier for the next activity to perform, after
    # completing the activity for the path.
    member next_activity : ::String, "NextActivity"

    define_shape_methods
  end

  # Specifies the settings for a multivariate split activity in a journey.
  # This type of activity sends participants down one of as many as five
  # paths (including a default *Else* path) in a journey, based on
  # conditions that you specify.
  #
  # **Note:**
  #
  # To create multivariate split activities that send participants down
  # different paths based on push notification events (such as Open or
  # Received events), your mobile app has to specify the User ID and
  # Endpoint ID values. For more information, see [Integrating Amazon
  # Pinpoint with your
  # application](https://docs.aws.amazon.com/pinpoint/latest/developerguide/integrate.html)
  # in the *Amazon Pinpoint Developer Guide*.
  class MultiConditionalSplitActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The paths for the activity, including the conditions for entering each
    # path and the activity to perform for each path.
    member branches : ::Array(AWS::Pinpoint::MultiConditionalBranch), "Branches"

    # The unique identifier for the activity to perform for participants who
    # don't meet any of the conditions specified for other paths in the
    # activity.
    member default_activity : ::String, "DefaultActivity"

    # The amount of time to wait or the date and time when Amazon Pinpoint
    # determines whether the conditions are met.
    member evaluation_wait_time : AWS::Pinpoint::WaitTime, "EvaluationWaitTime"

    define_shape_methods
  end

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies a phone number to validate and retrieve information about.
  class NumberValidateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region where the phone number was originally registered.
    member iso_country_code : ::String, "IsoCountryCode"

    # The phone number to retrieve information about. The phone number that
    # you provide should include a valid numeric country code. Otherwise,
    # the operation might result in an error.
    member phone_number : ::String, "PhoneNumber"

    define_shape_methods
  end

  # Provides information about a phone number.
  class NumberValidateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The carrier or service provider that the phone number is currently
    # registered with. In some countries and regions, this value may be the
    # carrier or service provider that the phone number was originally
    # registered with.
    member carrier : ::String, "Carrier"

    # The name of the city where the phone number was originally registered.
    member city : ::String, "City"

    # The cleansed phone number, in E.164 format, for the location where the
    # phone number was originally registered.
    member cleansed_phone_number_e164 : ::String, "CleansedPhoneNumberE164"

    # The cleansed phone number, in the format for the location where the
    # phone number was originally registered.
    member cleansed_phone_number_national : ::String, "CleansedPhoneNumberNational"

    # The name of the country or region where the phone number was
    # originally registered.
    member country : ::String, "Country"

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region where the phone number was originally registered.
    member country_code_iso2 : ::String, "CountryCodeIso2"

    # The numeric code for the country or region where the phone number was
    # originally registered.
    member country_code_numeric : ::String, "CountryCodeNumeric"

    # The name of the county where the phone number was originally
    # registered.
    member county : ::String, "County"

    # The two-character code, in ISO 3166-1 alpha-2 format, that was sent in
    # the request body.
    member original_country_code_iso2 : ::String, "OriginalCountryCodeIso2"

    # The phone number that was sent in the request body.
    member original_phone_number : ::String, "OriginalPhoneNumber"

    # The description of the phone type. Valid values are: MOBILE, LANDLINE,
    # VOIP, INVALID, PREPAID, and OTHER.
    member phone_type : ::String, "PhoneType"

    # The phone type, represented by an integer. Valid values are: 0
    # (mobile), 1 (landline), 2 (VoIP), 3 (invalid), 4 (other), and 5
    # (prepaid).
    member phone_type_code : ::Int32, "PhoneTypeCode"

    # The time zone for the location where the phone number was originally
    # registered.
    member timezone : ::String, "Timezone"

    # The postal or ZIP code for the location where the phone number was
    # originally registered.
    member zip_code : ::String, "ZipCode"

    define_shape_methods
  end

  # Specifies the times when message are allowed to be sent to endpoints.
  class OpenHours
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the schedule settings for the email channel.
    member email : ::Hash((AWS::Pinpoint::DayOfWeek | ::String), ::Array(AWS::Pinpoint::OpenHoursRule)), "EMAIL", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Pinpoint::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::Pinpoint::OpenHoursRule)))

    # Specifies the schedule settings for the SMS channel.
    member sms : ::Hash((AWS::Pinpoint::DayOfWeek | ::String), ::Array(AWS::Pinpoint::OpenHoursRule)), "SMS", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Pinpoint::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::Pinpoint::OpenHoursRule)))

    # Specifies the schedule settings for the push channel.
    member push : ::Hash((AWS::Pinpoint::DayOfWeek | ::String), ::Array(AWS::Pinpoint::OpenHoursRule)), "PUSH", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Pinpoint::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::Pinpoint::OpenHoursRule)))

    # Specifies the schedule settings for the voice channel.
    member voice : ::Hash((AWS::Pinpoint::DayOfWeek | ::String), ::Array(AWS::Pinpoint::OpenHoursRule)), "VOICE", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Pinpoint::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::Pinpoint::OpenHoursRule)))

    # Specifies the schedule settings for the custom channel.
    member custom : ::Hash((AWS::Pinpoint::DayOfWeek | ::String), ::Array(AWS::Pinpoint::OpenHoursRule)), "CUSTOM", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::Pinpoint::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::Pinpoint::OpenHoursRule)))

    define_shape_methods
  end

  # Specifies the start and end time for OpenHours.
  class OpenHoursRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The start of the scheduled time, in ISO 8601 format, when the channel
    # can send messages.
    member start_time : ::String, "StartTime"

    # The end of the scheduled time, in ISO 8601 format, when the channel
    # can't send messages.
    member end_time : ::String, "EndTime"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Operator, Operator,
    {All, "ALL", ""},
    {Any, "ANY", ""},
  )

  # Override button configuration.
  class OverrideButtonConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Action triggered by the button.
    member button_action : (AWS::Pinpoint::ButtonAction | ::String), "ButtonAction", converter: AWS::Pinpoint::Converters::ButtonAction, required: true

    # Button destination.
    member link : ::String, "Link"

    define_shape_methods
  end

  struct PayloadTooLargeExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class PayloadTooLargeException < ServiceError
    json_error PayloadTooLargeExceptionPayload, message: message, message_key: "Message"
  end

  class PhoneNumberValidateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member number_validate_request : AWS::Pinpoint::NumberValidateRequest, "NumberValidateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class PhoneNumberValidateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member number_validate_response : AWS::Pinpoint::NumberValidateResponse, "NumberValidateResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the properties and attributes of an endpoint that's associated
  # with an event.
  class PublicEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the recipient, such as a device token, email
    # address, or mobile phone number.
    member address : ::String, "Address"

    # One or more custom attributes that describe the endpoint by
    # associating a name with an array of values. You can use these
    # attributes as filter criteria when you create segments.
    member attributes : ::Hash(::String, ::Array(::String)), "Attributes"

    # The channel that's used when sending messages or push notifications to
    # the endpoint.
    member channel_type : (AWS::Pinpoint::ChannelType | ::String), "ChannelType", converter: AWS::Pinpoint::Converters::ChannelType

    # The demographic information for the endpoint, such as the time zone
    # and platform.
    member demographic : AWS::Pinpoint::EndpointDemographic, "Demographic"

    # The date and time, in ISO 8601 format, when the endpoint was last
    # updated.
    member effective_date : ::String, "EffectiveDate"

    # Specifies whether to send messages or push notifications to the
    # endpoint. Valid values are: ACTIVE, messages are sent to the endpoint;
    # and, INACTIVE, messages aren’t sent to the endpoint.
    #
    # Amazon Pinpoint automatically sets this value to ACTIVE when you
    # create an endpoint or update an existing endpoint. Amazon Pinpoint
    # automatically sets this value to INACTIVE if you update another
    # endpoint that has the same address specified by the Address property.
    member endpoint_status : ::String, "EndpointStatus"

    # The geographic information for the endpoint.
    member location : AWS::Pinpoint::EndpointLocation, "Location"

    # One or more custom metrics that your app reports to Amazon Pinpoint
    # for the endpoint.
    member metrics : ::Hash(::String, ::Float64), "Metrics", converter: ::JSON::HashValueConverter(AWS::JSON::Float64Converter)

    # Specifies whether the user who's associated with the endpoint has
    # opted out of receiving messages and push notifications from you.
    # Possible values are: ALL, the user has opted out and doesn't want to
    # receive any messages or push notifications; and, NONE, the user hasn't
    # opted out and wants to receive all messages and push notifications.
    member opt_out : ::String, "OptOut"

    # A unique identifier that's generated each time the endpoint is
    # updated.
    member request_id : ::String, "RequestId"

    # One or more custom user attributes that your app reports to Amazon
    # Pinpoint for the user who's associated with the endpoint.
    member user : AWS::Pinpoint::EndpointUser, "User"

    define_shape_methods
  end

  # Specifies the settings for a push notification activity in a journey.
  # This type of activity sends a push notification to participants.
  class PushMessageActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the time to live (TTL) value for push notifications that are
    # sent to participants in a journey.
    member message_config : AWS::Pinpoint::JourneyPushMessage, "MessageConfig"

    # The unique identifier for the next activity to perform, after the
    # message is sent.
    member next_activity : ::String, "NextActivity"

    # The name of the push notification template to use for the message. If
    # specified, this value must match the name of an existing message
    # template.
    member template_name : ::String, "TemplateName"

    # The unique identifier for the version of the push notification
    # template to use for the message. If specified, this value must match
    # the identifier for an existing template version. To retrieve a list of
    # versions and version identifiers for a template, use the Template
    # Versions resource.
    #
    # If you don't specify a value for this property, Amazon Pinpoint uses
    # the *active version* of the template. The *active version* is
    # typically the version of a template that's been most recently reviewed
    # and approved for use, depending on your workflow. It isn't necessarily
    # the latest version of a template.
    member template_version : ::String, "TemplateVersion"

    define_shape_methods
  end

  # Specifies the content and settings for a message template that can be
  # used in messages that are sent through a push notification channel.
  class PushNotificationTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message template to use for the ADM (Amazon Device Messaging)
    # channel. This message template overrides the default template for push
    # notification channels (DefaultPushNotificationTemplate).
    member adm : AWS::Pinpoint::AndroidPushNotificationTemplate, "ADM"

    # The message template to use for the APNs (Apple Push Notification
    # service) channel. This message template overrides the default template
    # for push notification channels (DefaultPushNotificationTemplate).
    member apns : AWS::Pinpoint::APNSPushNotificationTemplate, "APNS"

    # The message template to use for the Baidu (Baidu Cloud Push) channel.
    # This message template overrides the default template for push
    # notification channels (DefaultPushNotificationTemplate).
    member baidu : AWS::Pinpoint::AndroidPushNotificationTemplate, "Baidu"

    # The default message template to use for push notification channels.
    member default : AWS::Pinpoint::DefaultPushNotificationTemplate, "Default"

    # A JSON object that specifies the default values to use for message
    # variables in the message template. This object is a set of key-value
    # pairs. Each key defines a message variable in the template. The
    # corresponding value defines the default value for that variable. When
    # you create a message that's based on the template, you can override
    # these defaults with message-specific and address-specific variables
    # and values.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The message template to use for the GCM channel, which is used to send
    # notifications through the Firebase Cloud Messaging (FCM), formerly
    # Google Cloud Messaging (GCM), service. This message template overrides
    # the default template for push notification channels
    # (DefaultPushNotificationTemplate).
    member gcm : AWS::Pinpoint::AndroidPushNotificationTemplate, "GCM"

    # The unique identifier for the recommender model to use for the message
    # template. Amazon Pinpoint uses this value to determine how to retrieve
    # and process data from a recommender model when it sends messages that
    # use the template, if the template contains message variables for
    # recommendation data.
    member recommender_id : ::String, "RecommenderId"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the message template. Each tag consists of
    # a required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # A custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    define_shape_methods
  end

  # Provides information about the content and settings for a message
  # template that can be used in messages that are sent through a push
  # notification channel.
  class PushNotificationTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message template that's used for the ADM (Amazon Device Messaging)
    # channel. This message template overrides the default template for push
    # notification channels (DefaultPushNotificationTemplate).
    member adm : AWS::Pinpoint::AndroidPushNotificationTemplate, "ADM"

    # The message template that's used for the APNs (Apple Push Notification
    # service) channel. This message template overrides the default template
    # for push notification channels (DefaultPushNotificationTemplate).
    member apns : AWS::Pinpoint::APNSPushNotificationTemplate, "APNS"

    # The Amazon Resource Name (ARN) of the message template.
    member arn : ::String, "Arn"

    # The message template that's used for the Baidu (Baidu Cloud Push)
    # channel. This message template overrides the default template for push
    # notification channels (DefaultPushNotificationTemplate).
    member baidu : AWS::Pinpoint::AndroidPushNotificationTemplate, "Baidu"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was created.
    member creation_date : ::String, "CreationDate", required: true

    # The default message template that's used for push notification
    # channels.
    member default : AWS::Pinpoint::DefaultPushNotificationTemplate, "Default"

    # The JSON object that specifies the default values that are used for
    # message variables in the message template. This object is a set of
    # key-value pairs. Each key defines a message variable in the template.
    # The corresponding value defines the default value for that variable.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The message template that's used for the GCM channel, which is used to
    # send notifications through the Firebase Cloud Messaging (FCM),
    # formerly Google Cloud Messaging (GCM), service. This message template
    # overrides the default template for push notification channels
    # (DefaultPushNotificationTemplate).
    member gcm : AWS::Pinpoint::AndroidPushNotificationTemplate, "GCM"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The unique identifier for the recommender model that's used by the
    # message template.
    member recommender_id : ::String, "RecommenderId"

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the message template. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for. For a
    # push notification template, this value is PUSH.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The unique identifier, as an integer, for the active version of the
    # message template, or the version of the template that you specified by
    # using the version parameter in your request.
    member version : ::String, "Version"

    define_shape_methods
  end

  class PutEventStreamRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member write_event_stream : AWS::Pinpoint::WriteEventStream, "WriteEventStream", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class PutEventStreamResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member event_stream : AWS::Pinpoint::EventStream, "EventStream", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class PutEventsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member events_request : AWS::Pinpoint::EventsRequest, "EventsRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class PutEventsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member events_response : AWS::Pinpoint::EventsResponse, "EventsResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the start and end times that define a time range when messages
  # aren't sent to endpoints.
  class QuietTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The specific time when quiet time ends. This value has to use 24-hour
    # notation and be in HH:MM format, where HH is the hour (with a leading
    # zero, if applicable) and MM is the minutes. For example, use 02:30 to
    # represent 2:30 AM, or 14:30 to represent 2:30 PM.
    member end_ : ::String, "End"

    # The specific time when quiet time begins. This value has to use
    # 24-hour notation and be in HH:MM format, where HH is the hour (with a
    # leading zero, if applicable) and MM is the minutes. For example, use
    # 02:30 to represent 2:30 AM, or 14:30 to represent 2:30 PM.
    member start : ::String, "Start"

    define_shape_methods
  end

  # Specifies the settings for a random split activity in a journey. This
  # type of activity randomly sends specified percentages of participants
  # down one of as many as five paths in a journey, based on conditions that
  # you specify.
  class RandomSplitActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The paths for the activity, including the percentage of participants
    # to enter each path and the activity to perform for each path.
    member branches : ::Array(AWS::Pinpoint::RandomSplitEntry), "Branches"

    define_shape_methods
  end

  # Specifies the settings for a path in a random split activity in a
  # journey.
  class RandomSplitEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the next activity to perform, after
    # completing the activity for the path.
    member next_activity : ::String, "NextActivity"

    # The percentage of participants to send down the activity path.
    #
    # To determine which participants are sent down each path, Amazon
    # Pinpoint applies a probability-based algorithm to the percentages that
    # you specify for the paths. Therefore, the actual percentage of
    # participants who are sent down a path may not be equal to the
    # percentage that you specify.
    member percentage : ::Int32, "Percentage"

    define_shape_methods
  end

  # Specifies the contents of an email message, represented as a raw MIME
  # message.
  class RawEmail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The email message, represented as a raw MIME message. The entire
    # message must be base64 encoded.
    member data : ::Bytes, "Data", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # Specifies criteria for including or excluding endpoints from a segment
  # based on how recently an endpoint was active.
  class RecencyDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The duration to use when determining whether an endpoint is active or
    # inactive.
    member duration : (AWS::Pinpoint::Duration | ::String), "Duration", converter: AWS::Pinpoint::Converters::Duration, required: true

    # **Required.**
    # The type of recency dimension to use for the segment. Valid values
    # are: ACTIVE, endpoints that were active within the specified duration
    # are included in the segment; and, INACTIVE, endpoints that weren't
    # active within the specified duration are included in the segment.
    member recency_type : (AWS::Pinpoint::RecencyType | ::String), "RecencyType", converter: AWS::Pinpoint::Converters::RecencyType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::RecencyType, RecencyType,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # Provides information about Amazon Pinpoint configuration settings for
  # retrieving and processing data from a recommender model.
  class RecommenderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A map that defines 1-10 custom endpoint or user attributes, depending
    # on the value for the RecommendationProviderIdType property. Each of
    # these attributes temporarily stores a recommended item that's
    # retrieved from the recommender model and sent to an AWS Lambda
    # function for additional processing. Each attribute can be used as a
    # message variable in a message template.
    #
    # This value is null if the configuration doesn't invoke an AWS Lambda
    # function (RecommendationTransformerUri) to perform additional
    # processing of recommendation data.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # **Required.**
    # The date, in extended ISO 8601 format, when the configuration was
    # created for the recommender model.
    member creation_date : ::String, "CreationDate", required: true

    # The custom description of the configuration for the recommender model.
    member description : ::String, "Description"

    # **Required.**
    # The unique identifier for the recommender model configuration.
    member id : ::String, "Id", required: true

    # **Required.**
    # The date, in extended ISO 8601 format, when the configuration for the
    # recommender model was last modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The custom name of the configuration for the recommender model.
    member name : ::String, "Name"

    # The type of Amazon Pinpoint ID that's associated with unique user IDs
    # in the recommender model. This value enables the model to use
    # attribute and event data that’s specific to a particular endpoint or
    # user in an Amazon Pinpoint application. Possible values are:
    #
    # - PINPOINT_ENDPOINT_ID - Each user in the model is associated with a
    #   particular endpoint in Amazon Pinpoint. The data is correlated based
    #   on endpoint IDs in Amazon Pinpoint. This is the default value.
    # - PINPOINT_USER_ID - Each user in the model is associated with a
    #   particular user and endpoint in Amazon Pinpoint. The data is
    #   correlated based on user IDs in Amazon Pinpoint. If this value is
    #   specified, an endpoint definition in Amazon Pinpoint has to specify
    #   both a user ID (UserId) and an endpoint ID. Otherwise, messages
    #   won’t be sent to the user's endpoint.
    member recommendation_provider_id_type : ::String, "RecommendationProviderIdType"

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to retrieve
    # recommendation data from the recommender model.
    member recommendation_provider_role_arn : ::String, "RecommendationProviderRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommender model that Amazon
    # Pinpoint retrieves the recommendation data from. This value is the ARN
    # of an Amazon Personalize campaign.
    member recommendation_provider_uri : ::String, "RecommendationProviderUri", required: true

    # The name or Amazon Resource Name (ARN) of the AWS Lambda function that
    # Amazon Pinpoint invokes to perform additional processing of
    # recommendation data that it retrieves from the recommender model.
    member recommendation_transformer_uri : ::String, "RecommendationTransformerUri"

    # The custom display name for the standard endpoint or user attribute
    # (RecommendationItems) that temporarily stores recommended items for
    # each endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This name appears in the
    # **Attribute finder** of the template editor on the Amazon Pinpoint
    # console.
    #
    # This value is null if the configuration doesn't invoke an AWS Lambda
    # function (RecommendationTransformerUri) to perform additional
    # processing of recommendation data.
    member recommendations_display_name : ::String, "RecommendationsDisplayName"

    # The number of recommended items that are retrieved from the model for
    # each endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This number determines how many
    # recommended items are available for use in message variables.
    member recommendations_per_message : ::Int32, "RecommendationsPerMessage"

    define_shape_methods
  end

  class RemoveAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The type of attribute or attributes to remove. Valid values are:
    #
    # - endpoint-custom-attributes - Custom attributes that describe
    #   endpoints, such as the date when an associated user opted in or out
    #   of receiving communications from you through a specific type of
    #   channel.
    # - endpoint-metric-attributes - Custom metrics that your app reports to
    #   Amazon Pinpoint for endpoints, such as the number of app sessions or
    #   the number of items left in a cart.
    # - endpoint-user-attributes - Custom attributes that describe users,
    #   such as first name, last name, and age.
    member attribute_type : ::String, "AttributeType", ignore_serialize: true, required: true, http: {location: :label, wire: "AttributeType"}

    # **Required.**
    member update_attributes_request : AWS::Pinpoint::UpdateAttributesRequest, "UpdateAttributesRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class RemoveAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member attributes_resource : AWS::Pinpoint::AttributesResource, "AttributesResource", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Provides the results of a query that retrieved the data for a standard
  # metric that applies to an application, campaign, or journey.
  class ResultRow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of objects that defines the field and field values that were
    # used to group data in a result set that contains multiple results.
    # This value is null if the data in a result set isn’t grouped.
    member grouped_bys : ::Array(AWS::Pinpoint::ResultRowValue), "GroupedBys", required: true

    # **Required.**
    # An array of objects that provides pre-aggregated values for a standard
    # metric that applies to an application, campaign, or journey.
    member values : ::Array(AWS::Pinpoint::ResultRowValue), "Values", required: true

    define_shape_methods
  end

  # Provides a single value and metadata about that value as part of an
  # array of query results for a standard metric that applies to an
  # application, campaign, or journey.
  class ResultRowValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The friendly name of the metric whose value is specified by the Value
    # property.
    member key : ::String, "Key", required: true

    # **Required.**
    # The data type of the value specified by the Value property.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # In a Values object, the value for the metric that the query retrieved
    # data for. In a GroupedBys object, the value for the field that was
    # used to group data in a result set that contains multiple results
    # (Values objects).
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Specifies the status and settings of the SMS channel for an application.
  class SMSChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to enable the SMS channel for the application.
    member enabled : ::Bool, "Enabled"

    # The identity that you want to display on recipients' devices when they
    # receive messages from the SMS channel.
    member sender_id : ::String, "SenderId"

    # The registered short code that you want to use when you send messages
    # through the SMS channel.
    member short_code : ::String, "ShortCode"

    define_shape_methods
  end

  # Provides information about the status and settings of the SMS channel
  # for an application.
  class SMSChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the SMS channel applies
    # to.
    member application_id : ::String, "ApplicationId"

    # The date and time, in ISO 8601 format, when the SMS channel was
    # enabled.
    member creation_date : ::String, "CreationDate"

    # Specifies whether the SMS channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the SMS channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the SMS channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the SMS channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time, in ISO 8601 format, when the SMS channel was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the SMS channel, this value is SMS.
    member platform : ::String, "Platform", required: true

    # The maximum number of promotional messages that you can send through
    # the SMS channel each second.
    member promotional_messages_per_second : ::Int32, "PromotionalMessagesPerSecond"

    # The identity that displays on recipients' devices when they receive
    # messages from the SMS channel.
    member sender_id : ::String, "SenderId"

    # The registered short code to use when you send messages through the
    # SMS channel.
    member short_code : ::String, "ShortCode"

    # The maximum number of transactional messages that you can send through
    # the SMS channel each second.
    member transactional_messages_per_second : ::Int32, "TransactionalMessagesPerSecond"

    # The current version of the SMS channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the default settings for a one-time SMS message that's sent
  # directly to an endpoint.
  class SMSMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the SMS message.
    member body : ::String, "Body"

    # The SMS program name that you provided to AWS Support when you
    # requested your dedicated number.
    member keyword : ::String, "Keyword"

    # This field is reserved for future use.
    member media_url : ::String, "MediaUrl"

    # The SMS message type. Valid values are TRANSACTIONAL (for messages
    # that are critical or time-sensitive, such as a one-time passwords) and
    # PROMOTIONAL (for messsages that aren't critical or time-sensitive,
    # such as marketing messages).
    member message_type : (AWS::Pinpoint::MessageType | ::String), "MessageType", converter: AWS::Pinpoint::Converters::MessageType

    # The number to send the SMS message from. This value should be one of
    # the dedicated long or short codes that's assigned to your AWS account.
    # If you don't specify a long or short code, Amazon Pinpoint assigns a
    # random long code to the SMS message and sends the message from that
    # code.
    member origination_number : ::String, "OriginationNumber"

    # The sender ID to display as the sender of the message on a recipient's
    # device. Support for sender IDs varies by country or region.
    member sender_id : ::String, "SenderId"

    # The message variables to use in the SMS message. You can override the
    # default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The entity ID or Principal Entity (PE) id received from the regulatory
    # body for sending SMS in your country.
    member entity_id : ::String, "EntityId"

    # The template ID received from the regulatory body for sending SMS in
    # your country.
    member template_id : ::String, "TemplateId"

    define_shape_methods
  end

  # Specifies the settings for an SMS activity in a journey. This type of
  # activity sends a text message to participants.
  class SMSMessageActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies the sender ID and message type for an SMS message that's
    # sent to participants in a journey.
    member message_config : AWS::Pinpoint::JourneySMSMessage, "MessageConfig"

    # The unique identifier for the next activity to perform, after the
    # message is sent.
    member next_activity : ::String, "NextActivity"

    # The name of the SMS message template to use for the message. If
    # specified, this value must match the name of an existing message
    # template.
    member template_name : ::String, "TemplateName"

    # The unique identifier for the version of the SMS template to use for
    # the message. If specified, this value must match the identifier for an
    # existing template version. To retrieve a list of versions and version
    # identifiers for a template, use the Template Versions resource.
    #
    # If you don't specify a value for this property, Amazon Pinpoint uses
    # the *active version* of the template. The *active version* is
    # typically the version of a template that's been most recently reviewed
    # and approved for use, depending on your workflow. It isn't necessarily
    # the latest version of a template.
    member template_version : ::String, "TemplateVersion"

    define_shape_methods
  end

  # Specifies the content and settings for a message template that can be
  # used in text messages that are sent through the SMS channel.
  class SMSTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The message body to use in text messages that are based on the message
    # template.
    member body : ::String, "Body"

    # A JSON object that specifies the default values to use for message
    # variables in the message template. This object is a set of key-value
    # pairs. Each key defines a message variable in the template. The
    # corresponding value defines the default value for that variable. When
    # you create a message that's based on the template, you can override
    # these defaults with message-specific and address-specific variables
    # and values.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The unique identifier for the recommender model to use for the message
    # template. Amazon Pinpoint uses this value to determine how to retrieve
    # and process data from a recommender model when it sends messages that
    # use the template, if the template contains message variables for
    # recommendation data.
    member recommender_id : ::String, "RecommenderId"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the message template. Each tag consists of
    # a required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # A custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    define_shape_methods
  end

  # Provides information about the content and settings for a message
  # template that can be used in text messages that are sent through the SMS
  # channel.
  class SMSTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template.
    member arn : ::String, "Arn"

    # The message body that's used in text messages that are based on the
    # message template.
    member body : ::String, "Body"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was created.
    member creation_date : ::String, "CreationDate", required: true

    # The JSON object that specifies the default values that are used for
    # message variables in the message template. This object is a set of
    # key-value pairs. Each key defines a message variable in the template.
    # The corresponding value defines the default value for that variable.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The unique identifier for the recommender model that's used by the
    # message template.
    member recommender_id : ::String, "RecommenderId"

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the message template. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for. For an
    # SMS template, this value is SMS.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The unique identifier, as an integer, for the active version of the
    # message template, or the version of the template that you specified by
    # using the version parameter in your request.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Specifies the schedule settings for a campaign.
  class Schedule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The scheduled time, in ISO 8601 format, when the campaign ended or
    # will end.
    member end_time : ::String, "EndTime"

    # The type of event that causes the campaign to be sent, if the value of
    # the Frequency property is EVENT.
    member event_filter : AWS::Pinpoint::CampaignEventFilter, "EventFilter"

    # Specifies how often the campaign is sent or whether the campaign is
    # sent in response to a specific event.
    member frequency : (AWS::Pinpoint::Frequency | ::String), "Frequency", converter: AWS::Pinpoint::Converters::Frequency

    # Specifies whether the start and end times for the campaign schedule
    # use each recipient's local time. To base the schedule on each
    # recipient's local time, set this value to true.
    member is_local_time : ::Bool, "IsLocalTime"

    # The default quiet time for the campaign. Quiet time is a specific time
    # range when a campaign doesn't send messages to endpoints, if all the
    # following conditions are met:
    #
    # - The EndpointDemographic.Timezone property of the endpoint is set to
    #   a valid value.
    # - The current time in the endpoint's time zone is later than or equal
    #   to the time specified by the QuietTime.Start property for the
    #   campaign.
    # - The current time in the endpoint's time zone is earlier than or
    #   equal to the time specified by the QuietTime.End property for the
    #   campaign.
    #
    # If any of the preceding conditions isn't met, the endpoint will
    # receive messages from the campaign, even if quiet time is enabled.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    # **Required.**
    # The scheduled time when the campaign began or will begin. Valid values
    # are: IMMEDIATE, to start the campaign immediately; or, a specific time
    # in ISO 8601 format.
    member start_time : ::String, "StartTime", required: true

    # The starting UTC offset for the campaign schedule, if the value of the
    # IsLocalTime property is true. Valid values are: UTC, UTC+01, UTC+02,
    # UTC+03, UTC+03:30, UTC+04, UTC+04:30, UTC+05, UTC+05:30, UTC+05:45,
    # UTC+06, UTC+06:30, UTC+07, UTC+08, UTC+09, UTC+09:30, UTC+10,
    # UTC+10:30, UTC+11, UTC+12, UTC+13, UTC-02, UTC-03, UTC-04, UTC-05,
    # UTC-06, UTC-07, UTC-08, UTC-09, UTC-10, and UTC-11.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # Specifies dimension settings for including or excluding endpoints from a
  # segment based on how recently an endpoint was active.
  class SegmentBehaviors
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dimension settings that are based on how recently an endpoint was
    # active.
    member recency : AWS::Pinpoint::RecencyDimension, "Recency"

    define_shape_methods
  end

  # Specifies a segment to associate with an activity in a journey.
  class SegmentCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the segment to associate with the activity.
    member segment_id : ::String, "SegmentId", required: true

    define_shape_methods
  end

  # Specifies demographic-based dimension settings for including or
  # excluding endpoints from a segment. These settings derive from
  # characteristics of endpoint devices, such as platform, make, and model.
  class SegmentDemographics
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The app version criteria for the segment.
    member app_version : AWS::Pinpoint::SetDimension, "AppVersion"

    # The channel criteria for the segment.
    member channel : AWS::Pinpoint::SetDimension, "Channel"

    # The device type criteria for the segment.
    member device_type : AWS::Pinpoint::SetDimension, "DeviceType"

    # The device make criteria for the segment.
    member make : AWS::Pinpoint::SetDimension, "Make"

    # The device model criteria for the segment.
    member model : AWS::Pinpoint::SetDimension, "Model"

    # The device platform criteria for the segment.
    member platform : AWS::Pinpoint::SetDimension, "Platform"

    define_shape_methods
  end

  # Specifies the dimension settings for a segment.
  class SegmentDimensions
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # One or more custom attributes to use as criteria for the segment.
    member attributes : ::Hash(::String, AWS::Pinpoint::AttributeDimension), "Attributes"

    # The behavior-based criteria, such as how recently users have used your
    # app, for the segment.
    member behavior : AWS::Pinpoint::SegmentBehaviors, "Behavior"

    # The demographic-based criteria, such as device platform, for the
    # segment.
    member demographic : AWS::Pinpoint::SegmentDemographics, "Demographic"

    # The location-based criteria, such as region or GPS coordinates, for
    # the segment.
    member location : AWS::Pinpoint::SegmentLocation, "Location"

    # One or more custom metrics to use as criteria for the segment.
    member metrics : ::Hash(::String, AWS::Pinpoint::MetricDimension), "Metrics"

    # One or more custom user attributes to use as criteria for the segment.
    member user_attributes : ::Hash(::String, AWS::Pinpoint::AttributeDimension), "UserAttributes"

    define_shape_methods
  end

  # Specifies the base segments and dimensions for a segment, and the
  # relationships between these base segments and dimensions.
  class SegmentGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array that defines the dimensions for the segment.
    member dimensions : ::Array(AWS::Pinpoint::SegmentDimensions), "Dimensions"

    # The base segment to build the segment on. A base segment, also
    # referred to as a *source segment*, defines the initial population of
    # endpoints for a segment. When you add dimensions to a segment, Amazon
    # Pinpoint filters the base segment by using the dimensions that you
    # specify.
    #
    # You can specify more than one dimensional segment or only one imported
    # segment. If you specify an imported segment, the Amazon Pinpoint
    # console displays a segment size estimate that indicates the size of
    # the imported segment without any filters applied to it.
    member source_segments : ::Array(AWS::Pinpoint::SegmentReference), "SourceSegments"

    # Specifies how to handle multiple base segments for the segment. For
    # example, if you specify three base segments for the segment, whether
    # the resulting segment is based on all, any, or none of the base
    # segments.
    member source_type : (AWS::Pinpoint::SourceType | ::String), "SourceType", converter: AWS::Pinpoint::Converters::SourceType

    # Specifies how to handle multiple dimensions for the segment. For
    # example, if you specify three dimensions for the segment, whether the
    # resulting segment includes endpoints that match all, any, or none of
    # the dimensions.
    member type_ : (AWS::Pinpoint::Type | ::String), "Type", converter: AWS::Pinpoint::Converters::Type

    define_shape_methods
  end

  # Specifies the settings that define the relationships between segment
  # groups for a segment.
  class SegmentGroupList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array that defines the set of segment criteria to evaluate when
    # handling segment groups for the segment.
    member groups : ::Array(AWS::Pinpoint::SegmentGroup), "Groups"

    # Specifies how to handle multiple segment groups for the segment. For
    # example, if the segment includes three segment groups, whether the
    # resulting segment includes endpoints that match all, any, or none of
    # the segment groups.
    member include_ : (AWS::Pinpoint::Include | ::String), "Include", converter: AWS::Pinpoint::Converters::Include

    define_shape_methods
  end

  # Provides information about the import job that created a segment. An
  # import job is a job that creates a user segment by importing endpoint
  # definitions.
  class SegmentImportResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The number of channel types in the endpoint definitions that were
    # imported to create the segment.
    member channel_counts : ::Hash(::String, ::Int32), "ChannelCounts"

    # **Required.**
    # (Deprecated) Your AWS account ID, which you assigned to an external ID
    # key in an IAM trust policy. Amazon Pinpoint previously used this value
    # to assume an IAM role when importing endpoint definitions, but we
    # removed this requirement. We don't recommend use of external IDs for
    # IAM roles that are assumed by Amazon Pinpoint.
    member external_id : ::String, "ExternalId", required: true

    # **Required.**
    # The format of the files that were imported to create the segment.
    # Valid values are: CSV, for comma-separated values format; and, JSON,
    # for newline-delimited JSON format.
    member format : (AWS::Pinpoint::Format | ::String), "Format", converter: AWS::Pinpoint::Converters::Format, required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorized Amazon Pinpoint to access the
    # Amazon S3 location to import endpoint definitions from.
    member role_arn : ::String, "RoleArn", required: true

    # **Required.**
    # The URL of the Amazon Simple Storage Service (Amazon S3) bucket that
    # the endpoint definitions were imported from to create the segment.
    member s3_url : ::String, "S3Url", required: true

    # **Required.**
    # The number of endpoint definitions that were imported successfully to
    # create the segment.
    member size : ::Int32, "Size", required: true

    define_shape_methods
  end

  # Specifies geographical dimension settings for a segment.
  class SegmentLocation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The country or region code, in ISO 3166-1 alpha-2 format, for the
    # segment.
    member country : AWS::Pinpoint::SetDimension, "Country"

    # The GPS location and range for the segment.
    member gps_point : AWS::Pinpoint::GPSPointDimension, "GPSPoint"

    define_shape_methods
  end

  # Specifies the segment identifier and version of a segment.
  class SegmentReference
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the segment.
    member id : ::String, "Id", required: true

    # The version number of the segment.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Provides information about the configuration, dimension, and other
  # settings for a segment.
  class SegmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that the segment is
    # associated with.
    member application_id : ::String, "ApplicationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the segment.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The date and time when the segment was created.
    member creation_date : ::String, "CreationDate", required: true

    # The dimension settings for the segment.
    member dimensions : AWS::Pinpoint::SegmentDimensions, "Dimensions"

    # **Required.**
    # The unique identifier for the segment.
    member id : ::String, "Id", required: true

    # The settings for the import job that's associated with the segment.
    member import_definition : AWS::Pinpoint::SegmentImportResource, "ImportDefinition"

    # The date and time when the segment was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The name of the segment.
    member name : ::String, "Name"

    # A list of one or more segment groups that apply to the segment. Each
    # segment group consists of zero or more base segments and the
    # dimensions that are applied to those base segments.
    member segment_groups : AWS::Pinpoint::SegmentGroupList, "SegmentGroups"

    # **Required.**
    # The segment type. Valid values are:
    #
    # - DIMENSIONAL - A dynamic segment, which is a segment that uses
    #   selection criteria that you specify and is based on endpoint data
    #   that's reported by your app. Dynamic segments can change over time.
    # - IMPORT - A static segment, which is a segment that uses selection
    #   criteria that you specify and is based on endpoint definitions that
    #   you import from a file. Imported segments are static; they don't
    #   change over time.
    member segment_type : (AWS::Pinpoint::SegmentType | ::String), "SegmentType", converter: AWS::Pinpoint::Converters::SegmentType, required: true

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the segment. Each tag consists of a required
    # tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The version number of the segment.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::SegmentType, SegmentType,
    {Dimensional, "DIMENSIONAL", ""},
    {Import, "IMPORT", ""},
  )

  # Provides information about all the segments that are associated with an
  # application.
  class SegmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each segment that's associated with the
    # application (Segments resource) or each version of a segment that's
    # associated with the application (Segment Versions resource).
    member item : ::Array(AWS::Pinpoint::SegmentResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class SendMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member message_request : AWS::Pinpoint::MessageRequest, "MessageRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class SendMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_response : AWS::Pinpoint::MessageResponse, "MessageResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class SendOTPMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of your Amazon Pinpoint application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member send_otp_message_request_parameters : AWS::Pinpoint::SendOTPMessageRequestParameters, "SendOTPMessageRequestParameters", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Send OTP message request parameters.
  class SendOTPMessageRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The attempts allowed to validate an OTP.
    member allowed_attempts : ::Int32, "AllowedAttempts"

    # **Required.**
    # The brand name that will be substituted into the OTP message body.
    # Should be owned by calling AWS account.
    member brand_name : ::String, "BrandName", required: true

    # **Required.**
    # Channel type for the OTP message. Supported values: [SMS].
    member channel : ::String, "Channel", required: true

    # The number of characters in the generated OTP.
    member code_length : ::Int32, "CodeLength"

    # **Required.**
    # The destination identity to send OTP to.
    member destination_identity : ::String, "DestinationIdentity", required: true

    # A unique Entity ID received from DLT after entity registration is
    # approved.
    member entity_id : ::String, "EntityId"

    # The language to be used for the outgoing message body containing the
    # OTP.
    member language : ::String, "Language"

    # **Required.**
    # The origination identity used to send OTP from.
    member origination_identity : ::String, "OriginationIdentity", required: true

    # **Required.**
    # Developer-specified reference identifier. Required to match during OTP
    # verification.
    member reference_id : ::String, "ReferenceId", required: true

    # A unique Template ID received from DLT after entity registration is
    # approved.
    member template_id : ::String, "TemplateId"

    # The time in minutes before the OTP is no longer valid.
    member validity_period : ::Int32, "ValidityPeriod"

    define_shape_methods
  end

  class SendOTPMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_response : AWS::Pinpoint::MessageResponse, "MessageResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the configuration and other settings for a message to send to
  # all the endpoints that are associated with a list of users.
  class SendUsersMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of custom attribute-value pairs. For a push notification, Amazon
    # Pinpoint adds these attributes to the data.pinpoint object in the body
    # of the notification payload. Amazon Pinpoint also provides these
    # attributes in the events that it generates for users-messages
    # deliveries.
    member context : ::Hash(::String, ::String), "Context"

    # **Required.**
    # The settings and content for the default message and any default
    # messages that you defined for specific channels.
    member message_configuration : AWS::Pinpoint::DirectMessageConfiguration, "MessageConfiguration", required: true

    # The message template to use for the message.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # The unique identifier for tracing the message. This identifier is
    # visible to message recipients.
    member trace_id : ::String, "TraceId"

    # **Required.**
    # A map that associates user IDs with
    # [EndpointSendConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-endpointsendconfiguration)
    # objects. You can use an
    # [EndpointSendConfiguration](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-messages.html#apps-application-id-messages-model-endpointsendconfiguration)
    # object to tailor the message for a user by specifying settings such as
    # content overrides and message variables.
    member users : ::Hash(::String, AWS::Pinpoint::EndpointSendConfiguration), "Users", required: true

    define_shape_methods
  end

  # Provides information about which users and endpoints a message was sent
  # to.
  class SendUsersMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the application that was used to send the
    # message.
    member application_id : ::String, "ApplicationId", required: true

    # The unique identifier that was assigned to the message request.
    member request_id : ::String, "RequestId"

    # An object that indicates which endpoints the message was sent to, for
    # each user. The object lists user IDs and, for each user ID, provides
    # the endpoint IDs that the message was sent to. For each endpoint ID,
    # it provides an EndpointMessageResult object.
    member result : ::Hash(::String, ::Hash(::String, AWS::Pinpoint::EndpointMessageResult)), "Result"

    define_shape_methods
  end

  class SendUsersMessagesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member send_users_message_request : AWS::Pinpoint::SendUsersMessageRequest, "SendUsersMessageRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class SendUsersMessagesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member send_users_message_response : AWS::Pinpoint::SendUsersMessageResponse, "SendUsersMessageResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Provides information about a session.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The duration of the session, in milliseconds.
    member duration : ::Int32, "Duration"

    # **Required.**
    # The unique identifier for the session.
    member id : ::String, "Id", required: true

    # **Required.**
    # The date and time when the session began.
    member start_timestamp : ::String, "StartTimestamp", required: true

    # The date and time when the session ended.
    member stop_timestamp : ::String, "StopTimestamp"

    define_shape_methods
  end

  # Specifies the dimension type and values for a segment dimension.
  class SetDimension
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of segment dimension to use. Valid values are: INCLUSIVE,
    # endpoints that match the criteria are included in the segment; and,
    # EXCLUSIVE, endpoints that match the criteria are excluded from the
    # segment.
    member dimension_type : (AWS::Pinpoint::DimensionType | ::String), "DimensionType", converter: AWS::Pinpoint::Converters::DimensionType

    # **Required.**
    # The criteria values to use for the segment dimension. Depending on the
    # value of the DimensionType property, endpoints are included or
    # excluded from the segment if their values match the criteria values.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # Specifies a condition to evaluate for an activity in a journey.
  class SimpleCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The dimension settings for the event that's associated with the
    # activity.
    member event_condition : AWS::Pinpoint::EventCondition, "EventCondition"

    # The segment that's associated with the activity.
    member segment_condition : AWS::Pinpoint::SegmentCondition, "SegmentCondition"

    # The dimension settings for the segment that's associated with the
    # activity.
    member segment_dimensions : AWS::Pinpoint::SegmentDimensions, "segmentDimensions"

    define_shape_methods
  end

  # Specifies the contents of an email message, composed of a subject, a
  # text part, and an HTML part.
  class SimpleEmail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The body of the email message, in HTML format. We recommend using HTML
    # format for email clients that render HTML content. You can include
    # links, formatted text, and more in an HTML message.
    member html_part : AWS::Pinpoint::SimpleEmailPart, "HtmlPart"

    # The subject line, or title, of the email.
    member subject : AWS::Pinpoint::SimpleEmailPart, "Subject"

    # The body of the email message, in plain text format. We recommend
    # using plain text format for email clients that don't render HTML
    # content and clients that are connected to high-latency networks, such
    # as mobile devices.
    member text_part : AWS::Pinpoint::SimpleEmailPart, "TextPart"

    # The list of MessageHeaders for the email. You can have up to 15
    # Headers.
    member headers : ::Array(AWS::Pinpoint::MessageHeader), "Headers"

    define_shape_methods
  end

  # Specifies the subject or body of an email message, represented as
  # textual email data and the applicable character set.
  class SimpleEmailPart
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The applicable character set for the message content.
    member charset : ::String, "Charset"

    # The textual data of the message content.
    member data : ::String, "Data"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::SourceType, SourceType,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  # Specifies the conditions for the first activity in a journey. This
  # activity and its conditions determine which users are participants in a
  # journey.
  class StartCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The custom description of the condition.
    member description : ::String, "Description"

    member event_start_condition : AWS::Pinpoint::EventStartCondition, "EventStartCondition"

    # The segment that's associated with the first activity in the journey.
    # This segment determines which users are participants in the journey.
    member segment_start_condition : AWS::Pinpoint::SegmentCondition, "SegmentStartCondition"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::State, State,
    {Draft, "DRAFT", ""},
    {Active, "ACTIVE", ""},
    {Completed, "COMPLETED", ""},
    {Cancelled, "CANCELLED", ""},
    {Closed, "CLOSED", ""},
    {Paused, "PAUSED", ""},
  )

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    member tags_model : AWS::Pinpoint::TagsModel, "TagsModel", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the tags (keys and values) for an application, campaign,
  # message template, or segment.
  class TagsModel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A string-to-string map of key-value pairs that defines the tags for an
    # application, campaign, message template, or segment. Each of these
    # resources can have a maximum of 50 tags.
    #
    # Each tag consists of a required tag key and an associated tag value.
    # The maximum length of a tag key is 128 characters. The maximum length
    # of a tag value is 256 characters.
    member tags : ::Hash(::String, ::String), "tags", required: true

    define_shape_methods
  end

  # Specifies the name and version of the message template to use for the
  # message.
  class Template
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the message template to use for the message. If specified,
    # this value must match the name of an existing message template.
    member name : ::String, "Name"

    # The unique identifier for the version of the message template to use
    # for the message. If specified, this value must match the identifier
    # for an existing template version. To retrieve a list of versions and
    # version identifiers for a template, use the Template Versions
    # resource.
    #
    # If you don't specify a value for this property, Amazon Pinpoint uses
    # the *active version* of the template. The *active version* is
    # typically the version of a template that's been most recently reviewed
    # and approved for use, depending on your workflow. It isn't necessarily
    # the latest version of a template.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Specifies which version of a message template to use as the active
  # version of the template.
  class TemplateActiveVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The version of the message template to use as the active version of
    # the template. Valid values are: latest, for the most recent version of
    # the template; or, the unique identifier for any existing version of
    # the template. If you specify an identifier, the value must match the
    # identifier for an existing template version. To retrieve a list of
    # versions and version identifiers for a template, use the Template
    # Versions resource.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Specifies the message template to use for the message, for each type of
  # channel.
  class TemplateConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The email template to use for the message.
    member email_template : AWS::Pinpoint::Template, "EmailTemplate"

    # The push notification template to use for the message.
    member push_template : AWS::Pinpoint::Template, "PushTemplate"

    # The SMS template to use for the message.
    member sms_template : AWS::Pinpoint::Template, "SMSTemplate"

    # The voice template to use for the message. This object isn't supported
    # for campaigns.
    member voice_template : AWS::Pinpoint::Template, "VoiceTemplate"

    # The InApp template to use for the message. The InApp template object
    # is not supported for SendMessages.
    member in_app_template : AWS::Pinpoint::Template, "InAppTemplate"

    define_shape_methods
  end

  # Provides information about a request to create a message template.
  class TemplateCreateMessageBody
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template that was
    # created.
    member arn : ::String, "Arn"

    # The message that's returned from the API for the request to create the
    # message template.
    member message : ::String, "Message"

    # The unique identifier for the request to create the message template.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about a message template that's associated with
  # your Amazon Pinpoint account.
  class TemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template. This value
    # isn't included in a TemplateResponse object. To retrieve the ARN of a
    # template, use the GetEmailTemplate, GetPushTemplate, GetSmsTemplate,
    # or GetVoiceTemplate operation, depending on the type of template that
    # you want to retrieve the ARN for.
    member arn : ::String, "Arn"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was created.
    member creation_date : ::String, "CreationDate", required: true

    # The JSON object that specifies the default values that are used for
    # message variables in the message template. This object isn't included
    # in a TemplateResponse object. To retrieve this object for a template,
    # use the GetEmailTemplate, GetPushTemplate, GetSmsTemplate, or
    # GetVoiceTemplate operation, depending on the type of template that you
    # want to retrieve the object for.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # A map of key-value pairs that identifies the tags that are associated
    # with the message template. This object isn't included in a
    # TemplateResponse object. To retrieve this object for a template, use
    # the GetEmailTemplate, GetPushTemplate, GetSmsTemplate, or
    # GetVoiceTemplate operation, depending on the type of template that you
    # want to retrieve the object for.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom description of the message template. This value isn't
    # included in a TemplateResponse object. To retrieve the description of
    # a template, use the GetEmailTemplate, GetPushTemplate, GetSmsTemplate,
    # or GetVoiceTemplate operation, depending on the type of template that
    # you want to retrieve the description for.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for.
    # Possible values are: EMAIL, PUSH, SMS, INAPP, and VOICE.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The unique identifier, as an integer, for the active version of the
    # message template.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::TemplateType, TemplateType,
    {Email, "EMAIL", ""},
    {Sms, "SMS", ""},
    {Voice, "VOICE", ""},
    {Push, "PUSH", ""},
    {Inapp, "INAPP", ""},
  )

  # Provides information about a specific version of a message template.
  class TemplateVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The date, in ISO 8601 format, when the version of the message template
    # was created.
    member creation_date : ::String, "CreationDate", required: true

    # A JSON object that specifies the default values that are used for
    # message variables in the version of the message template. This object
    # is a set of key-value pairs. Each key defines a message variable in
    # the template. The corresponding value defines the default value for
    # that variable.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # **Required.**
    # The date, in ISO 8601 format, when the version of the message template
    # was last modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # The custom description of the version of the message template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for.
    # Possible values are: EMAIL, PUSH, SMS, INAPP, and VOICE.
    member template_type : ::String, "TemplateType", required: true

    # The unique identifier for the version of the message template. This
    # value is an integer that Amazon Pinpoint automatically increments and
    # assigns to each new version of a template.
    member version : ::String, "Version"

    define_shape_methods
  end

  # Provides information about all the versions of a specific message
  # template.
  class TemplateVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each version of the message template.
    member item : ::Array(AWS::Pinpoint::TemplateVersionResponse), "Item", required: true

    # The message that's returned from the API for the request to retrieve
    # information about all the versions of the message template.
    member message : ::String, "Message"

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    # The unique identifier for the request to retrieve information about
    # all the versions of the message template.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about all the message templates that are associated
  # with your Amazon Pinpoint account.
  class TemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of responses, one for each message template that's associated
    # with your Amazon Pinpoint account and meets any filter criteria that
    # you specified in the request.
    member item : ::Array(AWS::Pinpoint::TemplateResponse), "Item", required: true

    # The string to use in a subsequent request to get the next page of
    # results in a paginated response. This value is null if there are no
    # additional pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  struct TooManyRequestsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The message that's returned from the API.
    member message : ::String, "Message"

    # The unique identifier for the request or response.
    member request_id : ::String, "RequestID"

    define_shape_methods
  end

  # Provides information about an API request or response.
  class TooManyRequestsException < ServiceError
    json_error TooManyRequestsExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies the settings for a campaign treatment. A *treatment* is a
  # variation of a campaign that's used for A/B testing of a campaign.
  class TreatmentResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The delivery configuration settings for sending the treatment through
    # a custom channel. This object is required if the MessageConfiguration
    # object for the treatment specifies a CustomMessage object.
    member custom_delivery_configuration : AWS::Pinpoint::CustomDeliveryConfiguration, "CustomDeliveryConfiguration"

    # **Required.**
    # The unique identifier for the treatment.
    member id : ::String, "Id", required: true

    # The message configuration settings for the treatment.
    member message_configuration : AWS::Pinpoint::MessageConfiguration, "MessageConfiguration"

    # The schedule settings for the treatment.
    member schedule : AWS::Pinpoint::Schedule, "Schedule"

    # **Required.**
    # The allocated percentage of users (segment members) that the treatment
    # is sent to.
    member size_percent : ::Int32, "SizePercent", required: true

    # The current status of the treatment.
    member state : AWS::Pinpoint::CampaignState, "State"

    # The message template to use for the treatment.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # The custom description of the treatment.
    member treatment_description : ::String, "TreatmentDescription"

    # The custom name of the treatment.
    member treatment_name : ::String, "TreatmentName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::Type, Type,
    {All, "ALL", ""},
    {Any, "ANY", ""},
    {None, "NONE", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ResourceArn"}

    # **Required.**
    # The key of the tag to remove from the resource. To remove multiple
    # tags, append the tagKeys parameter and argument for each additional
    # tag to remove, separated by an ampersand (&).
    member tag_keys : ::Array(::String), "TagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UpdateAdmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member adm_channel_request : AWS::Pinpoint::ADMChannelRequest, "ADMChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class UpdateAdmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member adm_channel_response : AWS::Pinpoint::ADMChannelResponse, "ADMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApnsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_channel_request : AWS::Pinpoint::APNSChannelRequest, "APNSChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class UpdateApnsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_channel_response : AWS::Pinpoint::APNSChannelResponse, "APNSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApnsSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_sandbox_channel_request : AWS::Pinpoint::APNSSandboxChannelRequest, "APNSSandboxChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class UpdateApnsSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_sandbox_channel_response : AWS::Pinpoint::APNSSandboxChannelResponse, "APNSSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApnsVoipChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_channel_request : AWS::Pinpoint::APNSVoipChannelRequest, "APNSVoipChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class UpdateApnsVoipChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_channel_response : AWS::Pinpoint::APNSVoipChannelResponse, "APNSVoipChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApnsVoipSandboxChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_sandbox_channel_request : AWS::Pinpoint::APNSVoipSandboxChannelRequest, "APNSVoipSandboxChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    define_shape_methods
  end

  class UpdateApnsVoipSandboxChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member apns_voip_sandbox_channel_response : AWS::Pinpoint::APNSVoipSandboxChannelResponse, "APNSVoipSandboxChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApplicationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member write_application_settings_request : AWS::Pinpoint::WriteApplicationSettingsRequest, "WriteApplicationSettingsRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateApplicationSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member application_settings_resource : AWS::Pinpoint::ApplicationSettingsResource, "ApplicationSettingsResource", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies one or more attributes to remove from all the endpoints that
  # are associated with an application.
  class UpdateAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of the attributes to remove from all the endpoints that are
    # associated with the application. The array can specify the complete,
    # exact name of each attribute to remove or it can specify a glob
    # pattern that an attribute name must match in order for the attribute
    # to be removed.
    member blacklist : ::Array(::String), "Blacklist"

    define_shape_methods
  end

  class UpdateBaiduChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member baidu_channel_request : AWS::Pinpoint::BaiduChannelRequest, "BaiduChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateBaiduChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member baidu_channel_response : AWS::Pinpoint::BaiduChannelResponse, "BaiduChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the campaign.
    member campaign_id : ::String, "CampaignId", ignore_serialize: true, required: true, http: {location: :label, wire: "CampaignId"}

    # **Required.**
    member write_campaign_request : AWS::Pinpoint::WriteCampaignRequest, "WriteCampaignRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateCampaignResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member campaign_response : AWS::Pinpoint::CampaignResponse, "CampaignResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEmailChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member email_channel_request : AWS::Pinpoint::EmailChannelRequest, "EmailChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEmailChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member email_channel_response : AWS::Pinpoint::EmailChannelResponse, "EmailChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEmailTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to save the updates as a new version of the message
    # template. Valid values are: true, save the updates as a new version;
    # and, false, save the updates to (overwrite) the latest existing
    # version of the template.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint saves
    # the updates to (overwrites) the latest existing version of the
    # template. If you specify a value of true for this parameter, don't
    # specify a value for the version parameter. Otherwise, an error will
    # occur.
    member create_new_version : ::Bool, "CreateNewVersion", ignore_serialize: true, http: {location: :query, wire: "create-new-version"}

    # **Required.**
    member email_template_request : AWS::Pinpoint::EmailTemplateRequest, "EmailTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class UpdateEmailTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEndpointRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The case insensitive unique identifier for the endpoint. The
    # identifier can't contain `$`, `{` or `}`.
    member endpoint_id : ::String, "EndpointId", ignore_serialize: true, required: true, http: {location: :label, wire: "EndpointId"}

    # **Required.**
    member endpoint_request : AWS::Pinpoint::EndpointRequest, "EndpointRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEndpointResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEndpointsBatchRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member endpoint_batch_request : AWS::Pinpoint::EndpointBatchRequest, "EndpointBatchRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateEndpointsBatchResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateGcmChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member gcm_channel_request : AWS::Pinpoint::GCMChannelRequest, "GCMChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateGcmChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member gcm_channel_response : AWS::Pinpoint::GCMChannelResponse, "GCMChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateInAppTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to save the updates as a new version of the message
    # template. Valid values are: true, save the updates as a new version;
    # and, false, save the updates to (overwrite) the latest existing
    # version of the template.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint saves
    # the updates to (overwrites) the latest existing version of the
    # template. If you specify a value of true for this parameter, don't
    # specify a value for the version parameter. Otherwise, an error will
    # occur.
    member create_new_version : ::Bool, "CreateNewVersion", ignore_serialize: true, http: {location: :query, wire: "create-new-version"}

    # **Required.**
    member in_app_template_request : AWS::Pinpoint::InAppTemplateRequest, "InAppTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class UpdateInAppTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # **Required.**
    member write_journey_request : AWS::Pinpoint::WriteJourneyRequest, "WriteJourneyRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateJourneyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_response : AWS::Pinpoint::JourneyResponse, "JourneyResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateJourneyStateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the journey.
    member journey_id : ::String, "JourneyId", ignore_serialize: true, required: true, http: {location: :label, wire: "JourneyId"}

    # **Required.**
    member journey_state_request : AWS::Pinpoint::JourneyStateRequest, "JourneyStateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateJourneyStateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member journey_response : AWS::Pinpoint::JourneyResponse, "JourneyResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdatePushTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to save the updates as a new version of the message
    # template. Valid values are: true, save the updates as a new version;
    # and, false, save the updates to (overwrite) the latest existing
    # version of the template.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint saves
    # the updates to (overwrites) the latest existing version of the
    # template. If you specify a value of true for this parameter, don't
    # specify a value for the version parameter. Otherwise, an error will
    # occur.
    member create_new_version : ::Bool, "CreateNewVersion", ignore_serialize: true, http: {location: :query, wire: "create-new-version"}

    # **Required.**
    member push_notification_template_request : AWS::Pinpoint::PushNotificationTemplateRequest, "PushNotificationTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class UpdatePushTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateRecommenderConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the recommender model configuration. This
    # identifier is displayed as the **Recommender ID** on the Amazon
    # Pinpoint console.
    member recommender_id : ::String, "RecommenderId", ignore_serialize: true, required: true, http: {location: :label, wire: "RecommenderId"}

    # **Required.**
    member update_recommender_configuration : AWS::Pinpoint::UpdateRecommenderConfigurationShape, "UpdateRecommenderConfiguration", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateRecommenderConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member recommender_configuration_response : AWS::Pinpoint::RecommenderConfigurationResponse, "RecommenderConfigurationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies Amazon Pinpoint configuration settings for retrieving and
  # processing recommendation data from a recommender model.
  class UpdateRecommenderConfigurationShape
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map of key-value pairs that defines 1-10 custom endpoint or user
    # attributes, depending on the value for the
    # RecommendationProviderIdType property. Each of these attributes
    # temporarily stores a recommended item that's retrieved from the
    # recommender model and sent to an AWS Lambda function for additional
    # processing. Each attribute can be used as a message variable in a
    # message template.
    #
    # In the map, the key is the name of a custom attribute and the value is
    # a custom display name for that attribute. The display name appears in
    # the **Attribute finder** of the template editor on the Amazon Pinpoint
    # console. The following restrictions apply to these names:
    #
    # - An attribute name must start with a letter or number and it can
    #   contain up to 50 characters. The characters can be letters, numbers,
    #   underscores (_), or hyphens (-). Attribute names are case sensitive
    #   and must be unique.
    # - An attribute display name must start with a letter or number and it
    #   can contain up to 25 characters. The characters can be letters,
    #   numbers, spaces, underscores (_), or hyphens (-).
    #
    # This object is required if the configuration invokes an AWS Lambda
    # function (RecommendationTransformerUri) to process recommendation
    # data. Otherwise, don't include this object in your request.
    member attributes : ::Hash(::String, ::String), "Attributes"

    # A custom description of the configuration for the recommender model.
    # The description can contain up to 128 characters. The characters can
    # be letters, numbers, spaces, or the following symbols: _ ; () , ‐.
    member description : ::String, "Description"

    # A custom name of the configuration for the recommender model. The name
    # must start with a letter or number and it can contain up to 128
    # characters. The characters can be letters, numbers, spaces,
    # underscores (_), or hyphens (-).
    member name : ::String, "Name"

    # The type of Amazon Pinpoint ID to associate with unique user IDs in
    # the recommender model. This value enables the model to use attribute
    # and event data that’s specific to a particular endpoint or user in
    # an Amazon Pinpoint application. Valid values are:
    #
    # - PINPOINT_ENDPOINT_ID - Associate each user in the model with a
    #   particular endpoint in Amazon Pinpoint. The data is correlated based
    #   on endpoint IDs in Amazon Pinpoint. This is the default value.
    # - PINPOINT_USER_ID - Associate each user in the model with a
    #   particular user and endpoint in Amazon Pinpoint. The data is
    #   correlated based on user IDs in Amazon Pinpoint. If you specify this
    #   value, an endpoint definition in Amazon Pinpoint has to specify both
    #   a user ID (UserId) and an endpoint ID. Otherwise, messages won’t
    #   be sent to the user's endpoint.
    member recommendation_provider_id_type : ::String, "RecommendationProviderIdType"

    # **Required.**
    # The Amazon Resource Name (ARN) of the AWS Identity and Access
    # Management (IAM) role that authorizes Amazon Pinpoint to retrieve
    # recommendation data from the recommender model.
    member recommendation_provider_role_arn : ::String, "RecommendationProviderRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the recommender model to retrieve
    # recommendation data from. This value must match the ARN of an Amazon
    # Personalize campaign.
    member recommendation_provider_uri : ::String, "RecommendationProviderUri", required: true

    # The name or Amazon Resource Name (ARN) of the AWS Lambda function to
    # invoke for additional processing of recommendation data that's
    # retrieved from the recommender model.
    member recommendation_transformer_uri : ::String, "RecommendationTransformerUri"

    # A custom display name for the standard endpoint or user attribute
    # (RecommendationItems) that temporarily stores recommended items for
    # each endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This value is required if the
    # configuration doesn't invoke an AWS Lambda function
    # (RecommendationTransformerUri) to perform additional processing of
    # recommendation data.
    #
    # This name appears in the **Attribute finder** of the template editor
    # on the Amazon Pinpoint console. The name can contain up to 25
    # characters. The characters can be letters, numbers, spaces,
    # underscores (_), or hyphens (-). These restrictions don't apply to
    # attribute values.
    member recommendations_display_name : ::String, "RecommendationsDisplayName"

    # The number of recommended items to retrieve from the model for each
    # endpoint or user, depending on the value for the
    # RecommendationProviderIdType property. This number determines how many
    # recommended items are available for use in message variables. The
    # minimum value is 1. The maximum value is 5. The default value is 5.
    #
    # To use multiple recommended items and custom attributes with message
    # variables, you have to use an AWS Lambda function
    # (RecommendationTransformerUri) to perform additional processing of
    # recommendation data.
    member recommendations_per_message : ::Int32, "RecommendationsPerMessage"

    define_shape_methods
  end

  class UpdateSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    # The unique identifier for the segment.
    member segment_id : ::String, "SegmentId", ignore_serialize: true, required: true, http: {location: :label, wire: "SegmentId"}

    # **Required.**
    member write_segment_request : AWS::Pinpoint::WriteSegmentRequest, "WriteSegmentRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateSegmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member segment_response : AWS::Pinpoint::SegmentResponse, "SegmentResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateSmsChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member sms_channel_request : AWS::Pinpoint::SMSChannelRequest, "SMSChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateSmsChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member sms_channel_response : AWS::Pinpoint::SMSChannelResponse, "SMSChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateSmsTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to save the updates as a new version of the message
    # template. Valid values are: true, save the updates as a new version;
    # and, false, save the updates to (overwrite) the latest existing
    # version of the template.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint saves
    # the updates to (overwrites) the latest existing version of the
    # template. If you specify a value of true for this parameter, don't
    # specify a value for the version parameter. Otherwise, an error will
    # occur.
    member create_new_version : ::Bool, "CreateNewVersion", ignore_serialize: true, http: {location: :query, wire: "create-new-version"}

    # **Required.**
    member sms_template_request : AWS::Pinpoint::SMSTemplateRequest, "SMSTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    define_shape_methods
  end

  class UpdateSmsTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateTemplateActiveVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member template_active_version_request : AWS::Pinpoint::TemplateActiveVersionRequest, "TemplateActiveVersionRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # **Required.**
    # The type of channel that the message template is designed for. Valid
    # values are: EMAIL, PUSH, SMS, and VOICE.
    member template_type : ::String, "TemplateType", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateType"}

    define_shape_methods
  end

  class UpdateTemplateActiveVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateVoiceChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the application. This identifier is
    # displayed as the **Project ID** on the Amazon Pinpoint console.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member voice_channel_request : AWS::Pinpoint::VoiceChannelRequest, "VoiceChannelRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateVoiceChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member voice_channel_response : AWS::Pinpoint::VoiceChannelResponse, "VoiceChannelResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateVoiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to save the updates as a new version of the message
    # template. Valid values are: true, save the updates as a new version;
    # and, false, save the updates to (overwrite) the latest existing
    # version of the template.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint saves
    # the updates to (overwrites) the latest existing version of the
    # template. If you specify a value of true for this parameter, don't
    # specify a value for the version parameter. Otherwise, an error will
    # occur.
    member create_new_version : ::Bool, "CreateNewVersion", ignore_serialize: true, http: {location: :query, wire: "create-new-version"}

    # **Required.**
    # The name of the message template. A template name must start with an
    # alphanumeric character and can contain a maximum of 128 characters.
    # The characters can be alphanumeric characters, underscores (_), or
    # hyphens (-). Template names are case sensitive.
    member template_name : ::String, "TemplateName", ignore_serialize: true, required: true, http: {location: :label, wire: "TemplateName"}

    # The unique identifier for the version of the message template to
    # update, retrieve information about, or delete. To retrieve identifiers
    # and other information for all the versions of a template, use the
    # Template Versions resource.
    #
    # If specified, this value must match the identifier for an existing
    # template version. If specified for an update operation, this value
    # must match the identifier for the latest existing version of the
    # template. This restriction helps ensure that race conditions don't
    # occur.
    #
    # If you don't specify a value for this parameter, Amazon Pinpoint does
    # the following:
    #
    # - For a get operation, retrieves information about the active version
    #   of the template.
    # - For an update operation, saves the updates to (overwrites) the
    #   latest existing version of the template, if the create-new-version
    #   parameter isn't used or is set to false.
    # - For a delete operation, deletes the template, including all versions
    #   of the template.
    member version : ::String, "Version", ignore_serialize: true, http: {location: :query, wire: "version"}

    # **Required.**
    member voice_template_request : AWS::Pinpoint::VoiceTemplateRequest, "VoiceTemplateRequest", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  class UpdateVoiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member message_body : AWS::Pinpoint::MessageBody, "MessageBody", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Verify OTP Message Response.
  class VerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the OTP is valid or not.
    member valid : ::Bool, "Valid"

    define_shape_methods
  end

  class VerifyOTPMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique ID of your Amazon Pinpoint application.
    member application_id : ::String, "ApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "ApplicationId"}

    # **Required.**
    member verify_otp_message_request_parameters : AWS::Pinpoint::VerifyOTPMessageRequestParameters, "VerifyOTPMessageRequestParameters", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Verify OTP message request.
  class VerifyOTPMessageRequestParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The destination identity to send OTP to.
    member destination_identity : ::String, "DestinationIdentity", required: true

    # **Required.**
    # The OTP the end user provided for verification.
    member otp : ::String, "Otp", required: true

    # **Required.**
    # The reference identifier provided when the OTP was previously sent.
    member reference_id : ::String, "ReferenceId", required: true

    define_shape_methods
  end

  class VerifyOTPMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    member verification_response : AWS::Pinpoint::VerificationResponse, "VerificationResponse", ignore_serialize: true, required: true, http: {location: :payload, payload: :structure}

    define_shape_methods
  end

  # Specifies the status and settings of the voice channel for an
  # application.
  class VoiceChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Specifies whether to enable the voice channel for the application.
    member enabled : ::Bool, "Enabled"

    define_shape_methods
  end

  # Provides information about the status and settings of the voice channel
  # for an application.
  class VoiceChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the application that the voice channel
    # applies to.
    member application_id : ::String, "ApplicationId"

    # The date and time, in ISO 8601 format, when the voice channel was
    # enabled.
    member creation_date : ::String, "CreationDate"

    # Specifies whether the voice channel is enabled for the application.
    member enabled : ::Bool, "Enabled"

    # (Not used) This property is retained only for backward compatibility.
    member has_credential : ::Bool, "HasCredential"

    # (Deprecated) An identifier for the voice channel. This property is
    # retained only for backward compatibility.
    member id : ::String, "Id"

    # Specifies whether the voice channel is archived.
    member is_archived : ::Bool, "IsArchived"

    # The user who last modified the voice channel.
    member last_modified_by : ::String, "LastModifiedBy"

    # The date and time, in ISO 8601 format, when the voice channel was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # **Required.**
    # The type of messaging or notification platform for the channel. For
    # the voice channel, this value is VOICE.
    member platform : ::String, "Platform", required: true

    # The current version of the voice channel.
    member version : ::Int32, "Version"

    define_shape_methods
  end

  # Specifies the settings for a one-time voice message that's sent directly
  # to an endpoint through the voice channel.
  class VoiceMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text of the script to use for the voice message.
    member body : ::String, "Body"

    # The code for the language to use when synthesizing the text of the
    # message script. For a list of supported languages and the code for
    # each one, see the [Amazon Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member language_code : ::String, "LanguageCode"

    # The long code to send the voice message from. This value should be one
    # of the dedicated long codes that's assigned to your AWS account.
    # Although it isn't required, we recommend that you specify the long
    # code in E.164 format, for example +12065550100, to ensure prompt and
    # accurate delivery of the message.
    member origination_number : ::String, "OriginationNumber"

    # The default message variables to use in the voice message. You can
    # override the default variables with individual address variables.
    member substitutions : ::Hash(::String, ::Array(::String)), "Substitutions"

    # The name of the voice to use when delivering the message. For a list
    # of supported voices, see the [Amazon Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member voice_id : ::String, "VoiceId"

    define_shape_methods
  end

  # Specifies the content and settings for a message template that can be
  # used in messages that are sent through the voice channel.
  class VoiceTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text of the script to use in messages that are based on the
    # message template, in plain text format.
    member body : ::String, "Body"

    # A JSON object that specifies the default values to use for message
    # variables in the message template. This object is a set of key-value
    # pairs. Each key defines a message variable in the template. The
    # corresponding value defines the default value for that variable. When
    # you create a message that's based on the template, you can override
    # these defaults with message-specific and address-specific variables
    # and values.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The code for the language to use when synthesizing the text of the
    # script in messages that are based on the message template. For a list
    # of supported languages and the code for each one, see the [Amazon
    # Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member language_code : ::String, "LanguageCode"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the message template. Each tag consists of
    # a required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # A custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # The name of the voice to use when delivering messages that are based
    # on the message template. For a list of supported voices, see the
    # [Amazon Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member voice_id : ::String, "VoiceId"

    define_shape_methods
  end

  # Provides information about the content and settings for a message
  # template that can be used in messages that are sent through the voice
  # channel.
  class VoiceTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the message template.
    member arn : ::String, "Arn"

    # The text of the script that's used in messages that are based on the
    # message template, in plain text format.
    member body : ::String, "Body"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was created.
    member creation_date : ::String, "CreationDate", required: true

    # The JSON object that specifies the default values that are used for
    # message variables in the message template. This object is a set of
    # key-value pairs. Each key defines a message variable in the template.
    # The corresponding value defines the default value for that variable.
    member default_substitutions : ::String, "DefaultSubstitutions"

    # The code for the language that's used when synthesizing the text of
    # the script in messages that are based on the message template. For a
    # list of supported languages and the code for each one, see the [Amazon
    # Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member language_code : ::String, "LanguageCode"

    # **Required.**
    # The date, in ISO 8601 format, when the message template was last
    # modified.
    member last_modified_date : ::String, "LastModifiedDate", required: true

    # A string-to-string map of key-value pairs that identifies the tags
    # that are associated with the message template. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The custom description of the message template.
    member template_description : ::String, "TemplateDescription"

    # **Required.**
    # The name of the message template.
    member template_name : ::String, "TemplateName", required: true

    # **Required.**
    # The type of channel that the message template is designed for. For a
    # voice template, this value is VOICE.
    member template_type : (AWS::Pinpoint::TemplateType | ::String), "TemplateType", converter: AWS::Pinpoint::Converters::TemplateType, required: true

    # The unique identifier, as an integer, for the active version of the
    # message template, or the version of the template that you specified by
    # using the version parameter in your request.
    member version : ::String, "Version"

    # The name of the voice that's used when delivering messages that are
    # based on the message template. For a list of supported voices, see the
    # [Amazon Polly Developer
    # Guide](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    member voice_id : ::String, "VoiceId"

    define_shape_methods
  end

  # Specifies the settings for a wait activity in a journey. This type of
  # activity waits for a certain amount of time or until a specific date and
  # time before moving participants to the next activity in a journey.
  class WaitActivity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The unique identifier for the next activity to perform, after
    # performing the wait activity.
    member next_activity : ::String, "NextActivity"

    # The amount of time to wait or the date and time when the activity
    # moves participants to the next activity in the journey.
    member wait_time : AWS::Pinpoint::WaitTime, "WaitTime"

    define_shape_methods
  end

  # Specifies a duration or a date and time that indicates when Amazon
  # Pinpoint determines whether an activity's conditions have been met or an
  # activity moves participants to the next activity in a journey.
  class WaitTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The amount of time to wait, as a duration in ISO 8601 format, before
    # determining whether the activity's conditions have been met or moving
    # participants to the next activity in the journey.
    member wait_for : ::String, "WaitFor"

    # The date and time, in ISO 8601 format, when Amazon Pinpoint determines
    # whether the activity's conditions have been met or the activity moves
    # participants to the next activity in the journey.
    member wait_until : ::String, "WaitUntil"

    define_shape_methods
  end

  # Specifies the default settings for an application.
  class WriteApplicationSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The settings for the AWS Lambda function to invoke by default as a
    # code hook for campaigns in the application. You can use this hook to
    # customize segments that are used by campaigns in the application.
    #
    # To override these settings and define custom settings for a specific
    # campaign, use the CampaignHook object of the Campaign resource.
    member campaign_hook : AWS::Pinpoint::CampaignHook, "CampaignHook"

    # Specifies whether to enable application-related alarms in Amazon
    # CloudWatch.
    member cloud_watch_metrics_enabled : ::Bool, "CloudWatchMetricsEnabled"

    member event_tagging_enabled : ::Bool, "EventTaggingEnabled"

    # The default sending limits for campaigns in the application. To
    # override these limits and define custom limits for a specific campaign
    # or journey, use the Campaign resource or the Journey resource,
    # respectively.
    member limits : AWS::Pinpoint::CampaignLimits, "Limits"

    # The default quiet time for campaigns in the application. Quiet time is
    # a specific time range when messages aren't sent to endpoints, if all
    # the following conditions are met:
    #
    # - The EndpointDemographic.Timezone property of the endpoint is set to
    #   a valid value.
    # - The current time in the endpoint's time zone is later than or equal
    #   to the time specified by the QuietTime.Start property for the
    #   application (or a campaign or journey that has custom quiet time
    #   settings).
    # - The current time in the endpoint's time zone is earlier than or
    #   equal to the time specified by the QuietTime.End property for the
    #   application (or a campaign or journey that has custom quiet time
    #   settings).
    #
    # If any of the preceding conditions isn't met, the endpoint will
    # receive messages from a campaign or journey, even if quiet time is
    # enabled.
    #
    # To override the default quiet time settings for a specific campaign or
    # journey, use the Campaign resource or the Journey resource to define a
    # custom quiet time for the campaign or journey.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    # The default sending limits for journeys in the application. These
    # limits apply to each journey for the application but can be
    # overridden, on a per journey basis, with the JourneyLimits resource.
    member journey_limits : AWS::Pinpoint::ApplicationSettingsJourneyLimits, "JourneyLimits"

    define_shape_methods
  end

  # Specifies the configuration and other settings for a campaign.
  class WriteCampaignRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # An array of requests that defines additional treatments for the
    # campaign, in addition to the default treatment for the campaign.
    member additional_treatments : ::Array(AWS::Pinpoint::WriteTreatmentResource), "AdditionalTreatments"

    # The delivery configuration settings for sending the campaign through a
    # custom channel. This object is required if the MessageConfiguration
    # object for the campaign specifies a CustomMessage object.
    member custom_delivery_configuration : AWS::Pinpoint::CustomDeliveryConfiguration, "CustomDeliveryConfiguration"

    # A custom description of the campaign.
    member description : ::String, "Description"

    # The allocated percentage of users (segment members) who shouldn't
    # receive messages from the campaign.
    member holdout_percent : ::Int32, "HoldoutPercent"

    # The settings for the AWS Lambda function to invoke as a code hook for
    # the campaign. You can use this hook to customize the segment that's
    # used by the campaign.
    member hook : AWS::Pinpoint::CampaignHook, "Hook"

    # Specifies whether to pause the campaign. A paused campaign doesn't run
    # unless you resume it by changing this value to false.
    member is_paused : ::Bool, "IsPaused"

    # The messaging limits for the campaign.
    member limits : AWS::Pinpoint::CampaignLimits, "Limits"

    # The message configuration settings for the campaign.
    member message_configuration : AWS::Pinpoint::MessageConfiguration, "MessageConfiguration"

    # A custom name for the campaign.
    member name : ::String, "Name"

    # The schedule settings for the campaign.
    member schedule : AWS::Pinpoint::Schedule, "Schedule"

    # The unique identifier for the segment to associate with the campaign.
    member segment_id : ::String, "SegmentId"

    # The version of the segment to associate with the campaign.
    member segment_version : ::Int32, "SegmentVersion"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the campaign. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    # The message template to use for the campaign.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # A custom description of the default treatment for the campaign.
    member treatment_description : ::String, "TreatmentDescription"

    # A custom name of the default treatment for the campaign, if the
    # campaign has multiple treatments. A *treatment* is a variation of a
    # campaign that's used for A/B testing.
    member treatment_name : ::String, "TreatmentName"

    # Defines the priority of the campaign, used to decide the order of
    # messages displayed to user if there are multiple messages scheduled to
    # be displayed at the same moment.
    member priority : ::Int32, "Priority"

    define_shape_methods
  end

  # Specifies the Amazon Resource Name (ARN) of an event stream to publish
  # events to and the AWS Identity and Access Management (IAM) role to use
  # when publishing those events.
  class WriteEventStream
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon Kinesis data stream or
    # Amazon Kinesis Data Firehose delivery stream that you want to publish
    # event data to.
    #
    # For a Kinesis data stream, the ARN format is:
    # arn:aws:kinesis:region:account-id:stream/stream_name
    #
    # For a Kinesis Data Firehose delivery stream, the ARN format is:
    # arn:aws:firehose:region:account-id:deliverystream/stream_name
    member destination_stream_arn : ::String, "DestinationStreamArn", required: true

    # **Required.**
    # The AWS Identity and Access Management (IAM) role that authorizes
    # Amazon Pinpoint to publish event data to the stream in your AWS
    # account.
    member role_arn : ::String, "RoleArn", required: true

    define_shape_methods
  end

  # Specifies the configuration and other settings for a journey.
  class WriteJourneyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # A map that contains a set of Activity objects, one object for each
    # activity in the journey. For each Activity object, the key is the
    # unique identifier (string) for an activity and the value is the
    # settings for the activity. An activity identifier can contain a
    # maximum of 100 characters. The characters must be alphanumeric
    # characters.
    member activities : ::Hash(::String, AWS::Pinpoint::Activity), "Activities"

    # The date, in ISO 8601 format, when the journey was created.
    member creation_date : ::String, "CreationDate"

    # The date, in ISO 8601 format, when the journey was last modified.
    member last_modified_date : ::String, "LastModifiedDate"

    # The messaging and entry limits for the journey.
    member limits : AWS::Pinpoint::JourneyLimits, "Limits"

    # Specifies whether the journey's scheduled start and end times use each
    # participant's local time. To base the schedule on each participant's
    # local time, set this value to true.
    member local_time : ::Bool, "LocalTime"

    # **Required.**
    # The name of the journey. A journey name can contain a maximum of 150
    # characters. The characters can be alphanumeric characters or symbols,
    # such as underscores (_) or hyphens (-). A journey name can't contain
    # any spaces.
    member name : ::String, "Name", required: true

    # The quiet time settings for the journey. Quiet time is a specific time
    # range when a journey doesn't send messages to participants, if all the
    # following conditions are met:
    #
    # - The EndpointDemographic.Timezone property of the endpoint for the
    #   participant is set to a valid value.
    # - The current time in the participant's time zone is later than or
    #   equal to the time specified by the QuietTime.Start property for the
    #   journey.
    # - The current time in the participant's time zone is earlier than or
    #   equal to the time specified by the QuietTime.End property for the
    #   journey.
    #
    # If any of the preceding conditions isn't met, the participant will
    # receive messages from the journey, even if quiet time is enabled.
    member quiet_time : AWS::Pinpoint::QuietTime, "QuietTime"

    # The frequency with which Amazon Pinpoint evaluates segment and event
    # data for the journey, as a duration in ISO 8601 format.
    member refresh_frequency : ::String, "RefreshFrequency"

    # The schedule settings for the journey.
    member schedule : AWS::Pinpoint::JourneySchedule, "Schedule"

    # The unique identifier for the first activity in the journey. The
    # identifier for this activity can contain a maximum of 128 characters.
    # The characters must be alphanumeric characters.
    member start_activity : ::String, "StartActivity"

    # The segment that defines which users are participants in the journey.
    member start_condition : AWS::Pinpoint::StartCondition, "StartCondition"

    # The status of the journey. Valid values are:
    #
    # - DRAFT - Saves the journey and doesn't publish it.
    # - ACTIVE - Saves and publishes the journey. Depending on the journey's
    #   schedule, the journey starts running immediately or at the scheduled
    #   start time. If a journey's status is ACTIVE, you can't add, change,
    #   or remove activities from it.
    #
    # PAUSED, CANCELLED, COMPLETED, and CLOSED states are not supported in
    # requests to create or update a journey. To cancel, pause, or resume a
    # journey, use the Journey State resource.
    member state : (AWS::Pinpoint::State | ::String), "State", converter: AWS::Pinpoint::Converters::State

    # Specifies whether endpoints in quiet hours should enter a wait till
    # the end of their quiet hours.
    member wait_for_quiet_time : ::Bool, "WaitForQuietTime"

    # Indicates whether the journey participants should be refreshed when a
    # segment is updated.
    member refresh_on_segment_update : ::Bool, "RefreshOnSegmentUpdate"

    # The channel-specific configurations for the journey.
    member journey_channel_settings : AWS::Pinpoint::JourneyChannelSettings, "JourneyChannelSettings"

    # Indicates if journey has Advance Quiet Time enabled. This flag should
    # be set to true in order to allow using OpenHours and ClosedDays.
    member sending_schedule : ::Bool, "SendingSchedule"

    # The time when journey allow to send messages. QuietTime should be
    # configured first and SendingSchedule should be set to true.
    member open_hours : AWS::Pinpoint::OpenHours, "OpenHours"

    # The time when journey will stop sending messages. QuietTime should be
    # configured first and SendingSchedule should be set to true.
    member closed_days : AWS::Pinpoint::ClosedDays, "ClosedDays"

    # An array of time zone estimation methods, if any, to use for
    # determining an
    # [Endpoints](https://docs.aws.amazon.com/pinpoint/latest/apireference/apps-application-id-endpoints-endpoint-id.html)
    # time zone if the Endpoint does not have a value for the
    # Demographic.Timezone attribute.
    #
    # - PHONE_NUMBER - A time zone is determined based on the
    #   Endpoint.Address and Endpoint.Location.Country.
    # - POSTAL_CODE - A time zone is determined based on the
    #   Endpoint.Location.PostalCode and Endpoint.Location.Country.
    #   POSTAL_CODE detection is only supported in the United States, United
    #   Kingdom, Australia, New Zealand, Canada, France, Italy, Spain,
    #   Germany and in regions where Amazon Pinpoint is available.
    member timezone_estimation_methods : ::Array((AWS::Pinpoint::TimezoneEstimationMethodsElement | ::String)), "TimezoneEstimationMethods", converter: ::JSON::ArrayConverter(AWS::Pinpoint::Converters::TimezoneEstimationMethodsElement)

    define_shape_methods
  end

  # Specifies the configuration, dimension, and other settings for a
  # segment. A WriteSegmentRequest object can include a Dimensions object or
  # a SegmentGroups object, but not both.
  class WriteSegmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The criteria that define the dimensions for the segment.
    member dimensions : AWS::Pinpoint::SegmentDimensions, "Dimensions"

    # The name of the segment.
    member name : ::String, "Name"

    # The segment group to use and the dimensions to apply to the group's
    # base segments in order to build the segment. A segment group can
    # consist of zero or more base segments. Your request can include only
    # one segment group.
    member segment_groups : AWS::Pinpoint::SegmentGroupList, "SegmentGroups"

    # **Note:**
    #
    # As of **22-05-2023** tags has been deprecated for update operations.
    # After this date any value in tags is not processed and an error code
    # is not returned. To manage tags we recommend using either
    # [Tags](https://docs.aws.amazon.com/pinpoint/latest/apireference/tags-resource-arn.html)
    # in the *API Reference for Amazon Pinpoint*,
    # [resourcegroupstaggingapi](https://docs.aws.amazon.com/cli/latest/reference/resourcegroupstaggingapi/index.html)
    # commands in the *AWS Command Line Interface Documentation* or
    # [resourcegroupstaggingapi](https://sdk.amazonaws.com/java/api/latest/software/amazon/awssdk/services/resourcegroupstaggingapi/package-summary.html)
    # in the *AWS SDK*.
    #
    # (Deprecated) A string-to-string map of key-value pairs that defines
    # the tags to associate with the segment. Each tag consists of a
    # required tag key and an associated tag value.
    member tags : ::Hash(::String, ::String), "tags"

    define_shape_methods
  end

  # Specifies the settings for a campaign treatment. A *treatment* is a
  # variation of a campaign that's used for A/B testing of a campaign.
  class WriteTreatmentResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The delivery configuration settings for sending the treatment through
    # a custom channel. This object is required if the MessageConfiguration
    # object for the treatment specifies a CustomMessage object.
    member custom_delivery_configuration : AWS::Pinpoint::CustomDeliveryConfiguration, "CustomDeliveryConfiguration"

    # The message configuration settings for the treatment.
    member message_configuration : AWS::Pinpoint::MessageConfiguration, "MessageConfiguration"

    # The schedule settings for the treatment.
    member schedule : AWS::Pinpoint::Schedule, "Schedule"

    # **Required.**
    # The allocated percentage of users (segment members) to send the
    # treatment to.
    member size_percent : ::Int32, "SizePercent", required: true

    # The message template to use for the treatment.
    member template_configuration : AWS::Pinpoint::TemplateConfiguration, "TemplateConfiguration"

    # A custom description of the treatment.
    member treatment_description : ::String, "TreatmentDescription"

    # A custom name for the treatment.
    member treatment_name : ::String, "TreatmentName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::EndpointTypesElement, EndpointTypesElement,
    {Push, "PUSH", ""},
    {Gcm, "GCM", ""},
    {Apns, "APNS", ""},
    {ApnsSandbox, "APNS_SANDBOX", ""},
    {ApnsVoip, "APNS_VOIP", ""},
    {ApnsVoipSandbox, "APNS_VOIP_SANDBOX", ""},
    {Adm, "ADM", ""},
    {Sms, "SMS", ""},
    {Voice, "VOICE", ""},
    {Email, "EMAIL", ""},
    {Baidu, "BAIDU", ""},
    {Custom, "CUSTOM", ""},
    {InApp, "IN_APP", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::Pinpoint::TimezoneEstimationMethodsElement, TimezoneEstimationMethodsElement,
    {PhoneNumber, "PHONE_NUMBER", ""},
    {PostalCode, "POSTAL_CODE", ""},
  )
end
