require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SocialMessaging
  struct AccessDeniedByMetaExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedByMetaException < ServiceError
    json_error AccessDeniedByMetaExceptionPayload, message: message, message_key: "message"
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  class AssociateWhatsAppBusinessAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Contains the callback access token.
    member signup_callback : AWS::SocialMessaging::WhatsAppSignupCallback, "signupCallback"

    # A JSON object that contains the phone numbers and WhatsApp Business
    # Account to link to your account.
    member setup_finalization : AWS::SocialMessaging::WhatsAppSetupFinalization, "setupFinalization"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " signup_callback="
      @signup_callback.inspect(io)
      io << ", setup_finalization="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociateWhatsAppBusinessAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains your WhatsApp registration status.
    member signup_callback_result : AWS::SocialMessaging::WhatsAppSignupCallbackResult, "signupCallbackResult"

    # The status code for the response.
    member status_code : ::Int32, "statusCode"

    # The ID of the WhatsApp Business Account that was linked to your Amazon
    # Web Services account.
    member linked_whats_app_business_account_id : ::String, "linkedWhatsAppBusinessAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " signup_callback_result="
      io << "[REDACTED]"
      io << ", status_code="
      @status_code.inspect(io)
      io << ", linked_whats_app_business_account_id="
      @linked_whats_app_business_account_id.inspect(io)
      io << ">"
    end
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same
  # time.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "message"
  end

  class CreateWhatsAppDatasetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account to create a dataset for,
    # formatted as `waba-01234567890123456789012345678901`.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class CreateWhatsAppDatasetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Meta-generated dataset ID, a numeric string of 10 to 20 digits.
    member dataset_id : ::String, "datasetId", required: true

    define_shape_methods
  end

  class CreateWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account to associate with this Flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the Flow. Must be unique within the WhatsApp Business
    # Account.
    member flow_name : ::String, "flowName", required: true

    # **Required.**
    # The categories that classify the business purpose of the Flow. At
    # least one category is required.
    member categories : ::Array((AWS::SocialMessaging::MetaFlowCategory | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::SocialMessaging::Converters::MetaFlowCategory), required: true

    # The Flow JSON definition that describes the screens, components, and
    # logic of the Flow. Maximum size is 10 MB.
    member flow_json : ::Bytes, "flowJson", converter: AWS::JSON::Base64Converter

    # Set to `true` to publish the Flow immediately after creation. Requires
    # a valid `flowJson` that passes Meta's validation.
    member publish : ::Bool, "publish"

    # The ID of an existing Flow within the same WhatsApp Business Account
    # to clone.
    member clone_flow_id : ::String, "cloneFlowId"

    # The HTTPS endpoint that Meta calls for a data exchange Flow.
    member endpoint_uri : ::String, "endpointUri"

    define_shape_methods
  end

  class CreateWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier assigned to the Flow by Meta.
    member flow_id : ::String, "flowId"

    # A list of validation errors returned by Meta, if any. Validation
    # errors must be resolved before the Flow can be published.
    member validation_errors : ::Array(::String), "validationErrors"

    define_shape_methods
  end

  class CreateWhatsAppMessageTemplateFromLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The template configuration from Meta's library, including
    # customizations for buttons and body text.
    member meta_library_template : AWS::SocialMessaging::MetaLibraryTemplate, "metaLibraryTemplate", required: true

    # **Required.**
    # The ID of the WhatsApp Business Account to associate with this
    # template.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class CreateWhatsAppMessageTemplateFromLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The numeric ID assigned to the template by Meta.
    member meta_template_id : ::String, "metaTemplateId"

    # The status of the created template (for example, PENDING or APPROVED).
    member template_status : ::String, "templateStatus"

    # The category of the template (for example, UTILITY or MARKETING).
    member category : ::String, "category"

    define_shape_methods
  end

  class CreateWhatsAppMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The complete template definition as a JSON blob.
    member template_definition : ::Bytes, "templateDefinition", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The ID of the WhatsApp Business Account to associate with this
    # template.
    member id : ::String, "id", required: true

    define_shape_methods
  end

  class CreateWhatsAppMessageTemplateMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this media
    # upload.
    member id : ::String, "id", required: true

    member source_s3_file : AWS::SocialMessaging::S3File, "sourceS3File"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", source_s3_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateWhatsAppMessageTemplateMediaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The handle assigned to the uploaded media by Meta, used to reference
    # the media in templates.
    member meta_header_handle : ::String, "metaHeaderHandle"

    define_shape_methods
  end

  class CreateWhatsAppMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The numeric ID assigned to the template by Meta.
    member meta_template_id : ::String, "metaTemplateId"

    # The status of the created template, such as PENDING or APPROVED..
    member template_status : ::String, "templateStatus"

    # The category of the template, such as UTILITY or MARKETING.
    member category : ::String, "category"

    define_shape_methods
  end

  class DeleteWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The unique identifier of the Flow to delete.
    member flow_id : ::String, "flowId", ignore_serialize: true, required: true, http: {location: :query, wire: "flowId"}

    define_shape_methods
  end

  class DeleteWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWhatsAppMessageMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the media file to delete. Use the `mediaId`
    # returned from
    # [PostWhatsAppMessageMedia](https://console.aws.amazon.com/social-messaging/latest/APIReference/API_PostWhatsAppMessageMedia.html).
    member media_id : ::String, "mediaId", ignore_serialize: true, required: true, http: {location: :query, wire: "mediaId"}

    # **Required.**
    # The unique identifier of the originating phone number associated with
    # the media. Phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # to find a phone number's id.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", ignore_serialize: true, required: true, http: {location: :query, wire: "originationPhoneNumberId"}

    define_shape_methods
  end

  class DeleteWhatsAppMessageMediaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Success indicator for deleting the media file.
    member success : ::Bool, "success"

    define_shape_methods
  end

  class DeleteWhatsAppMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The numeric ID of the template assigned by Meta.
    member meta_template_id : ::String, "metaTemplateId", ignore_serialize: true, http: {location: :query, wire: "metaTemplateId"}

    # If true, deletes all language versions of the template.
    member delete_all_languages : ::Bool, "deleteAllLanguages", ignore_serialize: true, http: {location: :query, wire: "deleteAllTemplates"}

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The name of the template to delete.
    member template_name : ::String, "templateName", ignore_serialize: true, required: true, http: {location: :query, wire: "templateName"}

    define_shape_methods
  end

  class DeleteWhatsAppMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteWhatsAppUsernameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number whose username to delete.
    # The phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", ignore_serialize: true, required: true, http: {location: :query, wire: "originationPhoneNumberId"}

    define_shape_methods
  end

  class DeleteWhatsAppUsernameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct DependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # Thrown when performing an action because a dependency would be broken.
  class DependencyException < ServiceError
    json_error DependencyExceptionPayload, message: message, message_key: "message"
  end

  class DeprecateWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the Flow to deprecate.
    member flow_id : ::String, "flowId", required: true

    define_shape_methods
  end

  class DeprecateWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DisassociateWhatsAppBusinessAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of your WhatsApp Business Account. WABA
    # identifiers are formatted as `waba-01234567890123456789012345678901`.
    # Use
    # [ListLinkedWhatsAppBusinessAccounts](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html)
    # to list all WABAs and their details.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    define_shape_methods
  end

  class DisassociateWhatsAppBusinessAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetLinkedWhatsAppBusinessAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier, from Amazon Web Services, of the linked
    # WhatsApp Business Account. WABA identifiers are formatted as
    # `waba-01234567890123456789012345678901`. Use
    # [ListLinkedWhatsAppBusinessAccounts](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html)
    # to list all WABAs and their details.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    define_shape_methods
  end

  class GetLinkedWhatsAppBusinessAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the linked WhatsApp Business Account.
    member account : AWS::SocialMessaging::LinkedWhatsAppBusinessAccount, "account"

    define_shape_methods
  end

  class GetLinkedWhatsAppBusinessAccountPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number. Phone number identifiers
    # are formatted as `phone-number-id-01234567890123456789012345678901`.
    # Use
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # to find a phone number's id.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    define_shape_methods
  end

  class GetLinkedWhatsAppBusinessAccountPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member phone_number : AWS::SocialMessaging::WhatsAppPhoneNumberDetail, "phoneNumber"

    # The WABA identifier linked to the phone number, formatted as
    # `waba-01234567890123456789012345678901`.
    member linked_whats_app_business_account_id : ::String, "linkedWhatsAppBusinessAccountId"

    # The calling settings configured for the phone number. This value is
    # absent when calling is not configured.
    member call_settings : AWS::SocialMessaging::WhatsAppCallSettings, "callSettings"

    define_shape_methods
  end

  class GetWhatsAppBusinessPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number whose business public key to
    # retrieve.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", ignore_serialize: true, required: true, http: {location: :query, wire: "originationPhoneNumberId"}

    define_shape_methods
  end

  class GetWhatsAppBusinessPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The stored PEM-encoded 2048-bit RSA public key.
    member business_public_key : ::String, "businessPublicKey"

    # The signature status of the stored business public key. Valid values
    # are VALID and MISMATCH.
    member business_public_key_signature_status : ::String, "businessPublicKeySignatureStatus"

    define_shape_methods
  end

  class GetWhatsAppCallPermissionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the business phone number for which to
    # retrieve the calling permission. The phone number identifiers are
    # formatted as `phone-number-id-01234567890123456789012345678901`.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # The end user's phone number, in E.164 format, for which to retrieve
    # the calling permission.
    member destination_phone_number : ::String, "destinationPhoneNumber"

    # The business-scoped user identifier (BSUID) of the end user for which
    # to retrieve the calling permission.
    member end_user_bsuid : ::String, "endUserBsuid"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", destination_phone_number="
      io << "[REDACTED]"
      io << ", end_user_bsuid="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWhatsAppCallPermissionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current calling permission state for the end user.
    member permission : AWS::SocialMessaging::WhatsAppCallPermission, "permission", required: true

    # **Required.**
    # The calling actions the business can take with the end user, and any
    # limits that apply to each action.
    member actions : ::Array(AWS::SocialMessaging::WhatsAppCallPermissionAction), "actions", required: true

    define_shape_methods
  end

  class GetWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The unique identifier of the Flow to retrieve.
    member flow_id : ::String, "flowId", ignore_serialize: true, required: true, http: {location: :query, wire: "flowId"}

    define_shape_methods
  end

  class GetWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Flow.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The name of the Flow.
    member flow_name : ::String, "flowName", required: true

    # **Required.**
    # The lifecycle status of the Flow. Valid values are DRAFT, PUBLISHED,
    # DEPRECATED, BLOCKED, and THROTTLED.
    member flow_status : ::String, "flowStatus", required: true

    # The categories that classify the business purpose of the Flow.
    member categories : ::Array((AWS::SocialMessaging::MetaFlowCategory | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::SocialMessaging::Converters::MetaFlowCategory)

    # A list of validation errors from Meta, if any.
    member validation_errors : ::Array(::String), "validationErrors"

    # The version of the Flow JSON schema used by this Flow (for example,
    # 7.3).
    member json_version : ::String, "jsonVersion"

    # The data API version for data exchange endpoint Flows.
    member data_api_version : ::String, "dataApiVersion"

    # The HTTPS endpoint that Meta calls for a data exchange Flow.
    member endpoint_uri : ::String, "endpointUri"

    # The preview URL and its expiration timestamp for testing the Flow.
    member preview : AWS::SocialMessaging::MetaFlowPreviewInfo, "preview"

    # The WhatsApp Business Account information from Meta associated with
    # this Flow.
    member whats_app_business_account : AWS::SocialMessaging::MetaFlowWhatsAppBusinessAccountInfo, "whatsAppBusinessAccount"

    # The Meta application information associated with this Flow.
    member application : AWS::SocialMessaging::MetaFlowApplicationInfo, "application"

    # The health status information for this Flow from Meta.
    member health_status : AWS::SocialMessaging::MetaFlowHealthStatus, "healthStatus"

    define_shape_methods
  end

  class GetWhatsAppFlowPreviewRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The unique identifier of the Flow to preview.
    member flow_id : ::String, "flowId", ignore_serialize: true, required: true, http: {location: :query, wire: "flowId"}

    # Set to `true` to force generation of a new preview URL. Use this if
    # the previous URL has been compromised or you want a fresh expiration
    # period.
    member invalidate : ::Bool, "invalidate", ignore_serialize: true, http: {location: :query, wire: "invalidate"}

    define_shape_methods
  end

  class GetWhatsAppFlowPreviewResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Flow.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The preview URL and its expiration timestamp.
    member preview : AWS::SocialMessaging::MetaFlowPreviewInfo, "preview", required: true

    define_shape_methods
  end

  class GetWhatsAppMessageMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier for the media file.
    member media_id : ::String, "mediaId", required: true

    # **Required.**
    # The unique identifier of the originating phone number for the WhatsApp
    # message media. The phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # to find a phone number's id.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # Set to `True` to get only the metadata for the file.
    member metadata_only : ::Bool, "metadataOnly"

    # The presign url of the media file.
    member destination_s3_presigned_url : AWS::SocialMessaging::S3PresignedUrl, "destinationS3PresignedUrl"

    # The `bucketName` and `key` of the S3 media file.
    member destination_s3_file : AWS::SocialMessaging::S3File, "destinationS3File"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " media_id="
      @media_id.inspect(io)
      io << ", origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", metadata_only="
      @metadata_only.inspect(io)
      io << ", destination_s3_presigned_url="
      io << "[REDACTED]"
      io << ", destination_s3_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetWhatsAppMessageMediaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The MIME type of the media.
    member mime_type : ::String, "mimeType"

    # The size of the media file, in KB.
    member file_size : ::Int64, "fileSize"

    define_shape_methods
  end

  class GetWhatsAppMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The numeric ID of the template assigned by Meta.
    member meta_template_id : ::String, "metaTemplateId", ignore_serialize: true, http: {location: :query, wire: "metaTemplateId"}

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this template.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # The name of the message template. Use together with
    # `templateLanguageCode` as an alternative to `metaTemplateId` to
    # identify a template.
    member template_name : ::String, "templateName", ignore_serialize: true, http: {location: :query, wire: "templateName"}

    # The language code of the message template (for example, `en` or
    # `en_US`). Use together with `templateName` as an alternative to
    # `metaTemplateId` to identify a template.
    member template_language_code : ::String, "templateLanguageCode", ignore_serialize: true, http: {location: :query, wire: "templateLanguageCode"}

    define_shape_methods
  end

  class GetWhatsAppMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The complete template definition as a JSON string (maximum 6000
    # characters).
    member template : ::String, "template"

    define_shape_methods
  end

  struct InternalServiceExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request processing has failed because of an unknown error,
  # exception, or failure.
  class InternalServiceException < ServiceError
    json_error InternalServiceExceptionPayload, message: message, message_key: "message"
  end

  struct InvalidParametersExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # One or more parameters provided to the action are not valid.
  class InvalidParametersException < ServiceError
    json_error InvalidParametersExceptionPayload, message: message, message_key: "message"
  end

  # Configuration options for customizing the body content of a template
  # from Meta's library.
  class LibraryTemplateBodyInputs
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # When true, includes a contact number in the template body.
    member add_contact_number : ::Bool, "addContactNumber"

    # When true, includes a "learn more" link in the template body.
    member add_learn_more_link : ::Bool, "addLearnMoreLink"

    # When true, includes security recommendations in the template body.
    member add_security_recommendation : ::Bool, "addSecurityRecommendation"

    # When true, includes a package tracking link in the template body.
    member add_track_package_link : ::Bool, "addTrackPackageLink"

    # The number of minutes until a verification code or OTP expires.
    member code_expiration_minutes : ::Int32, "codeExpirationMinutes"

    define_shape_methods
  end

  # Configuration options for customizing buttons in a template from Meta's
  # library.
  class LibraryTemplateButtonInput
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The type of button (for example, QUICK_REPLY, CALL, or URL).
    member type_ : ::String, "type"

    # The phone number in E.164 format for CALL-type buttons.
    member phone_number : ::String, "phoneNumber"

    # The URL with dynamic parameters for URL-type buttons.
    member url : ::Hash(::String, ::String), "url"

    # The type of one-time password for OTP buttons.
    member otp_type : ::String, "otpType"

    # When true, indicates acceptance of zero-tap terms for the button.
    member zero_tap_terms_accepted : ::Bool, "zeroTapTermsAccepted"

    # List of supported applications for this button type.
    member supported_apps : ::Array(::Hash(::String, ::String)), "supportedApps"

    define_shape_methods
  end

  # Defines a button in a template from Meta's library.
  class LibraryTemplateButtonList
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of button (for example, QUICK_REPLY, CALL, or URL).
    member type_ : ::String, "type"

    # The text displayed on the button (maximum 40 characters).
    member text : ::String, "text"

    # The phone number in E.164 format for CALL-type buttons.
    member phone_number : ::String, "phoneNumber"

    # The URL for URL-type buttons.
    member url : ::String, "url"

    # The type of one-time password for OTP buttons.
    member otp_type : ::String, "otpType"

    # When true, indicates acceptance of zero-tap terms for the button.
    member zero_tap_terms_accepted : ::Bool, "zeroTapTermsAccepted"

    # List of supported applications for this button type.
    member supported_apps : ::Array(::Hash(::String, ::String)), "supportedApps"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied because it would exceed one or more service
  # quotas or limits.
  class LimitExceededException < ServiceError
    json_error LimitExceededExceptionPayload, message: message, message_key: "message"
  end

  # The details of your linked WhatsApp Business Account.
  class LinkedWhatsAppBusinessAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the linked WhatsApp Business Account.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the linked WhatsApp Business Account, formatted as
    # `waba-01234567890123456789012345678901`.
    member id : ::String, "id", required: true

    # **Required.**
    # The WhatsApp Business Account ID from meta.
    member waba_id : ::String, "wabaId", required: true

    # **Required.**
    # The registration status of the linked WhatsApp Business Account.
    member registration_status : (AWS::SocialMessaging::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SocialMessaging::Converters::RegistrationStatus, required: true

    # **Required.**
    # The date the WhatsApp Business Account was linked.
    member link_date : ::Time, "linkDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the linked WhatsApp Business Account.
    member waba_name : ::String, "wabaName", required: true

    # **Required.**
    # The event destinations for the linked WhatsApp Business Account.
    member event_destinations : ::Array(AWS::SocialMessaging::WhatsAppBusinessAccountEventDestination), "eventDestinations", required: true

    # **Required.**
    # The phone numbers associated with the Linked WhatsApp Business
    # Account.
    member phone_numbers : ::Array(AWS::SocialMessaging::WhatsAppPhoneNumberSummary), "phoneNumbers", required: true

    # The onboarding status for the Marketing Messages API. This value is
    # fetched from Meta and indicates whether the WhatsApp Business Account
    # is onboarded for Meta's Marketing Messages API.
    member marketing_messages_onboarding_status : ::String, "marketingMessagesOnboardingStatus"

    # The Direct Send enforcement status for the WhatsApp Business Account.
    # Enforcement applies when an account repeatedly sends messages in a
    # category that does not match the content. This field is not present
    # when no enforcement is active.
    member direct_send_enforcement_status : ::String, "directSendEnforcementStatus"

    # The time when the current Direct Send enforcement is expected to lift.
    # This field is not present for permanent enforcement or when no
    # enforcement is active.
    member direct_send_enforcement_status_expires_at : ::Time, "directSendEnforcementStatusExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The Meta Conversions API dataset ID associated with this WhatsApp
    # Business Account. This value is a numeric string of 10 to 20 digits.
    # This field is not present when no dataset has been created for this
    # account.
    member dataset_id : ::String, "datasetId"

    define_shape_methods
  end

  # Contains your WhatsApp registration status and details of any
  # unregistered WhatsApp phone number.
  class LinkedWhatsAppBusinessAccountIdMetaData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of your account.
    member account_name : ::String, "accountName"

    # The registration status of the linked WhatsApp Business Account.
    member registration_status : (AWS::SocialMessaging::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SocialMessaging::Converters::RegistrationStatus

    # The details for unregistered WhatsApp phone numbers.
    member unregistered_whats_app_phone_numbers : ::Array(AWS::SocialMessaging::WhatsAppPhoneNumberDetail), "unregisteredWhatsAppPhoneNumbers"

    # The Amazon Resource Name (ARN) of the WhatsApp Business Account ID.
    member waba_id : ::String, "wabaId"

    define_shape_methods
  end

  # The details of a linked WhatsApp Business Account.
  class LinkedWhatsAppBusinessAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the linked WhatsApp Business Account.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The ID of the linked WhatsApp Business Account, formatted as
    # `waba-01234567890123456789012345678901`.
    member id : ::String, "id", required: true

    # **Required.**
    # The WhatsApp Business Account ID provided by Meta.
    member waba_id : ::String, "wabaId", required: true

    # **Required.**
    # The registration status of the linked WhatsApp Business Account.
    member registration_status : (AWS::SocialMessaging::RegistrationStatus | ::String), "registrationStatus", converter: AWS::SocialMessaging::Converters::RegistrationStatus, required: true

    # **Required.**
    # The date the WhatsApp Business Account was linked.
    member link_date : ::Time, "linkDate", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The name of the linked WhatsApp Business Account.
    member waba_name : ::String, "wabaName", required: true

    # **Required.**
    # The event destinations for the linked WhatsApp Business Account.
    member event_destinations : ::Array(AWS::SocialMessaging::WhatsAppBusinessAccountEventDestination), "eventDestinations", required: true

    # The onboarding status for the Marketing Messages API. This value is
    # fetched from Meta and indicates whether the WhatsApp Business Account
    # is onboarded for Meta's Marketing Messages API.
    member marketing_messages_onboarding_status : ::String, "marketingMessagesOnboardingStatus"

    # The Direct Send enforcement status for the WhatsApp Business Account.
    # Enforcement applies when an account repeatedly sends messages in a
    # category that does not match the content. This field is not present
    # when no enforcement is active.
    member direct_send_enforcement_status : ::String, "directSendEnforcementStatus"

    # The time when the current Direct Send enforcement is expected to lift.
    # This field is not present for permanent enforcement or when no
    # enforcement is active.
    member direct_send_enforcement_status_expires_at : ::Time, "directSendEnforcementStatusExpiresAt", converter: AWS::JSON::EpochSecondsConverter

    # The Meta Conversions API dataset ID associated with this WhatsApp
    # Business Account. This value is a numeric string of 10 to 20 digits.
    # This field is not present when no dataset has been created for this
    # account.
    member dataset_id : ::String, "datasetId"

    define_shape_methods
  end

  class ListLinkedWhatsAppBusinessAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The next token for pagination.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListLinkedWhatsAppBusinessAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of WhatsApp Business Accounts linked to your Amazon Web
    # Services account.
    member linked_accounts : ::Array(AWS::SocialMessaging::LinkedWhatsAppBusinessAccountSummary), "linkedAccounts"

    # The next token for pagination.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to retrieve the tags
    # from.
    member resource_arn : ::String, "resourceArn", ignore_serialize: true, required: true, http: {location: :query, wire: "resourceArn"}

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code of the response.
    member status_code : ::Int32, "statusCode"

    # The tags for the resource.
    member tags : ::Array(AWS::SocialMessaging::Tag), "tags"

    define_shape_methods
  end

  class ListWhatsAppFlowAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The unique identifier of the Flow whose assets to list.
    member flow_id : ::String, "flowId", ignore_serialize: true, required: true, http: {location: :query, wire: "flowId"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWhatsAppFlowAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Flow assets with download URLs.
    member flow_assets : ::Array(AWS::SocialMessaging::MetaFlowAsset), "flowAssets", required: true

    # The token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWhatsAppFlowsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account to list Flows for.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page.
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWhatsAppFlowsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of Flow summaries.
    member flows : ::Array(AWS::SocialMessaging::MetaFlowSummary), "flows", required: true

    # The token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWhatsAppMessageTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account to list templates for.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # The token for the next page of results.
    member next_token : ::String, "nextToken", ignore_serialize: true, http: {location: :query, wire: "nextToken"}

    # The maximum number of results to return per page (1-100).
    member max_results : ::Int32, "maxResults", ignore_serialize: true, http: {location: :query, wire: "maxResults"}

    define_shape_methods
  end

  class ListWhatsAppMessageTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of template summaries.
    member templates : ::Array(AWS::SocialMessaging::TemplateSummary), "templates"

    # The token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWhatsAppTemplateLibraryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token for the next page of results.
    member next_token : ::String, "nextToken"

    # The maximum number of results to return per page (1-100).
    member max_results : ::Int32, "maxResults"

    # **Required.**
    # The ID of the WhatsApp Business Account to list library templates for.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # Map of filters to apply (searchKey, topic, usecase, industry,
    # language).
    member filters : ::Hash(::String, ::String), "filters"

    define_shape_methods
  end

  class ListWhatsAppTemplateLibraryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of templates from Meta's library.
    member meta_library_templates : ::Array(AWS::SocialMessaging::MetaLibraryTemplateDefinition), "metaLibraryTemplates"

    # The token to retrieve the next page of results, if any.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListWhatsAppUsernameSuggestionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number to list username suggestions
    # for. The phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", ignore_serialize: true, required: true, http: {location: :query, wire: "originationPhoneNumberId"}

    define_shape_methods
  end

  class ListWhatsAppUsernameSuggestionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The usernames that Meta reserved for the business portfolio. The list
    # is empty when there are none.
    member meta_username_suggestions : ::Array(::String), "metaUsernameSuggestions", required: true

    define_shape_methods
  end

  # Contains the Meta application metadata associated with a WhatsApp Flow.
  class MetaFlowApplicationInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the Meta application.
    member name : ::String, "name", required: true

    # **Required.**
    # The unique identifier of the Meta application.
    member id : ::String, "id", required: true

    # The URL link for the Meta application.
    member link : ::String, "link"

    define_shape_methods
  end

  # Represents a single asset file associated with a WhatsApp Flow,
  # including a presigned download URL.
  class MetaFlowAsset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The filename of the asset (for example, flow.json).
    member name : ::String, "name", required: true

    # **Required.**
    # The type of asset. Currently the only supported value is FLOW_JSON.
    member asset_type : ::String, "assetType", required: true

    # **Required.**
    # A presigned URL from Meta for downloading the asset. The URL expires
    # after a short period.
    member download_url : ::String, "downloadUrl", required: true

    define_shape_methods
  end

  # The category that classifies the business purpose of a WhatsApp Flow.
  ::AWS::Core.define_aws_enum(::AWS::SocialMessaging::MetaFlowCategory, MetaFlowCategory,
    {SignUp, "SIGN_UP", ""},
    {SignIn, "SIGN_IN", ""},
    {AppointmentBooking, "APPOINTMENT_BOOKING", ""},
    {LeadGeneration, "LEAD_GENERATION", ""},
    {Shopping, "SHOPPING", ""},
    {ContactUs, "CONTACT_US", ""},
    {CustomerSupport, "CUSTOMER_SUPPORT", ""},
    {Survey, "SURVEY", ""},
    {Other, "OTHER", ""},
  )

  # Represents a single entity in the health status check for a WhatsApp
  # Flow.
  class MetaFlowHealthEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of entity (for example, FLOW, WABA, BUSINESS, or APP).
    member entity_type : ::String, "entityType", required: true

    # **Required.**
    # The unique identifier of the entity.
    member id : ::String, "id", required: true

    # **Required.**
    # The messaging availability status for this entity (for example,
    # AVAILABLE, LIMITED, or BLOCKED).
    member can_send_message : ::String, "canSendMessage", required: true

    define_shape_methods
  end

  # Contains the overall health status and per-entity breakdown for a
  # WhatsApp Flow.
  class MetaFlowHealthStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The overall messaging availability status (for example, AVAILABLE,
    # LIMITED, or BLOCKED).
    member can_send_message : ::String, "canSendMessage", required: true

    # A list of health status entities with per-entity availability
    # information.
    member entities : ::Array(AWS::SocialMessaging::MetaFlowHealthEntity), "entities"

    define_shape_methods
  end

  # Contains the preview URL for testing a WhatsApp Flow and its expiration
  # timestamp.
  class MetaFlowPreviewInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The web URL for previewing the Flow. Can be shared with stakeholders
    # for review.
    member preview_url : ::String, "previewUrl", required: true

    # **Required.**
    # The timestamp when the preview URL expires.
    member expires_at : ::String, "expiresAt", required: true

    define_shape_methods
  end

  # Contains summary information about a WhatsApp Flow, including its ID,
  # name, status, and categories.
  class MetaFlowSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the Flow assigned by Meta.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The name of the Flow.
    member flow_name : ::String, "flowName", required: true

    # **Required.**
    # The lifecycle status of the Flow (DRAFT, PUBLISHED, DEPRECATED,
    # BLOCKED, or THROTTLED).
    member flow_status : ::String, "flowStatus", required: true

    # **Required.**
    # The categories that classify the business purpose of the Flow.
    member flow_categories : ::Array((AWS::SocialMessaging::MetaFlowCategory | ::String)), "flowCategories", converter: ::JSON::ArrayConverter(AWS::SocialMessaging::Converters::MetaFlowCategory), required: true

    # **Required.**
    # A list of validation errors from Meta, if any.
    member validation_errors : ::Array(::String), "validationErrors", required: true

    define_shape_methods
  end

  # Contains WhatsApp Business Account metadata associated with a Flow, as
  # returned by Meta.
  class MetaFlowWhatsAppBusinessAccountInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The WhatsApp Business Account ID from Meta.
    member id : ::String, "id", required: true

    # **Required.**
    # The name of the WhatsApp Business Account.
    member name : ::String, "name", required: true

    # The currency code for the WhatsApp Business Account (for example,
    # USD).
    member currency : ::String, "currency"

    # The timezone ID for the WhatsApp Business Account.
    member timezone_id : ::String, "timezoneId"

    # The message template namespace for the WhatsApp Business Account.
    member message_template_namespace : ::String, "messageTemplateNamespace"

    define_shape_methods
  end

  # Represents a template from Meta's library with customization options.
  class MetaLibraryTemplate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name to assign to the template.
    member template_name : ::String, "templateName", required: true

    # **Required.**
    # The name of the template in Meta's library.
    member library_template_name : ::String, "libraryTemplateName", required: true

    # **Required.**
    # The category of the template (for example, UTILITY or MARKETING).
    member template_category : ::String, "templateCategory", required: true

    # **Required.**
    # The language code for the template (for example, en_US).
    member template_language : ::String, "templateLanguage", required: true

    # Button customizations for the template.
    member library_template_button_inputs : ::Array(AWS::SocialMessaging::LibraryTemplateButtonInput), "libraryTemplateButtonInputs"

    # Body text customizations for the template.
    member library_template_body_inputs : AWS::SocialMessaging::LibraryTemplateBodyInputs, "libraryTemplateBodyInputs"

    define_shape_methods
  end

  # Defines the complete structure and content of a template in Meta's
  # library.
  class MetaLibraryTemplateDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the template.
    member template_name : ::String, "templateName"

    # The language code for the template (for example, en_US).
    member template_language : ::String, "templateLanguage"

    # The category of the template (for example, UTILITY or MARKETING).
    member template_category : ::String, "templateCategory"

    # The topic or subject matter of the template.
    member template_topic : ::String, "templateTopic"

    # The intended use case for the template.
    member template_use_case : ::String, "templateUseCase"

    # The industries the template is designed for.
    member template_industry : ::Array(::String), "templateIndustry"

    # The header text of the template.
    member template_header : ::String, "templateHeader"

    # The body text of the template.
    member template_body : ::String, "templateBody"

    # The buttons included in the template.
    member template_buttons : ::Array(AWS::SocialMessaging::LibraryTemplateButtonList), "templateButtons"

    # The ID of the template in Meta's library.
    member template_id : ::String, "templateId"

    # Example parameter values for the template body, used to demonstrate
    # how dynamic content appears in the template.
    member template_body_example_params : ::Array(::String), "templateBodyExampleParams"

    define_shape_methods
  end

  class PostWhatsAppMessageMediaRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the phone number to associate with the WhatsApp media file.
    # The phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # to find a phone number's id.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # The source presign url of the media file.
    member source_s3_presigned_url : AWS::SocialMessaging::S3PresignedUrl, "sourceS3PresignedUrl"

    # The source S3 url for the media file.
    member source_s3_file : AWS::SocialMessaging::S3File, "sourceS3File"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", source_s3_presigned_url="
      io << "[REDACTED]"
      io << ", source_s3_file="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PostWhatsAppMessageMediaResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the posted WhatsApp message.
    member media_id : ::String, "mediaId"

    define_shape_methods
  end

  class PublishWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the Flow to publish.
    member flow_id : ::String, "flowId", required: true

    define_shape_methods
  end

  class PublishWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutWhatsAppBusinessAccountEventDestinationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of your WhatsApp Business Account. WABA
    # identifiers are formatted as `waba-01234567890123456789012345678901`.
    # Use
    # [ListLinkedWhatsAppBusinessAccounts](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_ListLinkedWhatsAppBusinessAccounts.html)
    # to list all WABAs and their details.
    member id : ::String, "id", required: true

    # **Required.**
    # An array of `WhatsAppBusinessAccountEventDestination` event
    # destinations.
    member event_destinations : ::Array(AWS::SocialMessaging::WhatsAppBusinessAccountEventDestination), "eventDestinations", required: true

    define_shape_methods
  end

  class PutWhatsAppBusinessAccountEventDestinationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class PutWhatsAppBusinessPublicKeyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number to associate with the
    # business public key.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # The PEM-encoded 2048-bit RSA public key to set. Mutually exclusive
    # with `kmsKeyArn`.
    member business_public_key : ::String, "businessPublicKey"

    # The ARN of a customer managed asymmetric RSA key in Amazon Web
    # Services KMS. Mutually exclusive with `businessPublicKey`.
    member kms_key_arn : ::String, "kmsKeyArn"

    define_shape_methods
  end

  class PutWhatsAppBusinessPublicKeyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SocialMessaging::RegistrationStatus, RegistrationStatus,
    {Complete, "COMPLETE", ""},
    {Incomplete, "INCOMPLETE", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The resource was not found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "message"
  end

  # Contains information for the S3 bucket that contains media files.
  class S3File
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The bucket name.
    member bucket_name : ::String, "bucketName", required: true

    # **Required.**
    # The S3 key prefix that defines the storage location of your media
    # files. The prefix works like a folder path in S3, and is combined with
    # the WhatsApp mediaId to create the final file path.
    #
    # For example, if a media file's WhatsApp mediaId is `123.ogg`, and the
    # key is `audio/example.ogg`, the final file path is
    # `audio/example.ogg123.ogg`.
    #
    # For the same mediaId, a key of `audio/` results in the file path
    # `audio/123.ogg`.
    member key : ::String, "key", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " bucket_name="
      io << "[REDACTED]"
      io << ", key="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # You can use presigned URLs to grant time-limited access to objects in
  # Amazon S3 without updating your bucket policy. For more information, see
  # [Working with presigned
  # URLs](https://docs.aws.amazon.com/AmazonS3/latest/userguide/using-presigned-url.html)
  # in the *Amazon S3 User Guide*.
  class S3PresignedUrl
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The presign url to the object.
    member url : ::String, "url", required: true

    # **Required.**
    # A map of headers and their values. You must specify the `Content-Type`
    # header when using `PostWhatsAppMessageMedia`. For a list of common
    # headers, see [Common Request
    # Headers](https://docs.aws.amazon.com/AmazonS3/latest/API/RESTCommonRequestHeaders.html)
    # in the *Amazon S3 API Reference*
    member headers : ::Hash(::String, ::String), "headers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " url="
      io << "[REDACTED]"
      io << ", headers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendWhatsAppCallEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the origination phone number for the call.
    # The phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # **Required.**
    # The version of the Meta Graph API to use for the request.
    member meta_api_version : ::String, "metaApiVersion", required: true

    # **Required.**
    # The call event payload to send, as a JSON blob in the format defined
    # by the Meta calling API.
    member call_event : ::Bytes, "callEvent", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", meta_api_version="
      @meta_api_version.inspect(io)
      io << ", call_event="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendWhatsAppCallEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier that Meta assigns to the call.
    member call_id : ::String, "callId", required: true

    define_shape_methods
  end

  class SendWhatsAppConversionEventRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with the dataset,
    # formatted as `waba-01234567890123456789012345678901`.
    member id : ::String, "id", required: true

    # **Required.**
    # The Meta-generated dataset ID to send the event to.
    member dataset_id : ::String, "datasetId", required: true

    # **Required.**
    # The raw Meta Conversions API event payload as a JSON blob. See [Meta's
    # server event
    # parameters](https://developers.facebook.com/docs/marketing-api/conversions-api/parameters/server-event)
    # for the supported format.
    member event_data : ::Bytes, "eventData", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", dataset_id="
      @dataset_id.inspect(io)
      io << ", event_data="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SendWhatsAppConversionEventResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the conversion event request.
    member request_id : ::String, "requestId", required: true

    define_shape_methods
  end

  class SendWhatsAppMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the phone number used to send the WhatsApp message. If you
    # are sending a media file only the `originationPhoneNumberId` used to
    # upload the file can be used. Phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # to find a phone number's id.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # **Required.**
    # The message to send through WhatsApp. The length is in KB. The message
    # field passes through a WhatsApp Message object, see
    # [Messages](https://developers.facebook.com/docs/whatsapp/cloud-api/reference/messages)
    # in the *WhatsApp Business Platform Cloud API Reference*.
    member message : ::Bytes, "message", converter: AWS::JSON::Base64Converter, required: true

    # **Required.**
    # The API version for the request formatted as `v{VersionNumber}`. For a
    # list of supported API versions and Amazon Web Services Regions, see
    # [Amazon Web Services End User Messaging Social API Service
    # Endpoints](https://docs.aws.amazon.com/general/latest/gr/end-user-messaging.html)
    # in the *Amazon Web Services General Reference*.
    member meta_api_version : ::String, "metaApiVersion", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", message="
      io << "[REDACTED]"
      io << ", meta_api_version="
      @meta_api_version.inspect(io)
      io << ">"
    end
  end

  class SendWhatsAppMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the message.
    member message_id : ::String, "messageId"

    define_shape_methods
  end

  # The tag for a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag key.
    member key : ::String, "key", required: true

    # The tag value.
    member value : ::String, "value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to tag.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The tags to add to the resource.
    member tags : ::Array(AWS::SocialMessaging::Tag), "tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code of the tag resource operation.
    member status_code : ::Int32, "statusCode"

    define_shape_methods
  end

  # Provides a summary of a WhatsApp message template's key attributes.
  class TemplateSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the template.
    member template_name : ::String, "templateName"

    # The numeric ID assigned to the template by Meta.
    member meta_template_id : ::String, "metaTemplateId"

    # The current status of the template (for example, APPROVED, PENDING, or
    # REJECTED).
    member template_status : ::String, "templateStatus"

    # The quality score assigned to the template by Meta.
    member template_quality_score : ::String, "templateQualityScore"

    # The language code of the template (for example, en_US).
    member template_language : ::String, "templateLanguage"

    # The category of the template (for example, UTILITY or MARKETING).
    member template_category : ::String, "templateCategory"

    # The source of the template. A value of AUTO_GENERATED indicates that
    # the template was created automatically from a message that you sent.
    # This field is not present for templates that you created manually.
    member template_source : ::String, "templateSource"

    # The category that the template content actually belongs to, when it
    # differs from the template's current category. This field is present
    # only when the template has been flagged as miscategorized.
    member correct_category : ::String, "correctCategory"

    define_shape_methods
  end

  struct ThrottledRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottledRequestException < ServiceError
    json_error ThrottledRequestExceptionPayload, message: message, message_key: "message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to remove tags from.
    member resource_arn : ::String, "resourceArn", required: true

    # **Required.**
    # The keys of the tags to remove from the resource.
    member tag_keys : ::Array(::String), "tagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status code of the untag resource operation.
    member status_code : ::Int32, "statusCode"

    define_shape_methods
  end

  class UpdateLinkedWhatsAppBusinessAccountPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number to update. The phone number
    # identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`.
    member id : ::String, "id", ignore_serialize: true, required: true, http: {location: :query, wire: "id"}

    # **Required.**
    # The calling settings to apply to the phone number.
    member call_settings : AWS::SocialMessaging::WhatsAppCallSettings, "callSettings", required: true

    define_shape_methods
  end

  class UpdateLinkedWhatsAppBusinessAccountPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the phone number that was updated.
    member phone_number_id : ::String, "phoneNumberId", required: true

    define_shape_methods
  end

  class UpdateWhatsAppFlowAssetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the Flow whose assets to update.
    member flow_id : ::String, "flowId", required: true

    # **Required.**
    # The updated Flow JSON definition. Maximum size is 10 MB.
    member flow_json : ::Bytes, "flowJson", converter: AWS::JSON::Base64Converter, required: true

    define_shape_methods
  end

  class UpdateWhatsAppFlowAssetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of validation errors returned by Meta, if any. Validation
    # errors must be resolved before the Flow can be published.
    member validation_errors : ::Array(::String), "validationErrors"

    define_shape_methods
  end

  class UpdateWhatsAppFlowRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this Flow.
    member id : ::String, "id", required: true

    # **Required.**
    # The unique identifier of the Flow to update.
    member flow_id : ::String, "flowId", required: true

    # The updated name for the Flow.
    member flow_name : ::String, "flowName"

    # The updated categories for the Flow.
    member categories : ::Array((AWS::SocialMessaging::MetaFlowCategory | ::String)), "categories", converter: ::JSON::ArrayConverter(AWS::SocialMessaging::Converters::MetaFlowCategory)

    # The updated HTTPS endpoint for a data exchange Flow.
    member endpoint_uri : ::String, "endpointUri"

    # The ID of the Meta application to attach to the Flow.
    member meta_app_id : ::String, "metaAppId"

    define_shape_methods
  end

  class UpdateWhatsAppFlowResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWhatsAppMessageTemplateRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the WhatsApp Business Account associated with this template.
    member id : ::String, "id", required: true

    # The numeric ID of the template assigned by Meta.
    member meta_template_id : ::String, "metaTemplateId"

    # The name of the message template. Use together with
    # `templateLanguageCode` as an alternative to `metaTemplateId` to
    # identify a template.
    member template_name : ::String, "templateName"

    # The language code of the message template (for example, `en` or
    # `en_US`). Use together with `templateName` as an alternative to
    # `metaTemplateId` to identify a template.
    member template_language_code : ::String, "templateLanguageCode"

    # The format specification for parameters in the template, this can be
    # either 'named' or 'positional'.
    member parameter_format : ::String, "parameterFormat"

    # The new category for the template (for example, UTILITY or MARKETING).
    member template_category : ::String, "templateCategory"

    # The updated components of the template as a JSON blob (maximum 3000
    # characters).
    member template_components : ::Bytes, "templateComponents", converter: AWS::JSON::Base64Converter

    # When true, disables click tracking for call-to-action URL buttons in
    # the template.
    member cta_url_link_tracking_opted_out : ::Bool, "ctaUrlLinkTrackingOptedOut"

    define_shape_methods
  end

  class UpdateWhatsAppMessageTemplateResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateWhatsAppUsernameRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the phone number to set the username for. The
    # phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use
    # `GetLinkedWhatsAppBusinessAccount` to find a phone number's ID.
    member origination_phone_number_id : ::String, "originationPhoneNumberId", required: true

    # **Required.**
    # The username to adopt. A username is 3 to 35 characters long and can
    # contain only lowercase letters (a-z), digits (0-9), periods (.), and
    # underscores (_). It must contain at least one letter, can't start or
    # end with a period or contain two consecutive periods, can't start with
    # `www`, and can't end with a domain suffix such as `.com`.
    #
    # Usernames are compared without regard to case. Meta can reject a
    # username that meets these rules. If a Facebook Page or Instagram
    # account already uses the username, you must link your phone number to
    # that account first.
    member username : ::String, "username", required: true

    # What to do when another phone number in the same business portfolio
    # already uses the username. Valid values are `none` and
    # `force_transfer`. With `none`, the default, the request fails. With
    # `force_transfer`, the username moves from the other phone number to
    # this one.
    member transfer_action : ::String, "transferAction"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origination_phone_number_id="
      @origination_phone_number_id.inspect(io)
      io << ", username="
      io << "[REDACTED]"
      io << ", transfer_action="
      @transfer_action.inspect(io)
      io << ">"
    end
  end

  class UpdateWhatsAppUsernameResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The status of the username. Valid values are `approved`, when WhatsApp
    # users can see the username, and `reserved`, when the username is held
    # for the phone number but not yet visible.
    member status : ::String, "status"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "message"

    define_shape_methods
  end

  # The request contains an invalid parameter value.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # The registration details for a linked phone number.
  class WabaPhoneNumberSetupFinalization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The unique identifier of the originating phone number associated with
    # the media. Phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`. Use the
    # [GetLinkedWhatsAppBusinessAccount](https://docs.aws.amazon.com/social-messaging/latest/APIReference/API_GetLinkedWhatsAppBusinessAccount.html)
    # API action to find a phone number's id.
    member id : ::String, "id", required: true

    # **Required.**
    # The PIN to use for two-step verification. To reset your PIN follow the
    # directions in [Updating
    # PIN](https://developers.facebook.com/docs/whatsapp/cloud-api/reference/two-step-verification/#updating-pin)
    # in the *WhatsApp Business Platform Cloud API Reference*.
    member two_factor_pin : ::String, "twoFactorPin", required: true

    # The two letter ISO region for the location of where Meta will store
    # data.
    #
    # **Asia–Pacific (APAC)**
    #
    # - Australia **AU**
    # - Indonesia **ID**
    # - India **IN**
    # - Japan **JP**
    # - Singapore **SG**
    # - South Korea **KR**
    #
    # **Europe**
    #
    # - Germany **DE**
    # - Switzerland **CH**
    # - United Kingdom **GB**
    #
    # **Latin America (LATAM)**
    #
    # - Brazil **BR**
    #
    # **Middle East and Africa (MEA)**
    #
    # - Bahrain **BH**
    # - South Africa **ZA**
    # - United Arab Emirates **AE**
    #
    # **North America (NORAM)**
    #
    # - Canada **CA**
    member data_localization_region : ::String, "dataLocalizationRegion"

    # An array of key and value pair tags.
    member tags : ::Array(AWS::SocialMessaging::Tag), "tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", two_factor_pin="
      io << "[REDACTED]"
      io << ", data_localization_region="
      @data_localization_region.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # The registration details for a linked WhatsApp Business Account.
  class WabaSetupFinalization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of the linked WhatsApp Business Account, formatted as
    # `waba-01234567890123456789012345678901`.
    member id : ::String, "id"

    # The event destinations for the linked WhatsApp Business Account.
    member event_destinations : ::Array(AWS::SocialMessaging::WhatsAppBusinessAccountEventDestination), "eventDestinations"

    # An array of key and value pair tags.
    member tags : ::Array(AWS::SocialMessaging::Tag), "tags"

    define_shape_methods
  end

  # Contains information on the event destination.
  class WhatsAppBusinessAccountEventDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the event destination.
    member event_destination_arn : ::String, "eventDestinationArn", required: true

    # The Amazon Resource Name (ARN) of an Identity and Access Management
    # role that is able to import phone numbers and write events.
    member role_arn : ::String, "roleArn"

    define_shape_methods
  end

  # The operating hours during which a business phone number accepts
  # WhatsApp calls, including the time zone, weekly schedule, and any
  # holiday overrides.
  class WhatsAppCallHours
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether call hours are enforced. When disabled, the business
    # accepts calls at any time.
    member enabled : ::Bool, "enabled", required: true

    # **Required.**
    # The IANA time zone in which the operating hours are interpreted, such
    # as `America/New_York`.
    member timezone : ::String, "timezone", required: true

    # **Required.**
    # The weekly schedule of hours during which the business accepts calls.
    member weekly_operating_hours : ::Array(AWS::SocialMessaging::WhatsAppWeeklyOperatingHoursEntry), "weeklyOperatingHours", required: true

    # Date-specific overrides to the weekly operating hours, such as
    # holidays.
    member holiday_schedule : ::Array(AWS::SocialMessaging::WhatsAppHolidayScheduleEntry), "holidaySchedule"

    define_shape_methods
  end

  # The current calling permission state for a business phone number and a
  # specific WhatsApp end user.
  class WhatsAppCallPermission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The permission status for the end user.
    member status : ::String, "status", required: true

    # The time when a temporary permission expires. This value is absent for
    # permanent permissions and when there is no permission.
    member expiration_time : ::Time, "expirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Describes a single calling action the business can take with an end
  # user, including whether the action is currently allowed and any limits
  # that apply to it. Returned as an item in the actions list from
  # `GetWhatsAppCallPermission`.
  class WhatsAppCallPermissionAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the calling action.
    member action_name : ::String, "actionName", required: true

    # **Required.**
    # Specifies whether the business can currently perform the action.
    member can_perform_action : ::Bool, "canPerformAction", required: true

    # **Required.**
    # The time-bound limits that apply to the action.
    member limits : ::Array(AWS::SocialMessaging::WhatsAppCallPermissionLimit), "limits", required: true

    define_shape_methods
  end

  # A time-bound restriction on a calling action, such as the number of
  # calls allowed within a time period.
  class WhatsAppCallPermissionLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time period over which the limit applies, as an ISO 8601 duration.
    member time_period : ::String, "timePeriod", required: true

    # **Required.**
    # The maximum number of times the action is allowed within the time
    # period.
    member max_allowed : ::Int32, "maxAllowed", required: true

    # **Required.**
    # The number of times the action has been used within the current time
    # period.
    member current_usage : ::Int32, "currentUsage", required: true

    # The time when the limit resets. This value is present only when the
    # current usage has reached the maximum allowed.
    member limit_expiration_time : ::Time, "limitExpirationTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The calling configuration for a WhatsApp business phone number.
  class WhatsAppCallSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Specifies whether calling is enabled for the phone number.
    member call_enabled : ::Bool, "callEnabled", required: true

    # The hours during which the business accepts calls on the phone number.
    member call_hours : AWS::SocialMessaging::WhatsAppCallHours, "callHours"

    # The visibility setting for the call icon shown to end users in
    # WhatsApp.
    member call_icon_visibility : ::String, "callIconVisibility"

    # The callback permission status for the phone number.
    member callback_permission_status : ::String, "callbackPermissionStatus"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SocialMessaging::WhatsAppDayOfWeek, WhatsAppDayOfWeek,
    {Monday, "MONDAY", ""},
    {Tuesday, "TUESDAY", ""},
    {Wednesday, "WEDNESDAY", ""},
    {Thursday, "THURSDAY", ""},
    {Friday, "FRIDAY", ""},
    {Saturday, "SATURDAY", ""},
    {Sunday, "SUNDAY", ""},
  )

  # A date-specific override to the weekly operating hours, such as a
  # holiday.
  class WhatsAppHolidayScheduleEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The date that the override applies to, in ISO 8601 format
    # (`YYYY-MM-DD`).
    member date : ::String, "date", required: true

    # **Required.**
    # The time of day when the business begins accepting calls on the
    # override date.
    member start_time : AWS::SocialMessaging::WhatsAppTimeOfDay, "startTime", required: true

    # **Required.**
    # The time of day when the business stops accepting calls on the
    # override date.
    member end_time : AWS::SocialMessaging::WhatsAppTimeOfDay, "endTime", required: true

    define_shape_methods
  end

  # The details of your WhatsApp phone number.
  class WhatsAppPhoneNumberDetail
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the WhatsApp phone number.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The phone number for sending WhatsApp.
    member phone_number : ::String, "phoneNumber", required: true

    # **Required.**
    # The phone number ID. Phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`.
    member phone_number_id : ::String, "phoneNumberId", required: true

    # **Required.**
    # The phone number ID from Meta.
    member meta_phone_number_id : ::String, "metaPhoneNumberId", required: true

    # **Required.**
    # The display name for this phone number.
    member display_phone_number_name : ::String, "displayPhoneNumberName", required: true

    # **Required.**
    # The phone number that appears in the recipients display.
    member display_phone_number : ::String, "displayPhoneNumber", required: true

    # **Required.**
    # The quality rating of the phone number.
    member quality_rating : ::String, "qualityRating", required: true

    # The geographic region where the WhatsApp phone number's data is stored
    # and processed.
    member data_localization_region : ::String, "dataLocalizationRegion"

    # The business username of the phone number. Omitted when the phone
    # number has no username.
    member username : ::String, "username"

    # The status of the phone number's username: `approved` or `reserved`.
    # Omitted when the phone number has no username.
    member username_status : ::String, "usernameStatus"

    define_shape_methods
  end

  # The details of a linked phone number.
  class WhatsAppPhoneNumberSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The full Amazon Resource Name (ARN) for the phone number.
    member arn : ::String, "arn", required: true

    # **Required.**
    # The phone number associated with the Linked WhatsApp Business Account.
    member phone_number : ::String, "phoneNumber", required: true

    # **Required.**
    # The phone number ID. Phone number identifiers are formatted as
    # `phone-number-id-01234567890123456789012345678901`.
    member phone_number_id : ::String, "phoneNumberId", required: true

    # **Required.**
    # The phone number ID from Meta.
    member meta_phone_number_id : ::String, "metaPhoneNumberId", required: true

    # **Required.**
    # The display name for this phone number.
    member display_phone_number_name : ::String, "displayPhoneNumberName", required: true

    # **Required.**
    # The phone number that appears in the recipients display.
    member display_phone_number : ::String, "displayPhoneNumber", required: true

    # **Required.**
    # The quality rating of the phone number. This is from Meta.
    member quality_rating : ::String, "qualityRating", required: true

    # The geographic region where the WhatsApp phone number's data is stored
    # and processed.
    member data_localization_region : ::String, "dataLocalizationRegion"

    define_shape_methods
  end

  # The details of linking a WhatsApp Business Account to your Amazon Web
  # Services account.
  class WhatsAppSetupFinalization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # An Amazon Web Services access token generated by
    # `WhatsAppSignupCallback` and used by `WhatsAppSetupFinalization`.
    member associate_in_progress_token : ::String, "associateInProgressToken", required: true

    # **Required.**
    # An array of WabaPhoneNumberSetupFinalization objects containing the
    # details of each phone number associated with the WhatsApp Business
    # Account.
    member phone_numbers : ::Array(AWS::SocialMessaging::WabaPhoneNumberSetupFinalization), "phoneNumbers", required: true

    # Used to add a new phone number to an existing WhatsApp Business
    # Account. This field can't be used when the `waba` field is present.
    member phone_number_parent : ::String, "phoneNumberParent"

    # Used to create a new WhatsApp Business Account and add a phone number.
    # This field can't be used when the `phoneNumberParent` field is
    # present.
    member waba : AWS::SocialMessaging::WabaSetupFinalization, "waba"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " associate_in_progress_token="
      io << "[REDACTED]"
      io << ", phone_numbers="
      io << "[REDACTED]"
      io << ", phone_number_parent="
      @phone_number_parent.inspect(io)
      io << ", waba="
      @waba.inspect(io)
      io << ">"
    end
  end

  # Contains the `accessToken` provided by Meta during signup.
  class WhatsAppSignupCallback
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The access token for your WhatsApp Business Account. The `accessToken`
    # value is provided by Meta.
    member access_token : ::String, "accessToken", required: true

    # The URL where WhatsApp will send callback notifications for this
    # account.
    member callback_url : ::String, "callbackUrl"

    define_shape_methods
  end

  # Contains the results of WhatsAppSignupCallback.
  class WhatsAppSignupCallbackResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An Amazon Web Services access token generated by
    # `WhatsAppSignupCallback` and used by `WhatsAppSetupFinalization`.
    member associate_in_progress_token : ::String, "associateInProgressToken"

    # A LinkedWhatsAppBusinessAccountIdMetaData object map containing the
    # details of any WhatsAppBusiness accounts that have incomplete setup.
    member linked_accounts_with_incomplete_setup : ::Hash(::String, AWS::SocialMessaging::LinkedWhatsAppBusinessAccountIdMetaData), "linkedAccountsWithIncompleteSetup"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " associate_in_progress_token="
      io << "[REDACTED]"
      io << ", linked_accounts_with_incomplete_setup="
      @linked_accounts_with_incomplete_setup.inspect(io)
      io << ">"
    end
  end

  # A time of day, expressed as an hour and minute.
  class WhatsAppTimeOfDay
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The hour of the day, from 0 to 23.
    member hours : ::Int32, "hours", required: true

    # **Required.**
    # The minute of the hour, from 0 to 59.
    member minutes : ::Int32, "minutes", required: true

    define_shape_methods
  end

  # A single entry in a weekly calling schedule, defining the open and close
  # times for one day of the week.
  class WhatsAppWeeklyOperatingHoursEntry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The day of the week that the entry applies to.
    member day_of_week : (AWS::SocialMessaging::WhatsAppDayOfWeek | ::String), "dayOfWeek", converter: AWS::SocialMessaging::Converters::WhatsAppDayOfWeek, required: true

    # **Required.**
    # The time of day when the business begins accepting calls.
    member open_time : AWS::SocialMessaging::WhatsAppTimeOfDay, "openTime", required: true

    # **Required.**
    # The time of day when the business stops accepting calls.
    member close_time : AWS::SocialMessaging::WhatsAppTimeOfDay, "closeTime", required: true

    define_shape_methods
  end
end
