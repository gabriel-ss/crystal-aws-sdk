require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ChimeSDKVoice
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have the permissions needed to run this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # A validated address.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The address street, such as `8th Avenue`.
    member street_name : ::String, "streetName"

    # The address suffix, such as the `N` in `8th Avenue N`.
    member street_suffix : ::String, "streetSuffix"

    # An address suffix location, such as the `S. Unit A` in `Central Park
    # S. Unit A`.
    member post_directional : ::String, "postDirectional"

    # An address prefix location, such as the `N` in `N. Third St.`
    member pre_directional : ::String, "preDirectional"

    # The numeric portion of an address.
    member street_number : ::String, "streetNumber"

    # The city of an address.
    member city : ::String, "city"

    # The state of an address.
    member state : ::String, "state"

    # The postal code of an address.
    member postal_code : ::String, "postalCode"

    # The zip + 4 or postal code + 4 of an address.
    member postal_code_plus4 : ::String, "postalCodePlus4"

    # The country of an address.
    member country : ::String, "country"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " street_name="
      io << "[REDACTED]"
      io << ", street_suffix="
      io << "[REDACTED]"
      io << ", post_directional="
      io << "[REDACTED]"
      io << ", pre_directional="
      io << "[REDACTED]"
      io << ", street_number="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", postal_code_plus4="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::AlexaSkillStatus, AlexaSkillStatus,
    {Active, "ACTIVE", ""},
    {Inactive, "INACTIVE", ""},
  )

  class AssociatePhoneNumbersWithVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Amazon Chime SDK Voice Connector group ID.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorGroupId"}

    # **Required.**
    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    # If true, associates the provided phone numbers with the provided
    # Amazon Chime SDK Voice Connector Group and removes any previously
    # existing associations. If false, does not associate any phone numbers
    # that have previously existing associations.
    member force_associate : ::Bool, "ForceAssociate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_group_id="
      @voice_connector_group_id.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ", force_associate="
      @force_associate.inspect(io)
      io << ">"
    end
  end

  class AssociatePhoneNumbersWithVoiceConnectorGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class AssociatePhoneNumbersWithVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    # If true, associates the provided phone numbers with the provided
    # Amazon Chime SDK Voice Connector and removes any previously existing
    # associations. If false, does not associate any phone numbers that have
    # previously existing associations.
    member force_associate : ::Bool, "ForceAssociate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ", force_associate="
      @force_associate.inspect(io)
      io << ">"
    end
  end

  class AssociatePhoneNumbersWithVoiceConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct BadRequestExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The input parameters don't match the service's restrictions.
  class BadRequestException < ServiceError
    json_error BadRequestExceptionPayload, message: message, message_key: "Message"
  end

  class BatchDeletePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # List of phone number IDs.
    member phone_number_ids : ::Array(::String), "PhoneNumberIds", required: true

    define_shape_methods
  end

  class BatchDeletePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdatePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # Lists the phone numbers in the update request.
    member update_phone_number_request_items : ::Array(AWS::ChimeSDKVoice::UpdatePhoneNumberRequestItem), "UpdatePhoneNumberRequestItems", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " update_phone_number_request_items="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class BatchUpdatePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of failed phone numbers and their error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The details of an Amazon Chime SDK Voice Connector call.
  class CallDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId"

    # The transaction ID of a Voice Connector call.
    member transaction_id : ::String, "TransactionId"

    # Identifies a person as the caller or the callee.
    member is_caller : ::Bool, "IsCaller"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::CallDistributionType, CallDistributionType,
    {PriorityWeightedDistribution, "PriorityWeightedDistribution", ""},
    {LoadBalancedDistribution, "LoadBalancedDistribution", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::CallLegType, CallLegType,
    {Caller, "Caller", ""},
    {Callee, "Callee", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::CallingNameStatus, CallingNameStatus,
    {Unassigned, "Unassigned", ""},
    {UpdateInProgress, "UpdateInProgress", ""},
    {UpdateSucceeded, "UpdateSucceeded", ""},
    {UpdateFailed, "UpdateFailed", ""},
  )

  # A suggested address.
  class CandidateAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The street information of the candidate address.
    member street_info : ::String, "streetInfo"

    # The numeric portion of the candidate address.
    member street_number : ::String, "streetNumber"

    # The city of the candidate address.
    member city : ::String, "city"

    # The state of the candidate address.
    member state : ::String, "state"

    # The postal code of the candidate address.
    member postal_code : ::String, "postalCode"

    # The zip + 4 or postal code +4 of the candidate address.
    member postal_code_plus4 : ::String, "postalCodePlus4"

    # The country of the candidate address.
    member country : ::String, "country"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " street_info="
      io << "[REDACTED]"
      io << ", street_number="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", postal_code_plus4="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::Capability, Capability,
    {Voice, "Voice", ""},
    {Sms, "SMS", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # Multiple instances of the same request were made simultaneously.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::ContactCenterSystemType, ContactCenterSystemType,
    {GenesysEngageOnPremises, "GENESYS_ENGAGE_ON_PREMISES", ""},
    {AvayaAuraCallCenterElite, "AVAYA_AURA_CALL_CENTER_ELITE", ""},
    {AvayaAuraContactCenter, "AVAYA_AURA_CONTACT_CENTER", ""},
    {CiscoUnifiedContactCenterEnterprise, "CISCO_UNIFIED_CONTACT_CENTER_ENTERPRISE", ""},
  )

  class CreatePhoneNumberOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number product type.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType, required: true

    # **Required.**
    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    # Specifies the name assigned to one or more phone numbers.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " product_type="
      @product_type.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreatePhoneNumberOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_order : AWS::ChimeSDKVoice::PhoneNumberOrder, "PhoneNumberOrder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateProxySessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The participant phone numbers.
    member participant_phone_numbers : ::Array(::String), "ParticipantPhoneNumbers", required: true

    # The name of the proxy session.
    member name : ::String, "Name"

    # The number of minutes allowed for the proxy session.
    member expiry_minutes : ::Int32, "ExpiryMinutes"

    # **Required.**
    # The proxy session's capabilities.
    member capabilities : ::Array((AWS::ChimeSDKVoice::Capability | ::String)), "Capabilities", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::Capability), required: true

    # The preference for proxy phone number reuse, or stickiness, between
    # the same participants across sessions.
    member number_selection_behavior : (AWS::ChimeSDKVoice::NumberSelectionBehavior | ::String), "NumberSelectionBehavior", converter: AWS::ChimeSDKVoice::Converters::NumberSelectionBehavior

    # The preference for matching the country or area code of the proxy
    # phone number with that of the first participant.
    member geo_match_level : (AWS::ChimeSDKVoice::GeoMatchLevel | ::String), "GeoMatchLevel", converter: AWS::ChimeSDKVoice::Converters::GeoMatchLevel

    # The country and area code for the proxy phone number.
    member geo_match_params : AWS::ChimeSDKVoice::GeoMatchParams, "GeoMatchParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", participant_phone_numbers="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ", expiry_minutes="
      @expiry_minutes.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", number_selection_behavior="
      @number_selection_behavior.inspect(io)
      io << ", geo_match_level="
      @geo_match_level.inspect(io)
      io << ", geo_match_params="
      @geo_match_params.inspect(io)
      io << ">"
    end
  end

  class CreateProxySessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The proxy session details.
    member proxy_session : AWS::ChimeSDKVoice::ProxySession, "ProxySession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSipMediaApplicationCallRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number that a user calls from. This is a phone number in
    # your Amazon Chime SDK phone number inventory.
    member from_phone_number : ::String, "FromPhoneNumber", required: true

    # **Required.**
    # The phone number that the service should call.
    member to_phone_number : ::String, "ToPhoneNumber", required: true

    # **Required.**
    # The ID of the SIP media application.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    # The SIP headers added to an outbound call leg.
    member sip_headers : ::Hash(::String, ::String), "SipHeaders"

    # Context passed to a CreateSipMediaApplication API call. For example,
    # you could pass key-value pairs such as: `"FirstName": "John",
    # "LastName": "Doe"`
    member arguments_map : ::Hash(::String, ::String), "ArgumentsMap"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " from_phone_number="
      io << "[REDACTED]"
      io << ", to_phone_number="
      io << "[REDACTED]"
      io << ", sip_media_application_id="
      @sip_media_application_id.inspect(io)
      io << ", sip_headers="
      io << "[REDACTED]"
      io << ", arguments_map="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSipMediaApplicationCallResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual call.
    member sip_media_application_call : AWS::ChimeSDKVoice::SipMediaApplicationCall, "SipMediaApplicationCall"

    define_shape_methods
  end

  class CreateSipMediaApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS Region assigned to the SIP media application.
    member aws_region : ::String, "AwsRegion", required: true

    # **Required.**
    # The SIP media application's name.
    member name : ::String, "Name", required: true

    # **Required.**
    # List of endpoints (Lambda ARNs) specified for the SIP media
    # application.
    member endpoints : ::Array(AWS::ChimeSDKVoice::SipMediaApplicationEndpoint), "Endpoints", required: true

    # The tags assigned to the SIP media application.
    member tags : ::Array(AWS::ChimeSDKVoice::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_region="
      @aws_region.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSipMediaApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SIP media application details.
    member sip_media_application : AWS::ChimeSDKVoice::SipMediaApplication, "SipMediaApplication"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateSipRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the SIP rule.
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of trigger assigned to the SIP rule in `TriggerValue`,
    # currently `RequestUriHostname` or `ToPhoneNumber`.
    member trigger_type : (AWS::ChimeSDKVoice::SipRuleTriggerType | ::String), "TriggerType", converter: AWS::ChimeSDKVoice::Converters::SipRuleTriggerType, required: true

    # **Required.**
    # If `TriggerType` is `RequestUriHostname`, the value can be the
    # outbound host name of a Voice Connector. If `TriggerType` is
    # `ToPhoneNumber`, the value can be a customer-owned phone number in the
    # E164 format. The `SipMediaApplication` specified in the `SipRule` is
    # triggered if the request URI in an incoming SIP request matches the
    # `RequestUriHostname`, or if the `To` header in the incoming SIP
    # request matches the `ToPhoneNumber` value.
    member trigger_value : ::String, "TriggerValue", required: true

    # Disables or enables a SIP rule. You must disable SIP rules before you
    # can delete them.
    member disabled : ::Bool, "Disabled"

    # **Required.**
    # List of SIP media applications, with priority and AWS Region. Only one
    # SIP application per AWS Region can be used.
    member target_applications : ::Array(AWS::ChimeSDKVoice::SipRuleTargetApplication), "TargetApplications", required: true

    define_shape_methods
  end

  class CreateSipRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SIP rule information, including the rule ID, triggers, and target
    # applications.
    member sip_rule : AWS::ChimeSDKVoice::SipRule, "SipRule"

    define_shape_methods
  end

  class CreateVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Voice Connector group.
    member name : ::String, "Name", required: true

    # Lists the Voice Connectors that inbound calls are routed to.
    member voice_connector_items : ::Array(AWS::ChimeSDKVoice::VoiceConnectorItem), "VoiceConnectorItems"

    member call_distribution_type : (AWS::ChimeSDKVoice::CallDistributionType | ::String), "CallDistributionType", converter: AWS::ChimeSDKVoice::Converters::CallDistributionType

    define_shape_methods
  end

  class CreateVoiceConnectorGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the Voice Connector group.
    member voice_connector_group : AWS::ChimeSDKVoice::VoiceConnectorGroup, "VoiceConnectorGroup"

    define_shape_methods
  end

  class CreateVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the Voice Connector.
    member name : ::String, "Name", required: true

    # The AWS Region in which the Amazon Chime SDK Voice Connector is
    # created. Default value: `us-east-1` .
    member aws_region : (AWS::ChimeSDKVoice::VoiceConnectorAwsRegion | ::String), "AwsRegion", converter: AWS::ChimeSDKVoice::Converters::VoiceConnectorAwsRegion

    # **Required.**
    # Enables or disables encryption for the Voice Connector.
    member require_encryption : ::Bool, "RequireEncryption", required: true

    # The tags assigned to the Voice Connector.
    member tags : ::Array(AWS::ChimeSDKVoice::Tag), "Tags"

    # The connectors for use with Connect Customer.
    #
    # The following options are available:
    #
    # - `CONNECT_CALL_TRANSFER_CONNECTOR` - Enables enterprises to integrate
    #   Connect Customer with other voice systems to directly transfer voice
    #   calls and metadata without using the public telephone network. They
    #   can use Connect Customer telephony and Interactive Voice Response
    #   (IVR) with their existing voice systems to modernize the IVR
    #   experience of their existing contact center and their enterprise and
    #   branch voice systems. Additionally, enterprises migrating their
    #   contact center to Connect Customer can start with Connect telephony
    #   and IVR for immediate modernization ahead of agent migration. This
    #   integration is a gated feature. Please reach out to your account
    #   team to discuss this feature with a Connect Specialist.
    # - `CONNECT_ANALYTICS_CONNECTOR` - Enables enterprises to integrate
    #   Connect Customer with other voice systems for real-time and
    #   post-call analytics. They can use Connect Customer Contact Lens with
    #   their existing voice systems to provides call recordings,
    #   conversational analytics (including contact transcript, sensitive
    #   data redaction, content categorization, theme detection, sentiment
    #   analysis, real-time alerts, and post-contact summary), and agent
    #   performance evaluations (including evaluation forms, automated
    #   evaluation, supervisor review) with a rich user experience to
    #   display, search and filter customer interactions, and programmatic
    #   access to data streams and the data lake. Additionally, enterprises
    #   migrating their contact center to Connect Customer can start with
    #   Contact Lens analytics and performance insights ahead of agent
    #   migration.
    member integration_type : (AWS::ChimeSDKVoice::VoiceConnectorIntegrationType | ::String), "IntegrationType", converter: AWS::ChimeSDKVoice::Converters::VoiceConnectorIntegrationType

    # The type of network for the Voice Connector.
    member network_type : (AWS::ChimeSDKVoice::NetworkType | ::String), "NetworkType", converter: AWS::ChimeSDKVoice::Converters::NetworkType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", aws_region="
      @aws_region.inspect(io)
      io << ", require_encryption="
      @require_encryption.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ", integration_type="
      @integration_type.inspect(io)
      io << ", network_type="
      @network_type.inspect(io)
      io << ">"
    end
  end

  class CreateVoiceConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the Voice Connector.
    member voice_connector : AWS::ChimeSDKVoice::VoiceConnector, "VoiceConnector"

    define_shape_methods
  end

  class CreateVoiceProfileDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The name of the voice profile domain.
    member name : ::String, "Name", required: true

    # A description of the voice profile domain.
    member description : ::String, "Description"

    # **Required.**
    # The server-side encryption configuration for the request.
    member server_side_encryption_configuration : AWS::ChimeSDKVoice::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration", required: true

    # The unique identifier for the client request. Use a different token
    # for different domain creation requests.
    member client_request_token : ::String, "ClientRequestToken"

    # The tags assigned to the domain.
    member tags : ::Array(AWS::ChimeSDKVoice::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", server_side_encryption_configuration="
      io << "[REDACTED]"
      io << ", client_request_token="
      @client_request_token.inspect(io)
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateVoiceProfileDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested voice profile domain.
    member voice_profile_domain : AWS::ChimeSDKVoice::VoiceProfileDomain, "VoiceProfileDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class CreateVoiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the speaker search task.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", required: true

    define_shape_methods
  end

  class CreateVoiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The requested voice profile.
    member voice_profile : AWS::ChimeSDKVoice::VoiceProfile, "VoiceProfile"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The SIP credentials used to authenticate requests to an Amazon Chime SDK
  # Voice Connector.
  class Credential
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The RFC2617 compliant user name associated with the SIP credentials,
    # in US-ASCII format.
    member username : ::String, "Username"

    # The RFC2617 compliant password associated with the SIP credentials, in
    # US-ASCII format.
    member password : ::String, "Password"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " username="
      io << "[REDACTED]"
      io << ", password="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Dialed Number Identification Service (DNIS) emergency calling
  # configuration details associated with an Amazon Chime SDK Voice
  # Connector's emergency calling configuration.
  class DNISEmergencyCallingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The DNIS phone number that you route emergency calls to, in E.164
    # format.
    member emergency_phone_number : ::String, "EmergencyPhoneNumber", required: true

    # **Required.**
    # The country from which emergency calls are allowed, in ISO 3166-1
    # alpha-2 format.
    member calling_country : ::String, "CallingCountry", required: true

    # The DNIS phone number for routing test emergency calls to, in E.164
    # format.
    member test_phone_number : ::String, "TestPhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " emergency_phone_number="
      io << "[REDACTED]"
      io << ", calling_country="
      @calling_country.inspect(io)
      io << ", test_phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeletePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteProxySessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The proxy session ID.
    member proxy_session_id : ::String, "ProxySessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProxySessionId"}

    define_shape_methods
  end

  class DeleteSipMediaApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    define_shape_methods
  end

  class DeleteSipRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP rule ID.
    member sip_rule_id : ::String, "SipRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipRuleId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorEmergencyCallingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorExternalSystemsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Voice Connector for which to delete the external system
    # configuration.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector Group ID.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorGroupId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorOriginationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorProxyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorStreamingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceConnectorTerminationCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The RFC2617 compliant username associated with the SIP credentials, in
    # US-ASCII format.
    member usernames : ::Array(::String), "Usernames", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", usernames="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DeleteVoiceConnectorTerminationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class DeleteVoiceProfileDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The voice profile domain ID.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileDomainId"}

    define_shape_methods
  end

  class DeleteVoiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The voice profile ID.
    member voice_profile_id : ::String, "VoiceProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileId"}

    define_shape_methods
  end

  class DisassociatePhoneNumbersFromVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector group ID.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorGroupId"}

    # **Required.**
    # The list of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_group_id="
      @voice_connector_group_id.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociatePhoneNumbersFromVoiceConnectorGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociatePhoneNumbersFromVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # List of phone numbers, in E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", e164_phone_numbers="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class DisassociatePhoneNumbersFromVoiceConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # If the action fails for one or more of the phone numbers in the
    # request, a list of the phone numbers is returned, along with error
    # codes and error messages.
    member phone_number_errors : ::Array(AWS::ChimeSDKVoice::PhoneNumberError), "PhoneNumberErrors"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_errors="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The emergency calling configuration details associated with an Amazon
  # Chime SDK Voice Connector.
  class EmergencyCallingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The Dialed Number Identification Service (DNIS) emergency calling
    # configuration details.
    member dnis : ::Array(AWS::ChimeSDKVoice::DNISEmergencyCallingConfiguration), "DNIS"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " dnis="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::ErrorCode, ErrorCode,
    {BadRequest, "BadRequest", ""},
    {Conflict, "Conflict", ""},
    {Forbidden, "Forbidden", ""},
    {NotFound, "NotFound", ""},
    {PreconditionFailed, "PreconditionFailed", ""},
    {ResourceLimitExceeded, "ResourceLimitExceeded", ""},
    {ServiceFailure, "ServiceFailure", ""},
    {AccessDenied, "AccessDenied", ""},
    {ServiceUnavailable, "ServiceUnavailable", ""},
    {Throttled, "Throttled", ""},
    {Throttling, "Throttling", ""},
    {Unauthorized, "Unauthorized", ""},
    {Unprocessable, "Unprocessable", ""},
    {VoiceConnectorGroupAssociationsExist, "VoiceConnectorGroupAssociationsExist", ""},
    {PhoneNumberAssociationsExist, "PhoneNumberAssociationsExist", ""},
    {Gone, "Gone", ""},
    {Validation, "Validation", ""},
  )

  # Contains information about an external systems configuration for a Voice
  # Connector.
  class ExternalSystemsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The session border controllers.
    member session_border_controller_types : ::Array((AWS::ChimeSDKVoice::SessionBorderControllerType | ::String)), "SessionBorderControllerTypes", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::SessionBorderControllerType)

    # The contact center system.
    member contact_center_system_types : ::Array((AWS::ChimeSDKVoice::ContactCenterSystemType | ::String)), "ContactCenterSystemTypes", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::ContactCenterSystemType)

    define_shape_methods
  end

  struct ForbiddenExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client is permanently forbidden from making the request.
  class ForbiddenException < ServiceError
    json_error ForbiddenExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::GeoMatchLevel, GeoMatchLevel,
    {Country, "Country", ""},
    {AreaCode, "AreaCode", ""},
  )

  # The country and area code for a proxy phone number in a proxy phone
  # session.
  class GeoMatchParams
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The country.
    member country : ::String, "Country", required: true

    # **Required.**
    # The area code.
    member area_code : ::String, "AreaCode", required: true

    define_shape_methods
  end

  class GetGlobalSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Voice Connector settings.
    member voice_connector : AWS::ChimeSDKVoice::VoiceConnectorSettings, "VoiceConnector"

    define_shape_methods
  end

  class GetPhoneNumberOrderRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the phone number order .
    member phone_number_order_id : ::String, "PhoneNumberOrderId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberOrderId"}

    define_shape_methods
  end

  class GetPhoneNumberOrderResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_order : AWS::ChimeSDKVoice::PhoneNumberOrder, "PhoneNumberOrder"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number details.
    member phone_number : AWS::ChimeSDKVoice::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetPhoneNumberSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default outbound calling name for the account.
    member calling_name : ::String, "CallingName"

    # The updated outbound calling name timestamp, in ISO 8601 format.
    member calling_name_updated_timestamp : ::Time, "CallingNameUpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calling_name="
      io << "[REDACTED]"
      io << ", calling_name_updated_timestamp="
      @calling_name_updated_timestamp.inspect(io)
      io << ">"
    end
  end

  class GetProxySessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The proxy session ID.
    member proxy_session_id : ::String, "ProxySessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProxySessionId"}

    define_shape_methods
  end

  class GetProxySessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The proxy session details.
    member proxy_session : AWS::ChimeSDKVoice::ProxySession, "ProxySession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSipMediaApplicationAlexaSkillConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    define_shape_methods
  end

  class GetSipMediaApplicationAlexaSkillConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the Alexa Skill configuration.
    member sip_media_application_alexa_skill_configuration : AWS::ChimeSDKVoice::SipMediaApplicationAlexaSkillConfiguration, "SipMediaApplicationAlexaSkillConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_alexa_skill_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSipMediaApplicationLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    define_shape_methods
  end

  class GetSipMediaApplicationLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The actual logging configuration.
    member sip_media_application_logging_configuration : AWS::ChimeSDKVoice::SipMediaApplicationLoggingConfiguration, "SipMediaApplicationLoggingConfiguration"

    define_shape_methods
  end

  class GetSipMediaApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID .
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    define_shape_methods
  end

  class GetSipMediaApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the SIP media application.
    member sip_media_application : AWS::ChimeSDKVoice::SipMediaApplication, "SipMediaApplication"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetSipRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP rule ID.
    member sip_rule_id : ::String, "SipRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipRuleId"}

    define_shape_methods
  end

  class GetSipRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The SIP rule details.
    member sip_rule : AWS::ChimeSDKVoice::SipRule, "SipRule"

    define_shape_methods
  end

  class GetSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The ID of the speaker search task.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "SpeakerSearchTaskId"}

    define_shape_methods
  end

  class GetSpeakerSearchTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the speaker search task.
    member speaker_search_task : AWS::ChimeSDKVoice::SpeakerSearchTask, "SpeakerSearchTask"

    define_shape_methods
  end

  class GetVoiceConnectorEmergencyCallingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorEmergencyCallingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the emergency calling configuration.
    member emergency_calling_configuration : AWS::ChimeSDKVoice::EmergencyCallingConfiguration, "EmergencyCallingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " emergency_calling_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceConnectorExternalSystemsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Voice Connector for which to return information about
    # the external system configuration.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorExternalSystemsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about an external systems
    # configuration for a Voice Connector.
    member external_systems_configuration : AWS::ChimeSDKVoice::ExternalSystemsConfiguration, "ExternalSystemsConfiguration"

    define_shape_methods
  end

  class GetVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector group ID.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorGroupId"}

    define_shape_methods
  end

  class GetVoiceConnectorGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the Voice Connector group.
    member voice_connector_group : AWS::ChimeSDKVoice::VoiceConnectorGroup, "VoiceConnectorGroup"

    define_shape_methods
  end

  class GetVoiceConnectorLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The logging configuration details .
    member logging_configuration : AWS::ChimeSDKVoice::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class GetVoiceConnectorOriginationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorOriginationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The origination setting details.
    member origination : AWS::ChimeSDKVoice::Origination, "Origination"

    define_shape_methods
  end

  class GetVoiceConnectorProxyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorProxyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The proxy configuration details.
    member proxy : AWS::ChimeSDKVoice::Proxy, "Proxy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Voice Connector details.
    member voice_connector : AWS::ChimeSDKVoice::VoiceConnector, "VoiceConnector"

    define_shape_methods
  end

  class GetVoiceConnectorStreamingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorStreamingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the streaming configuration.
    member streaming_configuration : AWS::ChimeSDKVoice::StreamingConfiguration, "StreamingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " streaming_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceConnectorTerminationHealthRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorTerminationHealthResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The termination health details.
    member termination_health : AWS::ChimeSDKVoice::TerminationHealth, "TerminationHealth"

    define_shape_methods
  end

  class GetVoiceConnectorTerminationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class GetVoiceConnectorTerminationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The termination setting details.
    member termination : AWS::ChimeSDKVoice::Termination, "Termination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " termination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceProfileDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The voice profile domain ID.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileDomainId"}

    define_shape_methods
  end

  class GetVoiceProfileDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the voice profile domain.
    member voice_profile_domain : AWS::ChimeSDKVoice::VoiceProfileDomain, "VoiceProfileDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The voice profile ID.
    member voice_profile_id : ::String, "VoiceProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileId"}

    define_shape_methods
  end

  class GetVoiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The voice profile details.
    member voice_profile : AWS::ChimeSDKVoice::VoiceProfile, "VoiceProfile"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class GetVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceToneAnalysisTaskId"}

    # **Required.**
    # Specifies whether the voice being analyzed is the caller (originator)
    # or the callee (responder).
    member is_caller : ::Bool, "IsCaller", ignore_serialize: true, required: true, http: {location: :query, wire: "isCaller"}

    define_shape_methods
  end

  class GetVoiceToneAnalysisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the voice tone analysis task.
    member voice_tone_analysis_task : AWS::ChimeSDKVoice::VoiceToneAnalysisTask, "VoiceToneAnalysisTask"

    define_shape_methods
  end

  struct GoneExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to the target resource is no longer available at the origin
  # server. This condition is likely to be permanent.
  class GoneException < ServiceError
    json_error GoneExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::LanguageCode, LanguageCode,
    {EnUs, "en-US", ""},
  )

  class ListAvailableVoiceConnectorRegionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of AWS Regions.
    member voice_connector_regions : ::Array((AWS::ChimeSDKVoice::VoiceConnectorAwsRegion | ::String)), "VoiceConnectorRegions", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::VoiceConnectorAwsRegion)

    define_shape_methods
  end

  class ListPhoneNumberOrdersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListPhoneNumberOrdersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number order details.
    member phone_number_orders : ::Array(AWS::ChimeSDKVoice::PhoneNumberOrder), "PhoneNumberOrders"

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_orders="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListPhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The status of your organization's phone numbers.
    member status : ::String, "Status", ignore_serialize: true, http: {location: :query, wire: "status"}

    # The phone number product types.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType, ignore_serialize: true, http: {location: :query, wire: "product-type"}

    # The filter to limit the number of results.
    member filter_name : (AWS::ChimeSDKVoice::PhoneNumberAssociationName | ::String), "FilterName", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberAssociationName, ignore_serialize: true, http: {location: :query, wire: "filter-name"}

    # The filter value.
    member filter_value : ::String, "FilterValue", ignore_serialize: true, http: {location: :query, wire: "filter-value"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListPhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number details.
    member phone_numbers : ::Array(AWS::ChimeSDKVoice::PhoneNumber), "PhoneNumbers"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_numbers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListProxySessionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # The proxy session status.
    member status : (AWS::ChimeSDKVoice::ProxySessionStatus | ::String), "Status", converter: AWS::ChimeSDKVoice::Converters::ProxySessionStatus, ignore_serialize: true, http: {location: :query, wire: "status"}

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListProxySessionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The proxy sessions' details.
    member proxy_sessions : ::Array(AWS::ChimeSDKVoice::ProxySession), "ProxySessions"

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_sessions="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSipMediaApplicationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The maximum number of results to return in a single call. Defaults to
    # 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListSipMediaApplicationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of SIP media applications and application details.
    member sip_media_applications : ::Array(AWS::ChimeSDKVoice::SipMediaApplication), "SipMediaApplications"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_applications="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListSipRulesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, http: {location: :query, wire: "sip-media-application"}

    # The maximum number of results to return in a single call. Defaults to
    # 100.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class ListSipRulesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of SIP rules and details.
    member sip_rules : ::Array(AWS::ChimeSDKVoice::SipRule), "SipRules"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListSupportedPhoneNumberCountriesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number product type.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType, ignore_serialize: true, required: true, http: {location: :query, wire: "product-type"}

    define_shape_methods
  end

  class ListSupportedPhoneNumberCountriesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The supported phone number countries.
    member phone_number_countries : ::Array(AWS::ChimeSDKVoice::PhoneNumberCountry), "PhoneNumberCountries"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The resource ARN.
    member resource_arn : ::String, "ResourceARN", ignore_serialize: true, required: true, http: {location: :query, wire: "arn"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags in the list.
    member tags : ::Array(AWS::ChimeSDKVoice::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListVoiceConnectorGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListVoiceConnectorGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the Voice Connector groups.
    member voice_connector_groups : ::Array(AWS::ChimeSDKVoice::VoiceConnectorGroup), "VoiceConnectorGroups"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVoiceConnectorTerminationCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    define_shape_methods
  end

  class ListVoiceConnectorTerminationCredentialsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of user names.
    member usernames : ::Array(::String), "Usernames"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " usernames="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ListVoiceConnectorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListVoiceConnectorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the Voice Connectors.
    member voice_connectors : ::Array(AWS::ChimeSDKVoice::VoiceConnector), "VoiceConnectors"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListVoiceProfileDomainsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListVoiceProfileDomainsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of voice profile domains.
    member voice_profile_domains : ::Array(AWS::ChimeSDKVoice::VoiceProfileDomainSummary), "VoiceProfileDomains"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domains="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  class ListVoiceProfilesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the voice profile domain.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId", ignore_serialize: true, required: true, http: {location: :query, wire: "voice-profile-domain-id"}

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    # The maximum number of results in the request.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    define_shape_methods
  end

  class ListVoiceProfilesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The list of voice profiles.
    member voice_profiles : ::Array(AWS::ChimeSDKVoice::VoiceProfileSummary), "VoiceProfiles"

    # The token used to retrieve the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profiles="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The logging configuration associated with an Amazon Chime SDK Voice
  # Connector. Specifies whether SIP message logs can be sent to Amazon
  # CloudWatch Logs.
  class LoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Boolean that enables sending SIP message logs to Amazon CloudWatch.
    member enable_sip_logs : ::Bool, "EnableSIPLogs"

    # Enables or disables media metrics logging.
    member enable_media_metric_logs : ::Bool, "EnableMediaMetricLogs"

    define_shape_methods
  end

  # The configuration for a call analytics task.
  class MediaInsightsConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Denotes the configuration as enabled or disabled.
    member disabled : ::Bool, "Disabled"

    # The configuration's ARN.
    member configuration_arn : ::String, "ConfigurationArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " disabled="
      @disabled.inspect(io)
      io << ", configuration_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::NetworkType, NetworkType,
    {Ipv4Only, "IPV4_ONLY", ""},
    {DualStack, "DUAL_STACK", ""},
  )

  struct NotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The requested resource couldn't be found.
  class NotFoundException < ServiceError
    json_error NotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::NotificationTarget, NotificationTarget,
    {EventBridge, "EventBridge", ""},
    {Sns, "SNS", ""},
    {Sqs, "SQS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::NumberSelectionBehavior, NumberSelectionBehavior,
    {PreferSticky, "PreferSticky", ""},
    {AvoidSticky, "AvoidSticky", ""},
  )

  # A phone number for which an order has been placed.
  class OrderedPhoneNumber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number, in E.164 format.
    member e164_phone_number : ::String, "E164PhoneNumber"

    # The phone number status.
    member status : (AWS::ChimeSDKVoice::OrderedPhoneNumberStatus | ::String), "Status", converter: AWS::ChimeSDKVoice::Converters::OrderedPhoneNumberStatus

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " e164_phone_number="
      io << "[REDACTED]"
      io << ", status="
      @status.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::OrderedPhoneNumberStatus, OrderedPhoneNumberStatus,
    {Processing, "Processing", ""},
    {Acquired, "Acquired", ""},
    {Failed, "Failed", ""},
  )

  # Origination settings enable your SIP hosts to receive inbound calls
  # using your Amazon Chime SDK Voice Connector.
  #
  # **Note:**
  #
  # The parameters listed below are not required, but you must use at least
  # one.
  class Origination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The call distribution properties defined for your SIP hosts. Valid
    # range: Minimum value of 1. Maximum value of 20. This parameter is not
    # required, but you must specify this parameter or `Disabled`.
    member routes : ::Array(AWS::ChimeSDKVoice::OriginationRoute), "Routes"

    # When origination settings are disabled, inbound calls are not enabled
    # for your Amazon Chime SDK Voice Connector. This parameter is not
    # required, but you must specify this parameter or `Routes`.
    member disabled : ::Bool, "Disabled"

    define_shape_methods
  end

  # Origination routes define call distribution properties for your SIP
  # hosts to receive inbound calls using an Amazon Chime SDK Voice
  # Connector. Limit: Ten origination routes for each Voice Connector.
  #
  # **Note:**
  #
  # The parameters listed below are not required, but you must use at least
  # one.
  class OriginationRoute
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The FQDN or IP address to contact for origination traffic.
    member host : ::String, "Host"

    # The designated origination route port. Defaults to 5060.
    member port : ::Int32, "Port"

    # The protocol to use for the origination route. Encryption-enabled
    # Amazon Chime SDK Voice Connectors use TCP protocol by default.
    member protocol : (AWS::ChimeSDKVoice::OriginationRouteProtocol | ::String), "Protocol", converter: AWS::ChimeSDKVoice::Converters::OriginationRouteProtocol

    # The priority associated with the host, with 1 being the highest
    # priority. Higher priority hosts are attempted first.
    member priority : ::Int32, "Priority"

    # The weight assigned to an origination route. When hosts have equal
    # priority, calls are distributed between them based on their relative
    # weights.
    member weight : ::Int32, "Weight"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::OriginationRouteProtocol, OriginationRouteProtocol,
    {Tcp, "TCP", ""},
    {Udp, "UDP", ""},
  )

  # The phone number and proxy phone number for a participant in an Amazon
  # Chime SDK Voice Connector proxy session.
  class Participant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The participant's phone number.
    member phone_number : ::String, "PhoneNumber"

    # The participant's proxy phone number.
    member proxy_phone_number : ::String, "ProxyPhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ", proxy_phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A phone number used to call an Amazon Chime SDK Voice Connector.
  class PhoneNumber
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number's ID.
    member phone_number_id : ::String, "PhoneNumberId"

    # The phone number, in E.164 format.
    member e164_phone_number : ::String, "E164PhoneNumber"

    member phone_number_arn : ::String, "PhoneNumberArn"

    # The phone number's country. Format: ISO 3166-1 alpha-2.
    member country : ::String, "Country"

    # The phone number's type.
    member type_ : (AWS::ChimeSDKVoice::PhoneNumberType | ::String), "Type", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberType

    # The phone number's product type.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType

    # The phone number's status.
    member status : (AWS::ChimeSDKVoice::PhoneNumberStatus | ::String), "Status", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberStatus

    # The phone number's capabilities.
    member capabilities : AWS::ChimeSDKVoice::PhoneNumberCapabilities, "Capabilities"

    # The phone number's associations.
    member associations : ::Array(AWS::ChimeSDKVoice::PhoneNumberAssociation), "Associations"

    # The outbound calling name associated with the phone number.
    member calling_name : ::String, "CallingName"

    # The outbound calling name status.
    member calling_name_status : (AWS::ChimeSDKVoice::CallingNameStatus | ::String), "CallingNameStatus", converter: AWS::ChimeSDKVoice::Converters::CallingNameStatus

    # The phone number creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated phone number timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The deleted phone number timestamp, in ISO 8601 format.
    member deletion_timestamp : ::Time, "DeletionTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The phone number's order ID.
    member order_id : ::String, "OrderId"

    # The name of the phone number.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ", e164_phone_number="
      io << "[REDACTED]"
      io << ", phone_number_arn="
      @phone_number_arn.inspect(io)
      io << ", country="
      @country.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", associations="
      @associations.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ", calling_name_status="
      @calling_name_status.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", deletion_timestamp="
      @deletion_timestamp.inspect(io)
      io << ", order_id="
      @order_id.inspect(io)
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The phone number associations, such as an Amazon Chime SDK account ID,
  # user ID, Voice Connector ID, or Voice Connector group ID.
  class PhoneNumberAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains the ID for the entity specified in Name.
    member value : ::String, "Value"

    # Defines the association with an Amazon Chime SDK account ID, user ID,
    # Voice Connector ID, or Voice Connector group ID.
    member name : (AWS::ChimeSDKVoice::PhoneNumberAssociationName | ::String), "Name", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberAssociationName

    # The timestamp of the phone number association, in ISO 8601 format.
    member associated_timestamp : ::Time, "AssociatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberAssociationName, PhoneNumberAssociationName,
    {VoiceConnectorId, "VoiceConnectorId", ""},
    {VoiceConnectorGroupId, "VoiceConnectorGroupId", ""},
    {SipRuleId, "SipRuleId", ""},
  )

  # The phone number capabilities for Amazon Chime SDK phone numbers, such
  # as enabled inbound and outbound calling, and text messaging.
  class PhoneNumberCapabilities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Allows or denies inbound calling for the specified phone number.
    member inbound_call : ::Bool, "InboundCall"

    # Allows or denies outbound calling for the specified phone number.
    member outbound_call : ::Bool, "OutboundCall"

    # Allows or denies inbound SMS messaging for the specified phone number.
    member inbound_sms : ::Bool, "InboundSMS"

    # Allows or denies outbound SMS messaging for the specified phone
    # number.
    member outbound_sms : ::Bool, "OutboundSMS"

    # Allows or denies inbound MMS messaging for the specified phone number.
    member inbound_mms : ::Bool, "InboundMMS"

    # Allows or denies inbound MMS messaging for the specified phone number.
    member outbound_mms : ::Bool, "OutboundMMS"

    define_shape_methods
  end

  # The phone number's country.
  class PhoneNumberCountry
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number country code. Format: ISO 3166-1 alpha-2.
    member country_code : ::String, "CountryCode"

    # The supported phone number types.
    member supported_phone_number_types : ::Array((AWS::ChimeSDKVoice::PhoneNumberType | ::String)), "SupportedPhoneNumberTypes", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::PhoneNumberType)

    define_shape_methods
  end

  # If a phone number action fails for one or more of the phone numbers in a
  # request, a list of the failed phone numbers is returned, along with
  # error codes and error messages.
  class PhoneNumberError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The phone number ID for which the action failed.
    member phone_number_id : ::String, "PhoneNumberId"

    # The error code.
    member error_code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "ErrorCode", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    # The error message.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ", error_code="
      @error_code.inspect(io)
      io << ", error_message="
      @error_message.inspect(io)
      io << ">"
    end
  end

  # The details of an Amazon Chime SDK phone number order.
  class PhoneNumberOrder
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the phone order.
    member phone_number_order_id : ::String, "PhoneNumberOrderId"

    # The phone number order product type.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType

    # The status of the phone number order.
    member status : (AWS::ChimeSDKVoice::PhoneNumberOrderStatus | ::String), "Status", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberOrderStatus

    # The type of phone number being ordered, local or toll-free.
    member order_type : (AWS::ChimeSDKVoice::PhoneNumberOrderType | ::String), "OrderType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberOrderType

    # The ordered phone number details, such as the phone number in E.164
    # format and the phone number status.
    member ordered_phone_numbers : ::Array(AWS::ChimeSDKVoice::OrderedPhoneNumber), "OrderedPhoneNumbers"

    # The phone number order creation time stamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated phone number order time stamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The Firm Order Commitment (FOC) date for phone number porting orders.
    # This field is null if a phone number order is not a porting order.
    member foc_date : ::String, "FocDate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_order_id="
      @phone_number_order_id.inspect(io)
      io << ", product_type="
      @product_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", order_type="
      @order_type.inspect(io)
      io << ", ordered_phone_numbers="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", foc_date="
      @foc_date.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberOrderStatus, PhoneNumberOrderStatus,
    {Processing, "Processing", ""},
    {Successful, "Successful", ""},
    {Failed, "Failed", ""},
    {Partial, "Partial", ""},
    {PendingDocuments, "PendingDocuments", ""},
    {Submitted, "Submitted", ""},
    {Foc, "FOC", ""},
    {ChangeRequested, "ChangeRequested", ""},
    {Exception, "Exception", ""},
    {CancelRequested, "CancelRequested", ""},
    {Cancelled, "Cancelled", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberOrderType, PhoneNumberOrderType,
    {New, "New", ""},
    {Porting, "Porting", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberProductType, PhoneNumberProductType,
    {VoiceConnector, "VoiceConnector", ""},
    {SipMediaApplicationDialIn, "SipMediaApplicationDialIn", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberStatus, PhoneNumberStatus,
    {Cancelled, "Cancelled", ""},
    {PortinCancelRequested, "PortinCancelRequested", ""},
    {PortinInProgress, "PortinInProgress", ""},
    {AcquireInProgress, "AcquireInProgress", ""},
    {AcquireFailed, "AcquireFailed", ""},
    {Unassigned, "Unassigned", ""},
    {Assigned, "Assigned", ""},
    {ReleaseInProgress, "ReleaseInProgress", ""},
    {DeleteInProgress, "DeleteInProgress", ""},
    {ReleaseFailed, "ReleaseFailed", ""},
    {DeleteFailed, "DeleteFailed", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::PhoneNumberType, PhoneNumberType,
    {Local, "Local", ""},
    {TollFree, "TollFree", ""},
  )

  # The proxy configuration for an Amazon Chime SDK Voice Connector.
  class Proxy
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The default number of minutes allowed for proxy sessions.
    member default_session_expiry_minutes : ::Int32, "DefaultSessionExpiryMinutes"

    # When true, stops proxy sessions from being created on the specified
    # Amazon Chime SDK Voice Connector.
    member disabled : ::Bool, "Disabled"

    # The phone number to route calls to after a proxy session expires.
    member fall_back_phone_number : ::String, "FallBackPhoneNumber"

    # The countries for proxy phone numbers to be selected from.
    member phone_number_countries : ::Array(::String), "PhoneNumberCountries"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " default_session_expiry_minutes="
      @default_session_expiry_minutes.inspect(io)
      io << ", disabled="
      @disabled.inspect(io)
      io << ", fall_back_phone_number="
      io << "[REDACTED]"
      io << ", phone_number_countries="
      @phone_number_countries.inspect(io)
      io << ">"
    end
  end

  # The proxy session for an Amazon Chime SDK Voice Connector.
  class ProxySession
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId"

    # The proxy session ID.
    member proxy_session_id : ::String, "ProxySessionId"

    # The proxy session name.
    member name : ::String, "Name"

    # The proxy session status.
    member status : (AWS::ChimeSDKVoice::ProxySessionStatus | ::String), "Status", converter: AWS::ChimeSDKVoice::Converters::ProxySessionStatus

    # The number of minutes allowed for the proxy session.
    member expiry_minutes : ::Int32, "ExpiryMinutes"

    # The proxy session capabilities.
    member capabilities : ::Array((AWS::ChimeSDKVoice::Capability | ::String)), "Capabilities", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::Capability)

    # The created time stamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The updated time stamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The ended time stamp, in ISO 8601 format.
    member ended_timestamp : ::Time, "EndedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The proxy session participants.
    member participants : ::Array(AWS::ChimeSDKVoice::Participant), "Participants"

    # The preference for proxy phone number reuse, or stickiness, between
    # the same participants across sessions.
    member number_selection_behavior : (AWS::ChimeSDKVoice::NumberSelectionBehavior | ::String), "NumberSelectionBehavior", converter: AWS::ChimeSDKVoice::Converters::NumberSelectionBehavior

    # The preference for matching the country or area code of the proxy
    # phone number with that of the first participant.
    member geo_match_level : (AWS::ChimeSDKVoice::GeoMatchLevel | ::String), "GeoMatchLevel", converter: AWS::ChimeSDKVoice::Converters::GeoMatchLevel

    # The country and area code for the proxy phone number.
    member geo_match_params : AWS::ChimeSDKVoice::GeoMatchParams, "GeoMatchParams"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", proxy_session_id="
      @proxy_session_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", expiry_minutes="
      @expiry_minutes.inspect(io)
      io << ", capabilities="
      @capabilities.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", ended_timestamp="
      @ended_timestamp.inspect(io)
      io << ", participants="
      io << "[REDACTED]"
      io << ", number_selection_behavior="
      @number_selection_behavior.inspect(io)
      io << ", geo_match_level="
      @geo_match_level.inspect(io)
      io << ", geo_match_params="
      @geo_match_params.inspect(io)
      io << ">"
    end
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::ProxySessionStatus, ProxySessionStatus,
    {Open, "Open", ""},
    {InProgress, "InProgress", ""},
    {Closed, "Closed", ""},
  )

  class PutSipMediaApplicationAlexaSkillConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    # The Alexa Skill configuration.
    member sip_media_application_alexa_skill_configuration : AWS::ChimeSDKVoice::SipMediaApplicationAlexaSkillConfiguration, "SipMediaApplicationAlexaSkillConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_id="
      @sip_media_application_id.inspect(io)
      io << ", sip_media_application_alexa_skill_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSipMediaApplicationAlexaSkillConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Returns the Alexa Skill configuration.
    member sip_media_application_alexa_skill_configuration : AWS::ChimeSDKVoice::SipMediaApplicationAlexaSkillConfiguration, "SipMediaApplicationAlexaSkillConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_alexa_skill_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutSipMediaApplicationLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    # The logging configuration for the specified SIP media application.
    member sip_media_application_logging_configuration : AWS::ChimeSDKVoice::SipMediaApplicationLoggingConfiguration, "SipMediaApplicationLoggingConfiguration"

    define_shape_methods
  end

  class PutSipMediaApplicationLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated logging configuration for the specified SIP media
    # application.
    member sip_media_application_logging_configuration : AWS::ChimeSDKVoice::SipMediaApplicationLoggingConfiguration, "SipMediaApplicationLoggingConfiguration"

    define_shape_methods
  end

  class PutVoiceConnectorEmergencyCallingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The configuration being updated.
    member emergency_calling_configuration : AWS::ChimeSDKVoice::EmergencyCallingConfiguration, "EmergencyCallingConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", emergency_calling_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorEmergencyCallingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated configuration.
    member emergency_calling_configuration : AWS::ChimeSDKVoice::EmergencyCallingConfiguration, "EmergencyCallingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " emergency_calling_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorExternalSystemsConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the Voice Connector for which to add the external system
    # configuration.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # The session border controllers to use.
    member session_border_controller_types : ::Array((AWS::ChimeSDKVoice::SessionBorderControllerType | ::String)), "SessionBorderControllerTypes", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::SessionBorderControllerType)

    # The contact center system to use.
    member contact_center_system_types : ::Array((AWS::ChimeSDKVoice::ContactCenterSystemType | ::String)), "ContactCenterSystemTypes", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::ContactCenterSystemType)

    define_shape_methods
  end

  class PutVoiceConnectorExternalSystemsConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains information about an external systems
    # configuration for a Voice Connector.
    member external_systems_configuration : AWS::ChimeSDKVoice::ExternalSystemsConfiguration, "ExternalSystemsConfiguration"

    define_shape_methods
  end

  class PutVoiceConnectorLoggingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The logging configuration being updated.
    member logging_configuration : AWS::ChimeSDKVoice::LoggingConfiguration, "LoggingConfiguration", required: true

    define_shape_methods
  end

  class PutVoiceConnectorLoggingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated logging configuration.
    member logging_configuration : AWS::ChimeSDKVoice::LoggingConfiguration, "LoggingConfiguration"

    define_shape_methods
  end

  class PutVoiceConnectorOriginationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The origination settings being updated.
    member origination : AWS::ChimeSDKVoice::Origination, "Origination", required: true

    define_shape_methods
  end

  class PutVoiceConnectorOriginationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated origination settings.
    member origination : AWS::ChimeSDKVoice::Origination, "Origination"

    define_shape_methods
  end

  class PutVoiceConnectorProxyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The default number of minutes allowed for proxy session.
    member default_session_expiry_minutes : ::Int32, "DefaultSessionExpiryMinutes", required: true

    # **Required.**
    # The countries for proxy phone numbers to be selected from.
    member phone_number_pool_countries : ::Array(::String), "PhoneNumberPoolCountries", required: true

    # The phone number to route calls to after a proxy session expires.
    member fall_back_phone_number : ::String, "FallBackPhoneNumber"

    # When true, stops proxy sessions from being created on the specified
    # Amazon Chime SDK Voice Connector.
    member disabled : ::Bool, "Disabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", default_session_expiry_minutes="
      @default_session_expiry_minutes.inspect(io)
      io << ", phone_number_pool_countries="
      @phone_number_pool_countries.inspect(io)
      io << ", fall_back_phone_number="
      io << "[REDACTED]"
      io << ", disabled="
      @disabled.inspect(io)
      io << ">"
    end
  end

  class PutVoiceConnectorProxyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The proxy configuration details.
    member proxy : AWS::ChimeSDKVoice::Proxy, "Proxy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorStreamingConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The streaming settings being updated.
    member streaming_configuration : AWS::ChimeSDKVoice::StreamingConfiguration, "StreamingConfiguration", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", streaming_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorStreamingConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated streaming settings.
    member streaming_configuration : AWS::ChimeSDKVoice::StreamingConfiguration, "StreamingConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " streaming_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorTerminationCredentialsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # The termination credentials being updated.
    member credentials : ::Array(AWS::ChimeSDKVoice::Credential), "Credentials"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", credentials="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorTerminationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The termination settings to be updated.
    member termination : AWS::ChimeSDKVoice::Termination, "Termination", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_connector_id="
      @voice_connector_id.inspect(io)
      io << ", termination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class PutVoiceConnectorTerminationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated termination settings.
    member termination : AWS::ChimeSDKVoice::Termination, "Termination"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " termination="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request exceeds the resource limit.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class RestorePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the phone number being restored.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class RestorePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The restored phone number.
    member phone_number : AWS::ChimeSDKVoice::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class SearchAvailablePhoneNumbersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Confines a search to just the phone numbers associated with the
    # specified area code.
    member area_code : ::String, "AreaCode", ignore_serialize: true, http: {location: :query, wire: "area-code"}

    # Confines a search to just the phone numbers associated with the
    # specified city.
    member city : ::String, "City", ignore_serialize: true, http: {location: :query, wire: "city"}

    # Confines a search to just the phone numbers associated with the
    # specified country.
    member country : ::String, "Country", ignore_serialize: true, http: {location: :query, wire: "country"}

    # Confines a search to just the phone numbers associated with the
    # specified state.
    member state : ::String, "State", ignore_serialize: true, http: {location: :query, wire: "state"}

    # Confines a search to just the phone numbers associated with the
    # specified toll-free prefix.
    member toll_free_prefix : ::String, "TollFreePrefix", ignore_serialize: true, http: {location: :query, wire: "toll-free-prefix"}

    # Confines a search to just the phone numbers associated with the
    # specified phone number type, either **local** or **toll-free**.
    member phone_number_type : (AWS::ChimeSDKVoice::PhoneNumberType | ::String), "PhoneNumberType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberType, ignore_serialize: true, http: {location: :query, wire: "phone-number-type"}

    # The maximum number of results to return.
    member max_results : ::Int32, "MaxResults", ignore_serialize: true, http: {location: :query, wire: "max-results"}

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken", ignore_serialize: true, http: {location: :query, wire: "next-token"}

    define_shape_methods
  end

  class SearchAvailablePhoneNumbersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Confines a search to just the phone numbers in the E.164 format.
    member e164_phone_numbers : ::Array(::String), "E164PhoneNumbers"

    # The token used to return the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " e164_phone_numbers="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A structure that contains the configuration settings for server-side
  # encryption.
  #
  # **Note:**
  #
  # We only support symmetric keys. Do not use asymmetric or HMAC keys, or
  # KMS aliases.
  class ServerSideEncryptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the KMS key used to encrypt the enrollment data in a voice
    # profile domain. Asymmetric customer managed keys are not supported.
    member kms_key_arn : ::String, "KmsKeyArn", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " kms_key_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceFailureExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service encountered an unexpected error.
  class ServiceFailureException < ServiceError
    json_error ServiceFailureExceptionPayload, message: message, message_key: "Message"
  end

  struct ServiceUnavailableExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The service is currently unavailable.
  class ServiceUnavailableException < ServiceError
    json_error ServiceUnavailableExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::SessionBorderControllerType, SessionBorderControllerType,
    {RibbonSbc, "RIBBON_SBC", ""},
    {OracleAcmePacketSbc, "ORACLE_ACME_PACKET_SBC", ""},
    {AvayaSbce, "AVAYA_SBCE", ""},
    {CiscoUnifiedBorderElement, "CISCO_UNIFIED_BORDER_ELEMENT", ""},
    {AudiocodesMediantSbc, "AUDIOCODES_MEDIANT_SBC", ""},
  )

  # The details of the SIP media application, including name and endpoints.
  # An AWS account can have multiple SIP media applications.
  class SipMediaApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A SIP media application's ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId"

    # The AWS Region in which the SIP media application is created.
    member aws_region : ::String, "AwsRegion"

    # The SIP media application's name.
    member name : ::String, "Name"

    # List of endpoints for a SIP media application. Currently, only one
    # endpoint per SIP media application is permitted.
    member endpoints : ::Array(AWS::ChimeSDKVoice::SipMediaApplicationEndpoint), "Endpoints"

    # The SIP media application creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the SIP media application was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the SIP media application.
    member sip_media_application_arn : ::String, "SipMediaApplicationArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_id="
      @sip_media_application_id.inspect(io)
      io << ", aws_region="
      @aws_region.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", sip_media_application_arn="
      @sip_media_application_arn.inspect(io)
      io << ">"
    end
  end

  # The Alexa Skill configuration of a SIP media application.
  #
  # **Important:**
  #
  # Due to changes made by the Amazon Alexa service, this data type is no
  # longer available for use. For more information, refer to the [Alexa
  # Smart
  # Properties](https://developer.amazon.com/en-US/alexa/alexasmartproperties)
  # page.
  class SipMediaApplicationAlexaSkillConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The status of the Alexa Skill configuration.
    member alexa_skill_status : (AWS::ChimeSDKVoice::AlexaSkillStatus | ::String), "AlexaSkillStatus", converter: AWS::ChimeSDKVoice::Converters::AlexaSkillStatus, required: true

    # **Required.**
    # The ID of the Alexa Skill configuration.
    member alexa_skill_ids : ::Array(::String), "AlexaSkillIds", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " alexa_skill_status="
      @alexa_skill_status.inspect(io)
      io << ", alexa_skill_ids="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A `Call` instance for a SIP media application.
  class SipMediaApplicationCall
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The call's transaction ID.
    member transaction_id : ::String, "TransactionId"

    define_shape_methods
  end

  # The endpoint assigned to a SIP media application.
  class SipMediaApplicationEndpoint
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Valid Amazon Resource Name (ARN) of the Lambda function, version, or
    # alias. The function must be created in the same AWS Region as the SIP
    # media application.
    member lambda_arn : ::String, "LambdaArn"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " lambda_arn="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The logging configuration of a SIP media application.
  class SipMediaApplicationLoggingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # Enables message logging for the specified SIP media application.
    member enable_sip_media_application_message_logs : ::Bool, "EnableSipMediaApplicationMessageLogs"

    define_shape_methods
  end

  # The details of a SIP rule, including name, triggers, and target
  # applications. An AWS account can have multiple SIP rules.
  class SipRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A SIP rule's ID.
    member sip_rule_id : ::String, "SipRuleId"

    # A SIP rule's name.
    member name : ::String, "Name"

    # Indicates whether the SIP rule is enabled or disabled. You must
    # disable a rule before you can delete it.
    member disabled : ::Bool, "Disabled"

    # The type of trigger set for a SIP rule, either a phone number or a URI
    # request host name.
    member trigger_type : (AWS::ChimeSDKVoice::SipRuleTriggerType | ::String), "TriggerType", converter: AWS::ChimeSDKVoice::Converters::SipRuleTriggerType

    # The value set for a SIP rule's trigger type. Either a phone number or
    # a URI hostname.
    member trigger_value : ::String, "TriggerValue"

    # The target SIP media application and other details, such as priority
    # and AWS Region, to be specified in the SIP rule. Only one SIP rule per
    # AWS Region can be provided.
    member target_applications : ::Array(AWS::ChimeSDKVoice::SipRuleTargetApplication), "TargetApplications"

    # The time at which the SIP rule was created, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the SIP rule was updated, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A target SIP media application and other details, such as priority and
  # AWS Region, to be specified in the SIP rule. Only one SIP rule per AWS
  # Region can be provided.
  class SipRuleTargetApplication
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The ID of a rule's target SIP media application.
    member sip_media_application_id : ::String, "SipMediaApplicationId"

    # The priority setting of a rule's target SIP media application.
    member priority : ::Int32, "Priority"

    # The AWS Region of a rule's target SIP media application.
    member aws_region : ::String, "AwsRegion"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::SipRuleTriggerType, SipRuleTriggerType,
    {ToPhoneNumber, "ToPhoneNumber", ""},
    {RequestUriHostname, "RequestUriHostname", ""},
  )

  # The details of a speaker search task.
  class SpeakerSearchDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The result value in the speaker search details.
    member results : ::Array(AWS::ChimeSDKVoice::SpeakerSearchResult), "Results"

    # The status of a voice print generation operation,
    # `VoiceprintGenerationSuccess` or `VoiceprintGenerationFailure`..
    member voiceprint_generation_status : ::String, "VoiceprintGenerationStatus"

    define_shape_methods
  end

  # The result of a speaker search analysis.
  class SpeakerSearchResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The confidence score in the speaker search analysis.
    member confidence_score : ::Float32, "ConfidenceScore", default: 0.0_f32, converter: AWS::JSON::Float32Converter

    # The voice profile ID.
    member voice_profile_id : ::String, "VoiceProfileId"

    define_shape_methods
  end

  # A representation of an asynchronous request to perform speaker search
  # analysis on a Voice Connector call.
  class SpeakerSearchTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The speaker search task ID.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId"

    # The status of the speaker search task, `IN_QUEUE`, `IN_PROGRESS`,
    # `PARTIAL_SUCCESS`, `SUCCEEDED`, `FAILED`, or `STOPPED`.
    member speaker_search_task_status : ::String, "SpeakerSearchTaskStatus"

    # The call details of a speaker search task.
    member call_details : AWS::ChimeSDKVoice::CallDetails, "CallDetails"

    # The details of a speaker search task.
    member speaker_search_details : AWS::ChimeSDKVoice::SpeakerSearchDetails, "SpeakerSearchDetails"

    # The time at which a speaker search task was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a speaker search task was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the speaker search task began.
    member started_timestamp : ::Time, "StartedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # A detailed message about the status of a speaker search.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  class StartSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The transaction ID of the call being analyzed.
    member transaction_id : ::String, "TransactionId", required: true

    # **Required.**
    # The ID of the voice profile domain that will store the voice profile.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId", required: true

    # The unique identifier for the client request. Use a different token
    # for different speaker search tasks.
    member client_request_token : ::String, "ClientRequestToken"

    # Specifies which call leg to stream for speaker search.
    member call_leg : (AWS::ChimeSDKVoice::CallLegType | ::String), "CallLeg", converter: AWS::ChimeSDKVoice::Converters::CallLegType

    define_shape_methods
  end

  class StartSpeakerSearchTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the speaker search task.
    member speaker_search_task : AWS::ChimeSDKVoice::SpeakerSearchTask, "SpeakerSearchTask"

    define_shape_methods
  end

  class StartVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The transaction ID.
    member transaction_id : ::String, "TransactionId", required: true

    # **Required.**
    # The language code.
    member language_code : (AWS::ChimeSDKVoice::LanguageCode | ::String), "LanguageCode", converter: AWS::ChimeSDKVoice::Converters::LanguageCode, required: true

    # The unique identifier for the client request. Use a different token
    # for different voice tone analysis tasks.
    member client_request_token : ::String, "ClientRequestToken"

    define_shape_methods
  end

  class StartVoiceToneAnalysisTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The details of the voice tone analysis task.
    member voice_tone_analysis_task : AWS::ChimeSDKVoice::VoiceToneAnalysisTask, "VoiceToneAnalysisTask"

    define_shape_methods
  end

  class StopSpeakerSearchTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The speaker search task ID.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "SpeakerSearchTaskId"}

    define_shape_methods
  end

  class StopVoiceToneAnalysisTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceToneAnalysisTaskId"}

    define_shape_methods
  end

  # The streaming configuration associated with an Amazon Chime SDK Voice
  # Connector. Specifies whether media streaming is enabled for sending to
  # Amazon Kinesis, and shows the retention period for the Amazon Kinesis
  # data, in hours.
  class StreamingConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The amount of time, in hours, to the Kinesis data.
    member data_retention_in_hours : ::Int32, "DataRetentionInHours", required: true

    # **Required.**
    # When true, streaming to Kinesis is off.
    member disabled : ::Bool, "Disabled", required: true

    # The streaming notification targets.
    member streaming_notification_targets : ::Array(AWS::ChimeSDKVoice::StreamingNotificationTarget), "StreamingNotificationTargets"

    # The call analytics configuration.
    member media_insights_configuration : AWS::ChimeSDKVoice::MediaInsightsConfiguration, "MediaInsightsConfiguration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " data_retention_in_hours="
      @data_retention_in_hours.inspect(io)
      io << ", disabled="
      @disabled.inspect(io)
      io << ", streaming_notification_targets="
      @streaming_notification_targets.inspect(io)
      io << ", media_insights_configuration="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The target recipient for a streaming configuration notification.
  class StreamingNotificationTarget
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The streaming notification target.
    member notification_target : (AWS::ChimeSDKVoice::NotificationTarget | ::String), "NotificationTarget", converter: AWS::ChimeSDKVoice::Converters::NotificationTarget

    define_shape_methods
  end

  # Describes a tag applied to a resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The tag's key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The tag's value.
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
    # The ARN of the resource being tagged.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of the tags being added to the resource.
    member tags : ::Array(AWS::ChimeSDKVoice::Tag), "Tags", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      io << "[REDACTED]"
      io << ", tags="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Termination settings enable SIP hosts to make outbound calls using an
  # Amazon Chime SDK Voice Connector.
  class Termination
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The limit on calls per second. Max value based on account service
    # quota. Default value of 1.
    member cps_limit : ::Int32, "CpsLimit"

    # The default outbound calling number.
    member default_phone_number : ::String, "DefaultPhoneNumber"

    # The countries to which calls are allowed, in ISO 3166-1 alpha-2
    # format. Required.
    member calling_regions : ::Array(::String), "CallingRegions"

    # The IP addresses allowed to make calls, in CIDR format.
    member cidr_allowed_list : ::Array(::String), "CidrAllowedList"

    # When termination is disabled, outbound calls cannot be made.
    member disabled : ::Bool, "Disabled"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " cps_limit="
      @cps_limit.inspect(io)
      io << ", default_phone_number="
      io << "[REDACTED]"
      io << ", calling_regions="
      @calling_regions.inspect(io)
      io << ", cidr_allowed_list="
      @cidr_allowed_list.inspect(io)
      io << ", disabled="
      @disabled.inspect(io)
      io << ">"
    end
  end

  # The termination health details, including the source IP address and
  # timestamp of the last successful `SIP OPTIONS` message from your SIP
  # infrastructure.
  class TerminationHealth
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The timestamp, in ISO 8601 format.
    member timestamp : ::Time, "Timestamp", converter: AWS::JSON::DateTimeStringConverter

    # The source IP address.
    member source : ::String, "Source"

    define_shape_methods
  end

  struct ThrottledClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The number of customer requests exceeds the request rate limit.
  class ThrottledClientException < ServiceError
    json_error ThrottledClientExceptionPayload, message: message, message_key: "Message"
  end

  struct UnauthorizedClientExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # The client isn't authorized to request a resource.
  class UnauthorizedClientException < ServiceError
    json_error UnauthorizedClientExceptionPayload, message: message, message_key: "Message"
  end

  struct UnprocessableEntityExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member code : (AWS::ChimeSDKVoice::ErrorCode | ::String), "Code", converter: AWS::ChimeSDKVoice::Converters::ErrorCode

    member message : ::String, "Message"

    define_shape_methods
  end

  # A well-formed request couldn't be followed due to semantic errors.
  class UnprocessableEntityException < ServiceError
    json_error UnprocessableEntityExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ARN of the resource having its tags removed.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The keys of the tags being removed from the resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_arn="
      io << "[REDACTED]"
      io << ", tag_keys="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateGlobalSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector settings.
    member voice_connector : AWS::ChimeSDKVoice::VoiceConnectorSettings, "VoiceConnector", required: true

    define_shape_methods
  end

  class UpdatePhoneNumberRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID.
    member phone_number_id : ::String, "PhoneNumberId", ignore_serialize: true, required: true, http: {location: :label, wire: "PhoneNumberId"}

    # The product type.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType

    # The outbound calling name associated with the phone number.
    member calling_name : ::String, "CallingName"

    # Specifies the updated name assigned to one or more phone numbers.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ", product_type="
      @product_type.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The phone number ID, product type, or calling name fields to update,
  # used with the BatchUpdatePhoneNumber and UpdatePhoneNumber actions.
  class UpdatePhoneNumberRequestItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The phone number ID to update.
    member phone_number_id : ::String, "PhoneNumberId", required: true

    # The product type to update.
    member product_type : (AWS::ChimeSDKVoice::PhoneNumberProductType | ::String), "ProductType", converter: AWS::ChimeSDKVoice::Converters::PhoneNumberProductType

    # The outbound calling name to update.
    member calling_name : ::String, "CallingName"

    # The name of the phone number.
    member name : ::String, "Name"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number_id="
      io << "[REDACTED]"
      io << ", product_type="
      @product_type.inspect(io)
      io << ", calling_name="
      io << "[REDACTED]"
      io << ", name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePhoneNumberResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated phone number details.
    member phone_number : AWS::ChimeSDKVoice::PhoneNumber, "PhoneNumber"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " phone_number="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdatePhoneNumberSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The default outbound calling name for the account.
    member calling_name : ::String, "CallingName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " calling_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateProxySessionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The proxy session ID.
    member proxy_session_id : ::String, "ProxySessionId", ignore_serialize: true, required: true, http: {location: :label, wire: "ProxySessionId"}

    # **Required.**
    # The proxy session capabilities.
    member capabilities : ::Array((AWS::ChimeSDKVoice::Capability | ::String)), "Capabilities", converter: ::JSON::ArrayConverter(AWS::ChimeSDKVoice::Converters::Capability), required: true

    # The number of minutes allowed for the proxy session.
    member expiry_minutes : ::Int32, "ExpiryMinutes"

    define_shape_methods
  end

  class UpdateProxySessionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated proxy session details.
    member proxy_session : AWS::ChimeSDKVoice::ProxySession, "ProxySession"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " proxy_session="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSipMediaApplicationCallRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The ID of the SIP media application handling the call.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    # **Required.**
    # The ID of the call transaction.
    member transaction_id : ::String, "TransactionId", ignore_serialize: true, required: true, http: {location: :label, wire: "TransactionId"}

    # **Required.**
    # Arguments made available to the Lambda function as part of the
    # `CALL_UPDATE_REQUESTED` event. Can contain 0-20 key-value pairs.
    member arguments : ::Hash(::String, ::String), "Arguments", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_id="
      @sip_media_application_id.inspect(io)
      io << ", transaction_id="
      @transaction_id.inspect(io)
      io << ", arguments="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSipMediaApplicationCallResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A `Call` instance for a SIP media application.
    member sip_media_application_call : AWS::ChimeSDKVoice::SipMediaApplicationCall, "SipMediaApplicationCall"

    define_shape_methods
  end

  class UpdateSipMediaApplicationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP media application ID.
    member sip_media_application_id : ::String, "SipMediaApplicationId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipMediaApplicationId"}

    # The new name for the specified SIP media application.
    member name : ::String, "Name"

    # The new set of endpoints for the specified SIP media application.
    member endpoints : ::Array(AWS::ChimeSDKVoice::SipMediaApplicationEndpoint), "Endpoints"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application_id="
      @sip_media_application_id.inspect(io)
      io << ", name="
      @name.inspect(io)
      io << ", endpoints="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSipMediaApplicationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated SIP media application’s details.
    member sip_media_application : AWS::ChimeSDKVoice::SipMediaApplication, "SipMediaApplication"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " sip_media_application="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateSipRuleRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The SIP rule ID.
    member sip_rule_id : ::String, "SipRuleId", ignore_serialize: true, required: true, http: {location: :label, wire: "SipRuleId"}

    # **Required.**
    # The new name for the specified SIP rule.
    member name : ::String, "Name", required: true

    # The new value that indicates whether the rule is disabled.
    member disabled : ::Bool, "Disabled"

    # The new list of target applications.
    member target_applications : ::Array(AWS::ChimeSDKVoice::SipRuleTargetApplication), "TargetApplications"

    define_shape_methods
  end

  class UpdateSipRuleResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated SIP rule details.
    member sip_rule : AWS::ChimeSDKVoice::SipRule, "SipRule"

    define_shape_methods
  end

  class UpdateVoiceConnectorGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorGroupId"}

    # **Required.**
    # The name of the Voice Connector group.
    member name : ::String, "Name", required: true

    # **Required.**
    # The `VoiceConnectorItems` to associate with the Voice Connector group.
    member voice_connector_items : ::Array(AWS::ChimeSDKVoice::VoiceConnectorItem), "VoiceConnectorItems", required: true

    member call_distribution_type : (AWS::ChimeSDKVoice::CallDistributionType | ::String), "CallDistributionType", converter: AWS::ChimeSDKVoice::Converters::CallDistributionType

    define_shape_methods
  end

  class UpdateVoiceConnectorGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Voice Connector group.
    member voice_connector_group : AWS::ChimeSDKVoice::VoiceConnectorGroup, "VoiceConnectorGroup"

    define_shape_methods
  end

  class UpdateVoiceConnectorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceConnectorId"}

    # **Required.**
    # The name of the Voice Connector.
    member name : ::String, "Name", required: true

    # **Required.**
    # When enabled, requires encryption for the Voice Connector.
    member require_encryption : ::Bool, "RequireEncryption", required: true

    define_shape_methods
  end

  class UpdateVoiceConnectorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated Voice Connector details.
    member voice_connector : AWS::ChimeSDKVoice::VoiceConnector, "VoiceConnector"

    define_shape_methods
  end

  class UpdateVoiceProfileDomainRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The domain ID.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileDomainId"}

    # The name of the voice profile domain.
    member name : ::String, "Name"

    # The description of the voice profile domain.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateVoiceProfileDomainResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated details of the voice profile domain.
    member voice_profile_domain : AWS::ChimeSDKVoice::VoiceProfileDomain, "VoiceProfileDomain"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domain="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class UpdateVoiceProfileRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The profile ID.
    member voice_profile_id : ::String, "VoiceProfileId", ignore_serialize: true, required: true, http: {location: :label, wire: "VoiceProfileId"}

    # **Required.**
    # The ID of the speaker search task.
    member speaker_search_task_id : ::String, "SpeakerSearchTaskId", required: true

    define_shape_methods
  end

  class UpdateVoiceProfileResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The updated voice profile settings.
    member voice_profile : AWS::ChimeSDKVoice::VoiceProfile, "VoiceProfile"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateE911AddressRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The AWS account ID.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # **Required.**
    # The address street number, such as `200` or `2121`.
    member street_number : ::String, "StreetNumber", required: true

    # **Required.**
    # The address street information, such as `8th Avenue`.
    member street_info : ::String, "StreetInfo", required: true

    # **Required.**
    # The address city, such as `Portland`.
    member city : ::String, "City", required: true

    # **Required.**
    # The address state, such as `ME`.
    member state : ::String, "State", required: true

    # **Required.**
    # The country in the address being validated as two-letter country code
    # in ISO 3166-1 alpha-2 format, such as `US`. For more information, see
    # [ISO 3166-1 alpha-2](https://en.wikipedia.org/wiki/ISO_3166-1_alpha-2)
    # in Wikipedia.
    member country : ::String, "Country", required: true

    # **Required.**
    # The dress postal code, such `04352`.
    member postal_code : ::String, "PostalCode", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_account_id="
      @aws_account_id.inspect(io)
      io << ", street_number="
      io << "[REDACTED]"
      io << ", street_info="
      io << "[REDACTED]"
      io << ", city="
      io << "[REDACTED]"
      io << ", state="
      io << "[REDACTED]"
      io << ", country="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  class ValidateE911AddressResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number indicating the result of address validation.
    #
    # Each possible result is defined as follows:
    #
    # - `0` - Address validation succeeded.
    # - `1` - Address validation succeeded. The address was a close enough
    #   match and has been corrected as part of the address object.
    # - `2` - Address validation failed. You should re-submit the validation
    #   request with candidates from the `CandidateAddressList` result, if
    #   it's a close match.
    member validation_result : ::Int32, "ValidationResult", default: 0

    # The ID that represents the address.
    member address_external_id : ::String, "AddressExternalId"

    # The validated address.
    member address : AWS::ChimeSDKVoice::Address, "Address"

    # The list of address suggestions..
    member candidate_address_list : ::Array(AWS::ChimeSDKVoice::CandidateAddress), "CandidateAddressList"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " validation_result="
      @validation_result.inspect(io)
      io << ", address_external_id="
      @address_external_id.inspect(io)
      io << ", address="
      io << "[REDACTED]"
      io << ", candidate_address_list="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The Amazon Chime SDK Voice Connector configuration, including outbound
  # host name and encryption settings.
  class VoiceConnector
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Voice Connector's ID.
    member voice_connector_id : ::String, "VoiceConnectorId"

    # The AWS Region in which the Voice Connector is created. Default:
    # us-east-1.
    member aws_region : (AWS::ChimeSDKVoice::VoiceConnectorAwsRegion | ::String), "AwsRegion", converter: AWS::ChimeSDKVoice::Converters::VoiceConnectorAwsRegion

    # The Voice Connector's name.
    member name : ::String, "Name"

    # The outbound host name for the Voice Connector.
    member outbound_host_name : ::String, "OutboundHostName"

    # Enables or disables encryption for the Voice Connector.
    member require_encryption : ::Bool, "RequireEncryption"

    # The Voice Connector's creation timestamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The Voice Connector's updated timestamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the Voice Connector.
    member voice_connector_arn : ::String, "VoiceConnectorArn"

    # The connectors for use with Connect Customer.
    member integration_type : (AWS::ChimeSDKVoice::VoiceConnectorIntegrationType | ::String), "IntegrationType", converter: AWS::ChimeSDKVoice::Converters::VoiceConnectorIntegrationType

    # The type of network for the Voice Connector.
    member network_type : (AWS::ChimeSDKVoice::NetworkType | ::String), "NetworkType", converter: AWS::ChimeSDKVoice::Converters::NetworkType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::VoiceConnectorAwsRegion, VoiceConnectorAwsRegion,
    {UsEast1, "us-east-1", ""},
    {UsWest2, "us-west-2", ""},
    {CaCentral1, "ca-central-1", ""},
    {EuCentral1, "eu-central-1", ""},
    {EuWest1, "eu-west-1", ""},
    {EuWest2, "eu-west-2", ""},
    {ApNortheast2, "ap-northeast-2", ""},
    {ApNortheast1, "ap-northeast-1", ""},
    {ApSoutheast1, "ap-southeast-1", ""},
    {ApSoutheast2, "ap-southeast-2", ""},
  )

  # The Amazon Chime SDK Voice Connector group configuration, including
  # associated Voice Connectors. You can include Voice Connectors from
  # different AWS Regions in a group. This creates a fault tolerant
  # mechanism for fallback in case of availability events.
  class VoiceConnectorGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of a Voice Connector group.
    member voice_connector_group_id : ::String, "VoiceConnectorGroupId"

    # The name of a Voice Connector group.
    member name : ::String, "Name"

    # The Voice Connectors to which you route inbound calls.
    member voice_connector_items : ::Array(AWS::ChimeSDKVoice::VoiceConnectorItem), "VoiceConnectorItems"

    # The Voice Connector group's creation time stamp, in ISO 8601 format.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The Voice Connector group's creation time stamp, in ISO 8601 format.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The ARN of the Voice Connector group.
    member voice_connector_group_arn : ::String, "VoiceConnectorGroupArn"

    member call_distribution_type : (AWS::ChimeSDKVoice::CallDistributionType | ::String), "CallDistributionType", converter: AWS::ChimeSDKVoice::Converters::CallDistributionType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ChimeSDKVoice::VoiceConnectorIntegrationType, VoiceConnectorIntegrationType,
    {ConnectCallTransferConnector, "CONNECT_CALL_TRANSFER_CONNECTOR", ""},
    {ConnectAnalyticsConnector, "CONNECT_ANALYTICS_CONNECTOR", ""},
  )

  # For Amazon Chime SDK Voice Connector groups, the Amazon Chime SDK Voice
  # Connectors to which you route inbound calls. Includes priority
  # configuration settings. Limit: 3 VoiceConnectorItems per Voice Connector
  # group.
  class VoiceConnectorItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # **Required.**
    # The Voice Connector ID.
    member voice_connector_id : ::String, "VoiceConnectorId", required: true

    # The priority setting of a Voice Connector item. Calls are routed to
    # hosts in priority order, with 1 as the highest priority. When hosts
    # have equal priority, the system distributes calls among them based on
    # their relative weight.
    member priority : ::Int32, "Priority", default: 1

    define_shape_methods
  end

  # The Amazon Chime SDK Voice Connector settings. Includes any Amazon S3
  # buckets designated for storing call detail records.
  class VoiceConnectorSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::Http

    # The S3 bucket that stores the Voice Connector's call detail records.
    member cdr_bucket : ::String, "CdrBucket"

    define_shape_methods
  end

  # The combination of a voice print and caller ID.
  class VoiceProfile
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice profile.
    member voice_profile_id : ::String, "VoiceProfileId"

    # The ARN of the voice profile.
    member voice_profile_arn : ::String, "VoiceProfileArn"

    # The ID of the domain that contains the voice profile.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId"

    # The time at which the voice profile was created and enrolled.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the voice profile was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a voice profile expires unless you re-enroll the
    # caller via the `UpdateVoiceProfile` API.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_id="
      @voice_profile_id.inspect(io)
      io << ", voice_profile_arn="
      io << "[REDACTED]"
      io << ", voice_profile_domain_id="
      @voice_profile_domain_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", expiration_timestamp="
      @expiration_timestamp.inspect(io)
      io << ">"
    end
  end

  # A collection of voice profiles.
  class VoiceProfileDomain
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice profile domain.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId"

    # The voice profile domain's Amazon Resource Number (ARN).
    member voice_profile_domain_arn : ::String, "VoiceProfileDomainArn"

    # The name of the voice profile domain.
    member name : ::String, "Name"

    # The description of the voice profile domain.
    member description : ::String, "Description"

    # A structure that contains the configuration settings for server-side
    # encryption.
    member server_side_encryption_configuration : AWS::ChimeSDKVoice::ServerSideEncryptionConfiguration, "ServerSideEncryptionConfiguration"

    # The time at which the voice profile domain was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the voice profile was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domain_id="
      @voice_profile_domain_id.inspect(io)
      io << ", voice_profile_domain_arn="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", server_side_encryption_configuration="
      io << "[REDACTED]"
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  # A high-level overview of a voice profile domain.
  class VoiceProfileDomainSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice profile domain summary.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId"

    # The ARN of a voice profile in a voice profile domain summary.
    member voice_profile_domain_arn : ::String, "VoiceProfileDomainArn"

    # The name of the voice profile domain summary.
    member name : ::String, "Name"

    # Describes the voice profile domain summary.
    member description : ::String, "Description"

    # The time at which the voice profile domain summary was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which the voice profile domain summary was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_domain_id="
      @voice_profile_domain_id.inspect(io)
      io << ", voice_profile_domain_arn="
      io << "[REDACTED]"
      io << ", name="
      @name.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ">"
    end
  end

  # A high-level summary of a voice profile.
  class VoiceProfileSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice profile in a voice profile summary.
    member voice_profile_id : ::String, "VoiceProfileId"

    # The ARN of the voice profile in a voice profile summary.
    member voice_profile_arn : ::String, "VoiceProfileArn"

    # The ID of the voice profile domain in a voice profile summary.
    member voice_profile_domain_id : ::String, "VoiceProfileDomainId"

    # The time at which a voice profile summary was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a voice profile summary was last updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # Extends the life of the voice profile. You can use
    # `UpdateVoiceProfile` to refresh an existing voice profile's voice
    # print and extend the life of the summary.
    member expiration_timestamp : ::Time, "ExpirationTimestamp", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " voice_profile_id="
      @voice_profile_id.inspect(io)
      io << ", voice_profile_arn="
      io << "[REDACTED]"
      io << ", voice_profile_domain_id="
      @voice_profile_domain_id.inspect(io)
      io << ", created_timestamp="
      @created_timestamp.inspect(io)
      io << ", updated_timestamp="
      @updated_timestamp.inspect(io)
      io << ", expiration_timestamp="
      @expiration_timestamp.inspect(io)
      io << ">"
    end
  end

  # A representation of an asynchronous request to perform voice tone
  # analysis on a Voice Connector call.
  class VoiceToneAnalysisTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the voice tone analysis task.
    member voice_tone_analysis_task_id : ::String, "VoiceToneAnalysisTaskId"

    # The status of a voice tone analysis task, `IN_QUEUE`, `IN_PROGRESS`,
    # `PARTIAL_SUCCESS`, `SUCCEEDED`, `FAILED`, or `STOPPED`.
    member voice_tone_analysis_task_status : ::String, "VoiceToneAnalysisTaskStatus"

    # The call details of a voice tone analysis task.
    member call_details : AWS::ChimeSDKVoice::CallDetails, "CallDetails"

    # The time at which a voice tone analysis task was created.
    member created_timestamp : ::Time, "CreatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a voice tone analysis task was updated.
    member updated_timestamp : ::Time, "UpdatedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The time at which a voice tone analysis task started.
    member started_timestamp : ::Time, "StartedTimestamp", converter: AWS::JSON::DateTimeStringConverter

    # The status of a voice tone analysis task.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end
end
