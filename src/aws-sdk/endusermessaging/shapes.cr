require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::EndUserMessaging
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::AcceptanceStatus, AcceptanceStatus,
    {Accepted, "ACCEPTED", ""},
    {Withdrawn, "WITHDRAWN", ""},
    {Revoked, "REVOKED", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes an agreement, such as the terms for a feature.
  class Agreement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the agreement.
    member agreement_name : ::String, "agreementName", required: true

    # **Required.**
    # The version of the agreement.
    member agreement_version : ::String, "agreementVersion", required: true

    # **Required.**
    # The status of the agreement: ACTIVE, INACTIVE, or ARCHIVED.
    member agreement_status : (AWS::EndUserMessaging::AgreementStatus | ::String), "agreementStatus", converter: AWS::EndUserMessaging::Converters::AgreementStatus, required: true

    # A presigned URL for the agreement document. The URL expires after 1
    # hour. The response includes it only when you request the document, for
    # example with GetAgreement.
    member agreement_url : ::String, "agreementUrl"

    # The date and time that the agreement was archived.
    member archived_at : ::Time, "archivedAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the agreement takes effect.
    member effective_at : ::Time, "effectiveAt", converter: AWS::JSON::EpochSecondsConverter

    # The date and time that the agreement expires.
    member expires_at : ::Time, "expiresAt", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_name="
      @agreement_name.inspect(io)
      io << ", agreement_version="
      @agreement_version.inspect(io)
      io << ", agreement_status="
      @agreement_status.inspect(io)
      io << ", agreement_url="
      io << "[REDACTED]"
      io << ", archived_at="
      @archived_at.inspect(io)
      io << ", effective_at="
      @effective_at.inspect(io)
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ">"
    end
  end

  # Describes an agreement that your account accepted, and the version that
  # you accepted.
  class AgreementAcceptance
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the agreement acceptance.
    member acceptance_id : ::String, "acceptanceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the agreement acceptance.
    member acceptance_arn : ::String, "acceptanceArn", required: true

    # **Required.**
    # The ID of the AWS account that accepted the agreement.
    member account_id : ::String, "accountId", required: true

    # **Required.**
    # The status of the agreement acceptance: ACCEPTED, WITHDRAWN, or
    # REVOKED. Only AWS sets the REVOKED status.
    member acceptance_status : (AWS::EndUserMessaging::AcceptanceStatus | ::String), "acceptanceStatus", converter: AWS::EndUserMessaging::Converters::AcceptanceStatus, required: true

    # **Required.**
    # The name of the agreement that was accepted.
    member agreement_name : ::String, "agreementName", required: true

    # **Required.**
    # The version of the agreement that was accepted.
    member accepted_agreement_version : ::String, "acceptedAgreementVersion", required: true

    # **Required.**
    # The date and time that the agreement acceptance was created.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The AWS Region where you created the agreement acceptance. Call
    # GetAgreementAcceptance, UpdateAgreementAcceptance, and
    # DeleteAgreementAcceptance for it in this Region.
    member home_region : ::String, "homeRegion"

    # The agreement that was accepted. The response includes it only when
    # you request it.
    member agreement : AWS::EndUserMessaging::Agreement, "agreement"

    # The date and time that the agreement acceptance was last updated.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter

    # An array of key and value pair tags that you associate with the
    # agreement acceptance.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " acceptance_id="
      @acceptance_id.inspect(io)
      io << ", acceptance_arn="
      @acceptance_arn.inspect(io)
      io << ", account_id="
      @account_id.inspect(io)
      io << ", acceptance_status="
      @acceptance_status.inspect(io)
      io << ", agreement_name="
      @agreement_name.inspect(io)
      io << ", accepted_agreement_version="
      @accepted_agreement_version.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", home_region="
      @home_region.inspect(io)
      io << ", agreement="
      io << "[REDACTED]"
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::AgreementStatus, AgreementStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
    {Archived, "ARCHIVED", ""},
  )

  # Specifies an attribute to create for a brand profile.
  class BrandProfileAttributeInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    # **Required.**
    # The type of the attribute. TEXT stores an inline value. IMAGE and
    # DOCUMENT store binary media that you upload.
    member attribute_type : (AWS::EndUserMessaging::BrandProfileAttributeType | ::String), "attributeType", converter: AWS::EndUserMessaging::Converters::BrandProfileAttributeType, required: true

    # The text value for the attribute. This value applies to attributes of
    # type TEXT. For attributes of type IMAGE or DOCUMENT, provide the media
    # through the attachment body instead.
    member attribute_value : ::String, "attributeValue"

    # The binary content for an attribute of type IMAGE or DOCUMENT. The
    # content is base64-encoded when it is sent over the wire.
    member attachment_body : ::Bytes, "attachmentBody", converter: AWS::JSON::Base64Converter

    # A description of the attribute.
    member description : ::String, "description"

    # The category of the attribute.
    member category : ::String, "category"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_type="
      @attribute_type.inspect(io)
      io << ", attribute_value="
      io << "[REDACTED]"
      io << ", attachment_body="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ">"
    end
  end

  # Contains information about an attribute that was created for a brand
  # profile.
  class BrandProfileAttributeOutput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    # **Required.**
    # The type of the attribute. TEXT stores an inline value. IMAGE and
    # DOCUMENT store binary media that you upload.
    member attribute_type : (AWS::EndUserMessaging::BrandProfileAttributeType | ::String), "attributeType", converter: AWS::EndUserMessaging::Converters::BrandProfileAttributeType, required: true

    # A presigned Amazon S3 URL that you can use to download the attribute
    # media. The URL is valid for one hour and is present only for
    # attributes of type IMAGE or DOCUMENT.
    member media_download_url : ::String, "mediaDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_type="
      @attribute_type.inspect(io)
      io << ", media_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains summary information about a brand profile attribute in a list
  # response.
  class BrandProfileAttributeSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    # **Required.**
    # The type of the attribute. TEXT stores an inline value. IMAGE and
    # DOCUMENT store binary media that you upload.
    member attribute_type : (AWS::EndUserMessaging::BrandProfileAttributeType | ::String), "attributeType", converter: AWS::EndUserMessaging::Converters::BrandProfileAttributeType, required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of the attribute.
    member description : ::String, "description"

    # The category of the attribute.
    member category : ::String, "category"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_type="
      @attribute_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ">"
    end
  end

  # The type of the attribute. A TEXT attribute holds its value directly.
  # Other types, such as images and documents, reference media that you
  # upload, and the response returns a presigned URL for the media.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::BrandProfileAttributeType, BrandProfileAttributeType,
    {Text, "TEXT", ""},
    {Image, "IMAGE", ""},
    {Document, "DOCUMENT", ""},
  )

  # Contains information about a brand profile.
  class BrandProfileInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the brand profile.
    member brand_profile_arn : ::String, "brandProfileArn", required: true

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # **Required.**
    # The current lifecycle status of the brand profile.
    member status : (AWS::EndUserMessaging::Status | ::String), "status", converter: AWS::EndUserMessaging::Converters::Status, required: true

    # **Required.**
    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The channel-specific parameters used to render and deliver a one-time
  # passcode. Each member configures the parameters for one delivery route.
  # Populate only the channels that a configuration or send request
  # supports. A notify code configuration can carry every channel at once,
  # and a send request resolves to a single route that selects the matching
  # channel at send time.
  class ChannelParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The parameters for the text channel, which delivers over SMS or RCS.
    member text : AWS::EndUserMessaging::TextParameters, "text"

    # The parameters for the voice channel.
    member voice : AWS::EndUserMessaging::VoiceParameters, "voice"

    # The parameters for the preapproved notify-template route over the SMS
    # or voice channels.
    member notify : AWS::EndUserMessaging::NotifyParameters, "notify"

    # The parameters for the WhatsApp channel.
    member whats_app : AWS::EndUserMessaging::WhatsAppParameters, "whatsApp"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", voice="
      io << "[REDACTED]"
      io << ", notify="
      @notify.inspect(io)
      io << ", whats_app="
      @whats_app.inspect(io)
      io << ">"
    end
  end

  # The passcode policy parameters that are grouped for reuse across a
  # notify code configuration and its create request. Each member is
  # optional. When you omit a member on a create request, no value is
  # applied at create time and the default is applied when a passcode is
  # sent.
  class CodeConfigurationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The character set used to generate the one-time passcode. Valid values
    # are NUMERIC (digits only), ALPHA (uppercase letters only), and
    # ALPHANUMERIC (uppercase letters and digits). When you do not specify a
    # value, the default is applied when a passcode is sent.
    member code_type : (AWS::EndUserMessaging::CodeType | ::String), "codeType", converter: AWS::EndUserMessaging::Converters::CodeType

    # The number of characters in the one-time passcode. Valid values range
    # from 4 through 8. When you do not specify a value, the default is
    # applied when a passcode is sent.
    member code_length : ::Int32, "codeLength"

    # The length of time, in minutes, that the one-time passcode remains
    # valid. Valid values range from 1 through 60. When you do not specify a
    # value, the default is applied when a passcode is sent.
    member validity_period_minutes : ::Int32, "validityPeriodMinutes"

    # The maximum number of validation attempts that are allowed before the
    # verification is locked. Valid values range from 1 through 5. When you
    # do not specify a value, the default is applied when a passcode is
    # sent.
    member max_attempts : ::Int32, "maxAttempts"

    define_shape_methods
  end

  # The characters that a verification code can contain.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::CodeType, CodeType,
    {Numeric, "NUMERIC", "Digits 0 to 9."},
    {Alpha, "ALPHA", "Uppercase letters A to Z."},
    {Alphanumeric, "ALPHANUMERIC", "Uppercase letters A to Z and digits 0 to 9."},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource that the request conflicts with.
    member resource_id : ::String, "resourceId"

    # The type of the resource that the request conflicts with.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request conflicts with the current state of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateAgreementAcceptanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the agreement to accept.
    member agreement_name : ::String, "agreementName", required: true

    # An array of key and value pair tags that you associate with the
    # agreement acceptance.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    define_shape_methods
  end

  class CreateAgreementAcceptanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreement acceptance that you created. The acceptance includes the
    # agreement, so you can see the terms that you accepted.
    member agreement_acceptance : AWS::EndUserMessaging::AgreementAcceptance, "agreementAcceptance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_acceptance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrandProfileAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The brand profile attributes.
    member attributes : ::Array(AWS::EndUserMessaging::BrandProfileAttributeInput), "attributes", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", attributes="
      io << "[REDACTED]"
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrandProfileAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The brand profile attributes.
    member attributes : ::Array(AWS::EndUserMessaging::BrandProfileAttributeOutput), "attributes", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attributes="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrandProfileFromRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The identifier or Amazon Resource Name (ARN) of the registration to
    # populate the brand profile from.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # Specifies whether to use semantic field mapping between brand profile
    # attributes and registration fields. The default is true. When false,
    # the service maps fields using a fixed set of standard field types.
    member smart_match : ::Bool, "smartMatch"

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " registration_id="
      @registration_id.inspect(io)
      io << ", brand_profile_name="
      @brand_profile_name.inspect(io)
      io << ", smart_match="
      @smart_match.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateBrandProfileFromRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the operation. Each result pairs a requested item with
    # the asynchronous job that processes it.
    member results : ::Array(AWS::EndUserMessaging::JobResult), "results", required: true

    define_shape_methods
  end

  class CreateBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_name="
      @brand_profile_name.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", deletion_protection_enabled="
      @deletion_protection_enabled.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the brand profile.
    member brand_profile_arn : ::String, "brandProfileArn", required: true

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # **Required.**
    # The current lifecycle status of the brand profile.
    member status : (AWS::EndUserMessaging::Status | ::String), "status", converter: AWS::EndUserMessaging::Converters::Status, required: true

    # **Required.**
    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The number of default attributes that were created for the brand
    # profile.
    member attributes_created : ::Int32, "attributesCreated", required: true

    define_shape_methods
  end

  class CreateNotifyCodeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the notify code configuration.
    member notify_code_configuration_name : ::String, "notifyCodeConfigurationName", required: true

    # The passcode policy parameters, including the code type, length,
    # validity period, and maximum number of attempts. Each member is
    # optional. When you omit a member, no value is applied at create time
    # and the default is applied when a passcode is sent.
    member code_configuration_parameters : AWS::EndUserMessaging::CodeConfigurationParameters, "codeConfigurationParameters"

    # The channel-specific parameters used to render and deliver the
    # one-time passcode. Provide parameters for any subset of channels. Each
    # member configures one delivery route, and the route that is selected
    # at send time uses the matching channel.
    member channel_parameters : AWS::EndUserMessaging::ChannelParameters, "channelParameters"

    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration_name="
      @notify_code_configuration_name.inspect(io)
      io << ", code_configuration_parameters="
      @code_configuration_parameters.inspect(io)
      io << ", channel_parameters="
      io << "[REDACTED]"
      io << ", deletion_protection_enabled="
      @deletion_protection_enabled.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  class CreateNotifyCodeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The notify code configuration resource.
    member notify_code_configuration : AWS::EndUserMessaging::NotifyCodeConfiguration, "notifyCodeConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRegistrationsFromBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The registration types to create, for example
    # US_TOLL_FREE_REGISTRATION or SENDER_ID.
    member registration_types : ::Array(::String), "registrationTypes", required: true

    # Specifies whether to use semantic field mapping between brand profile
    # attributes and registration fields. The default is true. When false,
    # the service maps fields using a fixed set of standard field types.
    member smart_match : ::Bool, "smartMatch"

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", registration_types="
      @registration_types.inspect(io)
      io << ", smart_match="
      @smart_match.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateRegistrationsFromBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the operation. Each result pairs a requested item with
    # the asynchronous job that processes it.
    member results : ::Array(AWS::EndUserMessaging::JobResult), "results", required: true

    define_shape_methods
  end

  class DeleteAgreementAcceptanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agreement acceptance. You can specify one
    # of the following:
    #
    # - The bare ID
    # - The full Amazon Resource Name (ARN)
    member acceptance_id : ::String, "acceptanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "acceptanceId"}

    define_shape_methods
  end

  class DeleteAgreementAcceptanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteBrandProfileAttributeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", attribute_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteBrandProfileAttributeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", attribute_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    define_shape_methods
  end

  class DeleteBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the brand profile.
    member brand_profile_arn : ::String, "brandProfileArn", required: true

    define_shape_methods
  end

  class DeleteNotifyCodeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the notify code configuration. You can
    # specify either the bare ID or the full Amazon Resource Name (ARN).
    member notify_code_configuration_id : ::String, "notifyCodeConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "notifyCodeConfigurationId"}

    define_shape_methods
  end

  class DeleteNotifyCodeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A filter to apply to a list operation.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the filter. Each list operation documents the names that
    # it supports.
    member name : ::String, "name", required: true

    # **Required.**
    # The values to filter on.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  class GetAgreementAcceptanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agreement acceptance. You can specify one
    # of the following:
    #
    # - The bare ID
    # - The full Amazon Resource Name (ARN)
    member acceptance_id : ::String, "acceptanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "acceptanceId"}

    # Specifies whether to include the agreement, with a presigned URL for
    # its document, in the response. The default is false.
    member include_agreement : ::Bool, "includeAgreement", ignore_serialize: true, http: {location: :query, wire: "includeAgreement"}

    define_shape_methods
  end

  class GetAgreementAcceptanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreement acceptance.
    member agreement_acceptance : AWS::EndUserMessaging::AgreementAcceptance, "agreementAcceptance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_acceptance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetAgreementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the agreement.
    member agreement_name : ::String, "agreementName", ignore_serialize: true, required: true, http: {location: :label, wire: "agreementName"}

    # The version of the agreement. The default is the latest version.
    member agreement_version : ::String, "agreementVersion", ignore_serialize: true, http: {location: :query, wire: "agreementVersion"}

    define_shape_methods
  end

  class GetAgreementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreement.
    member agreement : AWS::EndUserMessaging::Agreement, "agreement", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBrandProfileAttributeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeName"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", attribute_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBrandProfileAttributeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    # **Required.**
    # The type of the attribute. TEXT stores an inline value. IMAGE and
    # DOCUMENT store binary media that you upload.
    member attribute_type : (AWS::EndUserMessaging::BrandProfileAttributeType | ::String), "attributeType", converter: AWS::EndUserMessaging::Converters::BrandProfileAttributeType, required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The text value of the attribute. This value applies to attributes of
    # type TEXT.
    member attribute_value : ::String, "attributeValue"

    # A description of the attribute.
    member description : ::String, "description"

    # The category of the attribute.
    member category : ::String, "category"

    # The MIME content type of the attribute media.
    member media_content_type : ::String, "mediaContentType"

    # The size of the attribute media, in bytes.
    member media_size_bytes : ::Int64, "mediaSizeBytes"

    # A presigned Amazon S3 URL that you can use to download the attribute
    # media. The URL is valid for one hour and is present only for
    # attributes of type IMAGE or DOCUMENT.
    member media_download_url : ::String, "mediaDownloadUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_type="
      @attribute_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", attribute_value="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ", media_content_type="
      @media_content_type.inspect(io)
      io << ", media_size_bytes="
      @media_size_bytes.inspect(io)
      io << ", media_download_url="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    define_shape_methods
  end

  class GetBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the brand profile.
    member brand_profile_arn : ::String, "brandProfileArn", required: true

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # **Required.**
    # The current lifecycle status of the brand profile.
    member status : (AWS::EndUserMessaging::Status | ::String), "status", converter: AWS::EndUserMessaging::Converters::Status, required: true

    # **Required.**
    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class GetJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the asynchronous job. Use the GetJob
    # operation to check the status of the job and to retrieve its results.
    member job_id : ::String, "jobId", ignore_serialize: true, required: true, http: {location: :label, wire: "jobId"}

    define_shape_methods
  end

  class GetNotifyCodeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the notify code configuration. You can
    # specify either the bare ID or the full Amazon Resource Name (ARN).
    member notify_code_configuration_id : ::String, "notifyCodeConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "notifyCodeConfigurationId"}

    define_shape_methods
  end

  class GetNotifyCodeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The notify code configuration resource.
    member notify_code_configuration : AWS::EndUserMessaging::NotifyCodeConfiguration, "notifyCodeConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during the processing of the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  # Describes an asynchronous job that the service tracks. GetJob returns
  # all of the details of a job.
  class Job
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the asynchronous job. Use the GetJob
    # operation to check the status of the job and to retrieve its results.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current lifecycle status of the job.
    member status : (AWS::EndUserMessaging::JobStatus | ::String), "status", converter: AWS::EndUserMessaging::Converters::JobStatus, required: true

    # **Required.**
    # The type of mutating operation that created the job.
    member operation_type : ::String, "operationType", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The brand profile that the job operates on. This value is absent for
    # operations that create a brand profile.
    member brand_profile_id : ::String, "brandProfileId"

    # A machine-readable code that identifies why the job failed. This value
    # is present only when the job status is FAILED.
    member error_code : ::String, "errorCode"

    # A human-readable description of why the job failed. This value is
    # present only when the job status is FAILED.
    member error_message : ::String, "errorMessage"

    # The resources that were created or updated by the job.
    member resources : ::Array(AWS::EndUserMessaging::JobResource), "resources"

    define_shape_methods
  end

  # Contains information about a resource that was created or updated by an
  # asynchronous job.
  class JobResource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the resource that the job created or updated.
    member resource_type : (AWS::EndUserMessaging::JobResourceType | ::String), "resourceType", converter: AWS::EndUserMessaging::Converters::JobResourceType, required: true

    # **Required.**
    # The identifier of the resource that the job created or updated.
    member resource_id : ::String, "resourceId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", required: true

    define_shape_methods
  end

  # The type of a resource that the job created or updated.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::JobResourceType, JobResourceType,
    {Registration, "REGISTRATION", ""},
    {BrandProfile, "BRAND_PROFILE", ""},
  )

  # Pairs an asynchronous job with the resource identifier from your request
  # that the job processes.
  class JobResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the asynchronous job. Use the GetJob
    # operation to check the status of the job and to retrieve its results.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The identifier from your request that this job is processing.
    member resource_identifier : ::String, "resourceIdentifier", required: true

    define_shape_methods
  end

  # The processing status of an asynchronous job.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::JobStatus, JobStatus,
    {Success, "SUCCESS", ""},
    {Processing, "PROCESSING", ""},
    {Failed, "FAILED", ""},
  )

  # Contains summary information about an asynchronous job in a list
  # response.
  class JobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the asynchronous job. Use the GetJob
    # operation to check the status of the job and to retrieve its results.
    member job_id : ::String, "jobId", required: true

    # **Required.**
    # The current lifecycle status of the job.
    member status : (AWS::EndUserMessaging::JobStatus | ::String), "status", converter: AWS::EndUserMessaging::Converters::JobStatus, required: true

    # **Required.**
    # The type of mutating operation that created the job.
    member operation_type : ::String, "operationType", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The brand profile that the job operates on. This value is absent for
    # operations that create a brand profile.
    member brand_profile_id : ::String, "brandProfileId"

    # A machine-readable code that identifies why the job failed. This value
    # is present only when the job status is FAILED.
    member error_code : ::String, "errorCode"

    # A human-readable description of why the job failed. This value is
    # present only when the job status is FAILED.
    member error_message : ::String, "errorMessage"

    # The resources that were created or updated by the job.
    member resources : ::Array(AWS::EndUserMessaging::JobResource), "resources"

    define_shape_methods
  end

  class ListAgreementAcceptancesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return for each page. The default and
    # the maximum are 100.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next page of results. Specify the nextToken
    # value that a previous response returned.
    member next_token : ::String, "nextToken"

    # The filters to apply to the list. The supported filter names are
    # agreementName and acceptanceStatus.
    member filters : ::Array(AWS::EndUserMessaging::Filter), "filters"

    define_shape_methods
  end

  class ListAgreementAcceptancesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreement acceptances in your account.
    member agreement_acceptances : ::Array(AWS::EndUserMessaging::AgreementAcceptance), "agreementAcceptances", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_acceptances="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListAgreementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return for each page. The default and
    # the maximum are 100.
    member max_results : ::Int32, "maxResults"

    # The token to retrieve the next page of results. Specify the nextToken
    # value that a previous response returned.
    member next_token : ::String, "nextToken"

    # The filters to apply to the list. The supported filter names are
    # agreementName and agreementStatus.
    member filters : ::Array(AWS::EndUserMessaging::Filter), "filters"

    define_shape_methods
  end

  class ListAgreementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreements.
    member agreements : ::Array(AWS::EndUserMessaging::Agreement), "agreements", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreements="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBrandProfileAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBrandProfileAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of brand profile attributes.
    member brand_profile_attributes : ::Array(AWS::EndUserMessaging::BrandProfileAttributeSummary), "brandProfileAttributes", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_attributes="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListBrandProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListBrandProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of brand profiles.
    member brand_profiles : ::Array(AWS::EndUserMessaging::BrandProfileInfo), "brandProfiles", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # Filters the results to jobs that have the specified status.
    member status : (AWS::EndUserMessaging::JobStatus | ::String), "status", converter: AWS::EndUserMessaging::Converters::JobStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # Filters the results to jobs for the specified brand profile.
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, http: {location: :query, wire: "brandProfileId"}

    # Filters the results to jobs of the specified operation type.
    member operation_type : ::String, "operationType", ignore_serialize: true, http: {location: :query, wire: "operationType"}

    define_shape_methods
  end

  class ListJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of asynchronous jobs.
    member jobs : ::Array(AWS::EndUserMessaging::JobSummary), "jobs", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListNotifyCodeConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListNotifyCodeConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of notify code configurations.
    member notify_code_configurations : ::Array(AWS::EndUserMessaging::NotifyCodeConfiguration), "notifyCodeConfigurations", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configurations="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListRegistrationsFromBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    define_shape_methods
  end

  class ListRegistrationsFromBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of registrations that are associated with the brand profile.
    member registration_associations : ::Array(AWS::EndUserMessaging::RegistrationAssociationSummary), "registrationAssociations", required: true

    # The token to retrieve the next page of results. This value is returned
    # when more results are available, and is null when there are no more
    # results to return.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags"

    define_shape_methods
  end

  # The channel that delivers a verification code to the recipient.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::NotifyChannel, NotifyChannel,
    {Text, "TEXT", "Delivers the code in an SMS text message."},
    {Voice, "VOICE", "Delivers the code in a voice call."},
    {Whatsapp, "WHATSAPP", "Delivers the code in a WhatsApp message that uses an authentication\ntemplate."},
  )

  # Contains the settings of a notify code configuration, which is a
  # reusable one-time passcode policy.
  class NotifyCodeConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the notify code configuration.
    member notify_code_configuration_id : ::String, "notifyCodeConfigurationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the notify code configuration.
    member notify_code_configuration_arn : ::String, "notifyCodeConfigurationArn", required: true

    # **Required.**
    # The name of the notify code configuration.
    member notify_code_configuration_name : ::String, "notifyCodeConfigurationName", required: true

    # **Required.**
    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The passcode policy parameters, including the code type, length,
    # validity period, and maximum number of attempts.
    member code_configuration_parameters : AWS::EndUserMessaging::CodeConfigurationParameters, "codeConfigurationParameters"

    # The channel-specific parameters used to render and deliver the
    # one-time passcode. A configuration can carry parameters for every
    # channel at once, and the send route selects the matching channel at
    # send time.
    member channel_parameters : AWS::EndUserMessaging::ChannelParameters, "channelParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration_id="
      @notify_code_configuration_id.inspect(io)
      io << ", notify_code_configuration_arn="
      @notify_code_configuration_arn.inspect(io)
      io << ", notify_code_configuration_name="
      @notify_code_configuration_name.inspect(io)
      io << ", deletion_protection_enabled="
      @deletion_protection_enabled.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", code_configuration_parameters="
      @code_configuration_parameters.inspect(io)
      io << ", channel_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The delivery parameters for the preapproved notify-template route over
  # the SMS or voice channels.
  class NotifyParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The identifier of a preapproved notify template for the SMS or voice
    # channels.
    member notify_template_id : ::String, "notifyTemplateId"

    # The Amazon Polly voice ID used when the notify template is delivered
    # over the voice channel.
    member voice_id : ::String, "voiceId"

    define_shape_methods
  end

  # Specifies how to resolve a conflict between a value in a registration
  # and an existing value in a brand profile attribute.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::OnAttributeConflict, OnAttributeConflict,
    {Replace, "REPLACE", "Replaces the existing attribute value with the registration value. This is\nthe default."},
    {Preserve, "PRESERVE", "Keeps the existing attribute value and ignores the registration value."},
  )

  # Contains summary information about a registration that is associated
  # with a brand profile.
  class RegistrationAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the registration.
    member registration_id : ::String, "registrationId", required: true

    # **Required.**
    # The type of the registration, for example US_TOLL_FREE_REGISTRATION or
    # SENDER_ID.
    member registration_type : ::String, "registrationType", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # Specifies whether smart matching was used to create the association.
    member smart_match_used : ::Bool, "smartMatchUsed", required: true

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # The identifier of the resource that could not be found.
    member resource_id : ::String, "resourceId"

    # The type of the resource that could not be found.
    member resource_type : ::String, "resourceType"

    define_shape_methods
  end

  # The request references a resource that does not exist. Verify that the
  # resource identifier is correct and try your request again.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  class SendNotifyCodeVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The channel used to deliver the one-time passcode to the recipient.
    member channel : (AWS::EndUserMessaging::NotifyChannel | ::String), "channel", converter: AWS::EndUserMessaging::Converters::NotifyChannel, required: true

    # **Required.**
    # The recipient identifier. For the TEXT and VOICE channels, specify an
    # E.164 phone number. For the WhatsApp channel, specify a WhatsApp
    # address.
    member destination_identity : ::String, "destinationIdentity", required: true

    # **Required.**
    # The identity used to send the message, such as a phone number, sender
    # ID, or pool that is owned by your account.
    member origination_identity : ::String, "originationIdentity", required: true

    # The identifier or Amazon Resource Name (ARN) of the notify code
    # configuration that supplies the passcode policy and template defaults.
    # When you do not specify a configuration, you must supply the template
    # in the request.
    member notify_code_configuration : ::String, "notifyCodeConfiguration"

    # The channel-specific parameters used to render and deliver the
    # one-time passcode for this request. The route that is derived from the
    # channel and the origination identity selects the matching channel.
    # When you do not specify channel parameters, the service uses the
    # parameters from the referenced notify code configuration.
    member override_channel_parameters : AWS::EndUserMessaging::ChannelParameters, "overrideChannelParameters"

    # The per-send overrides for the passcode policy parameters, including
    # the code type, length, validity period, and maximum number of
    # attempts. These values override the values from the referenced notify
    # code configuration. When you do not specify a value, the value from
    # the configuration is used, and if neither is set, the service default
    # applies.
    member override_code_configuration_parameters : AWS::EndUserMessaging::CodeConfigurationParameters, "overrideCodeConfigurationParameters"

    # The name of the configuration set used to control how delivery events
    # for the message are handled.
    member configuration_set_name : ::String, "configurationSetName"

    # A map of custom key and value pairs that are propagated to the
    # delivery events for this verification.
    member context : ::Hash(::String, ::String), "context"

    # A caller-supplied reference identifier that binds a send request to a
    # later validate request. Specify the same value in both requests.
    member reference_id : ::String, "referenceId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " channel="
      @channel.inspect(io)
      io << ", destination_identity="
      io << "[REDACTED]"
      io << ", origination_identity="
      @origination_identity.inspect(io)
      io << ", notify_code_configuration="
      @notify_code_configuration.inspect(io)
      io << ", override_channel_parameters="
      io << "[REDACTED]"
      io << ", override_code_configuration_parameters="
      @override_code_configuration_parameters.inspect(io)
      io << ", configuration_set_name="
      @configuration_set_name.inspect(io)
      io << ", context="
      io << "[REDACTED]"
      io << ", reference_id="
      @reference_id.inspect(io)
      io << ">"
    end
  end

  class SendNotifyCodeVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The service-generated identifier for the verification.
    member verification_id : ::String, "verificationId", required: true

    # **Required.**
    # The service-generated identifier for the message that delivers the
    # one-time passcode.
    member message_id : ::String, "messageId", required: true

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request would exceed a service quota for your account.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "message"
  end

  # The lifecycle status of a brand profile.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::Status, Status,
    {Active, "ACTIVE", ""},
    {Blocked, "BLOCKED", ""},
    {Paused, "PAUSED", ""},
    {Cancelled, "CANCELLED", ""},
    {Failed, "FAILED", ""},
  )

  # Describes a tag as a key and value pair that you can associate with a
  # resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The key of the tag.
    member key : ::String, "key", required: true

    # **Required.**
    # The value of the tag.
    member value : ::String, "value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::EndUserMessaging::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The delivery parameters for the text channel, which delivers over SMS or
  # RCS.
  class TextParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The freeform message template used to render the one-time passcode for
    # the SMS or RCS channels. The template must contain the code
    # placeholder.
    member inline_template_body : ::String, "inlineTemplateBody"

    # A map of country-specific parameters that control one-time passcode
    # delivery.
    member destination_country_parameters : ::Hash(::String, ::String), "destinationCountryParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inline_template_body="
      io << "[REDACTED]"
      io << ", destination_country_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because it exceeded the allowed request rate.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :label, wire: "resourceArn"}

    # **Required.**
    # The list of tag keys to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", ignore_serialize: true, required: true, http: {location: :query, wire: "tagKeys", list: true}

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateAgreementAcceptanceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the agreement acceptance. You can specify one
    # of the following:
    #
    # - The bare ID
    # - The full Amazon Resource Name (ARN)
    member acceptance_id : ::String, "acceptanceId", ignore_serialize: true, required: true, http: {location: :label, wire: "acceptanceId"}

    # The new status of the agreement acceptance: WITHDRAWN or ACCEPTED. You
    # can't specify REVOKED, because only AWS revokes agreement acceptances.
    # To change the status from WITHDRAWN to ACCEPTED, you must also specify
    # acceptedAgreementVersion.
    member acceptance_status : (AWS::EndUserMessaging::AcceptanceStatus | ::String), "acceptanceStatus", converter: AWS::EndUserMessaging::Converters::AcceptanceStatus

    # The version of the agreement to accept. It must be the latest version
    # of the agreement. Don't specify it together with an acceptanceStatus
    # of WITHDRAWN.
    member accepted_agreement_version : ::String, "acceptedAgreementVersion"

    define_shape_methods
  end

  class UpdateAgreementAcceptanceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The agreement acceptance after the update.
    member agreement_acceptance : AWS::EndUserMessaging::AgreementAcceptance, "agreementAcceptance", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " agreement_acceptance="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBrandProfileAttributeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", ignore_serialize: true, required: true, http: {location: :label, wire: "attributeName"}

    # The text value of the attribute. This value applies to attributes of
    # type TEXT.
    member attribute_value : ::String, "attributeValue"

    # The binary content for an attribute of type IMAGE or DOCUMENT. The
    # content is base64-encoded when it is sent over the wire.
    member attachment_body : ::Bytes, "attachmentBody", converter: AWS::JSON::Base64Converter

    # A description of the attribute.
    member description : ::String, "description"

    # The category of the attribute.
    member category : ::String, "category"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", attribute_name="
      io << "[REDACTED]"
      io << ", attribute_value="
      io << "[REDACTED]"
      io << ", attachment_body="
      @attachment_body.inspect(io)
      io << ", description="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ">"
    end
  end

  class UpdateBrandProfileAttributeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the brand profile attribute. The name is unique within a
    # brand profile.
    member attribute_name : ::String, "attributeName", required: true

    # **Required.**
    # The type of the attribute. TEXT stores an inline value. IMAGE and
    # DOCUMENT store binary media that you upload.
    member attribute_type : (AWS::EndUserMessaging::BrandProfileAttributeType | ::String), "attributeType", converter: AWS::EndUserMessaging::Converters::BrandProfileAttributeType, required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The text value of the attribute. This value applies to attributes of
    # type TEXT.
    member attribute_value : ::String, "attributeValue"

    # A description of the attribute.
    member description : ::String, "description"

    # The category of the attribute.
    member category : ::String, "category"

    # The MIME content type of the attribute media.
    member media_content_type : ::String, "mediaContentType"

    # The size of the attribute media, in bytes.
    member media_size_bytes : ::Int64, "mediaSizeBytes"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " attribute_name="
      io << "[REDACTED]"
      io << ", attribute_type="
      @attribute_type.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", updated_at="
      @updated_at.inspect(io)
      io << ", attribute_value="
      io << "[REDACTED]"
      io << ", description="
      io << "[REDACTED]"
      io << ", category="
      @category.inspect(io)
      io << ", media_content_type="
      @media_content_type.inspect(io)
      io << ", media_size_bytes="
      @media_size_bytes.inspect(io)
      io << ">"
    end
  end

  class UpdateBrandProfileFromRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The identifier or Amazon Resource Name (ARN) of the registration to
    # import attributes from.
    member registration_id : ::String, "registrationId", required: true

    # Specifies whether to use semantic field mapping between brand profile
    # attributes and registration fields. The default is true. When false,
    # the service maps fields using a fixed set of standard field types.
    member smart_match : ::Bool, "smartMatch"

    # Specifies how the service resolves an attribute that already exists.
    # REPLACE overwrites the existing value with the incoming value.
    # PRESERVE keeps the existing value.
    member on_attribute_conflict : (AWS::EndUserMessaging::OnAttributeConflict | ::String), "onAttributeConflict", converter: AWS::EndUserMessaging::Converters::OnAttributeConflict

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", registration_id="
      @registration_id.inspect(io)
      io << ", smart_match="
      @smart_match.inspect(io)
      io << ", on_attribute_conflict="
      @on_attribute_conflict.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateBrandProfileFromRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the operation. Each result pairs a requested item with
    # the asynchronous job that processes it.
    member results : ::Array(AWS::EndUserMessaging::JobResult), "results", required: true

    define_shape_methods
  end

  class UpdateBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName"

    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    define_shape_methods
  end

  class UpdateBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the brand profile.
    member brand_profile_id : ::String, "brandProfileId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the brand profile.
    member brand_profile_arn : ::String, "brandProfileArn", required: true

    # **Required.**
    # The name of the brand profile. The name can contain alphanumeric
    # characters, underscores, hyphens, and spaces.
    member brand_profile_name : ::String, "brandProfileName", required: true

    # **Required.**
    # The current lifecycle status of the brand profile.
    member status : (AWS::EndUserMessaging::Status | ::String), "status", converter: AWS::EndUserMessaging::Converters::Status, required: true

    # **Required.**
    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled", required: true

    # **Required.**
    # The time when the resource was created, in Unix epoch time.
    member created_at : ::Time, "createdAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time when the resource was last updated, in Unix epoch time.
    member updated_at : ::Time, "updatedAt", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The updated channel-specific parameters used only when you update a
  # notify code configuration. When you omit a channel, that channel's
  # parameters remain unchanged. When you supply a channel, you can clear
  # individual fields by using the empty-string or empty-map sentinel on a
  # member, or drop the whole channel's parameters by clearing every member.
  # These sentinels apply only when you update a configuration; a create
  # request rejects empty values with a validation error.
  class UpdateChannelParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The text-channel parameters to update. Omit this member to leave the
    # text-channel parameters unchanged.
    member text : AWS::EndUserMessaging::UpdateTextParameters, "text"

    # The voice-channel parameters to update. Omit this member to leave the
    # voice-channel parameters unchanged.
    member voice : AWS::EndUserMessaging::UpdateVoiceParameters, "voice"

    # The notify-template-route parameters to update. Omit this member to
    # leave them unchanged.
    member notify : AWS::EndUserMessaging::UpdateNotifyParameters, "notify"

    # The WhatsApp-channel parameters to update. Omit this member to leave
    # the WhatsApp-channel parameters unchanged.
    member whats_app : AWS::EndUserMessaging::UpdateWhatsAppParameters, "whatsApp"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " text="
      io << "[REDACTED]"
      io << ", voice="
      io << "[REDACTED]"
      io << ", notify="
      @notify.inspect(io)
      io << ", whats_app="
      @whats_app.inspect(io)
      io << ">"
    end
  end

  # The loose variant of the passcode policy parameters that is used only
  # when you update a notify code configuration. When you omit a member, its
  # current value is preserved.
  class UpdateCodeConfigurationParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated character set used to generate the one-time passcode. Omit
    # this member to preserve the current value.
    member code_type : (AWS::EndUserMessaging::CodeType | ::String), "codeType", converter: AWS::EndUserMessaging::Converters::CodeType

    # The updated number of characters in the one-time passcode. Valid
    # values range from 4 through 8. Omit this member to preserve the
    # current value.
    member code_length : ::Int32, "codeLength"

    # The updated length of time, in minutes, that the one-time passcode
    # remains valid. Valid values range from 1 through 60. Omit this member
    # to preserve the current value.
    member validity_period_minutes : ::Int32, "validityPeriodMinutes"

    # The updated maximum number of validation attempts that are allowed
    # before the verification is locked. Valid values range from 1 through
    # 5. Omit this member to preserve the current value.
    member max_attempts : ::Int32, "maxAttempts"

    define_shape_methods
  end

  class UpdateNotifyCodeConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the notify code configuration. You can
    # specify either the bare ID or the full Amazon Resource Name (ARN).
    member notify_code_configuration_id : ::String, "notifyCodeConfigurationId", ignore_serialize: true, required: true, http: {location: :label, wire: "notifyCodeConfigurationId"}

    # The name of the notify code configuration.
    member notify_code_configuration_name : ::String, "notifyCodeConfigurationName"

    # The updated passcode policy parameters, including the code type,
    # length, validity period, and maximum number of attempts. When you omit
    # a member, its current value is preserved.
    member code_configuration_parameters : AWS::EndUserMessaging::UpdateCodeConfigurationParameters, "codeConfigurationParameters"

    # The updated channel-specific parameters used to render and deliver the
    # one-time passcode. This is a loose, nested update: when you omit a
    # channel, that channel's parameters remain unchanged. Within a supplied
    # channel, an empty string on a string member, or an empty map on the
    # destination-country parameters, clears the currently stored value, and
    # absent members preserve the current value.
    member channel_parameters : AWS::EndUserMessaging::UpdateChannelParameters, "channelParameters"

    # Specifies whether deletion protection is enabled. When enabled, the
    # resource cannot be deleted until deletion protection is turned off.
    member deletion_protection_enabled : ::Bool, "deletionProtectionEnabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration_id="
      @notify_code_configuration_id.inspect(io)
      io << ", notify_code_configuration_name="
      @notify_code_configuration_name.inspect(io)
      io << ", code_configuration_parameters="
      @code_configuration_parameters.inspect(io)
      io << ", channel_parameters="
      io << "[REDACTED]"
      io << ", deletion_protection_enabled="
      @deletion_protection_enabled.inspect(io)
      io << ">"
    end
  end

  class UpdateNotifyCodeConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The notify code configuration resource.
    member notify_code_configuration : AWS::EndUserMessaging::NotifyCodeConfiguration, "notifyCodeConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " notify_code_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The updated delivery parameters for the preapproved notify-template
  # route. Absent members preserve the current value, and the empty sentinel
  # on a member clears it.
  class UpdateNotifyParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated identifier of a preapproved notify template for the SMS or
    # voice channels. An empty string clears the previously stored value.
    member notify_template_id : ::String, "notifyTemplateId"

    # The updated Amazon Polly voice ID. An empty string clears the
    # previously stored value.
    member voice_id : ::String, "voiceId"

    define_shape_methods
  end

  class UpdateRegistrationsFromBrandProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the brand profile. You can specify either the
    # bare ID or the full Amazon Resource Name (ARN).
    member brand_profile_id : ::String, "brandProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "brandProfileId"}

    # **Required.**
    # The identifiers of the registrations.
    member registration_ids : ::Array(::String), "registrationIds", required: true

    # Specifies whether to use semantic field mapping between brand profile
    # attributes and registration fields. The default is true. When false,
    # the service maps fields using a fixed set of standard field types.
    member smart_match : ::Bool, "smartMatch"

    # Specifies how the service resolves an attribute that already exists.
    # REPLACE overwrites the existing value with the incoming value.
    # PRESERVE keeps the existing value.
    member on_attribute_conflict : (AWS::EndUserMessaging::OnAttributeConflict | ::String), "onAttributeConflict", converter: AWS::EndUserMessaging::Converters::OnAttributeConflict

    # A unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you do not specify a client token, the
    # AWS SDK automatically generates one.
    member client_token : ::String, "clientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " brand_profile_id="
      @brand_profile_id.inspect(io)
      io << ", registration_ids="
      @registration_ids.inspect(io)
      io << ", smart_match="
      @smart_match.inspect(io)
      io << ", on_attribute_conflict="
      @on_attribute_conflict.inspect(io)
      io << ", client_token="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateRegistrationsFromBrandProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The results of the operation. Each result pairs a requested item with
    # the asynchronous job that processes it.
    member results : ::Array(AWS::EndUserMessaging::JobResult), "results", required: true

    define_shape_methods
  end

  # The updated delivery parameters for the text channel. Absent members
  # preserve the current value, and the empty sentinel on a member clears
  # it.
  class UpdateTextParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated freeform SMS or RCS template body. An empty string clears
    # the previously stored value.
    member inline_template_body : ::String, "inlineTemplateBody"

    # The updated map of country-specific parameters that control one-time
    # passcode delivery. An empty map clears the previously stored value.
    member destination_country_parameters : ::Hash(::String, ::String), "destinationCountryParameters"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inline_template_body="
      io << "[REDACTED]"
      io << ", destination_country_parameters="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The updated delivery parameters for the voice channel. Absent members
  # preserve the current value, and the empty sentinel on a member clears
  # it.
  class UpdateVoiceParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated freeform voice template body. An empty string clears the
    # previously stored value.
    member inline_template_body : ::String, "inlineTemplateBody"

    # The updated BCP 47 language code. An empty string clears the
    # previously stored value.
    member language_code : ::String, "languageCode"

    # The updated Amazon Polly voice ID. An empty string clears the
    # previously stored value.
    member voice_id : ::String, "voiceId"

    # The updated format of the voice message body. Valid values are TEXT
    # and SSML. Omit this member to preserve the current value.
    member voice_message_body_text_type : (AWS::EndUserMessaging::VoiceMessageBodyTextType | ::String), "voiceMessageBodyTextType", converter: AWS::EndUserMessaging::Converters::VoiceMessageBodyTextType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inline_template_body="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ", voice_id="
      @voice_id.inspect(io)
      io << ", voice_message_body_text_type="
      @voice_message_body_text_type.inspect(io)
      io << ">"
    end
  end

  # The updated delivery parameters for the WhatsApp channel. Absent members
  # preserve the current value, and the empty sentinel on a member clears
  # it.
  class UpdateWhatsAppParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The updated name of the Meta-approved WhatsApp authentication
    # template. An empty string clears the previously stored value.
    member whats_app_template_name : ::String, "whatsAppTemplateName"

    # The updated BCP 47 language code. An empty string clears the
    # previously stored value.
    member language_code : ::String, "languageCode"

    define_shape_methods
  end

  class ValidateNotifyCodeVerificationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The recipient identifier. For the TEXT and VOICE channels, specify an
    # E.164 phone number. For the WhatsApp channel, specify a WhatsApp
    # address.
    member destination_identity : ::String, "destinationIdentity", required: true

    # The caller-supplied reference identifier used to locate the
    # verification. This value must match the value that you supplied to the
    # SendNotifyCodeVerification operation.
    member reference_id : ::String, "referenceId"

    # **Required.**
    # The one-time passcode that the recipient submitted for validation.
    member code : ::String, "code", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " destination_identity="
      io << "[REDACTED]"
      io << ", reference_id="
      @reference_id.inspect(io)
      io << ", code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateNotifyCodeVerificationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome of the validation attempt. VALID indicates that the
    # submitted passcode matched an active verification. INVALID indicates
    # that the passcode did not match, expired, or exceeded its attempt
    # limit.
    member status : (AWS::EndUserMessaging::VerificationStatus | ::String), "status", converter: AWS::EndUserMessaging::Converters::VerificationStatus, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A summary of the validation failure.
    member message : ::String, "message"

    # A list of the specific failures that were found while validating the
    # input. A member can appear in the list more than once if it failed to
    # satisfy multiple constraints.
    member field_list : ::Array(AWS::EndUserMessaging::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service.
  # Check your request parameters and retry the request.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Describes a field in the request that failed to satisfy the modeled
  # constraints of the service.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A JSONPointer expression to the structure member whose value failed to
    # satisfy the modeled constraints.
    member path : ::String, "path", required: true

    # **Required.**
    # A detailed description of the validation failure.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  # The result of a ValidateNotifyCodeVerification request.
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::VerificationStatus, VerificationStatus,
    {Valid, "VALID", "The submitted code matches an active verification within its validity\nperiod."},
    {Invalid, "INVALID", "The submitted code doesn't match, has expired, or has used all of its\nallowed attempts. If the code expired or has no attempts left, request a\nnew verification code."},
  )

  # The format of the text of a voice message: plain text or Speech
  # Synthesis Markup Language (SSML).
  ::AWS::Core.define_aws_enum(::AWS::EndUserMessaging::VoiceMessageBodyTextType, VoiceMessageBodyTextType,
    {Text, "TEXT", ""},
    {Ssml, "SSML", ""},
  )

  # The delivery parameters for the voice channel.
  class VoiceParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The freeform message template used to render the one-time passcode for
    # the voice channel. The template must contain the code placeholder.
    member inline_template_body : ::String, "inlineTemplateBody"

    # The BCP 47 language code used to render the voice message.
    member language_code : ::String, "languageCode"

    # The Amazon Polly voice ID used for the voice channel.
    member voice_id : ::String, "voiceId"

    # The format of the voice message body. Valid values are TEXT and SSML.
    member voice_message_body_text_type : (AWS::EndUserMessaging::VoiceMessageBodyTextType | ::String), "voiceMessageBodyTextType", converter: AWS::EndUserMessaging::Converters::VoiceMessageBodyTextType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " inline_template_body="
      io << "[REDACTED]"
      io << ", language_code="
      @language_code.inspect(io)
      io << ", voice_id="
      @voice_id.inspect(io)
      io << ", voice_message_body_text_type="
      @voice_message_body_text_type.inspect(io)
      io << ">"
    end
  end

  # The delivery parameters for the WhatsApp channel.
  class WhatsAppParameters
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The name of the Meta-approved WhatsApp authentication template.
    member whats_app_template_name : ::String, "whatsAppTemplateName"

    # The BCP 47 language code used to render the template. This value is
    # required for the WhatsApp channel.
    member language_code : ::String, "languageCode"

    define_shape_methods
  end
end
