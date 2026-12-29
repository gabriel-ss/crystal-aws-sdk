require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::WorkSpacesWeb
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Access is denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class AssociateBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "browserSettingsArn"}

    define_shape_methods
  end

  class AssociateBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", required: true

    define_shape_methods
  end

  class AssociateDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "dataProtectionSettingsArn"}

    define_shape_methods
  end

  class AssociateDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the data protection settings resource.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", required: true

    define_shape_methods
  end

  class AssociateIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "ipAccessSettingsArn"}

    define_shape_methods
  end

  class AssociateIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the IP access settings resource.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", required: true

    define_shape_methods
  end

  class AssociateNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "networkSettingsArn"}

    define_shape_methods
  end

  class AssociateNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", required: true

    define_shape_methods
  end

  class AssociateSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the portal to associate to the session logger ARN.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the session logger to associate to the portal ARN.
    member session_logger_arn : ::String, "sessionLoggerArn", ignore_serialize: true, required: true, http: {location: :query, wire: "sessionLoggerArn"}

    define_shape_methods
  end

  class AssociateSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the session logger.
    member session_logger_arn : ::String, "sessionLoggerArn", required: true

    define_shape_methods
  end

  class AssociateTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :query, wire: "trustStoreArn"}

    define_shape_methods
  end

  class AssociateTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    define_shape_methods
  end

  class AssociateUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "userAccessLoggingSettingsArn"}

    define_shape_methods
  end

  class AssociateUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", required: true

    define_shape_methods
  end

  class AssociateUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", ignore_serialize: true, required: true, http: {location: :query, wire: "userSettingsArn"}

    define_shape_methods
  end

  class AssociateUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::AuthenticationType, AuthenticationType,
    {Standard, "Standard", ""},
    {IamIdentityCenter, "IAM_Identity_Center", ""},
  )

  # The branding configuration output including custom images metadata,
  # localized strings, color theme, and terms of service.
  class BrandingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Metadata for the logo image file, including the MIME type, file
    # extension, and upload timestamp.
    member logo : AWS::WorkSpacesWeb::ImageMetadata, "logo", required: true

    # **Required.**
    # Metadata for the favicon image file, including the MIME type, file
    # extension, and upload timestamp.
    member favicon : AWS::WorkSpacesWeb::ImageMetadata, "favicon", required: true

    # **Required.**
    # A map of localized text strings for different languages, allowing the
    # portal to display content in the user's preferred language.
    member localized_strings : ::Hash((AWS::WorkSpacesWeb::Locale | ::String), AWS::WorkSpacesWeb::LocalizedBrandingStrings), "localizedStrings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WorkSpacesWeb::Locale, AWS::JSON::IdentityConverter(AWS::WorkSpacesWeb::LocalizedBrandingStrings)), required: true

    # **Required.**
    # The color theme for components on the web portal.
    member color_theme : (AWS::WorkSpacesWeb::ColorTheme | ::String), "colorTheme", converter: AWS::WorkSpacesWeb::Converters::ColorTheme, required: true

    # Metadata for the wallpaper image file, including the MIME type, file
    # extension, and upload timestamp.
    member wallpaper : AWS::WorkSpacesWeb::ImageMetadata, "wallpaper"

    # The terms of service text in Markdown format that users must accept
    # before accessing the portal.
    member terms_of_service : ::String, "termsOfService"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logo="
      @logo.inspect(io)
      io << ", favicon="
      @favicon.inspect(io)
      io << ", localized_strings="
      @localized_strings.inspect(io)
      io << ", color_theme="
      @color_theme.inspect(io)
      io << ", wallpaper="
      @wallpaper.inspect(io)
      io << ", terms_of_service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input configuration for creating branding settings.
  class BrandingConfigurationCreateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The logo image for the portal. Provide either a binary image file or
    # an S3 URI pointing to the image file. Maximum 100 KB in JPEG, PNG, or
    # ICO format.
    member logo : AWS::WorkSpacesWeb::IconImageInput::Type, "logo", converter: AWS::WorkSpacesWeb::IconImageInput, required: true

    # **Required.**
    # The favicon image for the portal. Provide either a binary image file
    # or an S3 URI pointing to the image file. Maximum 100 KB in JPEG, PNG,
    # or ICO format.
    member favicon : AWS::WorkSpacesWeb::IconImageInput::Type, "favicon", converter: AWS::WorkSpacesWeb::IconImageInput, required: true

    # **Required.**
    # A map of localized text strings for different supported languages.
    # Each locale must provide the required fields `browserTabTitle` and
    # `welcomeText`.
    member localized_strings : ::Hash((AWS::WorkSpacesWeb::Locale | ::String), AWS::WorkSpacesWeb::LocalizedBrandingStrings), "localizedStrings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WorkSpacesWeb::Locale, AWS::JSON::IdentityConverter(AWS::WorkSpacesWeb::LocalizedBrandingStrings)), required: true

    # **Required.**
    # The color theme for components on the web portal. Choose `Light` if
    # you upload a dark wallpaper, or `Dark` for a light wallpaper.
    member color_theme : (AWS::WorkSpacesWeb::ColorTheme | ::String), "colorTheme", converter: AWS::WorkSpacesWeb::Converters::ColorTheme, required: true

    # The wallpaper image for the portal. Provide either a binary image file
    # or an S3 URI pointing to the image file. Maximum 5 MB in JPEG or PNG
    # format. If not provided, a default wallpaper will be used as the
    # background image.
    member wallpaper : AWS::WorkSpacesWeb::WallpaperImageInput::Type, "wallpaper", converter: AWS::WorkSpacesWeb::WallpaperImageInput

    # The terms of service text in Markdown format. Users will be presented
    # with the terms of service after successfully signing in.
    member terms_of_service : ::String, "termsOfService"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logo="
      @logo.inspect(io)
      io << ", favicon="
      @favicon.inspect(io)
      io << ", localized_strings="
      @localized_strings.inspect(io)
      io << ", color_theme="
      @color_theme.inspect(io)
      io << ", wallpaper="
      @wallpaper.inspect(io)
      io << ", terms_of_service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input configuration for updating branding settings. All fields are
  # optional when updating existing branding.
  class BrandingConfigurationUpdateInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The logo image for the portal. Provide either a binary image file or
    # an S3 URI pointing to the image file. Maximum 100 KB in JPEG, PNG, or
    # ICO format.
    member logo : AWS::WorkSpacesWeb::IconImageInput::Type, "logo", converter: AWS::WorkSpacesWeb::IconImageInput

    # The wallpaper image for the portal. Provide either a binary image file
    # or an S3 URI pointing to the image file. Maximum 5 MB in JPEG or PNG
    # format.
    member wallpaper : AWS::WorkSpacesWeb::WallpaperImageInput::Type, "wallpaper", converter: AWS::WorkSpacesWeb::WallpaperImageInput

    # The favicon image for the portal. Provide either a binary image file
    # or an S3 URI pointing to the image file. Maximum 100 KB in JPEG, PNG,
    # or ICO format.
    member favicon : AWS::WorkSpacesWeb::IconImageInput::Type, "favicon", converter: AWS::WorkSpacesWeb::IconImageInput

    # A map of localized text strings for different supported languages.
    # Each locale must provide the required fields `browserTabTitle` and
    # `welcomeText`.
    member localized_strings : ::Hash((AWS::WorkSpacesWeb::Locale | ::String), AWS::WorkSpacesWeb::LocalizedBrandingStrings), "localizedStrings", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::WorkSpacesWeb::Locale, AWS::JSON::IdentityConverter(AWS::WorkSpacesWeb::LocalizedBrandingStrings))

    # The color theme for components on the web portal. Choose `Light` if
    # you upload a dark wallpaper, or `Dark` for a light wallpaper.
    member color_theme : (AWS::WorkSpacesWeb::ColorTheme | ::String), "colorTheme", converter: AWS::WorkSpacesWeb::Converters::ColorTheme

    # The terms of service text in Markdown format. To remove existing terms
    # of service, provide an empty string.
    member terms_of_service : ::String, "termsOfService"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " logo="
      @logo.inspect(io)
      io << ", wallpaper="
      @wallpaper.inspect(io)
      io << ", favicon="
      @favicon.inspect(io)
      io << ", localized_strings="
      @localized_strings.inspect(io)
      io << ", color_theme="
      @color_theme.inspect(io)
      io << ", terms_of_service="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The browser settings resource that can be associated with a web portal.
  # Once associated with a web portal, browser settings control how the
  # browser will behave once a user starts a streaming session for the web
  # portal.
  class BrowserSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", required: true

    # A list of web portal ARNs that this browser settings is associated
    # with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # A JSON string containing Chrome Enterprise policies that will be
    # applied to all streaming sessions.
    member browser_policy : ::String, "browserPolicy"

    # The customer managed key used to encrypt sensitive information in the
    # browser settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the browser settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # The policy that specifies which URLs end users are allowed to access
    # or which URLs or domain categories they are restricted from accessing
    # for enhanced security.
    member web_content_filtering_policy : AWS::WorkSpacesWeb::WebContentFilteringPolicy, "webContentFilteringPolicy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " browser_settings_arn="
      @browser_settings_arn.inspect(io)
      io << ", associated_portal_arns="
      @associated_portal_arns.inspect(io)
      io << ", browser_policy="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", web_content_filtering_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The summary for browser settings.
  class BrowserSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::BrowserType, BrowserType,
    {Chrome, "Chrome", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::Category, Category,
    {Cults, "Cults", ""},
    {Gambling, "Gambling", ""},
    {Nudity, "Nudity", ""},
    {Pornography, "Pornography", ""},
    {SexEducation, "SexEducation", ""},
    {Tasteless, "Tasteless", ""},
    {Violence, "Violence", ""},
    {DownloadSites, "DownloadSites", ""},
    {ImageSharing, "ImageSharing", ""},
    {PeerToPeer, "PeerToPeer", ""},
    {StreamingMediaAndDownloads, "StreamingMediaAndDownloads", ""},
    {GenerativeAi, "GenerativeAI", ""},
    {CriminalActivity, "CriminalActivity", ""},
    {Hacking, "Hacking", ""},
    {HateAndIntolerance, "HateAndIntolerance", ""},
    {IllegalDrug, "IllegalDrug", ""},
    {IllegalSoftware, "IllegalSoftware", ""},
    {SchoolCheating, "SchoolCheating", ""},
    {SelfHarm, "SelfHarm", ""},
    {Weapons, "Weapons", ""},
    {Chat, "Chat", ""},
    {Games, "Games", ""},
    {InstantMessaging, "InstantMessaging", ""},
    {ProfessionalNetwork, "ProfessionalNetwork", ""},
    {SocialNetworking, "SocialNetworking", ""},
    {WebBasedEmail, "WebBasedEmail", ""},
    {ParkedDomains, "ParkedDomains", ""},
  )

  # The certificate.
  class Certificate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A hexadecimal identifier for the certificate.
    member thumbprint : ::String, "thumbprint"

    # The entity the certificate belongs to.
    member subject : ::String, "subject"

    # The entity that issued the certificate.
    member issuer : ::String, "issuer"

    # The certificate is not valid before this date.
    member not_valid_before : ::Time, "notValidBefore", converter: AWS::JSON::EpochSecondsConverter

    # The certificate is not valid after this date.
    member not_valid_after : ::Time, "notValidAfter", converter: AWS::JSON::EpochSecondsConverter

    # The body of the certificate.
    member body : ::Bytes, "body", converter: AWS::JSON::Base64Converter

    define_shape_methods
  end

  # The summary of the certificate.
  class CertificateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A hexadecimal identifier for the certificate.
    member thumbprint : ::String, "thumbprint"

    # The entity the certificate belongs to.
    member subject : ::String, "subject"

    # The entity that issued the certificate.
    member issuer : ::String, "issuer"

    # The certificate is not valid before this date.
    member not_valid_before : ::Time, "notValidBefore", converter: AWS::JSON::EpochSecondsConverter

    # The certificate is not valid after this date.
    member not_valid_after : ::Time, "notValidAfter", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::ColorTheme, ColorTheme,
    {Light, "Light", ""},
    {Dark, "Dark", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # There is a conflict.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  # Specifies a single cookie or set of cookies in an end user's browser.
  class CookieSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain of the cookie.
    member domain : ::String, "domain", required: true

    # The name of the cookie.
    member name : ::String, "name"

    # The path of the cookie.
    member path : ::String, "path"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " domain="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", path="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The configuration that specifies which cookies should be synchronized
  # from the end user's local browser to the remote browser.
  class CookieSynchronizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The list of cookie specifications that are allowed to be synchronized
    # to the remote browser.
    member allowlist : ::Array(AWS::WorkSpacesWeb::CookieSpecification), "allowlist", required: true

    # The list of cookie specifications that are blocked from being
    # synchronized to the remote browser.
    member blocklist : ::Array(AWS::WorkSpacesWeb::CookieSpecification), "blocklist"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " allowlist="
      io << "[REDACTED]"
      io << ", blocklist="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The tags to add to the browser settings resource. A tag is a key-value
    # pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # The custom managed key of the browser settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # Additional encryption context of the browser settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # A JSON string containing Chrome Enterprise policies that will be
    # applied to all streaming sessions.
    member browser_policy : ::String, "browserPolicy"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The policy that specifies which URLs end users are allowed to access
    # or which URLs or domain categories they are restricted from accessing
    # for enhanced security.
    member web_content_filtering_policy : AWS::WorkSpacesWeb::WebContentFilteringPolicy, "webContentFilteringPolicy"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", browser_policy="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", web_content_filtering_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", required: true

    define_shape_methods
  end

  class CreateDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The display name of the data protection settings.
    member display_name : ::String, "displayName"

    # The description of the data protection settings.
    member description : ::String, "description"

    # The tags to add to the data protection settings resource. A tag is a
    # key-value pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # The custom managed key of the data protection settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # Additional encryption context of the data protection settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # The inline redaction configuration of the data protection settings
    # that will be applied to all sessions.
    member inline_redaction_configuration : AWS::WorkSpacesWeb::InlineRedactionConfiguration, "inlineRedactionConfiguration"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", inline_redaction_configuration="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data protection settings resource.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", required: true

    define_shape_methods
  end

  class CreateIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The identity provider name.
    member identity_provider_name : ::String, "identityProviderName", required: true

    # **Required.**
    # The identity provider type.
    member identity_provider_type : (AWS::WorkSpacesWeb::IdentityProviderType | ::String), "identityProviderType", converter: AWS::WorkSpacesWeb::Converters::IdentityProviderType, required: true

    # **Required.**
    # The identity provider details. The following list describes the
    # provider detail keys for each identity provider type.
    #
    # - For Google and Login with Amazon: `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    #
    # For Facebook:
    #
    # - `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    # - `api_version`
    #
    # For Sign in with Apple:
    #
    # - `client_id`
    # - `team_id`
    # - `key_id`
    # - `private_key`
    # - `authorize_scopes`
    #
    # For OIDC providers:
    #
    # - `client_id`
    # - `client_secret`
    # - `attributes_request_method`
    # - `oidc_issuer`
    # - `authorize_scopes`
    # - `authorize_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `token_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `attributes_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `jwks_uri` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    #
    # For SAML providers:
    #
    # - `MetadataFile` OR `MetadataURL`
    # - `IDPSignout` (boolean) *optional*
    # - `IDPInit` (boolean) *optional*
    # - `RequestSigningAlgorithm` (string) *optional* - Only accepts
    #   `rsa-sha256`
    # - `EncryptedResponses` (boolean) *optional*
    member identity_provider_details : ::Hash(::String, ::String), "identityProviderDetails", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The tags to add to the identity provider resource. A tag is a
    # key-value pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", identity_provider_name="
      io << "[REDACTED]"
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ", identity_provider_details="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", required: true

    define_shape_methods
  end

  class CreateIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The display name of the IP access settings.
    member display_name : ::String, "displayName"

    # The description of the IP access settings.
    member description : ::String, "description"

    # The tags to add to the IP access settings resource. A tag is a
    # key-value pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # The custom managed key of the IP access settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # Additional encryption context of the IP access settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # **Required.**
    # The IP rules of the IP access settings.
    member ip_rules : ::Array(AWS::WorkSpacesWeb::IpRule), "ipRules", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", ip_rules="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IP access settings resource.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", required: true

    define_shape_methods
  end

  class CreateNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The VPC that streaming instances will connect to.
    member vpc_id : ::String, "vpcId", required: true

    # **Required.**
    # The subnets in which network interfaces are created to connect
    # streaming instances to your VPC. At least two of these subnets must be
    # in different availability zones.
    member subnet_ids : ::Array(::String), "subnetIds", required: true

    # **Required.**
    # One or more security groups used to control access from streaming
    # instances to your VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds", required: true

    # The tags to add to the network settings resource. A tag is a key-value
    # pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " vpc_id="
      @vpc_id.inspect(io)
      io << ", subnet_ids="
      @subnet_ids.inspect(io)
      io << ", security_group_ids="
      @security_group_ids.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", required: true

    define_shape_methods
  end

  class CreatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the web portal. This is not visible to users who log into
    # the web portal.
    member display_name : ::String, "displayName"

    # The tags to add to the web portal. A tag is a key-value pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # The customer managed key of the web portal.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the portal.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The type of authentication integration points used when signing into
    # the web portal. Defaults to `Standard`.
    #
    # `Standard` web portals are authenticated directly through your
    # identity provider. You need to call `CreateIdentityProvider` to
    # integrate your identity provider with your web portal. User and group
    # access to your web portal is controlled through your identity
    # provider.
    #
    # `IAM Identity Center` web portals are authenticated through IAM
    # Identity Center. Identity sources (including external identity
    # provider integration), plus user and group access to your web portal,
    # can be configured in the IAM Identity Center.
    member authentication_type : (AWS::WorkSpacesWeb::AuthenticationType | ::String), "authenticationType", converter: AWS::WorkSpacesWeb::Converters::AuthenticationType

    # The type and resources of the underlying instance.
    member instance_type : (AWS::WorkSpacesWeb::InstanceType | ::String), "instanceType", converter: AWS::WorkSpacesWeb::Converters::InstanceType

    # The maximum number of concurrent sessions for the portal.
    member max_concurrent_sessions : ::Int32, "maxConcurrentSessions"

    # The custom domain of the web portal that users access in order to
    # start streaming sessions.
    member portal_custom_domain : ::String, "portalCustomDomain"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " display_name="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", max_concurrent_sessions="
      @max_concurrent_sessions.inspect(io)
      io << ", portal_custom_domain="
      @portal_custom_domain.inspect(io)
      io << ">"
    end
  end

  class CreatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # **Required.**
    # The endpoint URL of the web portal that users access in order to start
    # streaming sessions.
    member portal_endpoint : ::String, "portalEndpoint", required: true

    define_shape_methods
  end

  class CreateSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The filter that specifies the events to monitor.
    member event_filter : AWS::WorkSpacesWeb::EventFilter::Type, "eventFilter", converter: AWS::WorkSpacesWeb::EventFilter, required: true

    # **Required.**
    # The configuration that specifies where logs are delivered.
    member log_configuration : AWS::WorkSpacesWeb::LogConfiguration, "logConfiguration", required: true

    # The human-readable display name for the session logger resource.
    member display_name : ::String, "displayName"

    # The custom managed key of the session logger.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the session logger.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # The tags to add to the session logger.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    # If you do not specify a client token, one is automatically generated
    # by the AWS SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " event_filter="
      @event_filter.inspect(io)
      io << ", log_configuration="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the session logger.
    member session_logger_arn : ::String, "sessionLoggerArn", required: true

    define_shape_methods
  end

  class CreateTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # A list of CA certificates to be added to the trust store.
    member certificate_list : ::Array(::Bytes), "certificateList", converter: ::JSON::ArrayConverter(AWS::JSON::Base64Converter), required: true

    # The tags to add to the trust store. A tag is a key-value pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " certificate_list="
      @certificate_list.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    define_shape_methods
  end

  class CreateUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the Kinesis stream.
    member kinesis_stream_arn : ::String, "kinesisStreamArn", required: true

    # The tags to add to the user settings resource. A tag is a key-value
    # pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kinesis_stream_arn="
      @kinesis_stream_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class CreateUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", required: true

    define_shape_methods
  end

  class CreateUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether the user can copy text from the streaming session to
    # the local device.
    member copy_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "copyAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType, required: true

    # **Required.**
    # Specifies whether the user can paste text from the local device to the
    # streaming session.
    member paste_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "pasteAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType, required: true

    # **Required.**
    # Specifies whether the user can download files from the streaming
    # session to the local device.
    member download_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "downloadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType, required: true

    # **Required.**
    # Specifies whether the user can upload files from the local device to
    # the streaming session.
    member upload_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "uploadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType, required: true

    # **Required.**
    # Specifies whether the user can print to the local device.
    member print_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "printAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType, required: true

    # The tags to add to the user settings resource. A tag is a key-value
    # pair.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    # The amount of time that a streaming session remains active after users
    # disconnect.
    member disconnect_timeout_in_minutes : ::Int32, "disconnectTimeoutInMinutes"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the disconnect timeout
    # interval begins.
    member idle_disconnect_timeout_in_minutes : ::Int32, "idleDisconnectTimeoutInMinutes"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The configuration that specifies which cookies should be synchronized
    # from the end user's local browser to the remote browser.
    member cookie_synchronization_configuration : AWS::WorkSpacesWeb::CookieSynchronizationConfiguration, "cookieSynchronizationConfiguration"

    # The customer managed key used to encrypt sensitive information in the
    # user settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the user settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # Specifies whether the user can use deep links that open automatically
    # when connecting to a session.
    member deep_link_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "deepLinkAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The configuration of the toolbar. This allows administrators to select
    # the toolbar type and visual mode, set maximum display resolution for
    # sessions, and choose which items are visible to end users during their
    # sessions. If administrators do not modify these settings, end users
    # retain control over their toolbar preferences.
    member toolbar_configuration : AWS::WorkSpacesWeb::ToolbarConfiguration, "toolbarConfiguration"

    # The branding configuration input that customizes the appearance of the
    # web portal for end users. This includes a custom logo, favicon,
    # localized strings, color theme, and optionally a wallpaper and terms
    # of service.
    member branding_configuration_input : AWS::WorkSpacesWeb::BrandingConfigurationCreateInput, "brandingConfigurationInput"

    # Specifies whether the user can use WebAuthn redirection for
    # passwordless login to websites within the streaming session.
    member web_authn_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "webAuthnAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " copy_allowed="
      @copy_allowed.inspect(io)
      io << ", paste_allowed="
      @paste_allowed.inspect(io)
      io << ", download_allowed="
      @download_allowed.inspect(io)
      io << ", upload_allowed="
      @upload_allowed.inspect(io)
      io << ", print_allowed="
      @print_allowed.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", disconnect_timeout_in_minutes="
      @disconnect_timeout_in_minutes.inspect(io)
      io << ", idle_disconnect_timeout_in_minutes="
      @idle_disconnect_timeout_in_minutes.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", cookie_synchronization_configuration="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", deep_link_allowed="
      @deep_link_allowed.inspect(io)
      io << ", toolbar_configuration="
      @toolbar_configuration.inspect(io)
      io << ", branding_configuration_input="
      io << "[REDACTED]"
      io << ", web_authn_allowed="
      @web_authn_allowed.inspect(io)
      io << ">"
    end
  end

  class CreateUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", required: true

    define_shape_methods
  end

  # The pattern configuration for redacting custom data types in session.
  class CustomPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The pattern name for the custom pattern.
    member pattern_name : ::String, "patternName", required: true

    # **Required.**
    # The pattern regex for the customer pattern. The format must follow
    # JavaScript regex format. The pattern must be enclosed between slashes,
    # and can have flags behind the second slash. For example:
    # “/ab+c/gi”.
    member pattern_regex : ::String, "patternRegex", required: true

    # The pattern description for the customer pattern.
    member pattern_description : ::String, "patternDescription"

    # The keyword regex for the customer pattern. After there is a match to
    # the pattern regex, the keyword regex is used to search within the
    # proximity of the match. If there is a keyword match, then the match is
    # confirmed. If no keyword regex is provided, the pattern regex match
    # will automatically be confirmed. The format must follow JavaScript
    # regex format. The pattern must be enclosed between slashes, and can
    # have flags behind the second slash. For example, “/ab+c/gi”
    member keyword_regex : ::String, "keywordRegex"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " pattern_name="
      io << "[REDACTED]"
      io << ", pattern_regex="
      io << "[REDACTED]"
      io << ", pattern_description="
      io << "[REDACTED]"
      io << ", keyword_regex="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The data protection settings resource that can be associated with a web
  # portal.
  class DataProtectionSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data protection settings resource.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", required: true

    # The inline redaction configuration for the data protection settings.
    member inline_redaction_configuration : AWS::WorkSpacesWeb::InlineRedactionConfiguration, "inlineRedactionConfiguration"

    # A list of web portal ARNs that this data protection settings resource
    # is associated with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # The display name of the data protection settings.
    member display_name : ::String, "displayName"

    # The description of the data protection settings.
    member description : ::String, "description"

    # The creation date timestamp of the data protection settings.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The customer managed key used to encrypt sensitive information in the
    # data protection settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the data protection settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings_arn="
      @data_protection_settings_arn.inspect(io)
      io << ", inline_redaction_configuration="
      io << "[REDACTED]"
      io << ", associated_portal_arns="
      @associated_portal_arns.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ">"
    end
  end

  # The summary of the data protection settings.
  class DataProtectionSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", required: true

    # The display name of the data protection settings.
    member display_name : ::String, "displayName"

    # The description of the data protection settings.
    member description : ::String, "description"

    # The creation date timestamp of the data protection settings.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings_arn="
      @data_protection_settings_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  class DeleteBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "browserSettingsArn"}

    define_shape_methods
  end

  class DeleteBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "dataProtectionSettingsArn"}

    define_shape_methods
  end

  class DeleteDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", ignore_serialize: true, required: true, http: {location: :label, wire: "identityProviderArn"}

    define_shape_methods
  end

  class DeleteIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ipAccessSettingsArn"}

    define_shape_methods
  end

  class DeleteIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "networkSettingsArn"}

    define_shape_methods
  end

  class DeleteNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeletePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DeletePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the session logger.
    member session_logger_arn : ::String, "sessionLoggerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionLoggerArn"}

    define_shape_methods
  end

  class DeleteSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trustStoreArn"}

    define_shape_methods
  end

  class DeleteTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userAccessLoggingSettingsArn"}

    define_shape_methods
  end

  class DeleteUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userSettingsArn"}

    define_shape_methods
  end

  class DeleteUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the portal to disassociate from the a session logger.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class DisassociateUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::EnabledType, EnabledType,
    {Disabled, "Disabled", ""},
    {Enabled, "Enabled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::Event, Event,
    {WebsiteInteract, "WebsiteInteract", ""},
    {FileDownloadFromSecureBrowserToRemoteDisk, "FileDownloadFromSecureBrowserToRemoteDisk", ""},
    {FileTransferFromRemoteToLocalDisk, "FileTransferFromRemoteToLocalDisk", ""},
    {FileTransferFromLocalToRemoteDisk, "FileTransferFromLocalToRemoteDisk", ""},
    {FileUploadFromRemoteDiskToSecureBrowser, "FileUploadFromRemoteDiskToSecureBrowser", ""},
    {ContentPasteToWebsite, "ContentPasteToWebsite", ""},
    {ContentTransferFromLocalToRemoteClipboard, "ContentTransferFromLocalToRemoteClipboard", ""},
    {ContentCopyFromWebsite, "ContentCopyFromWebsite", ""},
    {UrlLoad, "UrlLoad", ""},
    {TabOpen, "TabOpen", ""},
    {TabClose, "TabClose", ""},
    {PrintJobSubmit, "PrintJobSubmit", ""},
    {SessionConnect, "SessionConnect", ""},
    {SessionStart, "SessionStart", ""},
    {SessionDisconnect, "SessionDisconnect", ""},
    {SessionEnd, "SessionEnd", ""},
    {UrlBlockByContentFilter, "UrlBlockByContentFilter", ""},
  )

  # The filter that specifies the events to monitor.
  module EventFilter
    module Readers
      define_variant_readers(
        {as_include_v, Variants::Include, ::Array((AWS::WorkSpacesWeb::Event | ::String))},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The filter that monitors all of the available events, including any
      # new events emitted in the future.
      class All
        getter value : ::Nil

        def initialize(@value : ::Nil)
        end

        def self.new(pull : ::JSON::PullParser)
          pull.read_begin_object
          pull.read_end_object
          new(nil)
        end

        def to_json(json : ::JSON::Builder)
          json.object { }
        end
      end

      # The filter that monitors only the listed set of events. New events are
      # not auto-monitored.
      class Include
        getter value : ::Array((AWS::WorkSpacesWeb::Event | ::String))

        def initialize(@value : ::Array((AWS::WorkSpacesWeb::Event | ::String)))
        end

        include Readers
        override_variant_reader(as_include_v, ::Array((AWS::WorkSpacesWeb::Event | ::String)))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of (AWS::WorkSpacesWeb::Event | ::String)
          pull.read_array { arr << AWS::WorkSpacesWeb::Converters::Event.from_json(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          ::JSON::ArrayConverter(AWS::WorkSpacesWeb::Converters::Event).to_json(value, json)
        end
      end
    end

    alias Type = Variants::All | Variants::Include | Unknown

    define_variant_factories(
      {all, All, ::Nil},
      {include_v, Include, ::Array((AWS::WorkSpacesWeb::Event | ::String))},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "all"     then Variants::All.new(pull)
                 when "include" then Variants::Include.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EventFilter",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EventFilter",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::All     then "all"
              in Variants::Include then "include"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("WorkSpacesWeb::EventFilter::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::WorkSpacesWeb::EventFilter.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::WorkSpacesWeb::EventFilter.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::WorkSpacesWeb::EventFilter.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::WorkSpacesWeb::EventFilter.to_json(__v, json) } }
        end
      end
    end
  end

  class ExpireSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the web portal for the session.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # **Required.**
    # The ID of the session to expire.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class ExpireSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::FolderStructure, FolderStructure,
    {Flat, "Flat", ""},
    {NestedByDate, "NestedByDate", ""},
  )

  class GetBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "browserSettingsArn"}

    define_shape_methods
  end

  class GetBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The browser settings.
    member browser_settings : AWS::WorkSpacesWeb::BrowserSettings, "browserSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " browser_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "dataProtectionSettingsArn"}

    define_shape_methods
  end

  class GetDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data protection settings.
    member data_protection_settings : AWS::WorkSpacesWeb::DataProtectionSettings, "dataProtectionSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", ignore_serialize: true, required: true, http: {location: :label, wire: "identityProviderArn"}

    define_shape_methods
  end

  class GetIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identity provider.
    member identity_provider : AWS::WorkSpacesWeb::IdentityProvider, "identityProvider"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ipAccessSettingsArn"}

    define_shape_methods
  end

  class GetIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP access settings.
    member ip_access_settings : AWS::WorkSpacesWeb::IpAccessSettings, "ipAccessSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "networkSettingsArn"}

    define_shape_methods
  end

  class GetNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network settings.
    member network_settings : AWS::WorkSpacesWeb::NetworkSettings, "networkSettings"

    define_shape_methods
  end

  class GetPortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class GetPortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The web portal.
    member portal : AWS::WorkSpacesWeb::Portal, "portal"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPortalServiceProviderMetadataRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class GetPortalServiceProviderMetadataResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # The service provider SAML metadata.
    member service_provider_saml_metadata : ::String, "serviceProviderSamlMetadata"

    define_shape_methods
  end

  class GetSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the session logger.
    member session_logger_arn : ::String, "sessionLoggerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionLoggerArn"}

    define_shape_methods
  end

  class GetSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session logger details.
    member session_logger : AWS::WorkSpacesWeb::SessionLogger, "sessionLogger"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_logger="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the web portal for the session.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # **Required.**
    # The ID of the session.
    member session_id : ::String, "sessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionId"}

    define_shape_methods
  end

  class GetSessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The sessions in a list.
    member session : AWS::WorkSpacesWeb::Session, "session"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetTrustStoreCertificateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the trust store certificate.
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trustStoreArn"}

    # **Required.**
    # The thumbprint of the trust store certificate.
    member thumbprint : ::String, "thumbprint", ignore_serialize: true, required: true, http: {location: :query, wire: "thumbprint"}

    define_shape_methods
  end

  class GetTrustStoreCertificateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the trust store certificate.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    # The certificate of the trust store certificate.
    member certificate : AWS::WorkSpacesWeb::Certificate, "certificate"

    define_shape_methods
  end

  class GetTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trustStoreArn"}

    define_shape_methods
  end

  class GetTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trust store.
    member trust_store : AWS::WorkSpacesWeb::TrustStore, "trustStore"

    define_shape_methods
  end

  class GetUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userAccessLoggingSettingsArn"}

    define_shape_methods
  end

  class GetUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user access logging settings.
    member user_access_logging_settings : AWS::WorkSpacesWeb::UserAccessLoggingSettings, "userAccessLoggingSettings"

    define_shape_methods
  end

  class GetUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userSettingsArn"}

    define_shape_methods
  end

  class GetUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user settings.
    member user_settings : AWS::WorkSpacesWeb::UserSettings, "userSettings"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The input for an icon image (logo or favicon). Provide either a binary
  # image file or an S3 URI pointing to the image file. Maximum 100 KB in
  # JPEG, PNG, or ICO format.
  module IconImageInput
    module Readers
      define_variant_readers(
        {as_blob, Variants::Blob, ::Bytes},
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The image provided as a binary image file.
      class Blob
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The S3 URI pointing to the image file. The URI must use the format
      # `s3://bucket-name/key-name`. You must have read access to the S3
      # object.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Blob | Variants::S3Uri | Unknown

    define_variant_factories(
      {blob, Blob, ::Bytes},
      {s3_uri, S3Uri, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "blob"  then Variants::Blob.new(pull)
                 when "s3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "IconImageInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "IconImageInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Blob  then "blob"
              in Variants::S3Uri then "s3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("WorkSpacesWeb::IconImageInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::WorkSpacesWeb::IconImageInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::WorkSpacesWeb::IconImageInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::WorkSpacesWeb::IconImageInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::WorkSpacesWeb::IconImageInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The identity provider.
  class IdentityProvider
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", required: true

    # The identity provider name.
    member identity_provider_name : ::String, "identityProviderName"

    # The identity provider type.
    member identity_provider_type : (AWS::WorkSpacesWeb::IdentityProviderType | ::String), "identityProviderType", converter: AWS::WorkSpacesWeb::Converters::IdentityProviderType

    # The identity provider details. The following list describes the
    # provider detail keys for each identity provider type.
    #
    # - For Google and Login with Amazon: `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    #
    # For Facebook:
    #
    # - `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    # - `api_version`
    #
    # For Sign in with Apple:
    #
    # - `client_id`
    # - `team_id`
    # - `key_id`
    # - `private_key`
    # - `authorize_scopes`
    #
    # For OIDC providers:
    #
    # - `client_id`
    # - `client_secret`
    # - `attributes_request_method`
    # - `oidc_issuer`
    # - `authorize_scopes`
    # - `authorize_url` *if not available from discovery URL specified by
    #   oidc_issuer key*
    # - `token_url` *if not available from discovery URL specified by
    #   oidc_issuer key*
    # - `attributes_url` *if not available from discovery URL specified by
    #   oidc_issuer key*
    # - `jwks_uri` *if not available from discovery URL specified by
    #   oidc_issuer key*
    #
    # For SAML providers:
    #
    # - `MetadataFile` OR `MetadataURL`
    # - `IDPSignout` (boolean) *optional*
    # - `IDPInit` (boolean) *optional*
    # - `RequestSigningAlgorithm` (string) *optional* - Only accepts
    #   `rsa-sha256`
    # - `EncryptedResponses` (boolean) *optional*
    member identity_provider_details : ::Hash(::String, ::String), "identityProviderDetails"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider_arn="
      @identity_provider_arn.inspect(io)
      io << ", identity_provider_name="
      io << "[REDACTED]"
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ", identity_provider_details="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The summary of the identity provider.
  class IdentityProviderSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", required: true

    # The identity provider name.
    member identity_provider_name : ::String, "identityProviderName"

    # The identity provider type.
    member identity_provider_type : (AWS::WorkSpacesWeb::IdentityProviderType | ::String), "identityProviderType", converter: AWS::WorkSpacesWeb::Converters::IdentityProviderType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider_arn="
      @identity_provider_arn.inspect(io)
      io << ", identity_provider_name="
      io << "[REDACTED]"
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::IdentityProviderType, IdentityProviderType,
    {Saml, "SAML", ""},
    {Facebook, "Facebook", ""},
    {Google, "Google", ""},
    {LoginWithAmazon, "LoginWithAmazon", ""},
    {SignInWithApple, "SignInWithApple", ""},
    {Oidc, "OIDC", ""},
  )

  # Metadata information about an uploaded image file.
  class ImageMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The MIME type of the image.
    member mime_type : (AWS::WorkSpacesWeb::MimeType | ::String), "mimeType", converter: AWS::WorkSpacesWeb::Converters::MimeType, required: true

    # **Required.**
    # The file extension of the image.
    member file_extension : ::String, "fileExtension", required: true

    # **Required.**
    # The timestamp when the image was last uploaded.
    member last_upload_timestamp : ::Time, "lastUploadTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The configuration for in-session inline redaction.
  class InlineRedactionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The inline redaction patterns to be enabled for the inline redaction
    # configuration.
    member inline_redaction_patterns : ::Array(AWS::WorkSpacesWeb::InlineRedactionPattern), "inlineRedactionPatterns", required: true

    # The global enforced URL configuration for the inline redaction
    # configuration. This is applied to patterns that do not have a
    # pattern-level enforced URL list.
    member global_enforced_urls : ::Array(::String), "globalEnforcedUrls"

    # The global exempt URL configuration for the inline redaction
    # configuration. This is applied to patterns that do not have a
    # pattern-level exempt URL list.
    member global_exempt_urls : ::Array(::String), "globalExemptUrls"

    # The global confidence level for the inline redaction configuration.
    # This indicates the certainty of data type matches in the redaction
    # process. Confidence level 3 means high confidence, and requires a
    # formatted text pattern match in order for content to be redacted.
    # Confidence level 2 means medium confidence, and redaction considers
    # both formatted and unformatted text, and adds keyword associate to the
    # logic. Confidence level 1 means low confidence, and redaction is
    # enforced for both formatted pattern + unformatted pattern without
    # keyword. This is applied to patterns that do not have a pattern-level
    # confidence level. Defaults to confidence level 2.
    member global_confidence_level : ::Int32, "globalConfidenceLevel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inline_redaction_patterns="
      io << "[REDACTED]"
      io << ", global_enforced_urls="
      io << "[REDACTED]"
      io << ", global_exempt_urls="
      io << "[REDACTED]"
      io << ", global_confidence_level="
      @global_confidence_level.inspect(io)
      io << ">"
    end
  end

  # The set of patterns that determine the data types redacted in session.
  class InlineRedactionPattern
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The redaction placeholder that will replace the redacted text in
    # session for the inline redaction pattern.
    member redaction_place_holder : AWS::WorkSpacesWeb::RedactionPlaceHolder, "redactionPlaceHolder", required: true

    # The built-in pattern from the list of preconfigured patterns. Either a
    # customPattern or builtInPatternId is required.
    member built_in_pattern_id : ::String, "builtInPatternId"

    # >The configuration for a custom pattern. Either a customPattern or
    # builtInPatternId is required.
    member custom_pattern : AWS::WorkSpacesWeb::CustomPattern, "customPattern"

    # The enforced URL configuration for the inline redaction pattern. This
    # will override the global enforced URL configuration.
    member enforced_urls : ::Array(::String), "enforcedUrls"

    # The exempt URL configuration for the inline redaction pattern. This
    # will override the global exempt URL configuration for the inline
    # redaction pattern.
    member exempt_urls : ::Array(::String), "exemptUrls"

    # The confidence level for inline redaction pattern. This indicates the
    # certainty of data type matches in the redaction process. Confidence
    # level 3 means high confidence, and requires a formatted text pattern
    # match in order for content to be redacted. Confidence level 2 means
    # medium confidence, and redaction considers both formatted and
    # unformatted text, and adds keyword associate to the logic. Confidence
    # level 1 means low confidence, and redaction is enforced for both
    # formatted pattern + unformatted pattern without keyword. This
    # overrides the global confidence level.
    member confidence_level : ::Int32, "confidenceLevel"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " redaction_place_holder="
      io << "[REDACTED]"
      io << ", built_in_pattern_id="
      io << "[REDACTED]"
      io << ", custom_pattern="
      io << "[REDACTED]"
      io << ", enforced_urls="
      io << "[REDACTED]"
      io << ", exempt_urls="
      io << "[REDACTED]"
      io << ", confidence_level="
      @confidence_level.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::InstanceType, InstanceType,
    {StandardRegular, "standard.regular", ""},
    {StandardLarge, "standard.large", ""},
    {StandardXlarge, "standard.xlarge", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # There is an internal server error.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message", http: true
  end

  # The IP access settings resource that can be associated with a web
  # portal.
  class IpAccessSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the IP access settings resource.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", required: true

    # A list of web portal ARNs that this IP access settings resource is
    # associated with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # The IP rules of the IP access settings.
    member ip_rules : ::Array(AWS::WorkSpacesWeb::IpRule), "ipRules"

    # The display name of the IP access settings.
    member display_name : ::String, "displayName"

    # The description of the IP access settings.
    member description : ::String, "description"

    # The creation date timestamp of the IP access settings.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The customer managed key used to encrypt sensitive information in the
    # IP access settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the IP access settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings_arn="
      @ip_access_settings_arn.inspect(io)
      io << ", associated_portal_arns="
      @associated_portal_arns.inspect(io)
      io << ", ip_rules="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ">"
    end
  end

  # The summary of IP access settings.
  class IpAccessSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", required: true

    # The display name of the IP access settings.
    member display_name : ::String, "displayName"

    # The description of the IP access settings.
    member description : ::String, "description"

    # The creation date timestamp of the IP access settings.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings_arn="
      @ip_access_settings_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  # The IP rules of the IP access settings.
  class IpRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The IP range of the IP rule.
    member ip_range : ::String, "ipRange", required: true

    # The description of the IP rule.
    member description : ::String, "description"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_range="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The browser settings.
    member browser_settings : ::Array(AWS::WorkSpacesWeb::BrowserSettingsSummary), "browserSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The data protection settings.
    member data_protection_settings : ::Array(AWS::WorkSpacesWeb::DataProtectionSettingsSummary), "dataProtectionSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListIdentityProvidersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    define_shape_methods
  end

  class ListIdentityProvidersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    # The identity providers.
    member identity_providers : ::Array(AWS::WorkSpacesWeb::IdentityProviderSummary), "identityProviders"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_token="
      @next_token.inspect(io)
      io << ", identity_providers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The IP access settings.
    member ip_access_settings : ::Array(AWS::WorkSpacesWeb::IpAccessSettingsSummary), "ipAccessSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The network settings.
    member network_settings : ::Array(AWS::WorkSpacesWeb::NetworkSettingsSummary), "networkSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListPortalsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListPortalsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The portals in the list.
    member portals : ::Array(AWS::WorkSpacesWeb::PortalSummary), "portals"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portals="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSessionLoggersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListSessionLoggersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of session loggers, including summaries of their details.
    member session_loggers : ::Array(AWS::WorkSpacesWeb::SessionLoggerSummary), "sessionLoggers"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_loggers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the web portal for the sessions.
    member portal_id : ::String, "portalId", ignore_serialize: true, required: true, http: {location: :label, wire: "portalId"}

    # The username of the session.
    member username : ::String, "username", ignore_serialize: true, http: {location: :query, wire: "username"}

    # The ID of the session.
    member session_id : ::String, "sessionId", ignore_serialize: true, http: {location: :query, wire: "sessionId"}

    # The method in which the returned sessions should be sorted.
    member sort_by : (AWS::WorkSpacesWeb::SessionSortBy | ::String), "sortBy", converter: AWS::WorkSpacesWeb::Converters::SessionSortBy, ignore_serialize: true, http: {location: :query, wire: "sortBy"}

    # The status of the session.
    member status : (AWS::WorkSpacesWeb::SessionStatus | ::String), "status", converter: AWS::WorkSpacesWeb::Converters::SessionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_id="
      @portal_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", session_id="
      @session_id.inspect(io)
      io << ", sort_by="
      @sort_by.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sessions in a list.
    member sessions : ::Array(AWS::WorkSpacesWeb::SessionSummary), "sessions", required: true

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags of the resource.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTrustStoreCertificatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the trust store
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trustStoreArn"}

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTrustStoreCertificatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    # The certificate list.
    member certificate_list : ::Array(AWS::WorkSpacesWeb::CertificateSummary), "certificateList"

    # The pagination token used to retrieve the next page of results for
    # this operation.>
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTrustStoresRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListTrustStoresResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The trust stores.
    member trust_stores : ::Array(AWS::WorkSpacesWeb::TrustStoreSummary), "trustStores"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user access logging settings.
    member user_access_logging_settings : ::Array(AWS::WorkSpacesWeb::UserAccessLoggingSettingsSummary), "userAccessLoggingSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to be included in the next page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The user settings.
    member user_settings : ::Array(AWS::WorkSpacesWeb::UserSettingsSummary), "userSettings"

    # The pagination token used to retrieve the next page of results for
    # this operation.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::Locale, Locale,
    {De, "de-DE", ""},
    {En, "en-US", ""},
    {Es, "es-ES", ""},
    {Fr, "fr-FR", ""},
    {Id, "id-ID", ""},
    {It, "it-IT", ""},
    {Jp, "ja-JP", ""},
    {Kr, "ko-KR", ""},
    {Br, "pt-BR", ""},
    {Cn, "zh-CN", ""},
    {Tw, "zh-TW", ""},
  )

  # Localized text strings for a specific language that customize the web
  # portal.
  class LocalizedBrandingStrings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The text displayed in the browser tab title.
    member browser_tab_title : ::String, "browserTabTitle", required: true

    # **Required.**
    # The welcome text displayed on the sign-in page.
    member welcome_text : ::String, "welcomeText", required: true

    # The title text for the login section. This field is optional and
    # defaults to "Sign In".
    member login_title : ::String, "loginTitle"

    # The description text for the login section. This field is optional and
    # defaults to "Sign in to your session".
    member login_description : ::String, "loginDescription"

    # The text displayed on the login button. This field is optional and
    # defaults to "Sign In".
    member login_button_text : ::String, "loginButtonText"

    # A contact link URL. The URL must start with `https://` or `mailto:`.
    # If not provided, the contact button will be hidden from the web portal
    # screen.
    member contact_link : ::String, "contactLink"

    # The text displayed on the contact button. This field is optional and
    # defaults to "Contact us".
    member contact_button_text : ::String, "contactButtonText"

    # The text displayed during session loading. This field is optional and
    # defaults to "Loading your session".
    member loading_text : ::String, "loadingText"

    define_shape_methods
  end

  # The configuration of the log.
  class LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The configuration for delivering the logs to S3.
    member s3 : AWS::WorkSpacesWeb::S3LogConfiguration, "s3"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " s3="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::LogFileFormat, LogFileFormat,
    {JsonLines, "JSONLines", ""},
    {Json, "Json", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::MaxDisplayResolution, MaxDisplayResolution,
    {ResolutionDci4K, "size4096X2160", ""},
    {ResolutionUhd4K, "size3840X2160", ""},
    {Resolution1440PUltraWide, "size3440X1440", ""},
    {Resolution1440P, "size2560X1440", ""},
    {Resolution1080P, "size1920X1080", ""},
    {Resolution720P, "size1280X720", ""},
    {Resolution768P, "size1024X768", ""},
    {Resolution600P, "size800X600", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::MimeType, MimeType,
    {Png, "image/png", ""},
    {Jpeg, "image/jpeg", ""},
    {Ico, "image/x-icon", ""},
  )

  # A network settings resource that can be associated with a web portal.
  # Once associated with a web portal, network settings define how streaming
  # instances will connect with your specified VPC.
  class NetworkSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", required: true

    # A list of web portal ARNs that this network settings is associated
    # with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # The VPC that streaming instances will connect to.
    member vpc_id : ::String, "vpcId"

    # The subnets in which network interfaces are created to connect
    # streaming instances to your VPC. At least two of these subnets must be
    # in different availability zones.
    member subnet_ids : ::Array(::String), "subnetIds"

    # One or more security groups used to control access from streaming
    # instances to your VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    define_shape_methods
  end

  # The summary of network settings.
  class NetworkSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", required: true

    # The VPC ID of the network settings.
    member vpc_id : ::String, "vpcId"

    define_shape_methods
  end

  # The web portal.
  class Portal
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # The renderer that is used in streaming sessions.
    member renderer_type : (AWS::WorkSpacesWeb::RendererType | ::String), "rendererType", converter: AWS::WorkSpacesWeb::Converters::RendererType

    # The browser that users see when using a streaming session.
    member browser_type : (AWS::WorkSpacesWeb::BrowserType | ::String), "browserType", converter: AWS::WorkSpacesWeb::Converters::BrowserType

    # The status of the web portal.
    member portal_status : (AWS::WorkSpacesWeb::PortalStatus | ::String), "portalStatus", converter: AWS::WorkSpacesWeb::Converters::PortalStatus

    # The endpoint URL of the web portal that users access in order to start
    # streaming sessions.
    member portal_endpoint : ::String, "portalEndpoint"

    # The name of the web portal.
    member display_name : ::String, "displayName"

    # The creation date of the web portal.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the browser settings that is associated with this web
    # portal.
    member browser_settings_arn : ::String, "browserSettingsArn"

    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn"

    # The ARN of the user settings that is associated with the web portal.
    member user_settings_arn : ::String, "userSettingsArn"

    # The ARN of the network settings that is associated with the web
    # portal.
    member network_settings_arn : ::String, "networkSettingsArn"

    # The ARN of the session logger that is assocaited with the portal.
    member session_logger_arn : ::String, "sessionLoggerArn"

    # The ARN of the trust store that is associated with the web portal.
    member trust_store_arn : ::String, "trustStoreArn"

    # A message that explains why the web portal is in its current status.
    member status_reason : ::String, "statusReason"

    # The ARN of the user access logging settings that is associated with
    # the web portal.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn"

    # The type of authentication integration points used when signing into
    # the web portal. Defaults to `Standard`.
    #
    # `Standard` web portals are authenticated directly through your
    # identity provider. You need to call `CreateIdentityProvider` to
    # integrate your identity provider with your web portal. User and group
    # access to your web portal is controlled through your identity
    # provider.
    #
    # `IAM Identity Center` web portals are authenticated through IAM
    # Identity Center. Identity sources (including external identity
    # provider integration), plus user and group access to your web portal,
    # can be configured in the IAM Identity Center.
    member authentication_type : (AWS::WorkSpacesWeb::AuthenticationType | ::String), "authenticationType", converter: AWS::WorkSpacesWeb::Converters::AuthenticationType

    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn"

    # The customer managed key used to encrypt sensitive information in the
    # portal.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the portal.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # The type and resources of the underlying instance.
    member instance_type : (AWS::WorkSpacesWeb::InstanceType | ::String), "instanceType", converter: AWS::WorkSpacesWeb::Converters::InstanceType

    # The maximum number of concurrent sessions for the portal.
    member max_concurrent_sessions : ::Int32, "maxConcurrentSessions"

    # The custom domain of the web portal that users access in order to
    # start streaming sessions.
    member portal_custom_domain : ::String, "portalCustomDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", renderer_type="
      @renderer_type.inspect(io)
      io << ", browser_type="
      @browser_type.inspect(io)
      io << ", portal_status="
      @portal_status.inspect(io)
      io << ", portal_endpoint="
      @portal_endpoint.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", browser_settings_arn="
      @browser_settings_arn.inspect(io)
      io << ", data_protection_settings_arn="
      @data_protection_settings_arn.inspect(io)
      io << ", user_settings_arn="
      @user_settings_arn.inspect(io)
      io << ", network_settings_arn="
      @network_settings_arn.inspect(io)
      io << ", session_logger_arn="
      @session_logger_arn.inspect(io)
      io << ", trust_store_arn="
      @trust_store_arn.inspect(io)
      io << ", status_reason="
      @status_reason.inspect(io)
      io << ", user_access_logging_settings_arn="
      @user_access_logging_settings_arn.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", ip_access_settings_arn="
      @ip_access_settings_arn.inspect(io)
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", max_concurrent_sessions="
      @max_concurrent_sessions.inspect(io)
      io << ", portal_custom_domain="
      @portal_custom_domain.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::PortalStatus, PortalStatus,
    {Incomplete, "Incomplete", ""},
    {Pending, "Pending", ""},
    {Active, "Active", ""},
  )

  # The summary of the portal.
  class PortalSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", required: true

    # The renderer that is used in streaming sessions.
    member renderer_type : (AWS::WorkSpacesWeb::RendererType | ::String), "rendererType", converter: AWS::WorkSpacesWeb::Converters::RendererType

    # The browser type of the web portal.
    member browser_type : (AWS::WorkSpacesWeb::BrowserType | ::String), "browserType", converter: AWS::WorkSpacesWeb::Converters::BrowserType

    # The status of the web portal.
    member portal_status : (AWS::WorkSpacesWeb::PortalStatus | ::String), "portalStatus", converter: AWS::WorkSpacesWeb::Converters::PortalStatus

    # The endpoint URL of the web portal that users access in order to start
    # streaming sessions.
    member portal_endpoint : ::String, "portalEndpoint"

    # The name of the web portal.
    member display_name : ::String, "displayName"

    # The creation date of the web portal.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    # The ARN of the browser settings that is associated with the web
    # portal.
    member browser_settings_arn : ::String, "browserSettingsArn"

    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn"

    # The ARN of the user settings that is associated with the web portal.
    member user_settings_arn : ::String, "userSettingsArn"

    # The ARN of the network settings that is associated with the web
    # portal.
    member network_settings_arn : ::String, "networkSettingsArn"

    # The ARN of the session logger that is assocaited with the portal.
    member session_logger_arn : ::String, "sessionLoggerArn"

    # The ARN of the trust that is associated with this web portal.
    member trust_store_arn : ::String, "trustStoreArn"

    # The ARN of the user access logging settings that is associated with
    # the web portal.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn"

    # The type of authentication integration points used when signing into
    # the web portal. Defaults to `Standard`.
    #
    # `Standard` web portals are authenticated directly through your
    # identity provider. You need to call `CreateIdentityProvider` to
    # integrate your identity provider with your web portal. User and group
    # access to your web portal is controlled through your identity
    # provider.
    #
    # `IAM Identity Center` web portals are authenticated through IAM
    # Identity Center. Identity sources (including external identity
    # provider integration), plus user and group access to your web portal,
    # can be configured in the IAM Identity Center.
    member authentication_type : (AWS::WorkSpacesWeb::AuthenticationType | ::String), "authenticationType", converter: AWS::WorkSpacesWeb::Converters::AuthenticationType

    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn"

    # The type and resources of the underlying instance.
    member instance_type : (AWS::WorkSpacesWeb::InstanceType | ::String), "instanceType", converter: AWS::WorkSpacesWeb::Converters::InstanceType

    # The maximum number of concurrent sessions for the portal.
    member max_concurrent_sessions : ::Int32, "maxConcurrentSessions"

    # The custom domain of the web portal that users access in order to
    # start streaming sessions.
    member portal_custom_domain : ::String, "portalCustomDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", renderer_type="
      @renderer_type.inspect(io)
      io << ", browser_type="
      @browser_type.inspect(io)
      io << ", portal_status="
      @portal_status.inspect(io)
      io << ", portal_endpoint="
      @portal_endpoint.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ", browser_settings_arn="
      @browser_settings_arn.inspect(io)
      io << ", data_protection_settings_arn="
      @data_protection_settings_arn.inspect(io)
      io << ", user_settings_arn="
      @user_settings_arn.inspect(io)
      io << ", network_settings_arn="
      @network_settings_arn.inspect(io)
      io << ", session_logger_arn="
      @session_logger_arn.inspect(io)
      io << ", trust_store_arn="
      @trust_store_arn.inspect(io)
      io << ", user_access_logging_settings_arn="
      @user_access_logging_settings_arn.inspect(io)
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", ip_access_settings_arn="
      @ip_access_settings_arn.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", max_concurrent_sessions="
      @max_concurrent_sessions.inspect(io)
      io << ", portal_custom_domain="
      @portal_custom_domain.inspect(io)
      io << ">"
    end
  end

  # The redaction placeholder that will replace the redacted text in
  # session.
  class RedactionPlaceHolder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The redaction placeholder type that will replace the redacted text in
    # session.
    member redaction_place_holder_type : (AWS::WorkSpacesWeb::RedactionPlaceHolderType | ::String), "redactionPlaceHolderType", converter: AWS::WorkSpacesWeb::Converters::RedactionPlaceHolderType, required: true

    # The redaction placeholder text that will replace the redacted text in
    # session for the custom text redaction placeholder type.
    member redaction_place_holder_text : ::String, "redactionPlaceHolderText"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " redaction_place_holder_type="
      @redaction_place_holder_type.inspect(io)
      io << ", redaction_place_holder_text="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::RedactionPlaceHolderType, RedactionPlaceHolderType,
    {CustomText, "CustomText", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::RendererType, RendererType,
    {Appstream, "AppStream", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Hypothetical identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # Hypothetical type of the resource affected.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The resource cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # The S3 log configuration.
  class S3LogConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The S3 bucket name where logs are delivered.
    member bucket : ::String, "bucket", required: true

    # **Required.**
    # The format of the LogFile that is written to S3.
    member log_file_format : (AWS::WorkSpacesWeb::LogFileFormat | ::String), "logFileFormat", converter: AWS::WorkSpacesWeb::Converters::LogFileFormat, required: true

    # **Required.**
    # The folder structure that defines the organizational structure for log
    # files in S3.
    member folder_structure : (AWS::WorkSpacesWeb::FolderStructure | ::String), "folderStructure", converter: AWS::WorkSpacesWeb::Converters::FolderStructure, required: true

    # The S3 path prefix that determines where log files are stored.
    member key_prefix : ::String, "keyPrefix"

    # The expected bucket owner of the target S3 bucket. The caller must
    # have permissions to write to the target bucket.
    member bucket_owner : ::String, "bucketOwner"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bucket="
      io << "[REDACTED]"
      io << ", log_file_format="
      @log_file_format.inspect(io)
      io << ", folder_structure="
      @folder_structure.inspect(io)
      io << ", key_prefix="
      io << "[REDACTED]"
      io << ", bucket_owner="
      @bucket_owner.inspect(io)
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Identifier of the resource affected.
    member resource_id : ::String, "resourceId"

    # Type of the resource affected.
    member resource_type : ::String, "resourceType"

    # The originating service.
    member service_code : ::String, "serviceCode"

    # The originating quota.
    member quota_code : ::String, "quotaCode"

    define_shape_methods
  end

  # The service quota has been exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # Information about a secure browser session.
  class Session
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn"

    # The ID of the session.
    member session_id : ::String, "sessionId"

    # The username of the session.
    member username : ::String, "username"

    # The IP address of the client.
    member client_ip_addresses : ::Array(::String), "clientIpAddresses"

    # The status of the session.
    member status : (AWS::WorkSpacesWeb::SessionStatus | ::String), "status", converter: AWS::WorkSpacesWeb::Converters::SessionStatus

    # The start time of the session.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the session.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", client_ip_addresses="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ">"
    end
  end

  # The session logger resource.
  class SessionLogger
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the session logger resource.
    member session_logger_arn : ::String, "sessionLoggerArn", required: true

    # The filter that specifies which events to monitor.
    member event_filter : AWS::WorkSpacesWeb::EventFilter::Type, "eventFilter", converter: AWS::WorkSpacesWeb::EventFilter

    # The configuration that specifies where logs are fowarded.
    member log_configuration : AWS::WorkSpacesWeb::LogConfiguration, "logConfiguration"

    # The custom managed key of the session logger.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the session logger.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # The associated portal ARN.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # The human-readable display name.
    member display_name : ::String, "displayName"

    # The date the session logger resource was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_logger_arn="
      @session_logger_arn.inspect(io)
      io << ", event_filter="
      @event_filter.inspect(io)
      io << ", log_configuration="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", associated_portal_arns="
      @associated_portal_arns.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  # The summary of the session logger resource.
  class SessionLoggerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the session logger resource.
    member session_logger_arn : ::String, "sessionLoggerArn", required: true

    # The configuration that specifies where the logs are fowarded.
    member log_configuration : AWS::WorkSpacesWeb::LogConfiguration, "logConfiguration"

    # The human-readable display name.
    member display_name : ::String, "displayName"

    # The date the session logger resource was created.
    member creation_date : ::Time, "creationDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_logger_arn="
      @session_logger_arn.inspect(io)
      io << ", log_configuration="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", creation_date="
      @creation_date.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::SessionSortBy, SessionSortBy,
    {StartTimeAscending, "StartTimeAscending", ""},
    {StartTimeDescending, "StartTimeDescending", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::SessionStatus, SessionStatus,
    {Active, "Active", ""},
    {Terminated, "Terminated", ""},
  )

  # Summary information about a secure browser session.
  class SessionSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn"

    # The ID of the session.
    member session_id : ::String, "sessionId"

    # The username of the session.
    member username : ::String, "username"

    # The status of the session.
    member status : (AWS::WorkSpacesWeb::SessionStatus | ::String), "status", converter: AWS::WorkSpacesWeb::Converters::SessionStatus

    # The start time of the session.
    member start_time : ::Time, "startTime", converter: AWS::JSON::EpochSecondsConverter

    # The end time of the session.
    member end_time : ::Time, "endTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", session_id="
      @session_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ">"
    end
  end

  # The tag.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value of the tag
    member value : ::String, "Value", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      io << "[REDACTED]"
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The tags of the resource.
    member tags : ::Array(AWS::WorkSpacesWeb::Tag), "tags", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token returns the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    member message : ::String, "message"

    # The originating service.
    member service_code : ::String, "serviceCode"

    # The originating quota.
    member quota_code : ::String, "quotaCode"

    # Advice to clients on when the call can be safely retried.
    member retry_after_seconds : ::Int32, "retryAfterSeconds", ignore: true, http: {location: :header, wire: "Retry-After"}

    define_shape_methods
  end

  # There is a throttling error.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message", http: true
  end

  struct TooManyTagsExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Name of the resource affected.
    member resource_name : ::String, "resourceName"

    define_shape_methods
  end

  # There are too many tags.
  class TooManyTagsException < ServiceError
    json_error TooManyTagsExceptionPayload, message: message, message_key: "message"
  end

  # The configuration of the toolbar. This allows administrators to select
  # the toolbar type and visual mode, set maximum display resolution for
  # sessions, and choose which items are visible to end users during their
  # sessions. If administrators do not modify these settings, end users
  # retain control over their toolbar preferences.
  class ToolbarConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of toolbar displayed during the session.
    member toolbar_type : (AWS::WorkSpacesWeb::ToolbarType | ::String), "toolbarType", converter: AWS::WorkSpacesWeb::Converters::ToolbarType

    # The visual mode of the toolbar.
    member visual_mode : (AWS::WorkSpacesWeb::VisualMode | ::String), "visualMode", converter: AWS::WorkSpacesWeb::Converters::VisualMode

    # The list of toolbar items to be hidden.
    member hidden_toolbar_items : ::Array((AWS::WorkSpacesWeb::ToolbarItem | ::String)), "hiddenToolbarItems", converter: ::JSON::ArrayConverter(AWS::WorkSpacesWeb::Converters::ToolbarItem)

    # The maximum display resolution that is allowed for the session.
    member max_display_resolution : (AWS::WorkSpacesWeb::MaxDisplayResolution | ::String), "maxDisplayResolution", converter: AWS::WorkSpacesWeb::Converters::MaxDisplayResolution

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::ToolbarItem, ToolbarItem,
    {Windows, "Windows", ""},
    {DualMonitor, "DualMonitor", ""},
    {FullScreen, "FullScreen", ""},
    {Webcam, "Webcam", ""},
    {Microphone, "Microphone", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::ToolbarType, ToolbarType,
    {Floating, "Floating", ""},
    {Docked, "Docked", ""},
  )

  # A trust store that can be associated with a web portal. A trust store
  # contains certificate authority (CA) certificates. Once associated with a
  # web portal, the browser in a streaming session will recognize
  # certificates that have been issued using any of the CAs in the trust
  # store. If your organization has internal websites that use certificates
  # issued by private CAs, you should add the private CA certificate to the
  # trust store.
  class TrustStore
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    # A list of web portal ARNs that this trust store is associated with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    define_shape_methods
  end

  # The summary of the trust store.
  class TrustStoreSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn"

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      @resource_arn.inspect(io)
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateBrowserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the browser settings.
    member browser_settings_arn : ::String, "browserSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "browserSettingsArn"}

    # A JSON string containing Chrome Enterprise policies that will be
    # applied to all streaming sessions.
    member browser_policy : ::String, "browserPolicy"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The policy that specifies which URLs end users are allowed to access
    # or which URLs or domain categories they are restricted from accessing
    # for enhanced security.
    member web_content_filtering_policy : AWS::WorkSpacesWeb::WebContentFilteringPolicy, "webContentFilteringPolicy"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " browser_settings_arn="
      @browser_settings_arn.inspect(io)
      io << ", browser_policy="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", web_content_filtering_policy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBrowserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The browser settings.
    member browser_settings : AWS::WorkSpacesWeb::BrowserSettings, "browserSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " browser_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateDataProtectionSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the data protection settings.
    member data_protection_settings_arn : ::String, "dataProtectionSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "dataProtectionSettingsArn"}

    # The inline redaction configuration of the data protection settings
    # that will be applied to all sessions.
    member inline_redaction_configuration : AWS::WorkSpacesWeb::InlineRedactionConfiguration, "inlineRedactionConfiguration"

    # The display name of the data protection settings.
    member display_name : ::String, "displayName"

    # The description of the data protection settings.
    member description : ::String, "description"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings_arn="
      @data_protection_settings_arn.inspect(io)
      io << ", inline_redaction_configuration="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateDataProtectionSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The data protection settings.
    member data_protection_settings : AWS::WorkSpacesWeb::DataProtectionSettings, "dataProtectionSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_protection_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateIdentityProviderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the identity provider.
    member identity_provider_arn : ::String, "identityProviderArn", ignore_serialize: true, required: true, http: {location: :label, wire: "identityProviderArn"}

    # The name of the identity provider.
    member identity_provider_name : ::String, "identityProviderName"

    # The type of the identity provider.
    member identity_provider_type : (AWS::WorkSpacesWeb::IdentityProviderType | ::String), "identityProviderType", converter: AWS::WorkSpacesWeb::Converters::IdentityProviderType

    # The details of the identity provider. The following list describes the
    # provider detail keys for each identity provider type.
    #
    # - For Google and Login with Amazon: `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    #
    # For Facebook:
    #
    # - `client_id`
    # - `client_secret`
    # - `authorize_scopes`
    # - `api_version`
    #
    # For Sign in with Apple:
    #
    # - `client_id`
    # - `team_id`
    # - `key_id`
    # - `private_key`
    # - `authorize_scopes`
    #
    # For OIDC providers:
    #
    # - `client_id`
    # - `client_secret`
    # - `attributes_request_method`
    # - `oidc_issuer`
    # - `authorize_scopes`
    # - `authorize_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `token_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `attributes_url` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    # - `jwks_uri` *if not available from discovery URL specified by
    #   `oidc_issuer` key*
    #
    # For SAML providers:
    #
    # - `MetadataFile` OR `MetadataURL`
    # - `IDPSignout` (boolean) *optional*
    # - `IDPInit` (boolean) *optional*
    # - `RequestSigningAlgorithm` (string) *optional* - Only accepts
    #   `rsa-sha256`
    # - `EncryptedResponses` (boolean) *optional*
    member identity_provider_details : ::Hash(::String, ::String), "identityProviderDetails"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider_arn="
      @identity_provider_arn.inspect(io)
      io << ", identity_provider_name="
      io << "[REDACTED]"
      io << ", identity_provider_type="
      @identity_provider_type.inspect(io)
      io << ", identity_provider_details="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateIdentityProviderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identity provider.
    member identity_provider : AWS::WorkSpacesWeb::IdentityProvider, "identityProvider", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " identity_provider="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateIpAccessSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the IP access settings.
    member ip_access_settings_arn : ::String, "ipAccessSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "ipAccessSettingsArn"}

    # The display name of the IP access settings.
    member display_name : ::String, "displayName"

    # The description of the IP access settings.
    member description : ::String, "description"

    # The updated IP rules of the IP access settings.
    member ip_rules : ::Array(AWS::WorkSpacesWeb::IpRule), "ipRules"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings_arn="
      @ip_access_settings_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", ip_rules="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  class UpdateIpAccessSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The IP access settings.
    member ip_access_settings : AWS::WorkSpacesWeb::IpAccessSettings, "ipAccessSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " ip_access_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateNetworkSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the network settings.
    member network_settings_arn : ::String, "networkSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "networkSettingsArn"}

    # The VPC that streaming instances will connect to.
    member vpc_id : ::String, "vpcId"

    # The subnets in which network interfaces are created to connect
    # streaming instances to your VPC. At least two of these subnets must be
    # in different availability zones.
    member subnet_ids : ::Array(::String), "subnetIds"

    # One or more security groups used to control access from streaming
    # instances to your VPC.
    member security_group_ids : ::Array(::String), "securityGroupIds"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateNetworkSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The network settings.
    member network_settings : AWS::WorkSpacesWeb::NetworkSettings, "networkSettings", required: true

    define_shape_methods
  end

  class UpdatePortalRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the web portal.
    member portal_arn : ::String, "portalArn", ignore_serialize: true, required: true, http: {location: :label, wire: "portalArn"}

    # The name of the web portal. This is not visible to users who log into
    # the web portal.
    member display_name : ::String, "displayName"

    # The type of authentication integration points used when signing into
    # the web portal. Defaults to `Standard`.
    #
    # `Standard` web portals are authenticated directly through your
    # identity provider. You need to call `CreateIdentityProvider` to
    # integrate your identity provider with your web portal. User and group
    # access to your web portal is controlled through your identity
    # provider.
    #
    # `IAM Identity Center` web portals are authenticated through IAM
    # Identity Center. Identity sources (including external identity
    # provider integration), plus user and group access to your web portal,
    # can be configured in the IAM Identity Center.
    member authentication_type : (AWS::WorkSpacesWeb::AuthenticationType | ::String), "authenticationType", converter: AWS::WorkSpacesWeb::Converters::AuthenticationType

    # The type and resources of the underlying instance.
    member instance_type : (AWS::WorkSpacesWeb::InstanceType | ::String), "instanceType", converter: AWS::WorkSpacesWeb::Converters::InstanceType

    # The maximum number of concurrent sessions for the portal.
    member max_concurrent_sessions : ::Int32, "maxConcurrentSessions"

    # The custom domain of the web portal that users access in order to
    # start streaming sessions.
    member portal_custom_domain : ::String, "portalCustomDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal_arn="
      @portal_arn.inspect(io)
      io << ", display_name="
      io << "[REDACTED]"
      io << ", authentication_type="
      @authentication_type.inspect(io)
      io << ", instance_type="
      @instance_type.inspect(io)
      io << ", max_concurrent_sessions="
      @max_concurrent_sessions.inspect(io)
      io << ", portal_custom_domain="
      @portal_custom_domain.inspect(io)
      io << ">"
    end
  end

  class UpdatePortalResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The web portal.
    member portal : AWS::WorkSpacesWeb::Portal, "portal"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " portal="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSessionLoggerRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the session logger to update.
    member session_logger_arn : ::String, "sessionLoggerArn", ignore_serialize: true, required: true, http: {location: :label, wire: "sessionLoggerArn"}

    # The updated eventFilter.
    member event_filter : AWS::WorkSpacesWeb::EventFilter::Type, "eventFilter", converter: AWS::WorkSpacesWeb::EventFilter

    # The updated logConfiguration.
    member log_configuration : AWS::WorkSpacesWeb::LogConfiguration, "logConfiguration"

    # The updated display name.
    member display_name : ::String, "displayName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_logger_arn="
      @session_logger_arn.inspect(io)
      io << ", event_filter="
      @event_filter.inspect(io)
      io << ", log_configuration="
      io << "[REDACTED]"
      io << ", display_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSessionLoggerResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The updated details of the session logger.
    member session_logger : AWS::WorkSpacesWeb::SessionLogger, "sessionLogger", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " session_logger="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateTrustStoreRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", ignore_serialize: true, required: true, http: {location: :label, wire: "trustStoreArn"}

    # A list of CA certificates to add to the trust store.
    member certificates_to_add : ::Array(::Bytes), "certificatesToAdd", converter: ::JSON::ArrayConverter(AWS::JSON::Base64Converter)

    # A list of CA certificates to delete from a trust store.
    member certificates_to_delete : ::Array(::String), "certificatesToDelete"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateTrustStoreResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the trust store.
    member trust_store_arn : ::String, "trustStoreArn", required: true

    define_shape_methods
  end

  class UpdateUserAccessLoggingSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userAccessLoggingSettingsArn"}

    # The ARN of the Kinesis stream.
    member kinesis_stream_arn : ::String, "kinesisStreamArn"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateUserAccessLoggingSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user access logging settings.
    member user_access_logging_settings : AWS::WorkSpacesWeb::UserAccessLoggingSettings, "userAccessLoggingSettings", required: true

    define_shape_methods
  end

  class UpdateUserSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", ignore_serialize: true, required: true, http: {location: :label, wire: "userSettingsArn"}

    # Specifies whether the user can copy text from the streaming session to
    # the local device.
    member copy_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "copyAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can paste text from the local device to the
    # streaming session.
    member paste_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "pasteAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can download files from the streaming
    # session to the local device.
    member download_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "downloadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can upload files from the local device to
    # the streaming session.
    member upload_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "uploadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can print to the local device.
    member print_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "printAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The amount of time that a streaming session remains active after users
    # disconnect.
    member disconnect_timeout_in_minutes : ::Int32, "disconnectTimeoutInMinutes"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the disconnect timeout
    # interval begins.
    member idle_disconnect_timeout_in_minutes : ::Int32, "idleDisconnectTimeoutInMinutes"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. Idempotency ensures that an API request
    # completes only once. With an idempotent request, if the original
    # request completes successfully, subsequent retries with the same
    # client token return the result from the original successful request.
    #
    # If you do not specify a client token, one is automatically generated
    # by the Amazon Web Services SDK.
    member client_token : ::String, "clientToken"

    # The configuration that specifies which cookies should be synchronized
    # from the end user's local browser to the remote browser.
    #
    # If the allowlist and blocklist are empty, the configuration becomes
    # null.
    member cookie_synchronization_configuration : AWS::WorkSpacesWeb::CookieSynchronizationConfiguration, "cookieSynchronizationConfiguration"

    # Specifies whether the user can use deep links that open automatically
    # when connecting to a session.
    member deep_link_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "deepLinkAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The configuration of the toolbar. This allows administrators to select
    # the toolbar type and visual mode, set maximum display resolution for
    # sessions, and choose which items are visible to end users during their
    # sessions. If administrators do not modify these settings, end users
    # retain control over their toolbar preferences.
    member toolbar_configuration : AWS::WorkSpacesWeb::ToolbarConfiguration, "toolbarConfiguration"

    # The branding configuration that customizes the appearance of the web
    # portal for end users. When updating user settings without an existing
    # branding configuration, all fields (logo, favicon, localized strings,
    # and color theme) are required except for wallpaper and terms of
    # service. When updating user settings with an existing branding
    # configuration, all fields are optional.
    member branding_configuration_input : AWS::WorkSpacesWeb::BrandingConfigurationUpdateInput, "brandingConfigurationInput"

    # Specifies whether the user can use WebAuthn redirection for
    # passwordless login to websites within the streaming session.
    member web_authn_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "webAuthnAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings_arn="
      @user_settings_arn.inspect(io)
      io << ", copy_allowed="
      @copy_allowed.inspect(io)
      io << ", paste_allowed="
      @paste_allowed.inspect(io)
      io << ", download_allowed="
      @download_allowed.inspect(io)
      io << ", upload_allowed="
      @upload_allowed.inspect(io)
      io << ", print_allowed="
      @print_allowed.inspect(io)
      io << ", disconnect_timeout_in_minutes="
      @disconnect_timeout_in_minutes.inspect(io)
      io << ", idle_disconnect_timeout_in_minutes="
      @idle_disconnect_timeout_in_minutes.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", cookie_synchronization_configuration="
      io << "[REDACTED]"
      io << ", deep_link_allowed="
      @deep_link_allowed.inspect(io)
      io << ", toolbar_configuration="
      @toolbar_configuration.inspect(io)
      io << ", branding_configuration_input="
      io << "[REDACTED]"
      io << ", web_authn_allowed="
      @web_authn_allowed.inspect(io)
      io << ">"
    end
  end

  class UpdateUserSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The user settings.
    member user_settings : AWS::WorkSpacesWeb::UserSettings, "userSettings", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A user access logging settings resource that can be associated with a
  # web portal.
  class UserAccessLoggingSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", required: true

    # A list of web portal ARNs that this user access logging settings is
    # associated with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # The ARN of the Kinesis stream.
    member kinesis_stream_arn : ::String, "kinesisStreamArn"

    define_shape_methods
  end

  # The summary of user access logging settings.
  class UserAccessLoggingSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user access logging settings.
    member user_access_logging_settings_arn : ::String, "userAccessLoggingSettingsArn", required: true

    # The ARN of the Kinesis stream.
    member kinesis_stream_arn : ::String, "kinesisStreamArn"

    define_shape_methods
  end

  # A user settings resource that can be associated with a web portal. Once
  # associated with a web portal, user settings control how users can
  # transfer data between a streaming session and the their local devices.
  class UserSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", required: true

    # A list of web portal ARNs that this user settings is associated with.
    member associated_portal_arns : ::Array(::String), "associatedPortalArns"

    # Specifies whether the user can copy text from the streaming session to
    # the local device.
    member copy_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "copyAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can paste text from the local device to the
    # streaming session.
    member paste_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "pasteAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can download files from the streaming
    # session to the local device.
    member download_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "downloadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can upload files from the local device to
    # the streaming session.
    member upload_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "uploadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can print to the local device.
    member print_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "printAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The amount of time that a streaming session remains active after users
    # disconnect.
    member disconnect_timeout_in_minutes : ::Int32, "disconnectTimeoutInMinutes"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the disconnect timeout
    # interval begins.
    member idle_disconnect_timeout_in_minutes : ::Int32, "idleDisconnectTimeoutInMinutes"

    # The configuration that specifies which cookies should be synchronized
    # from the end user's local browser to the remote browser.
    member cookie_synchronization_configuration : AWS::WorkSpacesWeb::CookieSynchronizationConfiguration, "cookieSynchronizationConfiguration"

    # The customer managed key used to encrypt sensitive information in the
    # user settings.
    member customer_managed_key : ::String, "customerManagedKey"

    # The additional encryption context of the user settings.
    member additional_encryption_context : ::Hash(::String, ::String), "additionalEncryptionContext"

    # Specifies whether the user can use deep links that open automatically
    # when connecting to a session.
    member deep_link_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "deepLinkAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The configuration of the toolbar. This allows administrators to select
    # the toolbar type and visual mode, set maximum display resolution for
    # sessions, and choose which items are visible to end users during their
    # sessions. If administrators do not modify these settings, end users
    # retain control over their toolbar preferences.
    member toolbar_configuration : AWS::WorkSpacesWeb::ToolbarConfiguration, "toolbarConfiguration"

    # The branding configuration output that customizes the appearance of
    # the web portal for end users.
    member branding_configuration : AWS::WorkSpacesWeb::BrandingConfiguration, "brandingConfiguration"

    # Specifies whether the user can use WebAuthn redirection for
    # passwordless login to websites within the streaming session.
    member web_authn_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "webAuthnAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings_arn="
      @user_settings_arn.inspect(io)
      io << ", associated_portal_arns="
      @associated_portal_arns.inspect(io)
      io << ", copy_allowed="
      @copy_allowed.inspect(io)
      io << ", paste_allowed="
      @paste_allowed.inspect(io)
      io << ", download_allowed="
      @download_allowed.inspect(io)
      io << ", upload_allowed="
      @upload_allowed.inspect(io)
      io << ", print_allowed="
      @print_allowed.inspect(io)
      io << ", disconnect_timeout_in_minutes="
      @disconnect_timeout_in_minutes.inspect(io)
      io << ", idle_disconnect_timeout_in_minutes="
      @idle_disconnect_timeout_in_minutes.inspect(io)
      io << ", cookie_synchronization_configuration="
      io << "[REDACTED]"
      io << ", customer_managed_key="
      @customer_managed_key.inspect(io)
      io << ", additional_encryption_context="
      @additional_encryption_context.inspect(io)
      io << ", deep_link_allowed="
      @deep_link_allowed.inspect(io)
      io << ", toolbar_configuration="
      @toolbar_configuration.inspect(io)
      io << ", branding_configuration="
      io << "[REDACTED]"
      io << ", web_authn_allowed="
      @web_authn_allowed.inspect(io)
      io << ">"
    end
  end

  # The summary of user settings.
  class UserSettingsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the user settings.
    member user_settings_arn : ::String, "userSettingsArn", required: true

    # Specifies whether the user can copy text from the streaming session to
    # the local device.
    member copy_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "copyAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can paste text from the local device to the
    # streaming session.
    member paste_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "pasteAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can download files from the streaming
    # session to the local device.
    member download_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "downloadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can upload files from the local device to
    # the streaming session.
    member upload_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "uploadAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # Specifies whether the user can print to the local device.
    member print_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "printAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The amount of time that a streaming session remains active after users
    # disconnect.
    member disconnect_timeout_in_minutes : ::Int32, "disconnectTimeoutInMinutes"

    # The amount of time that users can be idle (inactive) before they are
    # disconnected from their streaming session and the disconnect timeout
    # interval begins.
    member idle_disconnect_timeout_in_minutes : ::Int32, "idleDisconnectTimeoutInMinutes"

    # The configuration that specifies which cookies should be synchronized
    # from the end user's local browser to the remote browser.
    member cookie_synchronization_configuration : AWS::WorkSpacesWeb::CookieSynchronizationConfiguration, "cookieSynchronizationConfiguration"

    # Specifies whether the user can use deep links that open automatically
    # when connecting to a session.
    member deep_link_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "deepLinkAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    # The configuration of the toolbar. This allows administrators to select
    # the toolbar type and visual mode, set maximum display resolution for
    # sessions, and choose which items are visible to end users during their
    # sessions. If administrators do not modify these settings, end users
    # retain control over their toolbar preferences.
    member toolbar_configuration : AWS::WorkSpacesWeb::ToolbarConfiguration, "toolbarConfiguration"

    # The branding configuration output that customizes the appearance of
    # the web portal for end users.
    member branding_configuration : AWS::WorkSpacesWeb::BrandingConfiguration, "brandingConfiguration"

    # Specifies whether the user can use WebAuthn redirection for
    # passwordless login to websites within the streaming session.
    member web_authn_allowed : (AWS::WorkSpacesWeb::EnabledType | ::String), "webAuthnAllowed", converter: AWS::WorkSpacesWeb::Converters::EnabledType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " user_settings_arn="
      @user_settings_arn.inspect(io)
      io << ", copy_allowed="
      @copy_allowed.inspect(io)
      io << ", paste_allowed="
      @paste_allowed.inspect(io)
      io << ", download_allowed="
      @download_allowed.inspect(io)
      io << ", upload_allowed="
      @upload_allowed.inspect(io)
      io << ", print_allowed="
      @print_allowed.inspect(io)
      io << ", disconnect_timeout_in_minutes="
      @disconnect_timeout_in_minutes.inspect(io)
      io << ", idle_disconnect_timeout_in_minutes="
      @idle_disconnect_timeout_in_minutes.inspect(io)
      io << ", cookie_synchronization_configuration="
      io << "[REDACTED]"
      io << ", deep_link_allowed="
      @deep_link_allowed.inspect(io)
      io << ", toolbar_configuration="
      @toolbar_configuration.inspect(io)
      io << ", branding_configuration="
      io << "[REDACTED]"
      io << ", web_authn_allowed="
      @web_authn_allowed.inspect(io)
      io << ">"
    end
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    # Reason the request failed validation
    member reason : (AWS::WorkSpacesWeb::ValidationExceptionReason | ::String), "reason", converter: AWS::WorkSpacesWeb::Converters::ValidationExceptionReason

    # The field that caused the error.
    member field_list : ::Array(AWS::WorkSpacesWeb::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # There is a validation error.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Information about a field passed inside a request that resulted in an
  # exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # The message describing why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::WorkSpacesWeb::VisualMode, VisualMode,
    {Dark, "Dark", ""},
    {Light, "Light", ""},
  )

  # The input for a wallpaper image. Provide the image as either a binary
  # image file or an S3 URI. Maximum 5 MB in JPEG or PNG format.
  module WallpaperImageInput
    module Readers
      define_variant_readers(
        {as_blob, Variants::Blob, ::Bytes},
        {as_s3_uri, Variants::S3Uri, ::String},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # The image provided as a binary image file.
      class Blob
        getter value : ::Bytes

        def initialize(@value : ::Bytes)
        end

        include Readers
        override_variant_reader(as_blob, ::Bytes)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Base64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Base64Converter.to_json(value, json)
        end
      end

      # The S3 URI pointing to the image file. The URI must use the format
      # `s3://bucket-name/key-name`. You must have read access to the S3
      # object.
      class S3Uri
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_s3_uri, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Blob | Variants::S3Uri | Unknown

    define_variant_factories(
      {blob, Blob, ::Bytes},
      {s3_uri, S3Uri, ::String},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "blob"  then Variants::Blob.new(pull)
                 when "s3Uri" then Variants::S3Uri.new(pull)
                 else              Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "WallpaperImageInput",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "WallpaperImageInput",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Blob  then "blob"
              in Variants::S3Uri then "s3Uri"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("WorkSpacesWeb::WallpaperImageInput::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::WorkSpacesWeb::WallpaperImageInput.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::WorkSpacesWeb::WallpaperImageInput.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::WorkSpacesWeb::WallpaperImageInput.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::WorkSpacesWeb::WallpaperImageInput.to_json(__v, json) } }
        end
      end
    end
  end

  # The policy that specifies which URLs end users are allowed to access or
  # which URLs or domain categories they are restricted from accessing for
  # enhanced security.
  class WebContentFilteringPolicy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Categories of websites that are blocked on the end user’s browsers.
    member blocked_categories : ::Array((AWS::WorkSpacesWeb::Category | ::String)), "blockedCategories", converter: ::JSON::ArrayConverter(AWS::WorkSpacesWeb::Converters::Category)

    # URLs and domains that are always accessible to end users.
    member allowed_urls : ::Array(::String), "allowedUrls"

    # URLs and domains that end users cannot access.
    member blocked_urls : ::Array(::String), "blockedUrls"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " blocked_categories="
      @blocked_categories.inspect(io)
      io << ", allowed_urls="
      io << "[REDACTED]"
      io << ", blocked_urls="
      io << "[REDACTED]"
      io << ">"
    end
  end
end
