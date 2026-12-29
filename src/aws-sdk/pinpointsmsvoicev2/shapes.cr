require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PinpointSMSVoiceV2
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::PinpointSMSVoiceV2::AccessDeniedExceptionReason | ::String), "Reason", converter: AWS::PinpointSMSVoiceV2::Converters::AccessDeniedExceptionReason

    define_shape_methods
  end

  # The request was denied because you don't have sufficient permissions to
  # access the resource.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::AccessDeniedExceptionReason, AccessDeniedExceptionReason,
    {InsufficientAccountReputation, "INSUFFICIENT_ACCOUNT_REPUTATION", ""},
    {AccountDisabled, "ACCOUNT_DISABLED", ""},
  )

  # Displays the attributes associated with a single Amazon Web Services
  # account.
  class AccountAttribute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the account attribute.
    member name : (AWS::PinpointSMSVoiceV2::AccountAttributeName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::AccountAttributeName, required: true

    # **Required.**
    # The value associated with the account attribute name.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::AccountAttributeName, AccountAttributeName,
    {AccountTier, "ACCOUNT_TIER", ""},
    {DefaultProtectConfigurationId, "DEFAULT_PROTECT_CONFIGURATION_ID", ""},
  )

  # The current resource quotas associated with an Amazon Web Services
  # account.
  class AccountLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to apply the account limit to.
    member name : (AWS::PinpointSMSVoiceV2::AccountLimitName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::AccountLimitName, required: true

    # **Required.**
    # The current amount that has been spent, in US dollars.
    member used : ::Int64, "Used", default: 0_i64, required: true

    # **Required.**
    # The Amazon Web Services set limit for that resource type, in US
    # dollars.
    member max : ::Int64, "Max", default: 0_i64, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::AccountLimitName, AccountLimitName,
    {PhoneNumbers, "PHONE_NUMBERS", ""},
    {Pools, "POOLS", ""},
    {ConfigurationSets, "CONFIGURATION_SETS", ""},
    {OptOutLists, "OPT_OUT_LISTS", ""},
    {SenderIds, "SENDER_IDS", ""},
    {Registrations, "REGISTRATIONS", ""},
    {RegistrationAttachments, "REGISTRATION_ATTACHMENTS", ""},
    {VerifiedDestinationNumbers, "VERIFIED_DESTINATION_NUMBERS", ""},
  )

  class AssociateOriginationIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The pool to update with the new Identity. This value can be either the
    # PoolId or PoolArn, and you can find these values using
    # [DescribePools](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_DescribePools.html).
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS; resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The origination identity to use, such as PhoneNumberId,
    # PhoneNumberArn, SenderId, SenderIdArn, or an Amazon Web Services RCS
    # Agent ARN. You can use DescribePhoneNumbers to find the values for
    # PhoneNumberId and PhoneNumberArn, DescribeSenderIds to get the values
    # for SenderId and SenderIdArn, and DescribeRcsAgents to get the Amazon
    # Web Services RCS Agent ARN.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The new two-character code, in ISO 3166-1 alpha-2 format, for the
    # country or region of the origination identity. This field is optional
    # and is not required for origination identity types that are not
    # country-specific, such as RCS agents.
    member iso_country_code : ::String, "IsoCountryCode"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateOriginationIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pool that is now associated with
    # the origination identity.
    member pool_arn : ::String, "PoolArn"

    # The PoolId of the pool that is now associated with the origination
    # identity.
    member pool_id : ::String, "PoolId"

    # The PhoneNumberArn or SenderIdArn of the origination identity.
    member origination_identity_arn : ::String, "OriginationIdentityArn"

    # The PhoneNumberId or SenderId of the origination identity.
    member origination_identity : ::String, "OriginationIdentity"

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    define_shape_methods
  end

  class AssociateProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The name of the ConfigurationSet.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    define_shape_methods
  end

  class AssociateProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn", required: true

    # **Required.**
    # The name of the ConfigurationSet.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::AttachmentStatus, AttachmentStatus,
    {UploadInProgress, "UPLOAD_IN_PROGRESS", ""},
    {UploadComplete, "UPLOAD_COMPLETE", ""},
    {UploadFailed, "UPLOAD_FAILED", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::AttachmentUploadErrorReason, AttachmentUploadErrorReason,
    {InternalError, "INTERNAL_ERROR", ""},
  )

  class CarrierLookupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The phone number that you want to retrieve information about. You can
    # provide the phone number in various formats including special
    # characters such as parentheses, brackets, spaces, hyphens, periods,
    # and commas. The service automatically converts the input to E164
    # format for processing.
    member phone_number : ::String, "PhoneNumber", required: true

    # Specifies whether the service cleanses the phone number that you
    # provide. When set to `true`, the service normalizes the phone number
    # according to the destination country's national numbering plan and
    # dialing rules. The service returns the cleansed number in E.164 format
    # in the `E164PhoneNumber` field and returns the number that you
    # provided in the `OriginalPhoneNumber` field.
    member enable_cleansing : ::Bool, "EnableCleansing"

    define_shape_methods
  end

  class CarrierLookupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The phone number in E164 format, sanitized from the original input by
    # removing any formatting characters.
    member e164_phone_number : ::String, "E164PhoneNumber", required: true

    # **Required.**
    # Describes the type of phone number. Valid values are: MOBILE,
    # LANDLINE, VOIP, PREPAID, OTHER, and INVALID. Avoid sending SMS or
    # voice messages to INVALID phone numbers, as these numbers are unlikely
    # to belong to actual recipients.
    member phone_number_type : (AWS::PinpointSMSVoiceV2::PhoneNumberType | ::String), "PhoneNumberType", converter: AWS::PinpointSMSVoiceV2::Converters::PhoneNumberType, required: true

    # The country or region numeric dialing code for the phone number.
    member dialing_country_code : ::String, "DialingCountryCode"

    # The two-character country or region code, in ISO 3166-1 alpha-2
    # format, for the phone number.
    member iso_country_code : ::String, "IsoCountryCode"

    # The name of the country or region for the phone number.
    member country : ::String, "Country"

    # The phone number's mobile country code, for mobile phone number types
    member mcc : ::String, "MCC"

    # The phone number's mobile network code, for mobile phone number types.
    member mnc : ::String, "MNC"

    # The carrier or service provider that the phone number is currently
    # registered with. In some countries and regions, this value may be the
    # carrier or service provider that the phone number was originally
    # registered with.
    member carrier : ::String, "Carrier"

    # The phone number exactly as you supplied it in the request. This field
    # is returned only when you set `EnableCleansing` to `true`, the phone
    # number was cleansed, and a normalized E.164 phone number was returned
    # in the `E164PhoneNumber` field.
    member original_phone_number : ::String, "OriginalPhoneNumber"

    define_shape_methods
  end

  # The carrier-level launch status.
  #
  # - `PENDING`: The carrier launch is pending.
  # - `ACTIVE`: The carrier launch is active.
  # - `REJECTED`: The carrier launch was rejected.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::CarrierStatus, CarrierStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Rejected, "REJECTED", ""},
  )

  # Contains carrier-level launch status details for an RCS agent within a
  # country.
  class CarrierStatusInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the carrier.
    member carrier_name : ::String, "CarrierName", required: true

    # **Required.**
    # The launch status for this carrier.
    member status : (AWS::PinpointSMSVoiceV2::CarrierStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::CarrierStatus, required: true

    define_shape_methods
  end

  # Contains the destination configuration to use when publishing message
  # sending events.
  class CloudWatchLogsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of an Identity and Access Management
    # role that is able to write event data to an Amazon CloudWatch
    # destination.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The name of the Amazon CloudWatch log group that you want to record
    # events in.
    member log_group_arn : ::String, "LogGroupArn", required: true

    define_shape_methods
  end

  # The set of conditional rules that determine a field's resolved
  # requirement based on the values of other fields in the same registration
  # form. Attached to fields whose **FieldRequirement** is **CONDITIONAL**.
  #
  # Evaluation proceeds top-to-bottom through **Rules**. The first rule
  # whose conditions all evaluate to true wins and its behavior is returned.
  # If no rule matches, the **DefaultBehavior** is returned.
  class ConditionalBehavior
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An ordered list of conditional rules. Rules are evaluated
    # top-to-bottom and the first rule whose conditions all evaluate to true
    # determines the field's behavior. Rules whose conditions do not all
    # match are skipped and evaluation continues to the next rule.
    member rules : ::Array(AWS::PinpointSMSVoiceV2::ConditionalRule), "Rules", required: true

    # **Required.**
    # The field behavior that applies when no conditional rule in **Rules**
    # matches. Valid values are **REQUIRED**, **OPTIONAL**, and
    # **DISALLOWED**.
    member default_behavior : ::String, "DefaultBehavior", required: true

    define_shape_methods
  end

  # A single conditional rule that resolves to a field behavior when all of
  # its conditions evaluate to true. Conditions within a rule are combined
  # with logical AND: all conditions must match for the rule to fire.
  class ConditionalRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The conditions that must all evaluate to true for this rule to match.
    # Conditions are combined with logical AND. Use multiple rules with the
    # same **RuleBehavior** to express logical OR.
    member conditions : ::Array(AWS::PinpointSMSVoiceV2::FieldCondition), "Conditions", required: true

    # **Required.**
    # The field behavior that applies when all conditions in this rule
    # match. Valid values are **REQUIRED**, **OPTIONAL**, and
    # **DISALLOWED**.
    member rule_behavior : ::String, "RuleBehavior", required: true

    # Optional per-rule validation constraints (minimum length, maximum
    # length, regex pattern, allowed select values) that override the
    # field's default validation when this rule matches.
    member conditional_validation : AWS::PinpointSMSVoiceV2::ConditionalValidation, "ConditionalValidation"

    define_shape_methods
  end

  # Per-rule validation constraints that override the field's default
  # validation when the containing rule matches. All fields are optional;
  # only the constraints that need to differ from the field's default
  # validation are provided.
  class ConditionalValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The minimum length for the field value when this rule applies.
    member min_length : ::Int32, "MinLength"

    # The maximum length for the field value when this rule applies.
    member max_length : ::Int32, "MaxLength"

    # A regular expression that the field value must match when this rule
    # applies.
    member pattern : ::String, "Pattern"

    # The allowed values for a select field when this rule applies. A subset
    # of the field's full option list.
    member allowed_values : ::Array(::String), "AllowedValues"

    define_shape_methods
  end

  # The information for configuration sets that meet a specified criteria.
  class ConfigurationSetFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::ConfigurationSetFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::ConfigurationSetFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ConfigurationSetFilterName, ConfigurationSetFilterName,
    {EventDestinationName, "event-destination-name", ""},
    {MatchingEventTypes, "matching-event-types", ""},
    {DefaultMessageType, "default-message-type", ""},
    {DefaultSenderId, "default-sender-id", ""},
    {DefaultMessageFeedbackEnabled, "default-message-feedback-enabled", ""},
    {ProtectConfigurationId, "protect-configuration-id", ""},
  )

  # Information related to a given configuration set in your Amazon Web
  # Services account.
  class ConfigurationSetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Resource Name (ARN) of the ConfigurationSet.
    member configuration_set_arn : ::String, "ConfigurationSetArn", required: true

    # **Required.**
    # The name of the ConfigurationSet.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # An array of EventDestination objects that describe any events to log
    # and where to log them.
    member event_destinations : ::Array(AWS::PinpointSMSVoiceV2::EventDestination), "EventDestinations", required: true

    # **Required.**
    # The time when the ConfigurationSet was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member default_message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "DefaultMessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # The default sender ID used by the ConfigurationSet.
    member default_sender_id : ::String, "DefaultSenderId"

    # True if message feedback is enabled.
    member default_message_feedback_enabled : ::Bool, "DefaultMessageFeedbackEnabled"

    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId"

    define_shape_methods
  end

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::PinpointSMSVoiceV2::ConflictExceptionReason | ::String), "Reason", converter: AWS::PinpointSMSVoiceV2::Converters::ConflictExceptionReason

    # The type of resource that caused the exception.
    member resource_type : (AWS::PinpointSMSVoiceV2::ResourceType | ::String), "ResourceType", converter: AWS::PinpointSMSVoiceV2::Converters::ResourceType

    # The unique identifier of the request.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # Your request has conflicting operations. This can occur if you're trying
  # to perform more than one operation on the same resource at the same time
  # or it could be that the requested action isn't valid for the current
  # state or configuration of the resource.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ConflictExceptionReason, ConflictExceptionReason,
    {CreateRegistrationVersionNotAllowed, "CREATE_REGISTRATION_VERSION_NOT_ALLOWED", ""},
    {DeletionProtectionEnabled, "DELETION_PROTECTION_ENABLED", ""},
    {DestinationPhoneNumberNotVerified, "DESTINATION_PHONE_NUMBER_NOT_VERIFIED", ""},
    {DestinationPhoneNumberOptedOut, "DESTINATION_PHONE_NUMBER_OPTED_OUT", ""},
    {DisassociateRegistrationNotAllowed, "DISASSOCIATE_REGISTRATION_NOT_ALLOWED", ""},
    {DiscardRegistrationVersionNotAllowed, "DISCARD_REGISTRATION_VERSION_NOT_ALLOWED", ""},
    {EditRegistrationFieldValuesNotAllowed, "EDIT_REGISTRATION_FIELD_VALUES_NOT_ALLOWED", ""},
    {EventDestinationMismatch, "EVENT_DESTINATION_MISMATCH", ""},
    {KeywordMismatch, "KEYWORD_MISMATCH", ""},
    {LastPhoneNumber, "LAST_PHONE_NUMBER", ""},
    {NumberCapabilitiesMismatch, "NUMBER_CAPABILITIES_MISMATCH", ""},
    {MessageTypeMismatch, "MESSAGE_TYPE_MISMATCH", ""},
    {NoOriginationIdentitiesFound, "NO_ORIGINATION_IDENTITIES_FOUND", ""},
    {OptOutListMismatch, "OPT_OUT_LIST_MISMATCH", ""},
    {PhoneNumberAssociatedToPool, "PHONE_NUMBER_ASSOCIATED_TO_POOL", ""},
    {PhoneNumberAssociatedToRegistration, "PHONE_NUMBER_ASSOCIATED_TO_REGISTRATION", ""},
    {PhoneNumberNotAssociatedToPool, "PHONE_NUMBER_NOT_ASSOCIATED_TO_POOL", ""},
    {PhoneNumberNotInRegistrationRegion, "PHONE_NUMBER_NOT_IN_REGISTRATION_REGION", ""},
    {RegistrationAlreadySubmitted, "REGISTRATION_ALREADY_SUBMITTED", ""},
    {RegistrationNotComplete, "REGISTRATION_NOT_COMPLETE", ""},
    {ResourceAlreadyAssociated, "RESOURCE_ALREADY_ASSOCIATED", ""},
    {SenderIdAssociatedToPool, "SENDER_ID_ASSOCIATED_TO_POOL", ""},
    {RcsAgentAssociatedToPool, "RCS_AGENT_ASSOCIATED_TO_POOL", ""},
    {PoolAssociatedToNotifyConfiguration, "POOL_ASSOCIATED_TO_NOTIFY_CONFIGURATION", ""},
    {ResourceAlreadyExists, "RESOURCE_ALREADY_EXISTS", ""},
    {ResourceDeletionNotAllowed, "RESOURCE_DELETION_NOT_ALLOWED", ""},
    {ResourceModificationNotAllowed, "RESOURCE_MODIFICATION_NOT_ALLOWED", ""},
    {ResourceNotActive, "RESOURCE_NOT_ACTIVE", ""},
    {ResourceNotEmpty, "RESOURCE_NOT_EMPTY", ""},
    {SelfManagedOptOutsMismatch, "SELF_MANAGED_OPT_OUTS_MISMATCH", ""},
    {SubmitRegistrationVersionNotAllowed, "SUBMIT_REGISTRATION_VERSION_NOT_ALLOWED", ""},
    {TwoWayConfigMismatch, "TWO_WAY_CONFIG_MISMATCH", ""},
    {VerificationCodeExpired, "VERIFICATION_CODE_EXPIRED", ""},
    {VerificationAlreadyComplete, "VERIFICATION_ALREADY_COMPLETE", ""},
    {ProtectConfigurationIsAccountDefault, "PROTECT_CONFIGURATION_IS_ACCOUNT_DEFAULT", ""},
    {ProtectConfigurationAssociatedWithConfigurationSet, "PROTECT_CONFIGURATION_ASSOCIATED_WITH_CONFIGURATION_SET", ""},
    {ProtectConfigurationNotAssociatedWithConfigurationSet, "PROTECT_CONFIGURATION_NOT_ASSOCIATED_WITH_CONFIGURATION_SET", ""},
    {DestinationCountryBlockedByProtectConfiguration, "DESTINATION_COUNTRY_BLOCKED_BY_PROTECT_CONFIGURATION", ""},
    {DestinationPhoneNumberBlockedByProtectNumberOverride, "DESTINATION_PHONE_NUMBER_BLOCKED_BY_PROTECT_NUMBER_OVERRIDE", ""},
    {RcsAgentAlreadyAssociatedToRegistrationType, "RCS_AGENT_ALREADY_ASSOCIATED_TO_REGISTRATION_TYPE", ""},
    {NotifyConfigurationNotActive, "NOTIFY_CONFIGURATION_NOT_ACTIVE", ""},
  )

  # The per-country launch status of an RCS agent.
  #
  # - `CREATED`: The country launch has been created.
  # - `PENDING`: The country launch is pending.
  # - `PARTIAL`: The country launch is partially active.
  # - `ACTIVE`: The country launch is active.
  # - `REJECTED`: The country launch was rejected.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::CountryLaunchStatus, CountryLaunchStatus,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Partial, "PARTIAL", ""},
    {Active, "ACTIVE", ""},
    {Rejected, "REJECTED", ""},
  )

  # The information for a country launch status that meets a specified
  # criteria.
  class CountryLaunchStatusFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::CountryLaunchStatusFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::CountryLaunchStatusFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The filter name for filtering country launch statuses. The available
  # filter names are:
  #
  # - `country-launch-status`: Filter by country launch status.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::CountryLaunchStatusFilterName, CountryLaunchStatusFilterName,
    {CountryLaunchStatus, "country-launch-status", ""},
  )

  # Contains per-country launch status details for an RCS agent.
  class CountryLaunchStatusInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The launch status for this country.
    member status : (AWS::PinpointSMSVoiceV2::CountryLaunchStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::CountryLaunchStatus, required: true

    # **Required.**
    # The unique identifier of the registration associated with this country
    # launch.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # An array of CarrierStatusInformation objects containing carrier-level
    # launch status details.
    member carrier_status : ::Array(AWS::PinpointSMSVoiceV2::CarrierStatusInformation), "CarrierStatus", required: true

    # The RCS platform identifier for this country.
    member rcs_platform_id : ::String, "RcsPlatformId"

    define_shape_methods
  end

  class CreateConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name to use for the new configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # An array of key and value pair tags that's associated with the new
    # configuration set.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the newly created configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the new configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # An array of key and value pair tags that's associated with the
    # configuration set.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # The time when the configuration set was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Either the name of the configuration set or the configuration set ARN
    # to apply event logging to. The ConfigurateSetName and
    # ConfigurationSetArn can be found using the DescribeConfigurationSets
    # action.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The name that identifies the event destination.
    member event_destination_name : ::String, "EventDestinationName", required: true

    # **Required.**
    # An array of event types that determine which events to log. If "ALL"
    # is used, then End User Messaging SMS logs every event type.
    #
    # **Note:**
    #
    # The `TEXT_SENT` event type is not supported.
    member matching_event_types : ::Array((AWS::PinpointSMSVoiceV2::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::EventType), required: true

    # An object that contains information about an event destination for
    # logging to Amazon CloudWatch Logs.
    member cloud_watch_logs_destination : AWS::PinpointSMSVoiceV2::CloudWatchLogsDestination, "CloudWatchLogsDestination"

    # An object that contains information about an event destination for
    # logging to Amazon Data Firehose.
    member kinesis_firehose_destination : AWS::PinpointSMSVoiceV2::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that contains information about an event destination for
    # logging to Amazon SNS.
    member sns_destination : AWS::PinpointSMSVoiceV2::SnsDestination, "SnsDestination"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The details of the destination where events are logged.
    member event_destination : AWS::PinpointSMSVoiceV2::EventDestination, "EventDestination"

    define_shape_methods
  end

  class CreateNotifyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display name to associate with the notify configuration.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The use case for the notify configuration.
    member use_case : (AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String), "UseCase", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase, required: true

    # The default template identifier to associate with the notify
    # configuration. If specified, this template is used when sending
    # messages without an explicit template identifier.
    member default_template_id : ::String, "DefaultTemplateId"

    # The identifier of the pool to associate with the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # **Required.**
    # An array of channels to enable for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # By default this is set to false. When set to true the notify
    # configuration can't be deleted. You can change this value using the
    # UpdateNotifyConfiguration action.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    # An array of tags (key and value pairs) associated with the notify
    # configuration.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateNotifyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the notify configuration.
    member notify_configuration_arn : ::String, "NotifyConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the notify configuration.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The display name associated with the notify configuration.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The use case for the notify configuration.
    member use_case : (AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String), "UseCase", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase, required: true

    # **Required.**
    # An array of channels enabled for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The tier of the notify configuration.
    member tier : (AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String), "Tier", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier, required: true

    # **Required.**
    # The tier upgrade status of the notify configuration.
    member tier_upgrade_status : (AWS::PinpointSMSVoiceV2::TierUpgradeStatus | ::String), "TierUpgradeStatus", converter: AWS::PinpointSMSVoiceV2::Converters::TierUpgradeStatus, required: true

    # **Required.**
    # The current status of the notify configuration.
    member status : (AWS::PinpointSMSVoiceV2::NotifyConfigurationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationStatus, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the notify configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default template identifier associated with the notify
    # configuration.
    member default_template_id : ::String, "DefaultTemplateId"

    # The identifier of the pool associated with the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # The reason the notify configuration was rejected, if applicable.
    member rejection_reason : ::String, "RejectionReason"

    # An array of tags (key and value pairs) associated with the notify
    # configuration.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateOptOutListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the new OptOutList.
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # An array of tags (key and value pairs) to associate with the new
    # OptOutList.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateOptOutListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the OptOutList.
    member opt_out_list_arn : ::String, "OptOutListArn"

    # The name of the new OptOutList.
    member opt_out_list_name : ::String, "OptOutListName"

    # An array of tags (key and value pairs) associated with the new
    # OptOutList.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # The time when the pool was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreatePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The origination identity to use such as a PhoneNumberId,
    # PhoneNumberArn, SenderId or SenderIdArn. You can use
    # [DescribePhoneNumbers](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_DescribePhoneNumbers.html)
    # to find the values for PhoneNumberId and PhoneNumberArn, and use
    # [DescribeSenderIds](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_DescribeSenderIds.html)
    # can be used to get the values for SenderId and SenderIdArn.
    #
    # After the pool is created you can add more origination identities to
    # the pool by using
    # [AssociateOriginationIdentity](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_AssociateOriginationIdentity.html).
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The new two-character code, in ISO 3166-1 alpha-2 format, for the
    # country or region of the new pool. This field is optional and is not
    # required for origination identity types that are not country-specific,
    # such as RCS agents.
    member iso_country_code : ::String, "IsoCountryCode"

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive. After the pool is created the
    # MessageType can't be changed.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType, required: true

    # By default this is set to false. When set to true the pool can't be
    # deleted. You can change this value using the
    # [UpdatePool](https://docs.aws.amazon.com/pinpoint/latest/apireference_smsvoicev2/API_UpdatePool.html)
    # action.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # An array of tags (key and value pairs) associated with the pool.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the pool.
    member pool_arn : ::String, "PoolArn"

    # The unique identifier for the pool.
    member pool_id : ::String, "PoolId"

    # The current status of the pool.
    #
    # - CREATING: The pool is currently being created and isn't yet
    #   available for use.
    # - ACTIVE: The pool is active and available for use.
    # - DELETING: The pool is being deleted.
    member status : (AWS::PinpointSMSVoiceV2::PoolStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::PoolStatus

    # The type of message for the pool to use.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false, and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList associated with the pool.
    member opt_out_list_name : ::String, "OptOutListName"

    # Indicates whether shared routes are enabled for the pool. Set to false
    # and only origination identities in this pool are used to send
    # messages.
    member shared_routes_enabled : ::Bool, "SharedRoutesEnabled", default: false

    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false

    # An array of tags (key and value pairs) associated with the pool.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # The time when the pool was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class CreateProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The time when the protect configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This is true if the protect configuration is set as your account
    # default protect configuration.
    member account_default : ::Bool, "AccountDefault", default: false, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateRcsAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # By default this is set to false. When set to true the RCS agent can't
    # be deleted. You can change this value using the UpdateRcsAgent action.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # The OptOutList to associate with the RCS agent. Valid values are
    # either OptOutListName or OptOutListArn.
    member opt_out_list_name : ::String, "OptOutListName"

    # An array of tags (key and value pairs) associated with the RCS agent.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRcsAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the newly created RCS agent.
    member rcs_agent_arn : ::String, "RcsAgentArn", required: true

    # **Required.**
    # The unique identifier for the RCS agent.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # **Required.**
    # The current status of the RCS agent.
    member status : (AWS::PinpointSMSVoiceV2::RcsAgentStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::RcsAgentStatus, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the RCS agent was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # By default this is set to false. When set to true you're responsible
    # for responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # The name of the OptOutList associated with the RCS agent.
    member opt_out_list_name : ::String, "OptOutListName"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # The name of the S3 bucket where inbound RCS media files are stored.
    member two_way_media_s3_bucket_name : ::String, "TwoWayMediaS3BucketName"

    # The key prefix used for inbound RCS media objects in the S3 bucket.
    member two_way_media_s3_key_prefix : ::String, "TwoWayMediaS3KeyPrefix"

    # The ARN of the IAM role used to write inbound RCS media files to the
    # S3 bucket. The role must have `s3:PutObject` permission on the bucket
    # and a trust policy allowing `sms-voice.amazonaws.com` to assume it.
    member two_way_media_s3_role : ::String, "TwoWayMediaS3Role"

    # The list of RCS event types enabled for two-way messaging on the
    # agent.
    member two_way_rcs_events_enabled : ::Array(::String), "TwoWayRcsEventsEnabled"

    # An array of tags (key and value pairs) associated with the RCS agent.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateRegistrationAssociationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The unique identifier for the origination identity. For example this
    # could be a **PhoneNumberId** or **SenderId**.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class CreateRegistrationAssociationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the origination identity that is
    # associated with the registration.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The unique identifier for the origination identity. For example this
    # could be a **PhoneNumberId** or **SenderId**.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The registration type or origination identity type.
    member resource_type : ::String, "ResourceType", required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The phone number associated with the registration in E.164 format.
    member phone_number : ::String, "PhoneNumber"

    define_shape_methods
  end

  class CreateRegistrationAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The registration file to upload. The maximum file size is 5MB and
    # valid file extensions are PDF, JPEG and PNG.
    member attachment_body : ::Bytes, "AttachmentBody", converter: AWS::JSON::Base64Converter

    # Registration files have to be stored in an Amazon S3 bucket. The URI
    # to use when sending is in the format `s3://BucketName/FileName`.
    member attachment_url : ::String, "AttachmentUrl"

    # An array of tags (key and value pairs) to associate with the
    # registration attachment.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRegistrationAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration attachment.
    member registration_attachment_arn : ::String, "RegistrationAttachmentArn", required: true

    # **Required.**
    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId", required: true

    # **Required.**
    # The status of the registration attachment.
    #
    # - `UPLOAD_IN_PROGRESS` The attachment is being uploaded.
    # - `UPLOAD_COMPLETE` The attachment has been uploaded.
    # - `UPLOAD_FAILED` The attachment failed to uploaded.
    # - `DELETED` The attachment has been deleted..
    member attachment_status : (AWS::PinpointSMSVoiceV2::AttachmentStatus | ::String), "AttachmentStatus", converter: AWS::PinpointSMSVoiceV2::Converters::AttachmentStatus, required: true

    # **Required.**
    # The time when the registration attachment was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An array of tags (key and value pairs) to associate with the
    # registration attachment.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form to create. The list of
    # **RegistrationTypes** can be found using the
    # DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # An array of tags (key and value pairs) to associate with the
    # registration.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The type of registration form to create. The list of
    # **RegistrationTypes** can be found using the
    # DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # The status of the registration.
    #
    # - `CLOSED`: The phone number or sender ID has been deleted and you
    #   must also delete the registration for the number.
    # - `CREATED`: Your registration is created but not submitted.
    # - `COMPLETE`: Your registration has been approved and your origination
    #   identity has been created.
    # - `DELETED`: The registration has been deleted.
    # - `PROVISIONING`: Your registration has been approved and your
    #   origination identity is being created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REQUIRES_UPDATES`: You must fix your registration and resubmit it.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `SUBMITTED`: Your registration has been submitted and is awaiting
    #   review.
    member registration_status : (AWS::PinpointSMSVoiceV2::RegistrationStatus | ::String), "RegistrationStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationStatus, required: true

    # **Required.**
    # The current version number of the registration.
    member current_version_number : ::Int64, "CurrentVersionNumber", required: true

    # **Required.**
    # The time when the registration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # Metadata about a given registration which is specific to that
    # registration type.
    member additional_attributes : ::Hash(::String, ::String), "AdditionalAttributes"

    # An array of tags (key and value pairs) to associate with the
    # registration.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class CreateRegistrationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    define_shape_methods
  end

  class CreateRegistrationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The new version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The status of the registration.
    #
    # - `APPROVED`: Your registration has been approved.
    # - `ARCHIVED`: Your previously approved registration version moves into
    #   this status when a more recently submitted version is approved.
    # - `DENIED`: You must fix your registration and resubmit it.
    # - `DISCARDED`: You've abandon this version of their registration to
    #   start over with a new version.
    # - `DRAFT`: The initial status of a registration version after it’s
    #   created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `REVOKED`: Your previously approved registration has been revoked.
    # - `SUBMITTED`: Your registration has been submitted.
    member registration_version_status : (AWS::PinpointSMSVoiceV2::RegistrationVersionStatus | ::String), "RegistrationVersionStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationVersionStatus, required: true

    # **Required.**
    # A **RegistrationVersionStatusHistory** object that contains timestamps
    # for the registration.
    member registration_version_status_history : AWS::PinpointSMSVoiceV2::RegistrationVersionStatusHistory, "RegistrationVersionStatusHistory", required: true

    define_shape_methods
  end

  class CreateVerifiedDestinationNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The verified destination phone number, in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # The unique identifier of the RCS agent to associate with the verified
    # destination number. You can use either the RcsAgentId or RcsAgentArn.
    member rcs_agent_id : ::String, "RcsAgentId"

    # An array of tags (key and value pairs) to associate with the
    # destination number.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateVerifiedDestinationNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the verified destination phone
    # number.
    member verified_destination_number_arn : ::String, "VerifiedDestinationNumberArn", required: true

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # The verified destination phone number, in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The status of the verified destination phone number.
    #
    # - `PENDING`: The phone number hasn't been verified yet.
    # - `VERIFIED`: The phone number is verified and can receive messages.
    member status : (AWS::PinpointSMSVoiceV2::VerificationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::VerificationStatus, required: true

    # **Required.**
    # The time when the verified phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique identifier of the RCS agent associated with the verified
    # destination number.
    member rcs_agent_id : ::String, "RcsAgentId"

    # An array of tags (key and value pairs) to associate with the
    # destination number.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  class DeleteAccountDefaultProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteAccountDefaultProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the account default protect
    # configuration.
    member default_protect_configuration_arn : ::String, "DefaultProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier of the account default protect configuration.
    member default_protect_configuration_id : ::String, "DefaultProtectConfigurationId", required: true

    define_shape_methods
  end

  class DeleteConfigurationSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration set or the configuration set ARN that
    # you want to delete. The ConfigurationSetName and ConfigurationSetArn
    # can be found using the DescribeConfigurationSets action.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    define_shape_methods
  end

  class DeleteConfigurationSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the deleted configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the deleted configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # An array of any EventDestination objects that were associated with the
    # deleted configuration set.
    member event_destinations : ::Array(AWS::PinpointSMSVoiceV2::EventDestination), "EventDestinations"

    # The default message type of the configuration set that was deleted.
    member default_message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "DefaultMessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # The default Sender ID of the configuration set that was deleted.
    member default_sender_id : ::String, "DefaultSenderId"

    # True if the configuration set has message feedback enabled. By default
    # this is set to false.
    member default_message_feedback_enabled : ::Bool, "DefaultMessageFeedbackEnabled"

    # The time that the deleted configuration set was created in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteDefaultMessageTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration set or the configuration set Amazon
    # Resource Name (ARN) to delete the default message type from. The
    # ConfigurationSetName and ConfigurationSetArn can be found using the
    # DescribeConfigurationSets action.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    define_shape_methods
  end

  class DeleteDefaultMessageTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The current message type for the configuration set.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    define_shape_methods
  end

  class DeleteDefaultSenderIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration set or the configuration set Amazon
    # Resource Name (ARN) to delete the default sender ID from. The
    # ConfigurationSetName and ConfigurationSetArn can be found using the
    # DescribeConfigurationSets action.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    define_shape_methods
  end

  class DeleteDefaultSenderIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The current sender ID for the configuration set.
    member sender_id : ::String, "SenderId"

    define_shape_methods
  end

  class DeleteEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration set or the configuration set's Amazon
    # Resource Name (ARN) to remove the event destination from. The
    # ConfigurateSetName and ConfigurationSetArn can be found using the
    # DescribeConfigurationSets action.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The name of the event destination to delete.
    member event_destination_name : ::String, "EventDestinationName", required: true

    define_shape_methods
  end

  class DeleteEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set the event destination was deleted
    # from.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The event destination object that was deleted.
    member event_destination : AWS::PinpointSMSVoiceV2::EventDestination, "EventDestination"

    define_shape_methods
  end

  class DeleteKeywordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The origination identity to use such as a PhoneNumberId,
    # PhoneNumberArn, PoolId or PoolArn. You can use DescribePhoneNumbers to
    # find the values for PhoneNumberId and PhoneNumberArn and DescribePools
    # to find the values of PoolId and PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # **Required.**
    # The keyword to delete.
    member keyword : ::String, "Keyword", required: true

    define_shape_methods
  end

  class DeleteKeywordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The PhoneNumberArn or PoolArn that the keyword was associated with.
    member origination_identity_arn : ::String, "OriginationIdentityArn"

    # The PhoneNumberId or PoolId that the keyword was associated with.
    member origination_identity : ::String, "OriginationIdentity"

    # The keyword that was deleted.
    member keyword : ::String, "Keyword"

    # The message that was associated with the deleted keyword.
    member keyword_message : ::String, "KeywordMessage"

    # The action that was associated with the deleted keyword.
    member keyword_action : (AWS::PinpointSMSVoiceV2::KeywordAction | ::String), "KeywordAction", converter: AWS::PinpointSMSVoiceV2::Converters::KeywordAction

    define_shape_methods
  end

  class DeleteMediaMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteMediaMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit, in US dollars.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class DeleteNotifyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the notify configuration to delete. The
    # NotifyConfigurationId can be found using the
    # DescribeNotifyConfigurations operation.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    define_shape_methods
  end

  class DeleteNotifyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the notify configuration.
    member notify_configuration_arn : ::String, "NotifyConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the notify configuration.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The display name associated with the notify configuration.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The use case for the notify configuration.
    member use_case : (AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String), "UseCase", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase, required: true

    # **Required.**
    # An array of channels enabled for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The tier of the notify configuration.
    member tier : (AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String), "Tier", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier, required: true

    # **Required.**
    # The tier upgrade status of the notify configuration.
    member tier_upgrade_status : (AWS::PinpointSMSVoiceV2::TierUpgradeStatus | ::String), "TierUpgradeStatus", converter: AWS::PinpointSMSVoiceV2::Converters::TierUpgradeStatus, required: true

    # **Required.**
    # The current status of the notify configuration.
    member status : (AWS::PinpointSMSVoiceV2::NotifyConfigurationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationStatus, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the notify configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default template identifier associated with the notify
    # configuration.
    member default_template_id : ::String, "DefaultTemplateId"

    # The identifier of the pool associated with the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # The reason the notify configuration was rejected, if applicable.
    member rejection_reason : ::String, "RejectionReason"

    define_shape_methods
  end

  class DeleteNotifyMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteNotifyMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit, in US dollars.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class DeleteOptOutListRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OptOutListName or OptOutListArn of the OptOutList to delete. You
    # can use DescribeOptOutLists to find the values for OptOutListName and
    # OptOutListArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName", required: true

    define_shape_methods
  end

  class DeleteOptOutListResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the OptOutList that was removed.
    member opt_out_list_arn : ::String, "OptOutListArn"

    # The name of the OptOutList that was removed.
    member opt_out_list_name : ::String, "OptOutListName"

    # The time when the OptOutList was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteOptedOutNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OptOutListName or OptOutListArn to remove the phone number from.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # **Required.**
    # The phone number, in E.164 format, to remove from the OptOutList.
    member opted_out_number : ::String, "OptedOutNumber", required: true

    define_shape_methods
  end

  class DeleteOptedOutNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OptOutListArn that the phone number was removed from.
    member opt_out_list_arn : ::String, "OptOutListArn"

    # The OptOutListName that the phone number was removed from.
    member opt_out_list_name : ::String, "OptOutListName"

    # The phone number that was removed from the OptOutList.
    member opted_out_number : ::String, "OptedOutNumber"

    # The time that the number was removed at, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member opted_out_timestamp : ::Time, "OptedOutTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # This is true if it was the end user who requested their phone number
    # be removed.
    member end_user_opted_out : ::Bool, "EndUserOptedOut", default: false

    define_shape_methods
  end

  class DeletePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PoolId or PoolArn of the pool to delete. You can use DescribePools
    # to find the values for PoolId and PoolArn .
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId", required: true

    define_shape_methods
  end

  class DeletePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pool that was deleted.
    member pool_arn : ::String, "PoolArn"

    # The PoolId of the pool that was deleted.
    member pool_id : ::String, "PoolId"

    # The current status of the pool.
    #
    # - CREATING: The pool is currently being created and isn't yet
    #   available for use.
    # - ACTIVE: The pool is active and available for use.
    # - DELETING: The pool is being deleted.
    member status : (AWS::PinpointSMSVoiceV2::PoolStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::PoolStatus

    # The message type that was associated with the deleted pool.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The Amazon Resource Name (ARN) of the TwoWayChannel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList that was associated with the deleted pool.
    member opt_out_list_name : ::String, "OptOutListName"

    # Indicates whether shared routes are enabled for the pool.
    member shared_routes_enabled : ::Bool, "SharedRoutesEnabled", default: false

    # The time when the pool was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    define_shape_methods
  end

  class DeleteProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The time when the protect configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This is true if the protect configuration is set as your account
    # default protect configuration.
    member account_default : ::Bool, "AccountDefault", default: false, required: true

    # **Required.**
    # The status of deletion protection for the protect configuration. When
    # set to true deletion protection is enabled. By default this is set to
    # false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    define_shape_methods
  end

  class DeleteProtectConfigurationRuleSetNumberOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    define_shape_methods
  end

  class DeleteProtectConfigurationRuleSetNumberOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The time when the rule was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The action associated with the rule.
    member action : (AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleOverrideAction | ::String), "Action", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationRuleOverrideAction, required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The time when the resource-based policy was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteRcsAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the RCS agent to delete. You can use either
    # the RcsAgentId or RcsAgentArn.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    define_shape_methods
  end

  class DeleteRcsAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the deleted RCS agent.
    member rcs_agent_arn : ::String, "RcsAgentArn", required: true

    # **Required.**
    # The unique identifier for the deleted RCS agent.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # **Required.**
    # The current status of the RCS agent.
    member status : (AWS::PinpointSMSVoiceV2::RcsAgentStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::RcsAgentStatus, required: true

    # **Required.**
    # The time when the RCS agent was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # By default this is set to false. When set to true you're responsible
    # for responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # The name of the OptOutList that was associated with the deleted RCS
    # agent.
    member opt_out_list_name : ::String, "OptOutListName"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # The list of RCS event types that were enabled for two-way messaging on
    # the deleted agent.
    member two_way_rcs_events_enabled : ::Array(::String), "TwoWayRcsEventsEnabled"

    define_shape_methods
  end

  class DeleteRcsMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRcsMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit to enforce on RCS message spending.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class DeleteRegistrationAttachmentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId", required: true

    define_shape_methods
  end

  class DeleteRegistrationAttachmentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration attachment.
    member registration_attachment_arn : ::String, "RegistrationAttachmentArn", required: true

    # **Required.**
    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId", required: true

    # **Required.**
    # The status of the registration attachment.
    #
    # - `UPLOAD_IN_PROGRESS` The attachment is being uploaded.
    # - `UPLOAD_COMPLETE` The attachment has been uploaded.
    # - `UPLOAD_FAILED` The attachment failed to uploaded.
    # - `DELETED` The attachment has been deleted..
    member attachment_status : (AWS::PinpointSMSVoiceV2::AttachmentStatus | ::String), "AttachmentStatus", converter: AWS::PinpointSMSVoiceV2::Converters::AttachmentStatus, required: true

    # **Required.**
    # The time when the registration attachment was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The error message if the upload failed.
    member attachment_upload_error_reason : (AWS::PinpointSMSVoiceV2::AttachmentUploadErrorReason | ::String), "AttachmentUploadErrorReason", converter: AWS::PinpointSMSVoiceV2::Converters::AttachmentUploadErrorReason

    define_shape_methods
  end

  class DeleteRegistrationFieldValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The path to the registration form field. You can use
    # DescribeRegistrationFieldDefinitions for a list of **FieldPaths**.
    member field_path : ::String, "FieldPath", required: true

    define_shape_methods
  end

  class DeleteRegistrationFieldValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The path to the registration form field.
    member field_path : ::String, "FieldPath", required: true

    # An array of values for the form field.
    member select_choices : ::Array(::String), "SelectChoices"

    # The text data for a free form field.
    member text_value : ::String, "TextValue"

    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId"

    define_shape_methods
  end

  class DeleteRegistrationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    define_shape_methods
  end

  class DeleteRegistrationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # The status of the registration.
    #
    # - `CLOSED`: The phone number or sender ID has been deleted and you
    #   must also delete the registration for the number.
    # - `CREATED`: Your registration is created but not submitted.
    # - `COMPLETE`: Your registration has been approved and your origination
    #   identity has been created.
    # - `DELETED`: The registration has been deleted.
    # - `PROVISIONING`: Your registration has been approved and your
    #   origination identity is being created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REQUIRES_UPDATES`: You must fix your registration and resubmit it.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `SUBMITTED`: Your registration has been submitted and is awaiting
    #   review.
    member registration_status : (AWS::PinpointSMSVoiceV2::RegistrationStatus | ::String), "RegistrationStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationStatus, required: true

    # **Required.**
    # The current version number of the registration.
    member current_version_number : ::Int64, "CurrentVersionNumber", required: true

    # **Required.**
    # The time when the registration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The version number of the registration that was approved.
    member approved_version_number : ::Int64, "ApprovedVersionNumber"

    # The latest version number of the registration that was denied.
    member latest_denied_version_number : ::Int64, "LatestDeniedVersionNumber"

    # Metadata about a given registration which is specific to that
    # registration type.
    member additional_attributes : ::Hash(::String, ::String), "AdditionalAttributes"

    define_shape_methods
  end

  class DeleteResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # you're deleting the resource-based policy from.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class DeleteResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # that the resource-based policy was deleted from.
    member resource_arn : ::String, "ResourceArn"

    # The JSON formatted resource-based policy that was deleted.
    member policy : ::String, "Policy"

    # The time when the resource-based policy was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DeleteTextMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteTextMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit, in US dollars.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class DeleteVerifiedDestinationNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    define_shape_methods
  end

  class DeleteVerifiedDestinationNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the verified destination phone
    # number.
    member verified_destination_number_arn : ::String, "VerifiedDestinationNumberArn", required: true

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # The verified destination phone number, in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The time when the destination phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  class DeleteVoiceMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteVoiceMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit, in US dollars.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class DescribeAccountAttributesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeAccountAttributesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of AccountAttributes objects.
    member account_attributes : ::Array(AWS::PinpointSMSVoiceV2::AccountAttribute), "AccountAttributes"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeAccountLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeAccountLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of AccountLimit objects that show the current spend limits.
    member account_limits : ::Array(AWS::PinpointSMSVoiceV2::AccountLimit), "AccountLimits"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeConfigurationSetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of strings. Each element can be either a ConfigurationSetName
    # or ConfigurationSetArn.
    member configuration_set_names : ::Array(::String), "ConfigurationSetNames"

    # An array of filters to apply to the results that are returned.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::ConfigurationSetFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeConfigurationSetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ConfigurationSets objects.
    member configuration_sets : ::Array(AWS::PinpointSMSVoiceV2::ConfigurationSetInformation), "ConfigurationSets"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeKeywordsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The origination identity to use such as a PhoneNumberId,
    # PhoneNumberArn, SenderId or SenderIdArn. You can use
    # DescribePhoneNumbers to find the values for PhoneNumberId and
    # PhoneNumberArn while DescribeSenderIds can be used to get the values
    # for SenderId and SenderIdArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # An array of keywords to search for.
    member keywords : ::Array(::String), "Keywords"

    # An array of keyword filters to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::KeywordFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeKeywordsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The PhoneNumberArn or PoolArn that is associated with the
    # OriginationIdentity.
    member origination_identity_arn : ::String, "OriginationIdentityArn"

    # The PhoneNumberId or PoolId that is associated with the
    # OriginationIdentity.
    member origination_identity : ::String, "OriginationIdentity"

    # An array of KeywordInformation objects that contain the results.
    member keywords : ::Array(AWS::PinpointSMSVoiceV2::KeywordInformation), "Keywords"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeNotifyConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of notify configuration IDs to describe.
    member notify_configuration_ids : ::Array(::String), "NotifyConfigurationIds"

    # An array of NotifyConfigurationFilter objects to filter the results
    # on.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::NotifyConfigurationFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeNotifyConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of NotifyConfigurationInformation objects that contain the
    # results.
    member notify_configurations : ::Array(AWS::PinpointSMSVoiceV2::NotifyConfigurationInformation), "NotifyConfigurations"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeNotifyTemplatesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of template IDs to describe.
    member template_ids : ::Array(::String), "TemplateIds"

    # An array of NotifyTemplateFilter objects to filter the results on.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::NotifyTemplateFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeNotifyTemplatesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of NotifyTemplateInformation objects that contain the
    # results.
    member notify_templates : ::Array(AWS::PinpointSMSVoiceV2::NotifyTemplateInformation), "NotifyTemplates"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOptOutListsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OptOutLists to show the details of. This is an array of strings
    # that can be either the OptOutListName or OptOutListArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_names : ::Array(::String), "OptOutListNames"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    # Use `SELF` to filter the list of Opt-Out List to ones your account
    # owns or use `SHARED` to filter on Opt-Out List shared with your
    # account. The `Owner` and `OptOutListNames` parameters can't be used at
    # the same time.
    member owner : (AWS::PinpointSMSVoiceV2::Owner | ::String), "Owner", converter: AWS::PinpointSMSVoiceV2::Converters::Owner

    define_shape_methods
  end

  class DescribeOptOutListsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of OptOutListInformation objects that contain the details for
    # the requested OptOutLists.
    member opt_out_lists : ::Array(AWS::PinpointSMSVoiceV2::OptOutListInformation), "OptOutLists"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeOptedOutNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OptOutListName or OptOutListArn of the OptOutList. You can use
    # DescribeOptOutLists to find the values for OptOutListName and
    # OptOutListArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # An array of phone numbers to search for in the OptOutList.
    #
    # If you specify an opted out number that isn't valid, an exception is
    # returned.
    member opted_out_numbers : ::Array(::String), "OptedOutNumbers"

    # An array of OptedOutFilter objects to filter the results on.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::OptedOutFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeOptedOutNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the OptOutList.
    member opt_out_list_arn : ::String, "OptOutListArn"

    # The name of the OptOutList.
    member opt_out_list_name : ::String, "OptOutListName"

    # An array of OptedOutNumbersInformation objects that provide
    # information about the requested OptedOutNumbers.
    member opted_out_numbers : ::Array(AWS::PinpointSMSVoiceV2::OptedOutNumberInformation), "OptedOutNumbers"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of phone numbers to find information about. This
    # is an array of strings that can be either the PhoneNumberId or
    # PhoneNumberArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member phone_number_ids : ::Array(::String), "PhoneNumberIds"

    # An array of PhoneNumberFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::PhoneNumberFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    # Use `SELF` to filter the list of phone numbers to ones your account
    # owns or use `SHARED` to filter on phone numbers shared with your
    # account. The `Owner` and `PhoneNumberIds` parameters can't be used at
    # the same time.
    member owner : (AWS::PinpointSMSVoiceV2::Owner | ::String), "Owner", converter: AWS::PinpointSMSVoiceV2::Converters::Owner

    define_shape_methods
  end

  class DescribePhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of PhoneNumberInformation objects that contain the details
    # for the requested phone numbers.
    member phone_numbers : ::Array(AWS::PinpointSMSVoiceV2::PhoneNumberInformation), "PhoneNumbers"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribePoolsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of pools to find. This is an array of strings
    # that can be either the PoolId or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_ids : ::Array(::String), "PoolIds"

    # An array of PoolFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::PoolFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    # Use `SELF` to filter the list of Pools to ones your account owns or
    # use `SHARED` to filter on Pools shared with your account. The `Owner`
    # and `PoolIds` parameters can't be used at the same time.
    member owner : (AWS::PinpointSMSVoiceV2::Owner | ::String), "Owner", converter: AWS::PinpointSMSVoiceV2::Converters::Owner

    define_shape_methods
  end

  class DescribePoolsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of PoolInformation objects that contain the details for the
    # requested pools.
    member pools : ::Array(AWS::PinpointSMSVoiceV2::PoolInformation), "Pools"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeProtectConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of protect configuration identifiers to search for.
    member protect_configuration_ids : ::Array(::String), "ProtectConfigurationIds"

    # An array of ProtectConfigurationFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::ProtectConfigurationFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeProtectConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of ProtectConfigurationInformation objects that contain the
    # details for the request.
    member protect_configurations : ::Array(AWS::PinpointSMSVoiceV2::ProtectConfigurationInformation), "ProtectConfigurations"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRcsAgentCountryLaunchStatusRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the RCS agent. You can use either the
    # RcsAgentId or RcsAgentArn.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, to filter the results.
    member iso_country_codes : ::Array(::String), "IsoCountryCodes"

    # An array of CountryLaunchStatusFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::CountryLaunchStatusFilter), "Filters"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRcsAgentCountryLaunchStatusResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the RCS agent.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the RCS agent.
    member rcs_agent_arn : ::String, "RcsAgentArn", required: true

    # An array of CountryLaunchStatusInformation objects that contain the
    # per-country launch status details.
    member country_launch_status : ::Array(AWS::PinpointSMSVoiceV2::CountryLaunchStatusInformation), "CountryLaunchStatus"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRcsAgentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of unique identifiers for the RCS agents. This is an array of
    # strings that can be either the RcsAgentId or RcsAgentArn.
    member rcs_agent_ids : ::Array(::String), "RcsAgentIds"

    # Use `SELF` to filter the list of RCS agents to ones your account owns
    # or use `SHARED` to filter on RCS agents shared with your account. The
    # `Owner` and `RcsAgentIds` parameters can't be used at the same time.
    member owner : (AWS::PinpointSMSVoiceV2::Owner | ::String), "Owner", converter: AWS::PinpointSMSVoiceV2::Converters::Owner

    # An array of RcsAgentFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RcsAgentFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRcsAgentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of RcsAgentInformation objects that contain the details for
    # the requested RCS agents.
    member rcs_agents : ::Array(AWS::PinpointSMSVoiceV2::RcsAgentInformation), "RcsAgents"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationAttachmentsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of registration attachments to find. This is an
    # array of **RegistrationAttachmentId**.
    member registration_attachment_ids : ::Array(::String), "RegistrationAttachmentIds"

    # An array of RegistrationAttachmentFilter objects to filter the
    # results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RegistrationAttachmentFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationAttachmentsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of **RegistrationAttachments** objects that contain the
    # details for the requested registration attachments.
    member registration_attachments : ::Array(AWS::PinpointSMSVoiceV2::RegistrationAttachmentsInformation), "RegistrationAttachments", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationFieldDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # The path to the section of the registration.
    member section_path : ::String, "SectionPath"

    # An array of paths to the registration form field.
    member field_paths : ::Array(::String), "FieldPaths"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationFieldDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # An array of RegistrationFieldDefinitions objects that contain the
    # details for the requested fields.
    member registration_field_definitions : ::Array(AWS::PinpointSMSVoiceV2::RegistrationFieldDefinition), "RegistrationFieldDefinitions", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationFieldValuesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber"

    # The path to the section of the registration.
    member section_path : ::String, "SectionPath"

    # An array of paths to the registration form field.
    member field_paths : ::Array(::String), "FieldPaths"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationFieldValuesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The current version of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # An array of RegistrationFieldValues objects that contain the values
    # for the requested registration.
    member registration_field_values : ::Array(AWS::PinpointSMSVoiceV2::RegistrationFieldValueInformation), "RegistrationFieldValues", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationSectionDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # An array of paths for the registration form section.
    member section_paths : ::Array(::String), "SectionPaths"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationSectionDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # An array of RegistrationSectionDefinition objects.
    member registration_section_definitions : ::Array(AWS::PinpointSMSVoiceV2::RegistrationSectionDefinition), "RegistrationSectionDefinitions", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationTypeDefinitionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_types : ::Array(::String), "RegistrationTypes"

    # An array of RegistrationFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RegistrationTypeFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationTypeDefinitionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type_definitions : ::Array(AWS::PinpointSMSVoiceV2::RegistrationTypeDefinition), "RegistrationTypeDefinitions", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # An array of registration version numbers.
    member version_numbers : ::Array(::Int64), "VersionNumbers"

    # An array of RegistrationVersionFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RegistrationVersionFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # An array of RegistrationVersions objects.
    member registration_versions : ::Array(AWS::PinpointSMSVoiceV2::RegistrationVersionInformation), "RegistrationVersions", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeRegistrationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of unique identifiers for each registration.
    member registration_ids : ::Array(::String), "RegistrationIds"

    # An array of RegistrationFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RegistrationFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeRegistrationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of RegistrationInformation objects.
    member registrations : ::Array(AWS::PinpointSMSVoiceV2::RegistrationInformation), "Registrations", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSenderIdsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of SenderIdAndCountry objects to search for.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member sender_ids : ::Array(AWS::PinpointSMSVoiceV2::SenderIdAndCountry), "SenderIds"

    # An array of SenderIdFilter objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::SenderIdFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    # Use `SELF` to filter the list of Sender Ids to ones your account owns
    # or use `SHARED` to filter on Sender Ids shared with your account. The
    # `Owner` and `SenderIds` parameters can't be used at the same time.
    member owner : (AWS::PinpointSMSVoiceV2::Owner | ::String), "Owner", converter: AWS::PinpointSMSVoiceV2::Converters::Owner

    define_shape_methods
  end

  class DescribeSenderIdsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of SernderIdInformation objects that contain the details for
    # the requested SenderIds.
    member sender_ids : ::Array(AWS::PinpointSMSVoiceV2::SenderIdInformation), "SenderIds"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeSpendLimitsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeSpendLimitsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of SpendLimit objects that contain the details for the
    # requested spend limits.
    member spend_limits : ::Array(AWS::PinpointSMSVoiceV2::SpendLimit), "SpendLimits"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class DescribeVerifiedDestinationNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of VerifiedDestinationNumberid to retrieve.
    member verified_destination_number_ids : ::Array(::String), "VerifiedDestinationNumberIds"

    # An array of verified destination phone number, in E.164 format.
    member destination_phone_numbers : ::Array(::String), "DestinationPhoneNumbers"

    # An array of VerifiedDestinationNumberFilter objects to filter the
    # results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::VerifiedDestinationNumberFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class DescribeVerifiedDestinationNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of VerifiedDestinationNumberInformation objects
    member verified_destination_numbers : ::Array(AWS::PinpointSMSVoiceV2::VerifiedDestinationNumberInformation), "VerifiedDestinationNumbers", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::DestinationCountryParameterKey, DestinationCountryParameterKey,
    {InTemplateId, "IN_TEMPLATE_ID", ""},
    {InEntityId, "IN_ENTITY_ID", ""},
  )

  class DisassociateOriginationIdentityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the pool to disassociate with the
    # origination identity. This value can be either the PoolId or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The origination identity to use such as a PhoneNumberId,
    # PhoneNumberArn, SenderId or SenderIdArn. You can use
    # DescribePhoneNumbers find the values for PhoneNumberId and
    # PhoneNumberArn, or use DescribeSenderIds to get the values for
    # SenderId and SenderIdArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region. This field is optional and is not required for origination
    # identity types that are not country-specific, such as RCS agents.
    member iso_country_code : ::String, "IsoCountryCode"

    # Unique, case-sensitive identifier you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateOriginationIdentityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the pool.
    member pool_arn : ::String, "PoolArn"

    # The PoolId of the pool no longer associated with the origination
    # identity.
    member pool_id : ::String, "PoolId"

    # The PhoneNumberArn or SenderIdArn of the origination identity.
    member origination_identity_arn : ::String, "OriginationIdentityArn"

    # The PhoneNumberId or SenderId of the origination identity.
    member origination_identity : ::String, "OriginationIdentity"

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    define_shape_methods
  end

  class DisassociateProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The name of the ConfigurationSet.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    define_shape_methods
  end

  class DisassociateProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn", required: true

    # **Required.**
    # The name of the ConfigurationSet.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    define_shape_methods
  end

  class DiscardRegistrationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    define_shape_methods
  end

  class DiscardRegistrationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The status of the registration version.
    #
    # - `APPROVED`: Your registration has been approved.
    # - `ARCHIVED`: Your previously approved registration version moves into
    #   this status when a more recently submitted version is approved.
    # - `DENIED`: You must fix your registration and resubmit it.
    # - `DISCARDED`: You've abandon this version of their registration to
    #   start over with a new version.
    # - `DRAFT`: The initial status of a registration version after it’s
    #   created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `REVOKED`: Your previously approved registration has been revoked.
    # - `SUBMITTED`: Your registration has been submitted.
    member registration_version_status : (AWS::PinpointSMSVoiceV2::RegistrationVersionStatus | ::String), "RegistrationVersionStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationVersionStatus, required: true

    # **Required.**
    # The **RegistrationVersionStatusHistory** object contains the time
    # stamps for when the reservations status changes.
    member registration_version_status_history : AWS::PinpointSMSVoiceV2::RegistrationVersionStatusHistory, "RegistrationVersionStatusHistory", required: true

    define_shape_methods
  end

  # Contains information about an event destination.
  #
  # Event destinations are associated with configuration sets, which enable
  # you to publish message sending events to CloudWatch, Firehose, or Amazon
  # SNS.
  class EventDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the EventDestination.
    member event_destination_name : ::String, "EventDestinationName", required: true

    # **Required.**
    # When set to true events will be logged.
    member enabled : ::Bool, "Enabled", required: true

    # **Required.**
    # An array of event types that determine which events to log.
    #
    # **Note:**
    #
    # The `TEXT_SENT` event type is not supported.
    member matching_event_types : ::Array((AWS::PinpointSMSVoiceV2::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::EventType), required: true

    # An object that contains information about an event destination that
    # sends logging events to Amazon CloudWatch logs.
    member cloud_watch_logs_destination : AWS::PinpointSMSVoiceV2::CloudWatchLogsDestination, "CloudWatchLogsDestination"

    # An object that contains information about an event destination for
    # logging to Amazon Data Firehose.
    member kinesis_firehose_destination : AWS::PinpointSMSVoiceV2::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that contains information about an event destination that
    # sends logging events to Amazon SNS.
    member sns_destination : AWS::PinpointSMSVoiceV2::SnsDestination, "SnsDestination"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::EventType, EventType,
    {All, "ALL", ""},
    {TextAll, "TEXT_ALL", ""},
    {TextSent, "TEXT_SENT", ""},
    {TextPending, "TEXT_PENDING", ""},
    {TextQueued, "TEXT_QUEUED", ""},
    {TextSuccessful, "TEXT_SUCCESSFUL", ""},
    {TextDelivered, "TEXT_DELIVERED", ""},
    {TextInvalid, "TEXT_INVALID", ""},
    {TextInvalidMessage, "TEXT_INVALID_MESSAGE", ""},
    {TextUnreachable, "TEXT_UNREACHABLE", ""},
    {TextCarrierUnreachable, "TEXT_CARRIER_UNREACHABLE", ""},
    {TextBlocked, "TEXT_BLOCKED", ""},
    {TextCarrierBlocked, "TEXT_CARRIER_BLOCKED", ""},
    {TextSpam, "TEXT_SPAM", ""},
    {TextUnknown, "TEXT_UNKNOWN", ""},
    {TextTtlExpired, "TEXT_TTL_EXPIRED", ""},
    {TextProtectBlocked, "TEXT_PROTECT_BLOCKED", ""},
    {VoiceAll, "VOICE_ALL", ""},
    {VoiceInitiated, "VOICE_INITIATED", ""},
    {VoiceRinging, "VOICE_RINGING", ""},
    {VoiceAnswered, "VOICE_ANSWERED", ""},
    {VoiceCompleted, "VOICE_COMPLETED", ""},
    {VoiceBusy, "VOICE_BUSY", ""},
    {VoiceNoAnswer, "VOICE_NO_ANSWER", ""},
    {VoiceFailed, "VOICE_FAILED", ""},
    {VoiceTtlExpired, "VOICE_TTL_EXPIRED", ""},
    {MediaAll, "MEDIA_ALL", ""},
    {MediaPending, "MEDIA_PENDING", ""},
    {MediaQueued, "MEDIA_QUEUED", ""},
    {MediaSuccessful, "MEDIA_SUCCESSFUL", ""},
    {MediaDelivered, "MEDIA_DELIVERED", ""},
    {MediaInvalid, "MEDIA_INVALID", ""},
    {MediaInvalidMessage, "MEDIA_INVALID_MESSAGE", ""},
    {MediaUnreachable, "MEDIA_UNREACHABLE", ""},
    {MediaCarrierUnreachable, "MEDIA_CARRIER_UNREACHABLE", ""},
    {MediaBlocked, "MEDIA_BLOCKED", ""},
    {MediaCarrierBlocked, "MEDIA_CARRIER_BLOCKED", ""},
    {MediaSpam, "MEDIA_SPAM", ""},
    {MediaUnknown, "MEDIA_UNKNOWN", ""},
    {MediaTtlExpired, "MEDIA_TTL_EXPIRED", ""},
    {MediaFileInaccessible, "MEDIA_FILE_INACCESSIBLE", ""},
    {MediaFileTypeUnsupported, "MEDIA_FILE_TYPE_UNSUPPORTED", ""},
    {MediaFileSizeExceeded, "MEDIA_FILE_SIZE_EXCEEDED", ""},
    {RcsAll, "RCS_ALL", ""},
    {RcsQueued, "RCS_QUEUED", ""},
    {RcsSent, "RCS_SENT", ""},
    {RcsDelivered, "RCS_DELIVERED", ""},
    {RcsRead, "RCS_READ", ""},
    {RcsFailed, "RCS_FAILED", ""},
    {RcsTtlExpired, "RCS_TTL_EXPIRED", ""},
    {RcsProtectBlocked, "RCS_PROTECT_BLOCKED", ""},
    {RcsFallenBackToSms, "RCS_FALLEN_BACK_TO_SMS", ""},
  )

  # A single condition on a dependency field's value. Conditions are
  # combined into a **ConditionalRule** and evaluated together with logical
  # AND.
  class FieldCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path of the field whose value determines this condition, for
    # example **companyInfo.businessType**.
    member depends_on_field_path : ::String, "DependsOnFieldPath", required: true

    # **Required.**
    # The comparison operator to apply between the dependency field's value
    # and **Values**. Valid values are **EQUALS**, **NOT_EQUALS**, **IN**,
    # **NOT_IN**, **HAS_VALUE**, and **NO_VALUE**. Operators not in this
    # list are treated as evaluating to false, which causes the containing
    # rule to be skipped. This allows forward-compatible additions of new
    # operators without breaking older SDK clients.
    member operator : ::String, "Operator", required: true

    # The values to compare the dependency field's value against. Required
    # for the **EQUALS**, **NOT_EQUALS**, **IN**, and **NOT_IN** operators.
    # Omitted for **HAS_VALUE** and **NO_VALUE**, which test only presence.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::FieldRequirement, FieldRequirement,
    {Required, "REQUIRED", ""},
    {Conditional, "CONDITIONAL", ""},
    {Optional, "OPTIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::FieldType, FieldType,
    {Select, "SELECT", ""},
    {Text, "TEXT", ""},
    {Attachment, "ATTACHMENT", ""},
  )

  class GetProtectConfigurationCountryRuleSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The capability type to return the CountryRuleSet for. Valid values are
    # `SMS`, `VOICE`, or `MMS`.
    member number_capability : (AWS::PinpointSMSVoiceV2::NumberCapability | ::String), "NumberCapability", converter: AWS::PinpointSMSVoiceV2::Converters::NumberCapability, required: true

    define_shape_methods
  end

  class GetProtectConfigurationCountryRuleSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The capability type associated with the returned
    # ProtectConfigurationCountryRuleSetInformation objects.
    member number_capability : (AWS::PinpointSMSVoiceV2::NumberCapability | ::String), "NumberCapability", converter: AWS::PinpointSMSVoiceV2::Converters::NumberCapability, required: true

    # **Required.**
    # A map of ProtectConfigurationCountryRuleSetInformation objects that
    # contain the details for the requested NumberCapability. The Key is the
    # two-letter ISO country code. For a list of supported ISO country
    # codes, see [Supported countries and regions (SMS
    # channel)](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-sms-by-country.html)
    # in the End User Messaging SMS User Guide.
    member country_rule_set : ::Hash(::String, AWS::PinpointSMSVoiceV2::ProtectConfigurationCountryRuleSetInformation), "CountryRuleSet", required: true

    define_shape_methods
  end

  class GetResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # attached to the resource-based policy.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class GetResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # attached to the resource-based policy.
    member resource_arn : ::String, "ResourceArn"

    # The JSON formatted string that contains the resource-based policy
    # attached to the End User Messaging SMS resource.
    member policy : ::String, "Policy"

    # The time when the resource-based policy was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The unique identifier of the request.
    member request_id : ::String, "RequestId"

    define_shape_methods
  end

  # The API encountered an unexpected error and couldn't complete the
  # request. You might be able to successfully issue the request again in
  # the future.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::KeywordAction, KeywordAction,
    {AutomaticResponse, "AUTOMATIC_RESPONSE", ""},
    {OptOut, "OPT_OUT", ""},
    {OptIn, "OPT_IN", ""},
  )

  # The information for keywords that meet a specified criteria.
  class KeywordFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::KeywordFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::KeywordFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::KeywordFilterName, KeywordFilterName,
    {KeywordAction, "keyword-action", ""},
  )

  # The information for all keywords in a pool.
  class KeywordInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The keyword as a string.
    member keyword : ::String, "Keyword", required: true

    # **Required.**
    # A custom message that can be used with the keyword.
    member keyword_message : ::String, "KeywordMessage", required: true

    # **Required.**
    # The action to perform for the keyword.
    member keyword_action : (AWS::PinpointSMSVoiceV2::KeywordAction | ::String), "KeywordAction", converter: AWS::PinpointSMSVoiceV2::Converters::KeywordAction, required: true

    define_shape_methods
  end

  # Contains the delivery stream Amazon Resource Name (ARN), and the ARN of
  # the Identity and Access Management (IAM) role associated with a Firehose
  # event destination.
  #
  # Event destinations, such as Firehose, are associated with configuration
  # sets, which enable you to publish message sending events.
  class KinesisFirehoseDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of an Identity and Access Management role that is able to
    # write event data to an Amazon Data Firehose destination.
    member iam_role_arn : ::String, "IamRoleArn", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the delivery stream.
    member delivery_stream_arn : ::String, "DeliveryStreamArn", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::LanguageCode, LanguageCode,
    {DeDe, "DE_DE", ""},
    {EnGb, "EN_GB", ""},
    {EnUs, "EN_US", ""},
    {Es419, "ES_419", ""},
    {EsEs, "ES_ES", ""},
    {FrCa, "FR_CA", ""},
    {FrFr, "FR_FR", ""},
    {ItIt, "IT_IT", ""},
    {JaJp, "JA_JP", ""},
    {KoKr, "KO_KR", ""},
    {PtBr, "PT_BR", ""},
    {ZhCn, "ZH_CN", ""},
    {ZhTw, "ZH_TW", ""},
  )

  class ListAvailablePhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region in which to search for available phone numbers. This
    # operation currently supports only `US`.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The capabilities to filter by, such as SMS. Only phone numbers that
    # support all of the specified capabilities are returned.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The type of phone number to search for.
    member number_type : (AWS::PinpointSMSVoiceV2::SearchableNumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::SearchableNumberType, required: true

    # The registration associated with the request. A registration is
    # required for regulated number types. You can specify either:
    #
    # - The unique identifier of the registration.
    # - The Amazon Resource Name (ARN) of the registration.
    member registration_id : ::String, "RegistrationId"

    # An optional selection preference used to return only phone numbers
    # that match a specific digit pattern, such as numbers that start with,
    # end with, or contain a particular sequence. You can specify at most
    # one preference. Number preferences apply only to `TEN_DLC` numbers in
    # the `US`.
    member number_preference : ::Array(AWS::PinpointSMSVoiceV2::NumberPreferenceItem), "NumberPreference"

    # The token returned from a previous request to retrieve the next page
    # of results.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per page. If you don't specify
    # a value, the default is 10.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListAvailablePhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of phone numbers, in E.164 format, that are available to
    # request based on the specified filters.
    member available_phone_numbers : ::Array(::String), "AvailablePhoneNumbers", required: true

    # The token to include in the next request to retrieve the next page of
    # results. This value is null when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListNotifyCountriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of channels to filter the results by.
    member channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "Channels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability)

    # An array of use cases to filter the results by.
    member use_cases : ::Array((AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String)), "UseCases", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase)

    # The tier to filter the results by.
    member tier : (AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String), "Tier", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListNotifyCountriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of NotifyCountryInformation objects that contain the results.
    member notify_countries : ::Array(AWS::PinpointSMSVoiceV2::NotifyCountryInformation), "NotifyCountries"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPoolOriginationIdentitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the pool. This value can be either the
    # PoolId or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId", required: true

    # An array of PoolOriginationIdentitiesFilter objects to filter the
    # results..
    member filters : ::Array(AWS::PinpointSMSVoiceV2::PoolOriginationIdentitiesFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPoolOriginationIdentitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the pool.
    member pool_arn : ::String, "PoolArn"

    # The unique PoolId of the pool.
    member pool_id : ::String, "PoolId"

    # An array of any OriginationIdentityMetadata objects.
    member origination_identities : ::Array(AWS::PinpointSMSVoiceV2::OriginationIdentityMetadata), "OriginationIdentities"

    # The token to be used for the next set of paginated results. If this
    # field is empty then there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListProtectConfigurationRuleSetNumberOverridesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # An array of ProtectConfigurationRuleSetNumberOverrideFilterItem
    # objects to filter the results.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleSetNumberOverrideFilterItem), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListProtectConfigurationRuleSetNumberOverridesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # An array of RuleSetNumberOverrides objects.
    member rule_set_number_overrides : ::Array(AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleSetNumberOverride), "RuleSetNumberOverrides"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRegistrationAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # An array of RegistrationAssociationFilter to apply to the results that
    # are returned.
    member filters : ::Array(AWS::PinpointSMSVoiceV2::RegistrationAssociationFilter), "Filters"

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    # The maximum number of results to return per each request.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRegistrationAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # An array of RegistrationAssociationMetadata objects.
    member registration_associations : ::Array(AWS::PinpointSMSVoiceV2::RegistrationAssociationMetadata), "RegistrationAssociations", required: true

    # The token to be used for the next set of paginated results. You don't
    # need to supply a value for this field in the initial request.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource to query for.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the resource.
    member resource_arn : ::String, "ResourceArn"

    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::MessageFeedbackStatus, MessageFeedbackStatus,
    {Received, "RECEIVED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::MessageType, MessageType,
    {Transactional, "TRANSACTIONAL", ""},
    {Promotional, "PROMOTIONAL", ""},
  )

  # The messaging limits that apply to an origination identity, such as a
  # phone number, sender ID, or RCS agent. Includes the per-capability send
  # rates and, for supported origination identities, advisory per-provider
  # daily message caps.
  class MessagingLimits
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The maximum send rate for each supported capability, in messages per
    # second. The map is keyed by capability, such as `SMS`, `MMS`, `VOICE`,
    # or `RCS`.
    member rate_limits : ::Hash(::String, ::Int64), "RateLimits"

    # The advisory maximum number of messages that can be sent per day,
    # keyed by provider (for example, `T-MOBILE`). Applies to 10DLC phone
    # numbers and is omitted when no daily cap applies.
    member daily_message_caps : ::Hash(::String, ::Int64), "DailyMessageCaps"

    define_shape_methods
  end

  # The information for notify configurations that meet a specified
  # criteria.
  class NotifyConfigurationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::NotifyConfigurationFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The filter name for filtering notify configurations. The available
  # filter names are:
  #
  # - `default-pool`: Filter by the default pool.
  # - `default-template`: Filter by the default template.
  # - `deletion-protection-enabled`: Filter by deletion protection status.
  # - `display-name`: Filter by display name.
  # - `enabled-channels`: Filter by enabled channels.
  # - `enabled-countries`: Filter by enabled countries.
  # - `status`: Filter by status.
  # - `tier-upgrade-status`: Filter by tier upgrade status.
  # - `use-case`: Filter by use case.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyConfigurationFilterName, NotifyConfigurationFilterName,
    {DisplayName, "display-name", ""},
    {EnabledCountries, "enabled-countries", ""},
    {EnabledChannels, "enabled-channels", ""},
    {DefaultTemplate, "default-template", ""},
    {DefaultPool, "default-pool", ""},
    {UseCase, "use-case", ""},
    {Status, "status", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
    {TierUpgradeStatus, "tier-upgrade-status", ""},
  )

  # The information for a notify configuration in an Amazon Web Services
  # account.
  class NotifyConfigurationInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the notify configuration.
    member notify_configuration_arn : ::String, "NotifyConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the notify configuration.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The display name associated with the notify configuration.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The use case for the notify configuration.
    member use_case : (AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String), "UseCase", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase, required: true

    # **Required.**
    # An array of channels enabled for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The tier of the notify configuration.
    member tier : (AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String), "Tier", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier, required: true

    # **Required.**
    # The tier upgrade status of the notify configuration.
    member tier_upgrade_status : (AWS::PinpointSMSVoiceV2::TierUpgradeStatus | ::String), "TierUpgradeStatus", converter: AWS::PinpointSMSVoiceV2::Converters::TierUpgradeStatus, required: true

    # **Required.**
    # The current status of the notify configuration.
    member status : (AWS::PinpointSMSVoiceV2::NotifyConfigurationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationStatus, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the notify configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default template identifier associated with the notify
    # configuration.
    member default_template_id : ::String, "DefaultTemplateId"

    # The identifier of the pool associated with the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # The reason the notify configuration was rejected, if applicable.
    member rejection_reason : ::String, "RejectionReason"

    define_shape_methods
  end

  # The status of a notify configuration.
  #
  # - `PENDING` - The notify configuration is pending review.
  # - `ACTIVE` - The notify configuration is active and can be used.
  # - `REJECTED` - The notify configuration was rejected.
  # - `REQUIRES_VERIFICATION` - The notify configuration requires
  #   verification.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyConfigurationStatus, NotifyConfigurationStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Rejected, "REJECTED", ""},
    {RequiresVerification, "REQUIRES_VERIFICATION", ""},
  )

  # The tier of a notify configuration.
  #
  # - `BASIC` - Basic tier.
  # - `ADVANCED` - Advanced tier.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyConfigurationTier, NotifyConfigurationTier,
    {Basic, "BASIC", ""},
    {Advanced, "ADVANCED", ""},
  )

  # The use case for a notify configuration.
  #
  # - `CODE_VERIFICATION` - Code verification use case.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase, NotifyConfigurationUseCase,
    {CodeVerification, "CODE_VERIFICATION", ""},
  )

  # The information for a country that supports notify messaging.
  class NotifyCountryInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The name of the country.
    member country_name : ::String, "CountryName", required: true

    # **Required.**
    # An array of supported channels for the country. Supported values
    # include `SMS` and `VOICE`.
    member supported_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "SupportedChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # An array of supported use cases for the country.
    member supported_use_cases : ::Array((AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String)), "SupportedUseCases", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase), required: true

    # **Required.**
    # An array of supported tiers for the country.
    member supported_tiers : ::Array((AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String)), "SupportedTiers", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier), required: true

    # **Required.**
    # Whether a customer-owned identity is required to send notify messages
    # to this country.
    member customer_owned_identity_required : ::Bool, "CustomerOwnedIdentityRequired", default: false, required: true

    define_shape_methods
  end

  # The information for notify templates that meet a specified criteria.
  class NotifyTemplateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::NotifyTemplateFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyTemplateFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The filter name for filtering notify templates. The available filter
  # names are:
  #
  # - `channels`: Filter by channels.
  # - `language-code`: Filter by language code.
  # - `supported-countries`: Filter by supported countries.
  # - `supported-voice-ids`: Filter by supported voice IDs.
  # - `template-type`: Filter by template type.
  # - `tier-access`: Filter by tier access.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyTemplateFilterName, NotifyTemplateFilterName,
    {TemplateType, "template-type", ""},
    {Channels, "channels", ""},
    {TierAccess, "tier-access", ""},
    {SupportedCountries, "supported-countries", ""},
    {LanguageCode, "language-code", ""},
    {SupportedVoiceIds, "supported-voice-ids", ""},
  )

  # The information for a system-managed notify template in an Amazon Web
  # Services account.
  class NotifyTemplateInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the template.
    member template_id : ::String, "TemplateId", required: true

    # **Required.**
    # The version of the template.
    member version : ::Int32, "Version", required: true

    # **Required.**
    # The type of the template.
    member template_type : (AWS::PinpointSMSVoiceV2::NotifyTemplateType | ::String), "TemplateType", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyTemplateType, required: true

    # **Required.**
    # The channels for the template. Supported values are `SMS` and `VOICE`.
    member channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "Channels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The time when the notify template was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The tier access level for the template.
    member tier_access : ::Array((AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String)), "TierAccess", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier)

    # The current status of the template.
    member status : (AWS::PinpointSMSVoiceV2::NotifyTemplateStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyTemplateStatus

    # An array of supported country codes for the template.
    member supported_countries : ::Array(::String), "SupportedCountries"

    # The language code for the template.
    member language_code : ::String, "LanguageCode"

    # The content of the template.
    member content : ::String, "Content"

    # An array of template variable metadata for the template.
    member variables : ::Hash(::String, AWS::PinpointSMSVoiceV2::TemplateVariableMetadata), "Variables"

    # An array of supported voice IDs for voice templates.
    member supported_voice_ids : ::Array((AWS::PinpointSMSVoiceV2::VoiceId | ::String)), "SupportedVoiceIds", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::VoiceId)

    define_shape_methods
  end

  # The status of a notify template.
  #
  # - `ACTIVE` - The template is active and available for use.
  # - `INACTIVE` - The template is inactive.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyTemplateStatus, NotifyTemplateStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  # The type of a notify template.
  #
  # - `OTP_VERIFICATION` - OTP verification template type.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NotifyTemplateType, NotifyTemplateType,
    {OtpVerification, "OTP_VERIFICATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NumberCapability, NumberCapability,
    {Sms, "SMS", ""},
    {Voice, "VOICE", ""},
    {Mms, "MMS", ""},
    {Rcs, "RCS", ""},
  )

  # A single number preference that specifies how to match available phone
  # numbers. Each preference pairs a match type with one or more filter
  # values.
  class NumberPreferenceItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of match to apply to the filter values.
    #
    # - `StartsWith`: Returns numbers that begin with the filter value.
    # - `EndsWith`: Returns numbers that end with the filter value.
    # - `Contains`: Returns numbers that contain the filter value.
    # - `ExactMatch`: Returns the number that exactly matches the filter
    #   value.
    member preference_type : ::Array((AWS::PinpointSMSVoiceV2::PreferenceType | ::String)), "PreferenceType", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::PreferenceType), required: true

    # **Required.**
    # The digit pattern values to match against available phone numbers,
    # using the specified preference type.
    member filter : ::Array(::String), "Filter", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NumberStatus, NumberStatus,
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
    {Associating, "ASSOCIATING", ""},
    {Disassociating, "DISASSOCIATING", ""},
    {Deleted, "DELETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::NumberType, NumberType,
    {ShortCode, "SHORT_CODE", ""},
    {LongCode, "LONG_CODE", ""},
    {TollFree, "TOLL_FREE", ""},
    {TenDlc, "TEN_DLC", ""},
    {Simulator, "SIMULATOR", ""},
  )

  # The information for all OptOutList in an Amazon Web Services account.
  class OptOutListInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the OptOutList.
    member opt_out_list_arn : ::String, "OptOutListArn", required: true

    # **Required.**
    # The name of the OptOutList.
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # **Required.**
    # The time when the OutOutList was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # The information for opted out numbers that meet a specified criteria.
  class OptedOutFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::OptedOutFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::OptedOutFilterName, required: true

    # **Required.**
    # An array of values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::OptedOutFilterName, OptedOutFilterName,
    {EndUserOptedOut, "end-user-opted-out", ""},
  )

  # The information for an opted out number in an Amazon Web Services
  # account.
  class OptedOutNumberInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The phone number that is opted out.
    member opted_out_number : ::String, "OptedOutNumber", required: true

    # **Required.**
    # The time that the op tout occurred, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member opted_out_timestamp : ::Time, "OptedOutTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This is set to true if it was the end recipient that opted out.
    member end_user_opted_out : ::Bool, "EndUserOptedOut", default: false, required: true

    define_shape_methods
  end

  # The metadata for an origination identity associated with a pool.
  class OriginationIdentityMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the origination
    # identity.
    member origination_identity_arn : ::String, "OriginationIdentityArn", required: true

    # **Required.**
    # The unique identifier of the origination identity.
    member origination_identity : ::String, "OriginationIdentity", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region. This field is optional and may not be present for
    # origination identity types that are not country-specific, such as RCS
    # agents.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # Describes if the origination identity can be used for text messages,
    # voice calls or both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # The phone number in E.164 format.
    member phone_number : ::String, "PhoneNumber"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::Owner, Owner,
    {Self, "SELF", ""},
    {Shared, "SHARED", ""},
  )

  # The information for a phone number that meets a specified criteria.
  class PhoneNumberFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::PhoneNumberFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::PhoneNumberFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PhoneNumberFilterName, PhoneNumberFilterName,
    {Status, "status", ""},
    {IsoCountryCode, "iso-country-code", ""},
    {MessageType, "message-type", ""},
    {NumberCapability, "number-capability", ""},
    {NumberType, "number-type", ""},
    {TwoWayEnabled, "two-way-enabled", ""},
    {SelfManagedOptOutsEnabled, "self-managed-opt-outs-enabled", ""},
    {OptOutListName, "opt-out-list-name", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
    {TwoWayChannelArn, "two-way-channel-arn", ""},
  )

  # The information for a phone number, in E.164 format, in an Amazon Web
  # Services account.
  class PhoneNumberInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the phone number.
    member phone_number_arn : ::String, "PhoneNumberArn", required: true

    # **Required.**
    # The phone number in E.164 format.
    member phone_number : ::String, "PhoneNumber", required: true

    # **Required.**
    # The current status of the phone number.
    member status : (AWS::PinpointSMSVoiceV2::NumberStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NumberStatus, required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType, required: true

    # **Required.**
    # Describes if the origination identity can be used for text messages,
    # voice calls or both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The type of phone number.
    member number_type : (AWS::PinpointSMSVoiceV2::NumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::NumberType, required: true

    # **Required.**
    # The price, in US dollars, to lease the phone number.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice", required: true

    # **Required.**
    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients using the
    # TwoWayChannelArn.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # **Required.**
    # When set to false and an end recipient sends a message that begins
    # with HELP or STOP to one of your dedicated numbers, End User Messaging
    # SMS automatically replies with a customizable message and adds the end
    # recipient to the OptOutList. When set to true you're responsible for
    # responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out request. For more information see
    # [Self-managed
    # opt-outs](https://docs.aws.amazon.com/pinpoint/latest/userguide/settings-sms-managing.html#settings-account-sms-self-managed-opt-out)
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # The name of the OptOutList associated with the phone number.
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # **Required.**
    # When set to true the phone number can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique identifier for the phone number.
    member phone_number_id : ::String, "PhoneNumberId"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # When set to true the international sending of phone number is Enabled.
    member international_sending_enabled : ::Bool, "InternationalSendingEnabled", default: false

    # The unique identifier of the pool associated with the phone number.
    member pool_id : ::String, "PoolId"

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    # The messaging limits that apply to the phone number, including the
    # per-capability send rates and any advisory per-provider daily message
    # caps.
    member messaging_limits : AWS::PinpointSMSVoiceV2::MessagingLimits, "MessagingLimits"

    # The pricing model.
    member pricing_tier : ::String, "PricingTier"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PhoneNumberType, PhoneNumberType,
    {Mobile, "MOBILE", ""},
    {Landline, "LANDLINE", ""},
    {Voip, "VOIP", ""},
    {Prepaid, "PREPAID", ""},
    {Other, "OTHER", ""},
    {Invalid, "INVALID", ""},
  )

  # The information for a pool that meets a specified criteria.
  class PoolFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::PoolFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::PoolFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PoolFilterName, PoolFilterName,
    {Status, "status", ""},
    {MessageType, "message-type", ""},
    {TwoWayEnabled, "two-way-enabled", ""},
    {SelfManagedOptOutsEnabled, "self-managed-opt-outs-enabled", ""},
    {OptOutListName, "opt-out-list-name", ""},
    {SharedRoutesEnabled, "shared-routes-enabled", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
    {TwoWayChannelArn, "two-way-channel-arn", ""},
  )

  # The information for a pool in an Amazon Web Services account.
  class PoolInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the pool.
    member pool_arn : ::String, "PoolArn", required: true

    # **Required.**
    # The unique identifier for the pool.
    member pool_id : ::String, "PoolId", required: true

    # **Required.**
    # The current status of the pool.
    member status : (AWS::PinpointSMSVoiceV2::PoolStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::PoolStatus, required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType, required: true

    # **Required.**
    # When set to true you can receive incoming text messages from your end
    # recipients using the TwoWayChannelArn.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # **Required.**
    # When set to false, an end recipient sends a message that begins with
    # HELP or STOP to one of your dedicated numbers, End User Messaging SMS
    # automatically replies with a customizable message and adds the end
    # recipient to the OptOutList. When set to true you're responsible for
    # responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests. For more information see
    # [Self-managed
    # opt-outs](https://docs.aws.amazon.com/pinpoint/latest/userguide/settings-sms-managing.html#settings-account-sms-self-managed-opt-out)
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # The name of the OptOutList associated with the pool.
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # **Required.**
    # Allows you to enable shared routes on your pool.
    #
    # By default, this is set to `False`. If you set this value to `True`,
    # your messages are sent using phone numbers or sender IDs (depending on
    # the country) that are shared with other users. In some countries, such
    # as the United States, senders aren't allowed to use shared routes and
    # must use a dedicated phone number or short code.
    member shared_routes_enabled : ::Bool, "SharedRoutesEnabled", default: false, required: true

    # **Required.**
    # When set to true the pool can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the pool was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    define_shape_methods
  end

  # Information about origination identities associated with a pool that
  # meets a specified criteria.
  class PoolOriginationIdentitiesFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::PoolOriginationIdentitiesFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::PoolOriginationIdentitiesFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PoolOriginationIdentitiesFilterName, PoolOriginationIdentitiesFilterName,
    {IsoCountryCode, "iso-country-code", ""},
    {NumberCapability, "number-capability", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PoolStatus, PoolStatus,
    {Creating, "CREATING", ""},
    {Active, "ACTIVE", ""},
    {Deleting, "DELETING", ""},
  )

  # The type of pattern matching to apply.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::PreferenceType, PreferenceType,
    {StartsWith, "StartsWith", ""},
    {EndsWith, "EndsWith", ""},
    {Contains, "Contains", ""},
    {ExactMatch, "ExactMatch", ""},
  )

  # The types of statuses that can be used.
  class ProtectConfigurationCountryRuleSetInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The types of protection that can be used.
    member protect_status : (AWS::PinpointSMSVoiceV2::ProtectStatus | ::String), "ProtectStatus", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectStatus, required: true

    define_shape_methods
  end

  # The filter definition for filtering protect configurations that meet a
  # specified criteria.
  class ProtectConfigurationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::ProtectConfigurationFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationFilterName, required: true

    # **Required.**
    # An array of values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ProtectConfigurationFilterName, ProtectConfigurationFilterName,
    {AccountDefault, "account-default", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
  )

  # Provides information on the specified protect configuration.
  class ProtectConfigurationInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The time when the protect configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This is true if the protect configuration is set as your account
    # default protect configuration.
    member account_default : ::Bool, "AccountDefault", default: false, required: true

    # **Required.**
    # The status of deletion protection for the protect configuration. When
    # set to true deletion protection is enabled. By default this is set to
    # false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleOverrideAction, ProtectConfigurationRuleOverrideAction,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
  )

  # Provides details on phone number rule overrides for a protect
  # configuration.
  class ProtectConfigurationRuleSetNumberOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The time when the rule was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The action for the rule to perform of either blocking or allowing
    # messages to the destination phone number.
    member action : (AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleOverrideAction | ::String), "Action", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationRuleOverrideAction, required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The time the rule will expire at. If `ExpirationTimestamp` is not set
    # then the rule will not expire.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The information for a protect configuration rule set number override
  # that meets a specified criteria.
  class ProtectConfigurationRuleSetNumberOverrideFilterItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleSetNumberOverrideFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationRuleSetNumberOverrideFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleSetNumberOverrideFilterName, ProtectConfigurationRuleSetNumberOverrideFilterName,
    {IsoCountryCode, "iso-country-code", ""},
    {DestinationPhoneNumberBeginsWith, "destination-phone-number-begins-with", ""},
    {Action, "action", ""},
    {ExpiresBefore, "expires-before", ""},
    {ExpiresAfter, "expires-after", ""},
    {CreatedBefore, "created-before", ""},
    {CreatedAfter, "created-after", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ProtectStatus, ProtectStatus,
    {Allow, "ALLOW", ""},
    {Block, "BLOCK", ""},
    {Monitor, "MONITOR", ""},
    {Filter, "FILTER", ""},
  )

  class PutKeywordRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The origination identity to use such as a PhoneNumberId,
    # PhoneNumberArn, SenderId or SenderIdArn. You can use
    # DescribePhoneNumbers get the values for PhoneNumberId and
    # PhoneNumberArn while DescribeSenderIds can be used to get the values
    # for SenderId and SenderIdArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # **Required.**
    # The new keyword to add.
    member keyword : ::String, "Keyword", required: true

    # **Required.**
    # The message associated with the keyword.
    member keyword_message : ::String, "KeywordMessage", required: true

    # The action to perform for the new keyword when it is received.
    #
    # - AUTOMATIC_RESPONSE: A message is sent to the recipient.
    # - OPT_OUT: Keeps the recipient from receiving future messages.
    # - OPT_IN: The recipient wants to receive future messages.
    member keyword_action : (AWS::PinpointSMSVoiceV2::KeywordAction | ::String), "KeywordAction", converter: AWS::PinpointSMSVoiceV2::Converters::KeywordAction

    define_shape_methods
  end

  class PutKeywordResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The PhoneNumberArn or PoolArn that the keyword was associated with.
    member origination_identity_arn : ::String, "OriginationIdentityArn"

    # The PhoneNumberId or PoolId that the keyword was associated with.
    member origination_identity : ::String, "OriginationIdentity"

    # The keyword that was added.
    member keyword : ::String, "Keyword"

    # The message associated with the keyword.
    member keyword_message : ::String, "KeywordMessage"

    # The action to perform when the keyword is used.
    member keyword_action : (AWS::PinpointSMSVoiceV2::KeywordAction | ::String), "KeywordAction", converter: AWS::PinpointSMSVoiceV2::Converters::KeywordAction

    define_shape_methods
  end

  class PutMessageFeedbackRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the message.
    member message_id : ::String, "MessageId", required: true

    # **Required.**
    # Set the message feedback to be either `RECEIVED` or `FAILED`.
    member message_feedback_status : (AWS::PinpointSMSVoiceV2::MessageFeedbackStatus | ::String), "MessageFeedbackStatus", converter: AWS::PinpointSMSVoiceV2::Converters::MessageFeedbackStatus, required: true

    define_shape_methods
  end

  class PutMessageFeedbackResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the message.
    member message_id : ::String, "MessageId", required: true

    # **Required.**
    # The current status of the message.
    member message_feedback_status : (AWS::PinpointSMSVoiceV2::MessageFeedbackStatus | ::String), "MessageFeedbackStatus", converter: AWS::PinpointSMSVoiceV2::Converters::MessageFeedbackStatus, required: true

    define_shape_methods
  end

  class PutOptedOutNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The OptOutListName or OptOutListArn to add the phone number to.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName", required: true

    # **Required.**
    # The phone number to add to the OptOutList in E.164 format.
    member opted_out_number : ::String, "OptedOutNumber", required: true

    define_shape_methods
  end

  class PutOptedOutNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The OptOutListArn that the phone number was removed from.
    member opt_out_list_arn : ::String, "OptOutListArn"

    # The OptOutListName that the phone number was removed from.
    member opt_out_list_name : ::String, "OptOutListName"

    # The phone number that was added to the OptOutList.
    member opted_out_number : ::String, "OptedOutNumber"

    # The time that the phone number was added to the OptOutList, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member opted_out_timestamp : ::Time, "OptedOutTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # This is true if it was the end user who requested their phone number
    # be removed.
    member end_user_opted_out : ::Bool, "EndUserOptedOut", default: false

    define_shape_methods
  end

  class PutProtectConfigurationRuleSetNumberOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The action for the rule to either block or allow messages to the
    # destination phone number.
    member action : (AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleOverrideAction | ::String), "Action", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationRuleOverrideAction, required: true

    # The time the rule will expire at. If `ExpirationTimestamp` is not set
    # then the rule does not expire.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class PutProtectConfigurationRuleSetNumberOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The time when the rule was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The action for the rule to take.
    member action : (AWS::PinpointSMSVoiceV2::ProtectConfigurationRuleOverrideAction | ::String), "Action", converter: AWS::PinpointSMSVoiceV2::Converters::ProtectConfigurationRuleOverrideAction, required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The time the rule will expire at.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutRegistrationFieldValueRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The path to the registration form field. You can use
    # DescribeRegistrationFieldDefinitions for a list of **FieldPaths**.
    member field_path : ::String, "FieldPath", required: true

    # An array of values for the form field.
    member select_choices : ::Array(::String), "SelectChoices"

    # The text data for a free form field.
    member text_value : ::String, "TextValue"

    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId"

    define_shape_methods
  end

  class PutRegistrationFieldValueResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The path to the registration form field. You can use
    # DescribeRegistrationFieldDefinitions for a list of **FieldPaths**.
    member field_path : ::String, "FieldPath", required: true

    # An array of values for the form field.
    member select_choices : ::Array(::String), "SelectChoices"

    # The text data for a free form field.
    member text_value : ::String, "TextValue"

    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId"

    define_shape_methods
  end

  class PutResourcePolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # to attach the resource-based policy to.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The JSON formatted resource-based policy to attach.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutResourcePolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the End User Messaging SMS resource
    # attached to the resource-based policy.
    member resource_arn : ::String, "ResourceArn"

    # The JSON formatted Resource Policy.
    member policy : ::String, "Policy"

    # The time when the resource-based policy was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # The information for an RCS agent that meets a specified criteria.
  class RcsAgentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RcsAgentFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RcsAgentFilterName, required: true

    # **Required.**
    # An array values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The filter name for filtering RCS agents. The available filter names
  # are:
  #
  # - `deletion-protection-enabled`: Filter by deletion protection status.
  # - `opt-out-list-name`: Filter by the opt-out list name.
  # - `self-managed-opt-outs-enabled`: Filter by self-managed opt-outs
  #   status.
  # - `status`: Filter by RCS agent status.
  # - `two-way-channel-arn`: Filter by the two-way channel ARN.
  # - `two-way-enabled`: Filter by two-way enabled status.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RcsAgentFilterName, RcsAgentFilterName,
    {Status, "status", ""},
    {TwoWayEnabled, "two-way-enabled", ""},
    {SelfManagedOptOutsEnabled, "self-managed-opt-outs-enabled", ""},
    {OptOutListName, "opt-out-list-name", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
    {TwoWayChannelArn, "two-way-channel-arn", ""},
  )

  # The information for an RCS agent in an Amazon Web Services account.
  class RcsAgentInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the RCS agent.
    member rcs_agent_arn : ::String, "RcsAgentArn", required: true

    # **Required.**
    # The unique identifier for the RCS agent.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # **Required.**
    # The current status of the RCS agent.
    member status : (AWS::PinpointSMSVoiceV2::RcsAgentStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::RcsAgentStatus, required: true

    # **Required.**
    # The time when the RCS agent was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When set to true the RCS agent can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # When set to true you can receive incoming text messages from your end
    # recipients using the TwoWayChannelArn.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # The name of the OptOutList associated with the RCS agent.
    member opt_out_list_name : ::String, "OptOutListName"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # The unique identifier of the pool associated with the RCS agent.
    member pool_id : ::String, "PoolId"

    # The name of the S3 bucket where inbound RCS media files are stored.
    member two_way_media_s3_bucket_name : ::String, "TwoWayMediaS3BucketName"

    # The key prefix used for inbound RCS media objects in the S3 bucket.
    member two_way_media_s3_key_prefix : ::String, "TwoWayMediaS3KeyPrefix"

    # The ARN of the IAM role used to write inbound RCS media files to the
    # S3 bucket.
    member two_way_media_s3_role : ::String, "TwoWayMediaS3Role"

    # The list of RCS event types enabled for two-way messaging on the
    # agent.
    member two_way_rcs_events_enabled : ::Array(::String), "TwoWayRcsEventsEnabled"

    # The testing agent information associated with the RCS agent.
    member testing_agent : AWS::PinpointSMSVoiceV2::TestingAgentInformation, "TestingAgent"

    # The messaging limits that apply to the RCS agent, including the
    # per-capability send rates.
    member messaging_limits : AWS::PinpointSMSVoiceV2::MessagingLimits, "MessagingLimits"

    define_shape_methods
  end

  # The current status of the RCS agent.
  #
  # - `CREATED`: The RCS agent has been created.
  # - `PENDING`: The RCS agent is pending review.
  # - `TESTING`: The RCS agent is in testing.
  # - `PARTIAL`: The RCS agent is partially active.
  # - `ACTIVE`: The RCS agent is active and available for use.
  # - `DELETED`: The RCS agent has been deleted.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RcsAgentStatus, RcsAgentStatus,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Testing, "TESTING", ""},
    {Partial, "PARTIAL", ""},
    {Active, "ACTIVE", ""},
    {Deleted, "DELETED", ""},
  )

  # The content of a rich card, including title, description, media, and
  # card-level suggested actions.
  class RcsCardContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the card. Maximum 200 characters.
    member title : ::String, "Title"

    # The description text of the card. Maximum 2000 characters.
    member description : ::String, "Description"

    # The media content of the card, including the file URL, optional
    # thumbnail, and display height.
    member media : AWS::PinpointSMSVoiceV2::RcsCardMedia, "Media"

    # Card-level suggested actions. Maximum 4 suggestions per card.
    member suggestions : ::Array(AWS::PinpointSMSVoiceV2::RcsSuggestedAction::Type), "Suggestions", converter: AWS::PinpointSMSVoiceV2::RcsSuggestedAction::JSONArrayConverter

    define_shape_methods
  end

  # The media content of a rich card, including the file URL, optional
  # thumbnail, and display height.
  class RcsCardMedia
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 URI of the media file for the card, in the format
    # `s3://bucket-name/key`. Maximum 2000 characters.
    member file_url : ::String, "FileUrl", required: true

    # The S3 URI of an optional thumbnail image for the card media. Maximum
    # 2000 characters.
    member thumbnail_url : ::String, "ThumbnailUrl"

    # The display height of the media in the card. Valid values are SHORT,
    # MEDIUM, and TALL.
    member height : ::String, "Height"

    define_shape_methods
  end

  # A carousel of 2 to 10 scrollable rich cards.
  class RcsCarousel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The width of cards in the carousel. Valid values are SMALL and MEDIUM.
    member card_width : ::String, "CardWidth", required: true

    # **Required.**
    # The list of cards in the carousel. Minimum 2, maximum 10 cards.
    member card_contents : ::Array(AWS::PinpointSMSVoiceV2::RcsCarouselCardContent), "CardContents", required: true

    define_shape_methods
  end

  # The content of a carousel card, including title, description, media, and
  # card-level suggested actions. Media height is restricted to SHORT or
  # MEDIUM.
  class RcsCarouselCardContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The title of the carousel card. Maximum 200 characters.
    member title : ::String, "Title"

    # The description text of the carousel card. Maximum 2000 characters.
    member description : ::String, "Description"

    # The media content of the carousel card. Media height is restricted to
    # SHORT or MEDIUM (TALL is not supported in carousels).
    member media : AWS::PinpointSMSVoiceV2::RcsCarouselCardMedia, "Media"

    # Card-level suggested actions for this carousel card. Maximum 4
    # suggestions per card.
    member suggestions : ::Array(AWS::PinpointSMSVoiceV2::RcsSuggestedAction::Type), "Suggestions", converter: AWS::PinpointSMSVoiceV2::RcsSuggestedAction::JSONArrayConverter

    define_shape_methods
  end

  # The media content of a carousel card. Display height is restricted to
  # SHORT or MEDIUM (TALL is not supported in carousels).
  class RcsCarouselCardMedia
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 URI of the media file for the carousel card. Maximum 2000
    # characters.
    member file_url : ::String, "FileUrl", required: true

    # The S3 URI of an optional thumbnail image for the carousel card media.
    # Maximum 2000 characters.
    member thumbnail_url : ::String, "ThumbnailUrl"

    # The display height of the media in the carousel card. Valid values are
    # SHORT and MEDIUM.
    member height : ::String, "Height"

    define_shape_methods
  end

  # The message body of an RCS message. Exactly one content type must be
  # specified.
  module RcsContent
    module Readers
      define_variant_readers(
        {as_text_message, Variants::TextMessage, AWS::PinpointSMSVoiceV2::RcsTextMessage},
        {as_file_message, Variants::FileMessage, AWS::PinpointSMSVoiceV2::RcsFileMessage},
        {as_rich_card, Variants::RichCard, AWS::PinpointSMSVoiceV2::RcsStandaloneCard},
        {as_carousel, Variants::Carousel, AWS::PinpointSMSVoiceV2::RcsCarousel},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A plain text RCS message.
      class TextMessage
        getter value : AWS::PinpointSMSVoiceV2::RcsTextMessage

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsTextMessage)
        end

        include Readers
        override_variant_reader(as_text_message, AWS::PinpointSMSVoiceV2::RcsTextMessage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsTextMessage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A file message containing a media file (image, video, audio, or PDF)
      # with an optional thumbnail.
      class FileMessage
        getter value : AWS::PinpointSMSVoiceV2::RcsFileMessage

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsFileMessage)
        end

        include Readers
        override_variant_reader(as_file_message, AWS::PinpointSMSVoiceV2::RcsFileMessage)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsFileMessage.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A standalone rich card with media, title, description, and suggested
      # actions.
      class RichCard
        getter value : AWS::PinpointSMSVoiceV2::RcsStandaloneCard

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsStandaloneCard)
        end

        include Readers
        override_variant_reader(as_rich_card, AWS::PinpointSMSVoiceV2::RcsStandaloneCard)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsStandaloneCard.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A carousel of 2 to 10 scrollable cards, each with media, title,
      # description, and suggested actions.
      class Carousel
        getter value : AWS::PinpointSMSVoiceV2::RcsCarousel

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsCarousel)
        end

        include Readers
        override_variant_reader(as_carousel, AWS::PinpointSMSVoiceV2::RcsCarousel)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsCarousel.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::TextMessage | Variants::FileMessage | Variants::RichCard | Variants::Carousel | Unknown

    define_variant_factories(
      {text_message, TextMessage, AWS::PinpointSMSVoiceV2::RcsTextMessage},
      {file_message, FileMessage, AWS::PinpointSMSVoiceV2::RcsFileMessage},
      {rich_card, RichCard, AWS::PinpointSMSVoiceV2::RcsStandaloneCard},
      {carousel, Carousel, AWS::PinpointSMSVoiceV2::RcsCarousel},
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
                 when "TextMessage" then Variants::TextMessage.new(pull)
                 when "FileMessage" then Variants::FileMessage.new(pull)
                 when "RichCard"    then Variants::RichCard.new(pull)
                 when "Carousel"    then Variants::Carousel.new(pull)
                 else                    Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RcsContent",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RcsContent",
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
              in Variants::TextMessage then "TextMessage"
              in Variants::FileMessage then "FileMessage"
              in Variants::RichCard    then "RichCard"
              in Variants::Carousel    then "Carousel"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PinpointSMSVoiceV2::RcsContent::Unknown"))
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
        pull.read_array { arr << ::AWS::PinpointSMSVoiceV2::RcsContent.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PinpointSMSVoiceV2::RcsContent.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PinpointSMSVoiceV2::RcsContent.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PinpointSMSVoiceV2::RcsContent.to_json(__v, json) } }
        end
      end
    end
  end

  # A suggested action that creates a calendar event on the recipient's
  # device.
  class RcsCreateCalendarEventAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the action. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this action.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    # **Required.**
    # The title of the calendar event. Maximum 100 characters.
    member title : ::String, "Title", required: true

    # **Required.**
    # The start time of the calendar event in ISO 8601 format.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The end time of the calendar event in ISO 8601 format.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # An optional description for the calendar event. Maximum 500
    # characters.
    member description : ::String, "Description"

    define_shape_methods
  end

  # A suggested action that initiates a phone call to a specified number
  # when tapped by the recipient.
  class RcsDialPhoneAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the action. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this action.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    # **Required.**
    # The phone number to dial in E.164 format.
    member phone_number : ::String, "PhoneNumber", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RcsFallbackChannel, RcsFallbackChannel,
    {Sms, "SMS", ""},
    {Mms, "MMS", ""},
  )

  # Configuration for SMS or MMS fallback when RCS delivery fails or the
  # TimeToLive expires without delivery confirmation.
  class RcsFallbackConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The fallback channel to use when RCS delivery fails. Valid values are
    # SMS and MMS. SMS and MMS are mutually exclusive.
    member channel : (AWS::PinpointSMSVoiceV2::RcsFallbackChannel | ::String), "Channel", converter: AWS::PinpointSMSVoiceV2::Converters::RcsFallbackChannel, required: true

    # The text body of the fallback message. Required for SMS fallback. For
    # MMS fallback, at least one of MessageBody or MediaUrls must be
    # provided.
    member message_body : ::String, "MessageBody"

    # An array of S3 URIs to media files for MMS fallback. Only valid when
    # Channel is MMS.
    member media_urls : ::Array(::String), "MediaUrls"

    # The origination identity to use for the fallback message. This can be
    # a PhoneNumber, PhoneNumberId, PhoneNumberArn, SenderId, or
    # SenderIdArn. Pool IDs and pool ARNs are not accepted. If not specified
    # and the original message was sent via a pool, the service selects a
    # suitable number from the pool.
    member origination_identity : ::String, "OriginationIdentity"

    define_shape_methods
  end

  # A file message containing a media file (image, video, audio, or PDF)
  # with an optional thumbnail.
  class RcsFileMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The S3 URI of the media file to send, in the format
    # `s3://bucket-name/key`. The service downloads the file from your S3
    # bucket, rehosts it, and generates a presigned URL for the aggregator.
    # Maximum 2000 characters.
    member file_url : ::String, "FileUrl", required: true

    # The S3 URI of an optional thumbnail image for the media file, in the
    # format `s3://bucket-name/key`. Maximum 2000 characters.
    member thumbnail_url : ::String, "ThumbnailUrl"

    define_shape_methods
  end

  # The content of an RCS message, containing the message body (text, file,
  # rich card, or carousel) and optional message-level suggested actions.
  class RcsMessageContent
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The content of the RCS message. Exactly one content type must be
    # specified: TextMessage, FileMessage, RichCard, or Carousel.
    member content : AWS::PinpointSMSVoiceV2::RcsContent::Type, "Content", converter: AWS::PinpointSMSVoiceV2::RcsContent, required: true

    # Message-level suggested actions displayed to the recipient. Maximum 11
    # suggestions per message.
    member suggestions : ::Array(AWS::PinpointSMSVoiceV2::RcsSuggestedAction::Type), "Suggestions", converter: AWS::PinpointSMSVoiceV2::RcsSuggestedAction::JSONArrayConverter

    define_shape_methods
  end

  # A suggested action that opens a URL in the recipient's browser or an
  # in-app webview.
  class RcsOpenUrlAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the action. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this action.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    # **Required.**
    # The URL to open. Must start with https://. Maximum 2048 characters.
    member url : ::String, "Url", required: true

    # How to open the URL. BROWSER opens in the device's default browser.
    # WEBVIEW opens in an in-app webview.
    member application : ::String, "Application"

    # The display mode of the webview. Valid values are FULL, HALF, and
    # TALL. Only applicable when Application is WEBVIEW.
    member webview_view_mode : ::String, "WebviewViewMode"

    define_shape_methods
  end

  # A suggested reply action that sends predefined text and postback data
  # when tapped by the recipient.
  class RcsReplyAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the suggested reply. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this reply.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    define_shape_methods
  end

  # A suggested action that requests the recipient's current location.
  class RcsRequestLocationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the action. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this action.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    define_shape_methods
  end

  # A suggested action that shows a location on a map when tapped by the
  # recipient.
  class RcsShowLocationAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The display text of the action. Maximum 25 characters.
    member text : ::String, "Text", required: true

    # **Required.**
    # The postback data sent to your webhook when the user taps this action.
    # Maximum 2048 characters.
    member postback_data : ::String, "PostbackData", required: true

    # **Required.**
    # The latitude of the location. Valid values are -90 to 90.
    member latitude : ::Float64, "Latitude", converter: AWS::JSON::Float64Converter, required: true

    # **Required.**
    # The longitude of the location. Valid values are -180 to 180.
    member longitude : ::Float64, "Longitude", converter: AWS::JSON::Float64Converter, required: true

    # An optional label for the location pin. Maximum 100 characters.
    member label : ::String, "Label"

    define_shape_methods
  end

  # A standalone rich card with media, title, description, and suggested
  # actions.
  class RcsStandaloneCard
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The orientation of the rich card. Valid values are HORIZONTAL and
    # VERTICAL.
    member card_orientation : ::String, "CardOrientation", required: true

    # **Required.**
    # The content of the rich card, including title, description, media, and
    # card-level suggested actions.
    member card_content : AWS::PinpointSMSVoiceV2::RcsCardContent, "CardContent", required: true

    # The alignment of the thumbnail image in a horizontal card. Valid
    # values are LEFT and RIGHT. Only applicable when CardOrientation is
    # HORIZONTAL.
    member thumbnail_image_alignment : ::String, "ThumbnailImageAlignment"

    define_shape_methods
  end

  # A suggested action displayed to the RCS message recipient. Can be a reply,
  # open URL, dial phone, show location, request location, or create calendar
  # event.
  module RcsSuggestedAction
    module Readers
      define_variant_readers(
        {as_reply, Variants::Reply, AWS::PinpointSMSVoiceV2::RcsReplyAction},
        {as_open_url, Variants::OpenUrl, AWS::PinpointSMSVoiceV2::RcsOpenUrlAction},
        {as_dial_phone, Variants::DialPhone, AWS::PinpointSMSVoiceV2::RcsDialPhoneAction},
        {as_show_location, Variants::ShowLocation, AWS::PinpointSMSVoiceV2::RcsShowLocationAction},
        {as_request_location, Variants::RequestLocation, AWS::PinpointSMSVoiceV2::RcsRequestLocationAction},
        {as_create_calendar_event, Variants::CreateCalendarEvent, AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A suggested reply that sends predefined text and postback data when
      # tapped.
      class Reply
        getter value : AWS::PinpointSMSVoiceV2::RcsReplyAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsReplyAction)
        end

        include Readers
        override_variant_reader(as_reply, AWS::PinpointSMSVoiceV2::RcsReplyAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsReplyAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A suggested action that opens a URL in the user's browser or a
      # webview.
      class OpenUrl
        getter value : AWS::PinpointSMSVoiceV2::RcsOpenUrlAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsOpenUrlAction)
        end

        include Readers
        override_variant_reader(as_open_url, AWS::PinpointSMSVoiceV2::RcsOpenUrlAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsOpenUrlAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A suggested action that initiates a phone call to the specified
      # number.
      class DialPhone
        getter value : AWS::PinpointSMSVoiceV2::RcsDialPhoneAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsDialPhoneAction)
        end

        include Readers
        override_variant_reader(as_dial_phone, AWS::PinpointSMSVoiceV2::RcsDialPhoneAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsDialPhoneAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A suggested action that shows a location on a map.
      class ShowLocation
        getter value : AWS::PinpointSMSVoiceV2::RcsShowLocationAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsShowLocationAction)
        end

        include Readers
        override_variant_reader(as_show_location, AWS::PinpointSMSVoiceV2::RcsShowLocationAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsShowLocationAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A suggested action that requests the user's current location.
      class RequestLocation
        getter value : AWS::PinpointSMSVoiceV2::RcsRequestLocationAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsRequestLocationAction)
        end

        include Readers
        override_variant_reader(as_request_location, AWS::PinpointSMSVoiceV2::RcsRequestLocationAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsRequestLocationAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A suggested action that creates a calendar event on the user's device.
      class CreateCalendarEvent
        getter value : AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction

        def initialize(@value : AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction)
        end

        include Readers
        override_variant_reader(as_create_calendar_event, AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Reply | Variants::OpenUrl | Variants::DialPhone | Variants::ShowLocation | Variants::RequestLocation | Variants::CreateCalendarEvent | Unknown

    define_variant_factories(
      {reply, Reply, AWS::PinpointSMSVoiceV2::RcsReplyAction},
      {open_url, OpenUrl, AWS::PinpointSMSVoiceV2::RcsOpenUrlAction},
      {dial_phone, DialPhone, AWS::PinpointSMSVoiceV2::RcsDialPhoneAction},
      {show_location, ShowLocation, AWS::PinpointSMSVoiceV2::RcsShowLocationAction},
      {request_location, RequestLocation, AWS::PinpointSMSVoiceV2::RcsRequestLocationAction},
      {create_calendar_event, CreateCalendarEvent, AWS::PinpointSMSVoiceV2::RcsCreateCalendarEventAction},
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
                 when "Reply"               then Variants::Reply.new(pull)
                 when "OpenUrl"             then Variants::OpenUrl.new(pull)
                 when "DialPhone"           then Variants::DialPhone.new(pull)
                 when "ShowLocation"        then Variants::ShowLocation.new(pull)
                 when "RequestLocation"     then Variants::RequestLocation.new(pull)
                 when "CreateCalendarEvent" then Variants::CreateCalendarEvent.new(pull)
                 else                            Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "RcsSuggestedAction",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "RcsSuggestedAction",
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
              in Variants::Reply               then "Reply"
              in Variants::OpenUrl             then "OpenUrl"
              in Variants::DialPhone           then "DialPhone"
              in Variants::ShowLocation        then "ShowLocation"
              in Variants::RequestLocation     then "RequestLocation"
              in Variants::CreateCalendarEvent then "CreateCalendarEvent"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PinpointSMSVoiceV2::RcsSuggestedAction::Unknown"))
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
        pull.read_array { arr << ::AWS::PinpointSMSVoiceV2::RcsSuggestedAction.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PinpointSMSVoiceV2::RcsSuggestedAction.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PinpointSMSVoiceV2::RcsSuggestedAction.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PinpointSMSVoiceV2::RcsSuggestedAction.to_json(__v, json) } }
        end
      end
    end
  end

  # A plain text RCS message body.
  class RcsTextMessage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The text body of the RCS message. Maximum 3072 characters.
    member body : ::String, "Body", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationAssociationBehavior, RegistrationAssociationBehavior,
    {AssociateBeforeSubmit, "ASSOCIATE_BEFORE_SUBMIT", ""},
    {AssociateOnApproval, "ASSOCIATE_ON_APPROVAL", ""},
    {AssociateAfterComplete, "ASSOCIATE_AFTER_COMPLETE", ""},
  )

  # The filter definition for filtering registrations that meets a specified
  # criteria.
  class RegistrationAssociationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RegistrationAssociationFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationAssociationFilterName, required: true

    # **Required.**
    # An array of values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationAssociationFilterName, RegistrationAssociationFilterName,
    {ResourceType, "resource-type", ""},
    {IsoCountryCode, "iso-country-code", ""},
  )

  # Metadata for the origination identity that is associated with the
  # registration.
  class RegistrationAssociationMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the origination identity that is
    # associated with the registration.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The unique identifier for the origination identity. For example this
    # could be a **PhoneNumberId** or **SenderId**.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The origination identity type.
    member resource_type : ::String, "ResourceType", required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The phone number associated with the registration in E.164 format.
    member phone_number : ::String, "PhoneNumber"

    define_shape_methods
  end

  # The filter definition for filtering registration attachments that meets
  # a specified criteria.
  class RegistrationAttachmentFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RegistrationAttachmentFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationAttachmentFilterName, required: true

    # **Required.**
    # An array of values to filter on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationAttachmentFilterName, RegistrationAttachmentFilterName,
    {AttachmentStatus, "attachment-status", ""},
  )

  # Provides information on the specified registration attachments.
  class RegistrationAttachmentsInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration attachment.
    member registration_attachment_arn : ::String, "RegistrationAttachmentArn", required: true

    # **Required.**
    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId", required: true

    # **Required.**
    # The status of the registration attachment.
    #
    # - `UPLOAD_IN_PROGRESS` The attachment is being uploaded.
    # - `UPLOAD_COMPLETE` The attachment has been uploaded.
    # - `UPLOAD_FAILED` The attachment failed to uploaded.
    # - `DELETED` The attachment has been deleted..
    member attachment_status : (AWS::PinpointSMSVoiceV2::AttachmentStatus | ::String), "AttachmentStatus", converter: AWS::PinpointSMSVoiceV2::Converters::AttachmentStatus, required: true

    # **Required.**
    # The time when the registration attachment was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A description of why the upload didn't successfully complete.
    member attachment_upload_error_reason : (AWS::PinpointSMSVoiceV2::AttachmentUploadErrorReason | ::String), "AttachmentUploadErrorReason", converter: AWS::PinpointSMSVoiceV2::Converters::AttachmentUploadErrorReason

    # The URL to the document that's associated with the registration
    # attachment.
    member attachment_url : ::String, "AttachmentUrl"

    define_shape_methods
  end

  # Provides the reason a registration was rejected.
  class RegistrationDeniedReasonInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The reason a registration was rejected.
    member reason : ::String, "Reason", required: true

    # **Required.**
    # A short description of the rejection reason.
    member short_description : ::String, "ShortDescription", required: true

    # A long description of the rejection reason.
    member long_description : ::String, "LongDescription"

    # The title of the document.
    member documentation_title : ::String, "DocumentationTitle"

    # The link to the document.
    member documentation_link : ::String, "DocumentationLink"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationDisassociationBehavior, RegistrationDisassociationBehavior,
    {DisassociateAllClosesRegistration, "DISASSOCIATE_ALL_CLOSES_REGISTRATION", ""},
    {DisassociateAllAllowsDeleteRegistration, "DISASSOCIATE_ALL_ALLOWS_DELETE_REGISTRATION", ""},
    {DeleteRegistrationDisassociates, "DELETE_REGISTRATION_DISASSOCIATES", ""},
  )

  # Provides a description of the specified field.
  class RegistrationFieldDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The section path of the field.
    member section_path : ::String, "SectionPath", required: true

    # **Required.**
    # The path to the registration form field. You can use
    # DescribeRegistrationFieldDefinitions for a list of **FieldPaths**.
    member field_path : ::String, "FieldPath", required: true

    # **Required.**
    # The type of field.
    member field_type : (AWS::PinpointSMSVoiceV2::FieldType | ::String), "FieldType", converter: AWS::PinpointSMSVoiceV2::Converters::FieldType, required: true

    # **Required.**
    # Specifies if the field for the registration form is required,
    # conditional or optional.
    member field_requirement : (AWS::PinpointSMSVoiceV2::FieldRequirement | ::String), "FieldRequirement", converter: AWS::PinpointSMSVoiceV2::Converters::FieldRequirement, required: true

    # **Required.**
    # An array of RegistrationFieldDisplayHints objects for the field.
    member display_hints : AWS::PinpointSMSVoiceV2::RegistrationFieldDisplayHints, "DisplayHints", required: true

    # The validation rules for a select field.
    member select_validation : AWS::PinpointSMSVoiceV2::SelectValidation, "SelectValidation"

    # The validation rules for a text field.
    member text_validation : AWS::PinpointSMSVoiceV2::TextValidation, "TextValidation"

    # The conditional behavior rules for this field. Only present when
    # **FieldRequirement** is **CONDITIONAL**. Rules are evaluated in order
    # and the first matching rule determines the field's resolved
    # requirement. If no rule matches, the **DefaultBehavior** applies.
    member conditional_behavior : AWS::PinpointSMSVoiceV2::ConditionalBehavior, "ConditionalBehavior"

    define_shape_methods
  end

  # Provides help information on the registration field.
  class RegistrationFieldDisplayHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the display hint.
    member title : ::String, "Title", required: true

    # **Required.**
    # A short description of the display hint.
    member short_description : ::String, "ShortDescription", required: true

    # A full description of the display hint.
    member long_description : ::String, "LongDescription"

    # The title of the document the display hint is associated with.
    member documentation_title : ::String, "DocumentationTitle"

    # The link to the document the display hint is associated with.
    member documentation_link : ::String, "DocumentationLink"

    # An array of SelectOptionDescription objects.
    member select_option_descriptions : ::Array(AWS::PinpointSMSVoiceV2::SelectOptionDescription), "SelectOptionDescriptions"

    # The validation rules for the text field.
    member text_validation_description : ::String, "TextValidationDescription"

    # Example text of what the value of a field should contain.
    member example_text_value : ::String, "ExampleTextValue"

    define_shape_methods
  end

  # Provides the values of the specified field.
  class RegistrationFieldValueInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the registration form field. You can use
    # DescribeRegistrationFieldDefinitions for a list of **FieldPaths**.
    member field_path : ::String, "FieldPath", required: true

    # An array of values for the form field.
    member select_choices : ::Array(::String), "SelectChoices"

    # The text data for a free form field.
    member text_value : ::String, "TextValue"

    # The unique identifier for the registration attachment.
    member registration_attachment_id : ::String, "RegistrationAttachmentId"

    # A description of why the registration was denied.
    member denied_reason : ::String, "DeniedReason"

    # Generative AI feedback information provided for this specific field
    # during the registration review process. This may include validation
    # errors, suggestions for improvement, or additional requirements.
    member feedback : ::String, "Feedback"

    define_shape_methods
  end

  # The filter definition for filtering registrations that meets a specified
  # criteria.
  class RegistrationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RegistrationFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationFilterName, required: true

    # **Required.**
    # An array of values to filter on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationFilterName, RegistrationFilterName,
    {RegistrationType, "registration-type", ""},
    {RegistrationStatus, "registration-status", ""},
  )

  # Provides information about the requested registration.
  class RegistrationInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # The status of the registration.
    #
    # - `CLOSED`: The phone number or sender ID has been deleted and you
    #   must also delete the registration for the number.
    # - `CREATED`: Your registration is created but not submitted.
    # - `COMPLETE`: Your registration has been approved and your origination
    #   identity has been created.
    # - `DELETED`: The registration has been deleted.
    # - `PROVISIONING`: Your registration has been approved and your
    #   origination identity is being created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REQUIRES_UPDATES`: You must fix your registration and resubmit it.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `SUBMITTED`: Your registration has been submitted and is awaiting
    #   review.
    member registration_status : (AWS::PinpointSMSVoiceV2::RegistrationStatus | ::String), "RegistrationStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationStatus, required: true

    # **Required.**
    # The current version number of the registration.
    member current_version_number : ::Int64, "CurrentVersionNumber", required: true

    # **Required.**
    # The time when the registration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The version number of the registration that was approved.
    member approved_version_number : ::Int64, "ApprovedVersionNumber"

    # The latest version number of the registration that was denied.
    member latest_denied_version_number : ::Int64, "LatestDeniedVersionNumber"

    # Metadata about a given registration which is specific to that
    # registration type.
    member additional_attributes : ::Hash(::String, ::String), "AdditionalAttributes"

    define_shape_methods
  end

  # Provides information on the specified section definition.
  class RegistrationSectionDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The path to the section of the registration.
    member section_path : ::String, "SectionPath", required: true

    # **Required.**
    # The path to the section of the registration.
    member display_hints : AWS::PinpointSMSVoiceV2::RegistrationSectionDisplayHints, "DisplayHints", required: true

    define_shape_methods
  end

  # Provides help information on the registration section.
  class RegistrationSectionDisplayHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the display hint.
    member title : ::String, "Title", required: true

    # **Required.**
    # A short description of the display hint.
    member short_description : ::String, "ShortDescription", required: true

    # A full description of the display hint.
    member long_description : ::String, "LongDescription"

    # The title of the document the display hint is associated with.
    member documentation_title : ::String, "DocumentationTitle"

    # The link to the document the display hint is associated with.
    member documentation_link : ::String, "DocumentationLink"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationStatus, RegistrationStatus,
    {Created, "CREATED", ""},
    {Submitted, "SUBMITTED", ""},
    {AwsReviewing, "AWS_REVIEWING", ""},
    {Reviewing, "REVIEWING", ""},
    {RequiresAuthentication, "REQUIRES_AUTHENTICATION", ""},
    {Provisioning, "PROVISIONING", ""},
    {Complete, "COMPLETE", ""},
    {RequiresUpdates, "REQUIRES_UPDATES", ""},
    {Archived, "ARCHIVED", ""},
    {Closed, "CLOSED", ""},
    {Deleted, "DELETED", ""},
  )

  # Provides information on the supported registration type.
  class RegistrationTypeDefinition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of registration form. The list of **RegistrationTypes** can
    # be found using the DescribeRegistrationTypeDefinitions action.
    member registration_type : ::String, "RegistrationType", required: true

    # **Required.**
    # Provides help information on the registration.
    member display_hints : AWS::PinpointSMSVoiceV2::RegistrationTypeDisplayHints, "DisplayHints", required: true

    # The supported association behavior for the registration type.
    member supported_associations : ::Array(AWS::PinpointSMSVoiceV2::SupportedAssociation), "SupportedAssociations"

    define_shape_methods
  end

  # Provides help information on the registration type.
  class RegistrationTypeDisplayHints
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the display hint.
    member title : ::String, "Title", required: true

    # A short description of the display hint.
    member short_description : ::String, "ShortDescription"

    # A full description of the display hint.
    member long_description : ::String, "LongDescription"

    # The title of the document the display hint is associated with.
    member documentation_title : ::String, "DocumentationTitle"

    # The link to the document the display hint is associated with.
    member documentation_link : ::String, "DocumentationLink"

    define_shape_methods
  end

  # The filter definition for filtering registration types that meets a
  # specified criteria.
  class RegistrationTypeFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RegistrationTypeFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationTypeFilterName, required: true

    # **Required.**
    # An array of values to filter on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationTypeFilterName, RegistrationTypeFilterName,
    {SupportedAssociationResourceType, "supported-association-resource-type", ""},
    {SupportedAssociationIsoCountryCode, "supported-association-iso-country-code", ""},
  )

  # The filter definition for filtering registration versions that meets a
  # specified criteria.
  class RegistrationVersionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::RegistrationVersionFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationVersionFilterName, required: true

    # **Required.**
    # An array of values to filter on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationVersionFilterName, RegistrationVersionFilterName,
    {RegistrationVersionStatus, "registration-version-status", ""},
  )

  # Provides information about the specified version of the registration.
  class RegistrationVersionInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The status of the registration.
    #
    # - `APPROVED`: Your registration has been approved.
    # - `ARCHIVED`: Your previously approved registration version moves into
    #   this status when a more recently submitted version is approved.
    # - `DENIED`: You must fix your registration and resubmit it.
    # - `DISCARDED`: You've abandon this version of their registration to
    #   start over with a new version.
    # - `DRAFT`: The initial status of a registration version after it’s
    #   created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `REVOKED`: Your previously approved registration has been revoked.
    # - `SUBMITTED`: Your registration has been submitted.
    member registration_version_status : (AWS::PinpointSMSVoiceV2::RegistrationVersionStatus | ::String), "RegistrationVersionStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationVersionStatus, required: true

    # **Required.**
    # The **RegistrationVersionStatusHistory** object contains the time
    # stamps for when the reservations status changes.
    member registration_version_status_history : AWS::PinpointSMSVoiceV2::RegistrationVersionStatusHistory, "RegistrationVersionStatusHistory", required: true

    # An array of RegistrationDeniedReasonInformation objects.
    member denied_reasons : ::Array(AWS::PinpointSMSVoiceV2::RegistrationDeniedReasonInformation), "DeniedReasons"

    # Generative AI feedback information provided during the registration
    # review process. This includes comments, suggestions, or additional
    # requirements.
    member feedback : ::String, "Feedback"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RegistrationVersionStatus, RegistrationVersionStatus,
    {Draft, "DRAFT", ""},
    {Submitted, "SUBMITTED", ""},
    {AwsReviewing, "AWS_REVIEWING", ""},
    {Reviewing, "REVIEWING", ""},
    {RequiresAuthentication, "REQUIRES_AUTHENTICATION", ""},
    {Approved, "APPROVED", ""},
    {Discarded, "DISCARDED", ""},
    {Denied, "DENIED", ""},
    {Revoked, "REVOKED", ""},
    {Archived, "ARCHIVED", ""},
    {RequiresOfflineReview, "REQUIRES_OFFLINE_REVIEW", ""},
    {PartiallyApproved, "PARTIALLY_APPROVED", ""},
  )

  # The **RegistrationVersionStatusHistory** object contains the time stamps
  # for when the reservations status changes.
  class RegistrationVersionStatusHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time when the registration was in the draft state, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member draft_timestamp : ::Time, "DraftTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The time when the registration was in the submitted state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member submitted_timestamp : ::Time, "SubmittedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the AWS reviewing state, in
    # [UNIX epoch time](https://www.epochconverter.com/) format.
    member aws_reviewing_timestamp : ::Time, "AwsReviewingTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the reviewing state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member reviewing_timestamp : ::Time, "ReviewingTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the requires authentication
    # state, in [UNIX epoch time](https://www.epochconverter.com/) format.
    member requires_authentication_timestamp : ::Time, "RequiresAuthenticationTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the approved state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member approved_timestamp : ::Time, "ApprovedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the discarded state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member discarded_timestamp : ::Time, "DiscardedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the denied state, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member denied_timestamp : ::Time, "DeniedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the revoked state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member revoked_timestamp : ::Time, "RevokedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    # The time when the registration was in the archived state, in [UNIX
    # epoch time](https://www.epochconverter.com/) format.
    member archived_timestamp : ::Time, "ArchivedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ReleasePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The PhoneNumberId or PhoneNumberArn of the phone number to release.
    # You can use DescribePhoneNumbers to get the values for PhoneNumberId
    # and PhoneNumberArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member phone_number_id : ::String, "PhoneNumberId", required: true

    define_shape_methods
  end

  class ReleasePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The PhoneNumberArn of the phone number that was released.
    member phone_number_arn : ::String, "PhoneNumberArn"

    # The PhoneNumberId of the phone number that was released.
    member phone_number_id : ::String, "PhoneNumberId"

    # The phone number that was released.
    member phone_number : ::String, "PhoneNumber"

    # The current status of the request.
    member status : (AWS::PinpointSMSVoiceV2::NumberStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NumberStatus

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The message type that was associated with the phone number.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # Specifies if the number could be used for text messages, voice, or
    # both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability)

    # The type of number that was released.
    member number_type : (AWS::PinpointSMSVoiceV2::NumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::NumberType

    # The monthly price of the phone number, in US dollars.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice"

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The Amazon Resource Name (ARN) of the TwoWayChannel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList that was associated with the phone number.
    member opt_out_list_name : ::String, "OptOutListName"

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    # The time when the phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class ReleaseSenderIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sender ID to release.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    define_shape_methods
  end

  class ReleaseSenderIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the SenderId.
    member sender_id_arn : ::String, "SenderIdArn", required: true

    # **Required.**
    # The sender ID that was released.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_types : ::Array((AWS::PinpointSMSVoiceV2::MessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::MessageType), required: true

    # **Required.**
    # The monthly price, in US dollars, to lease the sender ID.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice", required: true

    # **Required.**
    # True if the sender ID is registered.
    member registered : ::Bool, "Registered", default: false, required: true

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    define_shape_methods
  end

  class RequestPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are `TRANSACTIONAL` for messages
    # that are critical or time-sensitive and `PROMOTIONAL` for messages
    # that aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType, required: true

    # **Required.**
    # Indicates if the phone number will be used for text messages, voice
    # messages, or both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The type of phone number to request.
    #
    # When you request a `SIMULATOR` phone number, you must set
    # **MessageType** as `TRANSACTIONAL`.
    member number_type : (AWS::PinpointSMSVoiceV2::RequestableNumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::RequestableNumberType, required: true

    # The name of the OptOutList to associate with the phone number. You can
    # use the OptOutListName or OptOutListArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName"

    # The pool to associated with the phone number. You can use the PoolId
    # or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId"

    # Use this field to attach your phone number for an external
    # registration process.
    member registration_id : ::String, "RegistrationId"

    # An optional selection preference used to request a specific phone
    # number, such as a number that starts with, ends with, or contains a
    # particular digit pattern. You can specify at most one preference.
    # Number preferences apply only to `TEN_DLC` requests in the `US`.
    member number_preference : ::Array(AWS::PinpointSMSVoiceV2::NumberPreferenceItem), "NumberPreference"

    # By default this is set to false. When set to true the international
    # sending of phone number is Enabled.
    member international_sending_enabled : ::Bool, "InternationalSendingEnabled"

    # By default this is set to false. When set to true the phone number
    # can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # An array of tags (key and value pairs) to associate with the requested
    # phone number.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RequestPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the requested phone number.
    member phone_number_arn : ::String, "PhoneNumberArn"

    # The unique identifier of the new phone number.
    member phone_number_id : ::String, "PhoneNumberId"

    # The new phone number that was requested.
    member phone_number : ::String, "PhoneNumber"

    # The current status of the request.
    member status : (AWS::PinpointSMSVoiceV2::NumberStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NumberStatus

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # Indicates if the phone number will be used for text messages, voice
    # messages or both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability)

    # The type of number that was released.
    member number_type : (AWS::PinpointSMSVoiceV2::RequestableNumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::RequestableNumberType

    # The monthly price, in US dollars, to lease the phone number.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice"

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The ARN used to identify the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList that is associated with the requested phone
    # number.
    member opt_out_list_name : ::String, "OptOutListName"

    # By default this is set to false. When set to true the international
    # sending of phone number is Enabled.
    member international_sending_enabled : ::Bool, "InternationalSendingEnabled", default: false

    # By default this is set to false. When set to true the phone number
    # can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false

    # The unique identifier of the pool associated with the phone number
    member pool_id : ::String, "PoolId"

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    # An array of key and value pair tags that are associated with the phone
    # number.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # The time when the phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class RequestSenderIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sender ID string to request. The sender ID can be 1-11
    # alphanumeric characters including letters (A-Z, a-z), numbers (0-9),
    # or hyphens (-). The sender ID must contain at least one letter and
    # cannot start or end with a hyphen.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_types : ::Array((AWS::PinpointSMSVoiceV2::MessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::MessageType)

    # By default this is set to false. When set to true the sender ID can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # An array of tags (key and value pairs) to associate with the sender
    # ID.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request. If you don't specify a client token, a
    # randomly generated token is used for the request to ensure
    # idempotency.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class RequestSenderIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the SenderId.
    member sender_id_arn : ::String, "SenderIdArn", required: true

    # **Required.**
    # The sender ID that was requested.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_types : ::Array((AWS::PinpointSMSVoiceV2::MessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::MessageType), required: true

    # **Required.**
    # The monthly price, in US dollars, to lease the sender ID.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice", required: true

    # **Required.**
    # By default this is set to false. When set to true the sender ID can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # True if the sender ID is registered.
    member registered : ::Bool, "Registered", default: false, required: true

    # An array of tags (key and value pairs) to associate with the sender
    # ID.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::RequestableNumberType, RequestableNumberType,
    {LongCode, "LONG_CODE", ""},
    {TollFree, "TOLL_FREE", ""},
    {TenDlc, "TEN_DLC", ""},
    {Simulator, "SIMULATOR", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The type of resource that caused the exception.
    member resource_type : (AWS::PinpointSMSVoiceV2::ResourceType | ::String), "ResourceType", converter: AWS::PinpointSMSVoiceV2::Converters::ResourceType

    # The unique identifier of the resource.
    member resource_id : ::String, "ResourceId"

    define_shape_methods
  end

  # A requested resource couldn't be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The type of resource.
  #
  # - `phone-number`: A phone number resource.
  # - `sender-id`: A sender ID resource.
  # - `rcs-agent`: An RCS agent resource.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ResourceType, ResourceType,
    {Account, "account", ""},
    {PhoneNumber, "phone-number", ""},
    {SenderId, "sender-id", ""},
    {Pool, "pool", ""},
    {ConfigurationSet, "configuration-set", ""},
    {OptOutList, "opt-out-list", ""},
    {EventDestination, "event-destination", ""},
    {Keyword, "keyword", ""},
    {OptedOutNumber, "opted-out-number", ""},
    {Registration, "registration", ""},
    {RegistrationAttachment, "registration-attachment", ""},
    {VerifiedDestinationNumber, "verified-destination-number", ""},
    {ProtectConfiguration, "protect-configuration", ""},
    {NotifyConfiguration, "notify-configuration", ""},
    {NotifyTemplate, "notify-template", ""},
    {MessageTemplate, "message-template", ""},
    {Policy, "policy", ""},
    {Message, "message", ""},
    {RcsAgent, "rcs-agent", ""},
  )

  # The type of phone number to search for with ListAvailablePhoneNumbers.
  # Currently only TEN_DLC is supported; additional number types (for
  # example TOLL_FREE) will be added in future phases. Modeled as a
  # dedicated enum rather than RequestableNumberType so this operation
  # advertises only the values it actually supports. New values may be added
  # over time (backward compatible).
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::SearchableNumberType, SearchableNumberType,
    {TenDlc, "TEN_DLC", ""},
  )

  # A description of each select option.
  class SelectOptionDescription
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The value of the option.
    member option : ::String, "Option", required: true

    # The title of the select option.
    member title : ::String, "Title"

    # A description of the option meaning.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Validation rules for a select field.
  class SelectValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum number of choices for the select.
    member min_choices : ::Int32, "MinChoices", required: true

    # **Required.**
    # The maximum number of choices for the select.
    member max_choices : ::Int32, "MaxChoices", required: true

    # **Required.**
    # An array of strings for the possible selection options.
    member options : ::Array(::String), "Options", required: true

    define_shape_methods
  end

  class SendDestinationNumberVerificationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # Choose to send the verification code as an SMS or voice message.
    member verification_channel : (AWS::PinpointSMSVoiceV2::VerificationChannel | ::String), "VerificationChannel", converter: AWS::PinpointSMSVoiceV2::Converters::VerificationChannel, required: true

    # Choose the language to use for the message.
    member language_code : (AWS::PinpointSMSVoiceV2::LanguageCode | ::String), "LanguageCode", converter: AWS::PinpointSMSVoiceV2::Converters::LanguageCode

    # The origination identity of the message. This can be either the
    # PhoneNumber, PhoneNumberId, PhoneNumberArn, SenderId, SenderIdArn,
    # PoolId, or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # This field is used for any country-specific registration requirements.
    # Currently, this setting is only used when you send messages to
    # recipients in India using a sender ID. For more information see
    # [Special requirements for sending SMS messages to recipients in
    # India](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-sms-senderid-india.html).
    member destination_country_parameters : ::Hash((AWS::PinpointSMSVoiceV2::DestinationCountryParameterKey | ::String), ::String), "DestinationCountryParameters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PinpointSMSVoiceV2::DestinationCountryParameterKey, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  class SendDestinationNumberVerificationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the message.
    member message_id : ::String, "MessageId", required: true

    define_shape_methods
  end

  class SendMediaMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The origination identity of the message. This can be either the
    # PhoneNumber, PhoneNumberId, PhoneNumberArn, SenderId, SenderIdArn,
    # PoolId, or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The text body of the message.
    member message_body : ::String, "MessageBody"

    # An array of URLs to each media file to send.
    #
    # The media files have to be stored in an S3 bucket. Supported media
    # file formats are listed in [MMS file types, size and character
    # limits](https://docs.aws.amazon.com/sms-voice/latest/userguide/mms-limitations-character.html).
    # For more information on creating an S3 bucket and managing objects,
    # see [Creating a
    # bucket](https://docs.aws.amazon.com/AmazonS3/latest/userguide/create-bucket-overview.html),
    # [Uploading
    # objects](https://docs.aws.amazon.com/AmazonS3/latest/userguide/upload-objects.html)
    # in the *Amazon S3 User Guide*, and [Setting up an Amazon S3 bucket for
    # MMS
    # files](https://docs.aws.amazon.com/sms-voice/latest/userguide/send-mms-message.html#send-mms-message-bucket)
    # in the *Amazon Web Services End User Messaging SMS User Guide*.
    member media_urls : ::Array(::String), "MediaUrls"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The maximum amount that you want to spend, in US dollars, per each MMS
    # message.
    member max_price : ::String, "MaxPrice"

    # How long the media message is valid for. By default this is 72 hours.
    member time_to_live : ::Int32, "TimeToLive"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient.
    member dry_run : ::Bool, "DryRun"

    # The unique identifier of the protect configuration to use.
    member protect_configuration_id : ::String, "ProtectConfigurationId"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendMediaMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  class SendNotifyTextMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the notify configuration to use for sending
    # the message. This can be either the NotifyConfigurationId or
    # NotifyConfigurationArn.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # The unique identifier of the template to use for the message.
    member template_id : ::String, "TemplateId"

    # **Required.**
    # A map of template variable names and their values. All variable values
    # are passed as strings regardless of the declared variable type. For
    # example, pass `INTEGER` values as `"42"` and `BOOLEAN` values as
    # `"true"` or `"false"`.
    member template_variables : ::Hash(::String, ::String), "TemplateVariables", required: true

    # How long the text message is valid for, in seconds. By default this is
    # 72 hours.
    member time_to_live : ::Int32, "TimeToLive"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient.
    member dry_run : ::Bool, "DryRun"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendNotifyTextMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    # The unique identifier of the template used for the message.
    member template_id : ::String, "TemplateId"

    # The message body after template variable substitution has been
    # applied.
    member resolved_message_body : ::String, "ResolvedMessageBody"

    define_shape_methods
  end

  class SendNotifyVoiceMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the notify configuration to use for sending
    # the message. This can be either the NotifyConfigurationId or
    # NotifyConfigurationArn.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # The unique identifier of the template to use for the message.
    member template_id : ::String, "TemplateId"

    # **Required.**
    # A map of template variable names and their values. All variable values
    # are passed as strings regardless of the declared variable type. For
    # example, pass `INTEGER` values as `"42"` and `BOOLEAN` values as
    # `"true"` or `"false"`.
    member template_variables : ::Hash(::String, ::String), "TemplateVariables", required: true

    # The voice ID to use for the voice message.
    member voice_id : (AWS::PinpointSMSVoiceV2::VoiceId | ::String), "VoiceId", converter: AWS::PinpointSMSVoiceV2::Converters::VoiceId

    # How long the voice message is valid for, in seconds. By default this
    # is 72 hours.
    member time_to_live : ::Int32, "TimeToLive"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient.
    member dry_run : ::Bool, "DryRun"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendNotifyVoiceMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    # The unique identifier of the template used for the message.
    member template_id : ::String, "TemplateId"

    # The message body after template variable substitution has been
    # applied.
    member resolved_message_body : ::String, "ResolvedMessageBody"

    define_shape_methods
  end

  class SendRcsMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The origination identity of the message. This can be either the
    # RcsAgentId, RcsAgentArn, PoolId, or PoolArn.
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The content of the RCS message. Contains the message content (text,
    # file, rich card, or carousel) and optional message-level suggested
    # actions.
    member rcs_message_content : AWS::PinpointSMSVoiceV2::RcsMessageContent, "RcsMessageContent"

    # The duration in seconds that the RCS message is valid for delivery. If
    # the message cannot be delivered within this duration, it is considered
    # expired. Valid values are 1 to 172800 (48 hours). If a
    # FallbackConfiguration is provided, the fallback is triggered when the
    # duration expires without delivery confirmation.
    member time_to_live : ::Int32, "TimeToLive"

    # The traffic type of the RCS message. Valid values are AUTHENTICATION,
    # TRANSACTION, PROMOTION, SERVICE_REQUEST, and ACKNOWLEDGEMENT. This
    # field is reserved for future use.
    member message_traffic_type : ::String, "MessageTrafficType"

    # Configuration for SMS or MMS fallback when RCS delivery fails. If
    # provided, the service sends a fallback message via the specified
    # channel when the RCS message fails or the TimeToLive expires.
    member fallback_configuration : AWS::PinpointSMSVoiceV2::RcsFallbackConfiguration, "FallbackConfiguration"

    # The unique identifier of the protect configuration to use.
    member protect_configuration_id : ::String, "ProtectConfigurationId"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The maximum amount that you want to spend, in US dollars, per each RCS
    # message.
    member max_price : ::String, "MaxPrice"

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient.
    member dry_run : ::Bool, "DryRun"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendRcsMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  class SendTextMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # The origination identity of the message. This can be either the
    # PhoneNumber, PhoneNumberId, PhoneNumberArn, RcsAgentId, RcsAgentArn,
    # SenderId, SenderIdArn, PoolId, or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity"

    # The body of the text message.
    member message_body : ::String, "MessageBody"

    # The type of message. Valid values are for messages that are critical
    # or time-sensitive and PROMOTIONAL for messages that aren't critical or
    # time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # When you register a short code in the US, you must specify a program
    # name. If you don’t have a US short code, omit this attribute.
    member keyword : ::String, "Keyword"

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The maximum amount that you want to spend, in US dollars, per each
    # text message. If the calculated amount to send the text message is
    # greater than `MaxPrice`, the message is not sent and an error is
    # returned.
    member max_price : ::String, "MaxPrice"

    # How long the text message is valid for, in seconds. By default this is
    # 72 hours. If the messages isn't handed off before the TTL expires we
    # stop attempting to hand off the message and return `TTL_EXPIRED`
    # event.
    member time_to_live : ::Int32, "TimeToLive"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # This field is used for any country-specific registration requirements.
    # Currently, this setting is only used when you send messages to
    # recipients in India using a sender ID. For more information see
    # [Special requirements for sending SMS messages to recipients in
    # India](https://docs.aws.amazon.com/pinpoint/latest/userguide/channels-sms-senderid-india.html).
    #
    # - `IN_ENTITY_ID` The entity ID or Principal Entity (PE) ID that you
    #   received after completing the sender ID registration process.
    # - `IN_TEMPLATE_ID` The template ID that you received after completing
    #   the sender ID registration process. Make sure that the Template ID
    #   that you specify matches your message template exactly. If your
    #   message doesn't match the template that you provided during the
    #   registration process, the mobile carriers might reject your message.
    member destination_country_parameters : ::Hash((AWS::PinpointSMSVoiceV2::DestinationCountryParameterKey | ::String), ::String), "DestinationCountryParameters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::PinpointSMSVoiceV2::DestinationCountryParameterKey, AWS::JSON::IdentityConverter(::String))

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient. You are not charged for using `DryRun`.
    #
    # The Message Parts per Second (MPS) limit when using `DryRun` is five.
    # If your origination identity has a lower MPS limit then the lower MPS
    # limit is used. For more information about MPS limits, see [Message
    # Parts per Second (MPS)
    # limits](https://docs.aws.amazon.com/sms-voice/latest/userguide/sms-limitations-mps.html)
    # in the *End User Messaging SMS User Guide*..
    member dry_run : ::Bool, "DryRun"

    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendTextMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  class SendVoiceMessageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The destination phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The origination identity to use for the voice call. This can be the
    # PhoneNumber, PhoneNumberId, PhoneNumberArn, PoolId, or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member origination_identity : ::String, "OriginationIdentity", required: true

    # The text to convert to a voice message.
    member message_body : ::String, "MessageBody"

    # Specifies if the MessageBody field contains text or [speech synthesis
    # markup language
    # (SSML)](https://docs.aws.amazon.com/polly/latest/dg/what-is.html).
    #
    # - TEXT: This is the default value. When used the maximum character
    #   limit is 3000.
    # - SSML: When used the maximum character limit is 6000 including SSML
    #   tagging.
    member message_body_text_type : (AWS::PinpointSMSVoiceV2::VoiceMessageBodyTextType | ::String), "MessageBodyTextType", converter: AWS::PinpointSMSVoiceV2::Converters::VoiceMessageBodyTextType

    # The voice for the [Amazon
    # Polly](https://docs.aws.amazon.com/polly/latest/dg/what-is.html)
    # service to use. By default this is set to "MATTHEW".
    member voice_id : (AWS::PinpointSMSVoiceV2::VoiceId | ::String), "VoiceId", converter: AWS::PinpointSMSVoiceV2::Converters::VoiceId

    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The maximum amount to spend per voice message, in US dollars.
    member max_price_per_minute : ::String, "MaxPricePerMinute"

    # How long the voice message is valid for. By default this is 72 hours.
    member time_to_live : ::Int32, "TimeToLive"

    # You can specify custom data in this field. If you do, that data is
    # logged to the event destination.
    member context : ::Hash(::String, ::String), "Context"

    # When set to true, the message is checked and validated, but isn't sent
    # to the end recipient.
    member dry_run : ::Bool, "DryRun"

    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId"

    # Set to true to enable message feedback for the message. When a user
    # receives the message you need to update the message status using
    # PutMessageFeedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SendVoiceMessageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the message.
    member message_id : ::String, "MessageId"

    define_shape_methods
  end

  # The alphanumeric sender ID in a specific country that you want to
  # describe. For more information on sender IDs see [Requesting sender
  # IDs](https://docs.aws.amazon.com/sms-voice/latest/userguide/sender-id-request.html)
  # in the *End User Messaging SMS User Guide*.
  class SenderIdAndCountry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the sender.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    define_shape_methods
  end

  # The information for a sender ID that meets a specified criteria.
  class SenderIdFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::SenderIdFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::SenderIdFilterName, required: true

    # **Required.**
    # An array of values to filter for.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::SenderIdFilterName, SenderIdFilterName,
    {SenderId, "sender-id", ""},
    {IsoCountryCode, "iso-country-code", ""},
    {MessageType, "message-type", ""},
    {DeletionProtectionEnabled, "deletion-protection-enabled", ""},
    {Registered, "registered", ""},
  )

  # The information for all SenderIds in an Amazon Web Services account.
  class SenderIdInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the SenderId.
    member sender_id_arn : ::String, "SenderIdArn", required: true

    # **Required.**
    # The alphanumeric sender ID in a specific country that you'd like to
    # describe.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_types : ::Array((AWS::PinpointSMSVoiceV2::MessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::MessageType), required: true

    # **Required.**
    # The monthly leasing price, in US dollars.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice", required: true

    # **Required.**
    # By default this is set to false. When set to true the sender ID can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # True if the sender ID is registered.
    member registered : ::Bool, "Registered", default: false, required: true

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    # The messaging limits that apply to the sender ID, including the
    # per-capability send rates.
    member messaging_limits : AWS::PinpointSMSVoiceV2::MessagingLimits, "MessagingLimits"

    # The pricing model.
    member pricing_tier : ::String, "PricingTier"

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::PinpointSMSVoiceV2::ServiceQuotaExceededExceptionReason | ::String), "Reason", converter: AWS::PinpointSMSVoiceV2::Converters::ServiceQuotaExceededExceptionReason

    define_shape_methods
  end

  # The request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ServiceQuotaExceededExceptionReason, ServiceQuotaExceededExceptionReason,
    {AssociationsPerRegistration, "ASSOCIATIONS_PER_REGISTRATION", ""},
    {ConfigurationSetsPerAccount, "CONFIGURATION_SETS_PER_ACCOUNT", ""},
    {DailyDestinationCallLimit, "DAILY_DESTINATION_CALL_LIMIT", ""},
    {DailyNotifyTierMessageLimit, "DAILY_NOTIFY_TIER_MESSAGE_LIMIT", ""},
    {EventDestinationsPerConfigurationSet, "EVENT_DESTINATIONS_PER_CONFIGURATION_SET", ""},
    {KeywordsPerPhoneNumber, "KEYWORDS_PER_PHONE_NUMBER", ""},
    {KeywordsPerPool, "KEYWORDS_PER_POOL", ""},
    {MonthlySpendLimitReachedForMedia, "MONTHLY_SPEND_LIMIT_REACHED_FOR_MEDIA", ""},
    {MonthlySpendLimitReachedForNotify, "MONTHLY_SPEND_LIMIT_REACHED_FOR_NOTIFY", ""},
    {MonthlySpendLimitReachedForRcs, "MONTHLY_SPEND_LIMIT_REACHED_FOR_RCS", ""},
    {MonthlySpendLimitReachedForText, "MONTHLY_SPEND_LIMIT_REACHED_FOR_TEXT", ""},
    {MonthlySpendLimitReachedForVoice, "MONTHLY_SPEND_LIMIT_REACHED_FOR_VOICE", ""},
    {NotifyConfigurationsPerAccount, "NOTIFY_CONFIGURATIONS_PER_ACCOUNT", ""},
    {OptOutListsPerAccount, "OPT_OUT_LISTS_PER_ACCOUNT", ""},
    {OriginationIdentitiesPerPool, "ORIGINATION_IDENTITIES_PER_POOL", ""},
    {PhoneNumbersPerAccount, "PHONE_NUMBERS_PER_ACCOUNT", ""},
    {PhoneNumbersPerRegistration, "PHONE_NUMBERS_PER_REGISTRATION", ""},
    {PoolsPerAccount, "POOLS_PER_ACCOUNT", ""},
    {RcsAgentsPerAccount, "RCS_AGENTS_PER_ACCOUNT", ""},
    {RegistrationAttachmentsCreatedPerDay, "REGISTRATION_ATTACHMENTS_CREATED_PER_DAY", ""},
    {RegistrationAttachmentsPerAccount, "REGISTRATION_ATTACHMENTS_PER_ACCOUNT", ""},
    {RegistrationVersionsCreatedPerDay, "REGISTRATION_VERSIONS_CREATED_PER_DAY", ""},
    {RegistrationsPerAccount, "REGISTRATIONS_PER_ACCOUNT", ""},
    {SenderIdsPerAccount, "SENDER_IDS_PER_ACCOUNT", ""},
    {TagsPerResource, "TAGS_PER_RESOURCE", ""},
    {VerifiedDestinationNumbersPerAccount, "VERIFIED_DESTINATION_NUMBERS_PER_ACCOUNT", ""},
    {VerificationAttemptsPerDay, "VERIFICATION_ATTEMPTS_PER_DAY", ""},
    {ProtectConfigurationsPerAccount, "PROTECT_CONFIGURATIONS_PER_ACCOUNT", ""},
  )

  class SetAccountDefaultProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    define_shape_methods
  end

  class SetAccountDefaultProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the account default protect
    # configuration.
    member default_protect_configuration_arn : ::String, "DefaultProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier of the account default protect configuration.
    member default_protect_configuration_id : ::String, "DefaultProtectConfigurationId", required: true

    define_shape_methods
  end

  class SetDefaultMessageFeedbackEnabledRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the configuration set to use. This can be either the
    # ConfigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # Set to true to enable message feedback.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled", required: true

    define_shape_methods
  end

  class SetDefaultMessageFeedbackEnabledResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The arn of the configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # True if message feedback is enabled.
    member message_feedback_enabled : ::Bool, "MessageFeedbackEnabled"

    define_shape_methods
  end

  class SetDefaultMessageTypeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration set to update with a new default message type. This
    # field can be the ConsigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType, required: true

    define_shape_methods
  end

  class SetDefaultMessageTypeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set that was updated.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The new default message type of the configuration set.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    define_shape_methods
  end

  class SetDefaultSenderIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration set to updated with a new default SenderId. This
    # field can be the ConsigurationSetName or ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The current sender ID for the configuration set. When sending a text
    # message to a destination country which supports SenderIds, the default
    # sender ID on the configuration set specified on SendTextMessage will
    # be used if no dedicated origination phone numbers or registered
    # SenderIds are available in your account, instead of a generic sender
    # ID, such as 'NOTICE'.
    member sender_id : ::String, "SenderId", required: true

    define_shape_methods
  end

  class SetDefaultSenderIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated configuration set.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set that was updated.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # The default sender ID to set for the ConfigurationSet.
    member sender_id : ::String, "SenderId"

    define_shape_methods
  end

  class SetMediaMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new monthly limit to enforce on text messages.
    member monthly_limit : ::Int64, "MonthlyLimit", required: true

    define_shape_methods
  end

  class SetMediaMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit to enforce on sending text messages.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class SetNotifyMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new monthly limit to enforce on notify messages.
    member monthly_limit : ::Int64, "MonthlyLimit", required: true

    define_shape_methods
  end

  class SetNotifyMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit, in US dollars.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class SetRcsMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new monthly limit to enforce on RCS message spending.
    member monthly_limit : ::Int64, "MonthlyLimit", required: true

    define_shape_methods
  end

  class SetRcsMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit to enforce on RCS message spending.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class SetTextMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new monthly limit to enforce on text messages.
    member monthly_limit : ::Int64, "MonthlyLimit", required: true

    define_shape_methods
  end

  class SetTextMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit to enforce on sending text messages.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  class SetVoiceMessageSpendLimitOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The new monthly limit to enforce on voice messages.
    member monthly_limit : ::Int64, "MonthlyLimit", required: true

    define_shape_methods
  end

  class SetVoiceMessageSpendLimitOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The current monthly limit to enforce on sending voice messages.
    member monthly_limit : ::Int64, "MonthlyLimit"

    define_shape_methods
  end

  # An object that defines an Amazon SNS destination for events. You can use
  # Amazon SNS to send notification when certain events occur.
  class SnsDestination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the Amazon SNS topic that you want
    # to publish events to.
    member topic_arn : ::String, "TopicArn", required: true

    define_shape_methods
  end

  # Describes the current monthly spend limits for sending voice and text
  # messages. For more information on increasing your monthly spend limit,
  # see [Requesting a spending quota
  # increase](https://docs.aws.amazon.com/sms-voice/latest/userguide/awssupport-spend-threshold.html)
  # in the *End User Messaging SMS User Guide*.
  class SpendLimit
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name for the SpendLimit.
    member name : (AWS::PinpointSMSVoiceV2::SpendLimitName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::SpendLimitName, required: true

    # **Required.**
    # The maximum amount of money, in US dollars, that you want to be able
    # to spend sending messages each month. This value has to be less than
    # or equal to the amount in `MaxLimit`. To use this custom limit,
    # `Overridden` must be set to true.
    member enforced_limit : ::Int64, "EnforcedLimit", default: 0_i64, required: true

    # **Required.**
    # The maximum amount of money that you are able to spend to send
    # messages each month, in US dollars.
    member max_limit : ::Int64, "MaxLimit", default: 0_i64, required: true

    # **Required.**
    # When set to `True`, the value that has been specified in the
    # `EnforcedLimit` is used to determine the maximum amount in US dollars
    # that can be spent to send messages each month, in US dollars.
    member overridden : ::Bool, "Overridden", default: false, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::SpendLimitName, SpendLimitName,
    {TextMessageMonthlySpendLimit, "TEXT_MESSAGE_MONTHLY_SPEND_LIMIT", ""},
    {VoiceMessageMonthlySpendLimit, "VOICE_MESSAGE_MONTHLY_SPEND_LIMIT", ""},
    {MediaMessageMonthlySpendLimit, "MEDIA_MESSAGE_MONTHLY_SPEND_LIMIT", ""},
    {NotifyMessageMonthlySpendLimit, "NOTIFY_MESSAGE_MONTHLY_SPEND_LIMIT", ""},
    {RcsMessageMonthlySpendLimit, "RCS_MESSAGE_MONTHLY_SPEND_LIMIT", ""},
  )

  class SubmitRegistrationVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # Set to true to request AWS review of the registration. When enabled,
    # AWS will perform additional validation and review of the registration
    # submission before processing.
    member aws_review : ::Bool, "AwsReview"

    define_shape_methods
  end

  class SubmitRegistrationVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the registration.
    member registration_arn : ::String, "RegistrationArn", required: true

    # **Required.**
    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId", required: true

    # **Required.**
    # The version number of the registration.
    member version_number : ::Int64, "VersionNumber", required: true

    # **Required.**
    # The status of the registration version.
    #
    # - `APPROVED`: Your registration has been approved.
    # - `ARCHIVED`: Your previously approved registration version moves into
    #   this status when a more recently submitted version is approved.
    # - `DENIED`: You must fix your registration and resubmit it.
    # - `DISCARDED`: You've abandon this version of their registration to
    #   start over with a new version.
    # - `DRAFT`: The initial status of a registration version after it’s
    #   created.
    # - `REQUIRES_AUTHENTICATION`: You need to complete email
    #   authentication.
    # - `REVIEWING`: Your registration has been accepted and is being
    #   reviewed.
    # - `REVOKED`: Your previously approved registration has been revoked.
    # - `SUBMITTED`: Your registration has been submitted.
    member registration_version_status : (AWS::PinpointSMSVoiceV2::RegistrationVersionStatus | ::String), "RegistrationVersionStatus", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationVersionStatus, required: true

    # **Required.**
    # The **RegistrationVersionStatusHistory** object contains the time
    # stamps for when the reservations status changes.
    member registration_version_status_history : AWS::PinpointSMSVoiceV2::RegistrationVersionStatusHistory, "RegistrationVersionStatusHistory", required: true

    # **Required.**
    # Indicates whether AWS review was requested for this registration
    # submission.
    member aws_review : ::Bool, "AwsReview", default: false, required: true

    define_shape_methods
  end

  # The processing rules for when a registration can be associated with an
  # origination identity and disassociated from an origination identity.
  class SupportedAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines the behavior of when an origination identity and registration
    # can be associated with each other.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # The association behavior.
    #
    # - `ASSOCIATE_BEFORE_SUBMIT` The origination identity has to be
    #   supplied when creating a registration.
    # - `ASSOCIATE_ON_APPROVAL` This applies to all sender ID registrations.
    #   The sender ID will be automatically provisioned once the
    #   registration is approved.
    # - `ASSOCIATE_AFTER_COMPLETE` This applies to phone number
    #   registrations when you must complete a registration first, then
    #   associate one or more phone numbers later. For example 10DLC
    #   campaigns and long codes.
    member association_behavior : (AWS::PinpointSMSVoiceV2::RegistrationAssociationBehavior | ::String), "AssociationBehavior", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationAssociationBehavior, required: true

    # **Required.**
    # The disassociation behavior.
    #
    # - `DISASSOCIATE_ALL_CLOSES_REGISTRATION` All origination identities
    #   must be disassociated from the registration before the registration
    #   can be closed.
    # - `DISASSOCIATE_ALL_ALLOWS_DELETE_REGISTRATION` All origination
    #   identities must be disassociated from the registration before the
    #   registration can be deleted.
    # - `DELETE_REGISTRATION_DISASSOCIATES` The registration can be deleted
    #   and all origination identities will be disasscoiated.
    member disassociation_behavior : (AWS::PinpointSMSVoiceV2::RegistrationDisassociationBehavior | ::String), "DisassociationBehavior", converter: AWS::PinpointSMSVoiceV2::Converters::RegistrationDisassociationBehavior, required: true

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    define_shape_methods
  end

  # The list of tags to be added to the specified topic.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key identifier, or name, of the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The string value associated with the key of the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of key and value pair tags that are associated with the
    # resource.
    member tags : ::Array(AWS::PinpointSMSVoiceV2::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains metadata about a template variable.
  class TemplateVariableMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of the variable.
    member type_ : (AWS::PinpointSMSVoiceV2::TemplateVariableType | ::String), "Type", converter: AWS::PinpointSMSVoiceV2::Converters::TemplateVariableType, required: true

    # **Required.**
    # Whether the variable is required.
    member required : ::Bool, "Required", default: false, required: true

    # A description of the variable.
    member description : ::String, "Description"

    # The maximum length for string variables.
    member max_length : ::Int32, "MaxLength"

    # The minimum value for numeric variables.
    member min_value : ::Int32, "MinValue"

    # The maximum value for numeric variables.
    member max_value : ::Int32, "MaxValue"

    # The default value for the variable.
    member default_value : ::String, "DefaultValue"

    # The regex pattern the variable value must match.
    member pattern : ::String, "Pattern"

    # A sample value for the variable.
    member sample : ::String, "Sample"

    # The source of the variable, either `CUSTOMER` or `SYSTEM`.
    member source : (AWS::PinpointSMSVoiceV2::TemplateVariableSource | ::String), "Source", converter: AWS::PinpointSMSVoiceV2::Converters::TemplateVariableSource

    define_shape_methods
  end

  # The source of a template variable value.
  #
  # - `CUSTOMER` - The variable value is provided by the customer.
  # - `SYSTEM` - The variable value is provided by the system.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::TemplateVariableSource, TemplateVariableSource,
    {Customer, "CUSTOMER", ""},
    {System, "SYSTEM", ""},
  )

  # The type of a template variable.
  #
  # - `STRING` - String variable type.
  # - `INTEGER` - Integer variable type.
  # - `BOOLEAN` - Boolean variable type.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::TemplateVariableType, TemplateVariableType,
    {String, "STRING", ""},
    {Integer, "INTEGER", ""},
    {Boolean, "BOOLEAN", ""},
  )

  # Contains details about the testing agent associated with an RCS agent.
  class TestingAgentInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The current status of the testing agent.
    member status : (AWS::PinpointSMSVoiceV2::TestingAgentStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::TestingAgentStatus, required: true

    # **Required.**
    # The unique identifier of the registration associated with the testing
    # agent.
    member registration_id : ::String, "RegistrationId", required: true

    # The unique identifier for the testing agent.
    member testing_agent_id : ::String, "TestingAgentId"

    define_shape_methods
  end

  # The current status of the testing agent.
  #
  # - `CREATED`: The testing agent has been created.
  # - `PENDING`: The testing agent is pending activation.
  # - `ACTIVE`: The testing agent is active and available for use.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::TestingAgentStatus, TestingAgentStatus,
    {Created, "CREATED", ""},
    {Pending, "PENDING", ""},
    {Active, "ACTIVE", ""},
  )

  # Validation rules for a text field.
  class TextValidation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The minimum number of characters for the text field.
    member min_length : ::Int32, "MinLength", required: true

    # **Required.**
    # The maximum number of characters for the text field.
    member max_length : ::Int32, "MaxLength", required: true

    # **Required.**
    # The regular expression used to validate the text field.
    member pattern : ::String, "Pattern", required: true

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # An error that occurred because too many requests were sent during a
  # certain amount of time.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # The tier upgrade status of a notify configuration.
  #
  # - `BASIC` - Currently at basic tier.
  # - `PENDING_UPGRADE` - Upgrade to advanced tier is pending.
  # - `ADVANCED` - Currently at advanced tier.
  # - `REJECTED` - Tier upgrade was rejected.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::TierUpgradeStatus, TierUpgradeStatus,
    {Basic, "BASIC", ""},
    {PendingUpgrade, "PENDING_UPGRADE", ""},
    {Advanced, "ADVANCED", ""},
    {Rejected, "REJECTED", ""},
  )

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # An array of tag key values to unassociate with the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateEventDestinationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The configuration set to update with the new event destination. Valid
    # values for this can be the ConfigurationSetName or
    # ConfigurationSetArn.
    member configuration_set_name : ::String, "ConfigurationSetName", required: true

    # **Required.**
    # The name to use for the event destination.
    member event_destination_name : ::String, "EventDestinationName", required: true

    # When set to true logging is enabled.
    member enabled : ::Bool, "Enabled"

    # An array of event types that determine which events to log.
    #
    # **Note:**
    #
    # The `TEXT_SENT` event type is not supported.
    member matching_event_types : ::Array((AWS::PinpointSMSVoiceV2::EventType | ::String)), "MatchingEventTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::EventType)

    # An object that contains information about an event destination that
    # sends data to CloudWatch Logs.
    member cloud_watch_logs_destination : AWS::PinpointSMSVoiceV2::CloudWatchLogsDestination, "CloudWatchLogsDestination"

    # An object that contains information about an event destination for
    # logging to Firehose.
    member kinesis_firehose_destination : AWS::PinpointSMSVoiceV2::KinesisFirehoseDestination, "KinesisFirehoseDestination"

    # An object that contains information about an event destination that
    # sends data to Amazon SNS.
    member sns_destination : AWS::PinpointSMSVoiceV2::SnsDestination, "SnsDestination"

    define_shape_methods
  end

  class UpdateEventDestinationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) for the ConfigurationSet that was
    # updated.
    member configuration_set_arn : ::String, "ConfigurationSetArn"

    # The name of the configuration set.
    member configuration_set_name : ::String, "ConfigurationSetName"

    # An EventDestination object containing the details of where events will
    # be logged.
    member event_destination : AWS::PinpointSMSVoiceV2::EventDestination, "EventDestination"

    define_shape_methods
  end

  class UpdateNotifyConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the notify configuration to update. The
    # NotifyConfigurationId can be found using the
    # DescribeNotifyConfigurations operation.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # The default template identifier to associate with the notify
    # configuration. If specified, this template is used when sending
    # messages without an explicit template identifier. Pass the special
    # value `UNSET_DEFAULT_TEMPLATE` to clear the current default template
    # from the notify configuration.
    member default_template_id : ::String, "DefaultTemplateId"

    # The pool identifier or Amazon Resource Name (ARN) to associate with
    # the notify configuration. Pass the special value
    # `UNSET_DEFAULT_POOL_FOR_NOTIFY` to clear the current default pool from
    # the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # An array of channels to enable for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability)

    # When set to true the notify configuration can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    define_shape_methods
  end

  class UpdateNotifyConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the notify configuration.
    member notify_configuration_arn : ::String, "NotifyConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the notify configuration.
    member notify_configuration_id : ::String, "NotifyConfigurationId", required: true

    # **Required.**
    # The display name associated with the notify configuration.
    member display_name : ::String, "DisplayName", required: true

    # **Required.**
    # The use case for the notify configuration.
    member use_case : (AWS::PinpointSMSVoiceV2::NotifyConfigurationUseCase | ::String), "UseCase", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationUseCase, required: true

    # **Required.**
    # An array of channels enabled for the notify configuration. Supported
    # values include `SMS` and `VOICE`.
    member enabled_channels : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "EnabledChannels", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability), required: true

    # **Required.**
    # The tier of the notify configuration.
    member tier : (AWS::PinpointSMSVoiceV2::NotifyConfigurationTier | ::String), "Tier", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationTier, required: true

    # **Required.**
    # The tier upgrade status of the notify configuration.
    member tier_upgrade_status : (AWS::PinpointSMSVoiceV2::TierUpgradeStatus | ::String), "TierUpgradeStatus", converter: AWS::PinpointSMSVoiceV2::Converters::TierUpgradeStatus, required: true

    # **Required.**
    # The current status of the notify configuration.
    member status : (AWS::PinpointSMSVoiceV2::NotifyConfigurationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NotifyConfigurationStatus, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # The time when the notify configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The default template identifier associated with the notify
    # configuration.
    member default_template_id : ::String, "DefaultTemplateId"

    # The identifier of the pool associated with the notify configuration.
    member pool_id : ::String, "PoolId"

    # An array of two-character ISO country codes, in ISO 3166-1 alpha-2
    # format, that are enabled for the notify configuration.
    member enabled_countries : ::Array(::String), "EnabledCountries"

    # The reason the notify configuration was rejected, if applicable.
    member rejection_reason : ::String, "RejectionReason"

    define_shape_methods
  end

  class UpdatePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the phone number. Valid values for this field
    # can be either the PhoneNumberId or PhoneNumberArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member phone_number_id : ::String, "PhoneNumberId", required: true

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled"

    # The OptOutList to add the phone number to. You can use either the opt
    # out list name or the opt out list ARN.
    member opt_out_list_name : ::String, "OptOutListName"

    # By default this is set to false. When set to true the international
    # sending of phone number is Enabled.
    member international_sending_enabled : ::Bool, "InternationalSendingEnabled"

    # By default this is set to false. When set to true the phone number
    # can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    define_shape_methods
  end

  class UpdatePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the updated phone number.
    member phone_number_arn : ::String, "PhoneNumberArn"

    # The unique identifier of the phone number.
    member phone_number_id : ::String, "PhoneNumberId"

    # The phone number that was updated.
    member phone_number : ::String, "PhoneNumber"

    # The current status of the request.
    member status : (AWS::PinpointSMSVoiceV2::NumberStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::NumberStatus

    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode"

    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # Specifies if the number could be used for text messages, voice or
    # both.
    member number_capabilities : ::Array((AWS::PinpointSMSVoiceV2::NumberCapability | ::String)), "NumberCapabilities", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::NumberCapability)

    # The type of number that was requested.
    member number_type : (AWS::PinpointSMSVoiceV2::NumberType | ::String), "NumberType", converter: AWS::PinpointSMSVoiceV2::Converters::NumberType

    # The monthly leasing price of the phone number, in US dollars.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice"

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # This is true if self managed opt-out are enabled.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList associated with the phone number.
    member opt_out_list_name : ::String, "OptOutListName"

    # When set to true the international sending of phone number is Enabled.
    member international_sending_enabled : ::Bool, "InternationalSendingEnabled", default: false

    # When set to true the phone number can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    # The time when the phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdatePoolRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the pool to update. Valid values are either
    # the PoolId or PoolArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member pool_id : ::String, "PoolId", required: true

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to false and an end
    # recipient sends a message that begins with HELP or STOP to one of your
    # dedicated numbers, End User Messaging SMS automatically replies with a
    # customizable message and adds the end recipient to the OptOutList.
    # When set to true you're responsible for responding to HELP and STOP
    # requests. You're also responsible for tracking and honoring opt-out
    # requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled"

    # The OptOutList to associate with the pool. Valid values are either
    # OptOutListName or OptOutListArn.
    #
    # **Important:**
    #
    # If you are using a shared End User Messaging SMS resource then you
    # must use the full Amazon Resource Name(ARN).
    member opt_out_list_name : ::String, "OptOutListName"

    # Indicates whether shared routes are enabled for the pool.
    member shared_routes_enabled : ::Bool, "SharedRoutesEnabled"

    # When set to true the pool can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    define_shape_methods
  end

  class UpdatePoolResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the pool.
    member pool_arn : ::String, "PoolArn"

    # The unique identifier of the pool.
    member pool_id : ::String, "PoolId"

    # The current status of the pool update request.
    member status : (AWS::PinpointSMSVoiceV2::PoolStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::PoolStatus

    # The type of message for the pool to use.
    member message_type : (AWS::PinpointSMSVoiceV2::MessageType | ::String), "MessageType", converter: AWS::PinpointSMSVoiceV2::Converters::MessageType

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # When set to false and an end recipient sends a message that begins
    # with HELP or STOP to one of your dedicated numbers, End User Messaging
    # SMS automatically replies with a customizable message and adds the end
    # recipient to the OptOutList. When set to true you're responsible for
    # responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false

    # The name of the OptOutList associated with the pool.
    member opt_out_list_name : ::String, "OptOutListName"

    # Indicates whether shared routes are enabled for the pool.
    member shared_routes_enabled : ::Bool, "SharedRoutesEnabled", default: false

    # When set to true the pool can't be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false

    # The time when the pool was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UpdateProtectConfigurationCountryRuleSetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The number capability to apply the CountryRuleSetUpdates updates to.
    member number_capability : (AWS::PinpointSMSVoiceV2::NumberCapability | ::String), "NumberCapability", converter: AWS::PinpointSMSVoiceV2::Converters::NumberCapability, required: true

    # **Required.**
    # A map of ProtectConfigurationCountryRuleSetInformation objects that
    # contain the details for the requested NumberCapability. The Key is the
    # two-letter ISO country code. For a list of supported ISO country
    # codes, see [Supported countries and regions (SMS
    # channel)](https://docs.aws.amazon.com/sms-voice/latest/userguide/phone-numbers-sms-by-country.html)
    # in the End User Messaging SMS User Guide.
    #
    # For example, to set the United States as allowed and Canada as
    # blocked, the `CountryRuleSetUpdates` would be formatted as:
    # `"CountryRuleSetUpdates": { "US" : { "ProtectStatus": "ALLOW" } "CA" :
    # { "ProtectStatus": "BLOCK" } }`
    member country_rule_set_updates : ::Hash(::String, AWS::PinpointSMSVoiceV2::ProtectConfigurationCountryRuleSetInformation), "CountryRuleSetUpdates", required: true

    define_shape_methods
  end

  class UpdateProtectConfigurationCountryRuleSetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The number capability that was updated
    member number_capability : (AWS::PinpointSMSVoiceV2::NumberCapability | ::String), "NumberCapability", converter: AWS::PinpointSMSVoiceV2::Converters::NumberCapability, required: true

    # **Required.**
    # An array of ProtectConfigurationCountryRuleSetInformation containing
    # the rules for the NumberCapability.
    member country_rule_set : ::Hash(::String, AWS::PinpointSMSVoiceV2::ProtectConfigurationCountryRuleSetInformation), "CountryRuleSet", required: true

    define_shape_methods
  end

  class UpdateProtectConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    define_shape_methods
  end

  class UpdateProtectConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the protect configuration.
    member protect_configuration_arn : ::String, "ProtectConfigurationArn", required: true

    # **Required.**
    # The unique identifier for the protect configuration.
    member protect_configuration_id : ::String, "ProtectConfigurationId", required: true

    # **Required.**
    # The time when the protect configuration was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # This is true if the protect configuration is set as your account
    # default protect configuration.
    member account_default : ::Bool, "AccountDefault", default: false, required: true

    # **Required.**
    # The status of deletion protection for the protect configuration. When
    # set to true deletion protection is enabled. By default this is set to
    # false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    define_shape_methods
  end

  class UpdateRcsAgentRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the RCS agent to update. You can use either
    # the RcsAgentId or RcsAgentArn.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # By default this is set to false. When set to true the RCS agent can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    # The OptOutList to associate with the RCS agent. Valid values are
    # either OptOutListName or OptOutListArn.
    member opt_out_list_name : ::String, "OptOutListName"

    # By default this is set to false. When set to true you're responsible
    # for responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled"

    # The name of the S3 bucket where inbound RCS media files are stored.
    # Two-way messaging must be enabled on the agent. To remove the media
    # configuration, pass the sentinel value `UNSET_RCS_MEDIA_CONFIGURATION`
    # for both this field and TwoWayMediaS3Role.
    member two_way_media_s3_bucket_name : ::String, "TwoWayMediaS3BucketName"

    # The key prefix used for inbound RCS media objects in the S3 bucket.
    member two_way_media_s3_key_prefix : ::String, "TwoWayMediaS3KeyPrefix"

    # The ARN of the IAM role used to write inbound RCS media files to the
    # S3 bucket. The role must have `s3:PutObject` permission on the bucket
    # and a trust policy allowing `sms-voice.amazonaws.com` to assume it. To
    # remove the media configuration, pass the sentinel value
    # `UNSET_RCS_MEDIA_CONFIGURATION` for both this field and
    # TwoWayMediaS3BucketName.
    member two_way_media_s3_role : ::String, "TwoWayMediaS3Role"

    # The list of RCS event types to enable for two-way messaging. Pass an
    # empty list to disable all event types. The special value `ALL` enables
    # all current and future event types and must be the sole element if
    # used.
    member two_way_rcs_events_enabled : ::Array(::String), "TwoWayRcsEventsEnabled"

    define_shape_methods
  end

  class UpdateRcsAgentResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated RCS agent.
    member rcs_agent_arn : ::String, "RcsAgentArn", required: true

    # **Required.**
    # The unique identifier for the RCS agent.
    member rcs_agent_id : ::String, "RcsAgentId", required: true

    # **Required.**
    # The current status of the RCS agent.
    member status : (AWS::PinpointSMSVoiceV2::RcsAgentStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::RcsAgentStatus, required: true

    # **Required.**
    # The time when the RCS agent was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # When set to true deletion protection is enabled. By default this is
    # set to false.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # By default this is set to false. When set to true you're responsible
    # for responding to HELP and STOP requests. You're also responsible for
    # tracking and honoring opt-out requests.
    member self_managed_opt_outs_enabled : ::Bool, "SelfManagedOptOutsEnabled", default: false, required: true

    # **Required.**
    # By default this is set to false. When set to true you can receive
    # incoming text messages from your end recipients.
    member two_way_enabled : ::Bool, "TwoWayEnabled", default: false, required: true

    # The name of the OptOutList associated with the RCS agent.
    member opt_out_list_name : ::String, "OptOutListName"

    # The Amazon Resource Name (ARN) of the two way channel.
    member two_way_channel_arn : ::String, "TwoWayChannelArn"

    # An optional IAM Role Arn for a service to assume, to be able to post
    # inbound SMS messages.
    member two_way_channel_role : ::String, "TwoWayChannelRole"

    # The name of the S3 bucket where inbound RCS media files are stored.
    member two_way_media_s3_bucket_name : ::String, "TwoWayMediaS3BucketName"

    # The key prefix used for inbound RCS media objects in the S3 bucket.
    member two_way_media_s3_key_prefix : ::String, "TwoWayMediaS3KeyPrefix"

    # The ARN of the IAM role used to write inbound RCS media files to the
    # S3 bucket.
    member two_way_media_s3_role : ::String, "TwoWayMediaS3Role"

    # The list of RCS event types enabled for two-way messaging on the
    # agent.
    member two_way_rcs_events_enabled : ::Array(::String), "TwoWayRcsEventsEnabled"

    define_shape_methods
  end

  class UpdateSenderIdRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sender ID to update.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # By default this is set to false. When set to true the sender ID can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled"

    define_shape_methods
  end

  class UpdateSenderIdResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) associated with the SenderId.
    member sender_id_arn : ::String, "SenderIdArn", required: true

    # **Required.**
    # The sender ID that was updated.
    member sender_id : ::String, "SenderId", required: true

    # **Required.**
    # The two-character code, in ISO 3166-1 alpha-2 format, for the country
    # or region.
    member iso_country_code : ::String, "IsoCountryCode", required: true

    # **Required.**
    # The type of message. Valid values are TRANSACTIONAL for messages that
    # are critical or time-sensitive and PROMOTIONAL for messages that
    # aren't critical or time-sensitive.
    member message_types : ::Array((AWS::PinpointSMSVoiceV2::MessageType | ::String)), "MessageTypes", converter: ::JSON::ArrayConverter(AWS::PinpointSMSVoiceV2::Converters::MessageType), required: true

    # **Required.**
    # The monthly price, in US dollars, to lease the sender ID.
    member monthly_leasing_price : ::String, "MonthlyLeasingPrice", required: true

    # **Required.**
    # By default this is set to false. When set to true the sender ID can't
    # be deleted.
    member deletion_protection_enabled : ::Bool, "DeletionProtectionEnabled", default: false, required: true

    # **Required.**
    # True if the sender ID is registered..
    member registered : ::Bool, "Registered", default: false, required: true

    # The unique identifier for the registration.
    member registration_id : ::String, "RegistrationId"

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    # The reason for the exception.
    member reason : (AWS::PinpointSMSVoiceV2::ValidationExceptionReason | ::String), "Reason", converter: AWS::PinpointSMSVoiceV2::Converters::ValidationExceptionReason

    # The field that failed validation.
    member fields : ::Array(AWS::PinpointSMSVoiceV2::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # A validation exception for a field.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # The field associated with the validation exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field.
    member name : ::String, "Name", required: true

    # **Required.**
    # The message associated with the validation exception with information
    # to help determine its cause.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::ValidationExceptionReason, ValidationExceptionReason,
    {CannotAddOptedOutNumber, "CANNOT_ADD_OPTED_OUT_NUMBER", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {ChannelNotEnabled, "CHANNEL_NOT_ENABLED", ""},
    {CountryCodeMismatch, "COUNTRY_CODE_MISMATCH", ""},
    {CountryNotEnabled, "COUNTRY_NOT_ENABLED", ""},
    {DestinationCountryBlocked, "DESTINATION_COUNTRY_BLOCKED", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {AttachmentTypeNotSupported, "ATTACHMENT_TYPE_NOT_SUPPORTED", ""},
    {InternationalSendingNotSupported, "INTERNATIONAL_SENDING_NOT_SUPPORTED", ""},
    {InvalidArn, "INVALID_ARN", ""},
    {InvalidFilterValues, "INVALID_FILTER_VALUES", ""},
    {InvalidIdentityForDestinationCountry, "INVALID_IDENTITY_FOR_DESTINATION_COUNTRY", ""},
    {InvalidNextToken, "INVALID_NEXT_TOKEN", ""},
    {InvalidParameter, "INVALID_PARAMETER", ""},
    {InvalidRequest, "INVALID_REQUEST", ""},
    {InvalidRegistrationAssociation, "INVALID_REGISTRATION_ASSOCIATION", ""},
    {MaximumSizeExceeded, "MAXIMUM_SIZE_EXCEEDED", ""},
    {MediaTypeNotSupported, "MEDIA_TYPE_NOT_SUPPORTED", ""},
    {MissingParameter, "MISSING_PARAMETER", ""},
    {ParametersCannotBeUsedTogether, "PARAMETERS_CANNOT_BE_USED_TOGETHER", ""},
    {PhoneNumberCannotBeOptedIn, "PHONE_NUMBER_CANNOT_BE_OPTED_IN", ""},
    {PhoneNumberCannotBeReleased, "PHONE_NUMBER_CANNOT_BE_RELEASED", ""},
    {PriceOverThreshold, "PRICE_OVER_THRESHOLD", ""},
    {ResourceNotAccessible, "RESOURCE_NOT_ACCESSIBLE", ""},
    {RequestedSpendLimitHigherThanServiceLimit, "REQUESTED_SPEND_LIMIT_HIGHER_THAN_SERVICE_LIMIT", ""},
    {SenderIdNotRegistered, "SENDER_ID_NOT_REGISTERED", ""},
    {SenderIdNotSupported, "SENDER_ID_NOT_SUPPORTED", ""},
    {SenderIdRequiresRegistration, "SENDER_ID_REQUIRES_REGISTRATION", ""},
    {TwoWayTopicNotPresent, "TWO_WAY_TOPIC_NOT_PRESENT", ""},
    {TwoWayNotEnabled, "TWO_WAY_NOT_ENABLED", ""},
    {TwoWayNotSupportedInCountry, "TWO_WAY_NOT_SUPPORTED_IN_COUNTRY", ""},
    {TwoWayNotSupportedInRegion, "TWO_WAY_NOT_SUPPORTED_IN_REGION", ""},
    {TwoWayChannelNotPresent, "TWO_WAY_CHANNEL_NOT_PRESENT", ""},
    {UnknownRegistrationField, "UNKNOWN_REGISTRATION_FIELD", ""},
    {UnknownRegistrationSection, "UNKNOWN_REGISTRATION_SECTION", ""},
    {UnknownRegistrationType, "UNKNOWN_REGISTRATION_TYPE", ""},
    {UnknownRegistrationVersion, "UNKNOWN_REGISTRATION_VERSION", ""},
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {RegistrationFieldCannotBeDeleted, "REGISTRATION_FIELD_CANNOT_BE_DELETED", ""},
    {VerificationCodeMismatch, "VERIFICATION_CODE_MISMATCH", ""},
    {VoiceCapabilityNotAvailable, "VOICE_CAPABILITY_NOT_AVAILABLE", ""},
    {UnspecifiedParameterNotSupported, "UNSPECIFIED_PARAMETER_NOT_SUPPORTED", ""},
    {Other, "OTHER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::VerificationChannel, VerificationChannel,
    {Text, "TEXT", ""},
    {Voice, "VOICE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::VerificationStatus, VerificationStatus,
    {Pending, "PENDING", ""},
    {Verified, "VERIFIED", ""},
    {Unsupported, "UNSUPPORTED", ""},
  )

  # The filter definition for filtering verified destination phone numbers
  # that meets a specified criteria.
  class VerifiedDestinationNumberFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the attribute to filter on.
    member name : (AWS::PinpointSMSVoiceV2::VerifiedDestinationNumberFilterName | ::String), "Name", converter: AWS::PinpointSMSVoiceV2::Converters::VerifiedDestinationNumberFilterName, required: true

    # **Required.**
    # An array of values to filter on.
    member values : ::Array(::String), "Values", required: true

    define_shape_methods
  end

  # The filter name for filtering verified destination numbers. The
  # available filter names are:
  #
  # - `status`: Filter by verification status.
  # - `rcs-agent-id`: Filter by the RCS agent identifier.
  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::VerifiedDestinationNumberFilterName, VerifiedDestinationNumberFilterName,
    {Status, "status", ""},
    {RcsAgentId, "rcs-agent-id", ""},
  )

  # Provides information about the requested verified destintion phone
  # number.
  class VerifiedDestinationNumberInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the verified destination phone
    # number.
    member verified_destination_number_arn : ::String, "VerifiedDestinationNumberArn", required: true

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # The verified destination phone number, in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The status of the verified destination phone number.
    #
    # - `PENDING`: The phone number hasn't been verified yet.
    # - `VERIFIED`: The phone number is verified and can receive messages.
    member status : (AWS::PinpointSMSVoiceV2::VerificationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::VerificationStatus, required: true

    # **Required.**
    # The time when the destination phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The unique identifier of the RCS agent associated with the verified
    # destination number.
    member rcs_agent_id : ::String, "RcsAgentId"

    define_shape_methods
  end

  class VerifyDestinationNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier for the verififed destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # The verification code that was received by the verified destination
    # phone number.
    member verification_code : ::String, "VerificationCode", required: true

    define_shape_methods
  end

  class VerifyDestinationNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) for the verified destination phone
    # number.
    member verified_destination_number_arn : ::String, "VerifiedDestinationNumberArn", required: true

    # **Required.**
    # The unique identifier for the verified destination phone number.
    member verified_destination_number_id : ::String, "VerifiedDestinationNumberId", required: true

    # **Required.**
    # The phone number in E.164 format.
    member destination_phone_number : ::String, "DestinationPhoneNumber", required: true

    # **Required.**
    # The status for being able to send messages to the phone number.
    member status : (AWS::PinpointSMSVoiceV2::VerificationStatus | ::String), "Status", converter: AWS::PinpointSMSVoiceV2::Converters::VerificationStatus, required: true

    # **Required.**
    # The time when the destination phone number was created, in [UNIX epoch
    # time](https://www.epochconverter.com/) format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::VoiceId, VoiceId,
    {Amy, "AMY", ""},
    {Astrid, "ASTRID", ""},
    {Bianca, "BIANCA", ""},
    {Brian, "BRIAN", ""},
    {Camila, "CAMILA", ""},
    {Carla, "CARLA", ""},
    {Carmen, "CARMEN", ""},
    {Celine, "CELINE", ""},
    {Chantal, "CHANTAL", ""},
    {Conchita, "CONCHITA", ""},
    {Cristiano, "CRISTIANO", ""},
    {Dora, "DORA", ""},
    {Emma, "EMMA", ""},
    {Enrique, "ENRIQUE", ""},
    {Ewa, "EWA", ""},
    {Filiz, "FILIZ", ""},
    {Geraint, "GERAINT", ""},
    {Giorgio, "GIORGIO", ""},
    {Gwyneth, "GWYNETH", ""},
    {Hans, "HANS", ""},
    {Ines, "INES", ""},
    {Ivy, "IVY", ""},
    {Jacek, "JACEK", ""},
    {Jan, "JAN", ""},
    {Joanna, "JOANNA", ""},
    {Joey, "JOEY", ""},
    {Justin, "JUSTIN", ""},
    {Karl, "KARL", ""},
    {Kendra, "KENDRA", ""},
    {Kimberly, "KIMBERLY", ""},
    {Lea, "LEA", ""},
    {Liv, "LIV", ""},
    {Lotte, "LOTTE", ""},
    {Lucia, "LUCIA", ""},
    {Lupe, "LUPE", ""},
    {Mads, "MADS", ""},
    {Maja, "MAJA", ""},
    {Marlene, "MARLENE", ""},
    {Mathieu, "MATHIEU", ""},
    {Matthew, "MATTHEW", ""},
    {Maxim, "MAXIM", ""},
    {Mia, "MIA", ""},
    {Miguel, "MIGUEL", ""},
    {Mizuki, "MIZUKI", ""},
    {Naja, "NAJA", ""},
    {Nicole, "NICOLE", ""},
    {Penelope, "PENELOPE", ""},
    {Raveena, "RAVEENA", ""},
    {Ricardo, "RICARDO", ""},
    {Ruben, "RUBEN", ""},
    {Russell, "RUSSELL", ""},
    {Salli, "SALLI", ""},
    {Seoyeon, "SEOYEON", ""},
    {Takumi, "TAKUMI", ""},
    {Tatyana, "TATYANA", ""},
    {Vicki, "VICKI", ""},
    {Vitoria, "VITORIA", ""},
    {Zeina, "ZEINA", ""},
    {Zhiyu, "ZHIYU", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::PinpointSMSVoiceV2::VoiceMessageBodyTextType, VoiceMessageBodyTextType,
    {Text, "TEXT", ""},
    {Ssml, "SSML", ""},
  )
end
