require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::SSMContacts
  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::AcceptCodeValidation, AcceptCodeValidation,
    {Ignore, "IGNORE", ""},
    {Enforce, "ENFORCE", ""},
  )

  class AcceptPageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement to a contact channel.
    member page_id : ::String, "PageId", required: true

    # The ARN of the contact channel.
    member contact_channel_id : ::String, "ContactChannelId"

    # **Required.**
    # The type indicates if the page was `DELIVERED` or `READ`.
    member accept_type : (AWS::SSMContacts::AcceptType | ::String), "AcceptType", converter: AWS::SSMContacts::Converters::AcceptType, required: true

    # Information provided by the user when the user acknowledges the page.
    member note : ::String, "Note"

    # **Required.**
    # A 6-digit code used to acknowledge the page.
    member accept_code : ::String, "AcceptCode", required: true

    # An optional field that Incident Manager uses to `ENFORCE` `AcceptCode`
    # validation when acknowledging an page. Acknowledgement can occur by
    # replying to a page, or when entering the AcceptCode in the console.
    # Enforcing AcceptCode validation causes Incident Manager to verify that
    # the code entered by the user matches the code sent by Incident Manager
    # with the page.
    #
    # Incident Manager can also `IGNORE` `AcceptCode` validation. Ignoring
    # `AcceptCode` validation causes Incident Manager to accept any value
    # entered for the `AcceptCode`.
    member accept_code_validation : (AWS::SSMContacts::AcceptCodeValidation | ::String), "AcceptCodeValidation", converter: AWS::SSMContacts::Converters::AcceptCodeValidation

    define_shape_methods
  end

  class AcceptPageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::AcceptType, AcceptType,
    {Delivered, "DELIVERED", ""},
    {Read, "READ", ""},
  )

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # You don't have sufficient access to perform this operation.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  class ActivateContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    # **Required.**
    # The code sent to the contact channel when it was created in the
    # contact.
    member activation_code : ::String, "ActivationCode", required: true

    define_shape_methods
  end

  class ActivateContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ActivationStatus, ActivationStatus,
    {Activated, "ACTIVATED", ""},
    {NotActivated, "NOT_ACTIVATED", ""},
  )

  # Information about the contact channel that Incident Manager uses to
  # engage the contact.
  class ChannelTargetInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    # The number of minutes to wait before retrying to send engagement if
    # the engagement initially failed.
    member retry_interval_in_minutes : ::Int32, "RetryIntervalInMinutes"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ChannelType, ChannelType,
    {Sms, "SMS", ""},
    {Voice, "VOICE", ""},
    {Email, "EMAIL", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Identifier of the resource in use
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Type of the resource in use
    member resource_type : ::String, "ResourceType"

    # List of dependent entities containing information on relation type and
    # resourceArns linked to the resource in use
    member dependent_entities : ::Array(AWS::SSMContacts::DependentEntity), "DependentEntities"

    define_shape_methods
  end

  # Updating or deleting a resource causes an inconsistent state.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # A personal contact or escalation plan that Incident Manager engages
  # during an incident.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The unique and identifiable alias of the contact or escalation plan.
    member alias_ : ::String, "Alias", required: true

    # **Required.**
    # The type of contact.
    #
    # - `PERSONAL`: A single, individual contact.
    # - `ESCALATION`: An escalation plan.
    # - `ONCALL_SCHEDULE`: An on-call schedule.
    member type_ : (AWS::SSMContacts::ContactType | ::String), "Type", converter: AWS::SSMContacts::Converters::ContactType, required: true

    # The full name of the contact or escalation plan.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  # The method that Incident Manager uses to engage a contact.
  class ContactChannel
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_arn : ::String, "ContactChannelArn", required: true

    # **Required.**
    # The ARN of the contact that contains the contact channel.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The name of the contact channel.
    member name : ::String, "Name", required: true

    # **Required.**
    # The details that Incident Manager uses when trying to engage the
    # contact channel.
    member delivery_address : AWS::SSMContacts::ContactChannelAddress, "DeliveryAddress", required: true

    # **Required.**
    # A Boolean value describing if the contact channel has been activated
    # or not. If the contact channel isn't activated, Incident Manager can't
    # engage the contact through it.
    member activation_status : (AWS::SSMContacts::ActivationStatus | ::String), "ActivationStatus", converter: AWS::SSMContacts::Converters::ActivationStatus, required: true

    # The type of the contact channel. Incident Manager supports three
    # contact methods:
    #
    # - SMS
    # - VOICE
    # - EMAIL
    member type_ : (AWS::SSMContacts::ChannelType | ::String), "Type", converter: AWS::SSMContacts::Converters::ChannelType

    define_shape_methods
  end

  # The details that Incident Manager uses when trying to engage the contact
  # channel.
  class ContactChannelAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The format is dependent on the type of the contact channel. The
    # following are the expected formats:
    #
    # - SMS - '+' followed by the country code and phone number
    # - VOICE - '+' followed by the country code and phone number
    # - EMAIL - any standard email format
    member simple_address : ::String, "SimpleAddress"

    define_shape_methods
  end

  # The contact that Incident Manager is engaging during an incident.
  class ContactTargetInfo
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A Boolean value determining if the contact's acknowledgement stops the
    # progress of stages in the plan.
    member is_essential : ::Bool, "IsEssential", required: true

    # The Amazon Resource Name (ARN) of the contact.
    member contact_id : ::String, "ContactId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ContactType, ContactType,
    {Personal, "PERSONAL", ""},
    {Escalation, "ESCALATION", ""},
    {OncallSchedule, "ONCALL_SCHEDULE", ""},
  )

  # Information about when an on-call shift begins and ends.
  class CoverageTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about when the on-call rotation shift begins.
    member start : AWS::SSMContacts::HandOffTime, "Start"

    # Information about when the on-call rotation shift ends.
    member end_ : AWS::SSMContacts::HandOffTime, "End"

    define_shape_methods
  end

  class CreateContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact you are adding the
    # contact channel to.
    member contact_id : ::String, "ContactId", required: true

    # **Required.**
    # The name of the contact channel.
    member name : ::String, "Name", required: true

    # **Required.**
    # Incident Manager supports three types of contact channels:
    #
    # - `SMS`
    # - `VOICE`
    # - `EMAIL`
    member type_ : (AWS::SSMContacts::ChannelType | ::String), "Type", converter: AWS::SSMContacts::Converters::ChannelType, required: true

    # **Required.**
    # The details that Incident Manager uses when trying to engage the
    # contact channel. The format is dependent on the type of the contact
    # channel. The following are the expected formats:
    #
    # - SMS - '+' followed by the country code and phone number
    # - VOICE - '+' followed by the country code and phone number
    # - EMAIL - any standard email format
    member delivery_address : AWS::SSMContacts::ContactChannelAddress, "DeliveryAddress", required: true

    # If you want to activate the channel at a later time, you can choose to
    # defer activation. Incident Manager can't engage your contact channel
    # until it has been activated.
    member defer_activation : ::Bool, "DeferActivation"

    # A token ensuring that the operation is called only once with the
    # specified details.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_arn : ::String, "ContactChannelArn", required: true

    define_shape_methods
  end

  class CreateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The short name to quickly identify a contact or escalation plan. The
    # contact alias must be unique and identifiable.
    member alias_ : ::String, "Alias", required: true

    # The full name of the contact or escalation plan.
    member display_name : ::String, "DisplayName"

    # **Required.**
    # The type of contact to create.
    #
    # - `PERSONAL`: A single, individual contact.
    # - `ESCALATION`: An escalation plan.
    # - `ONCALL_SCHEDULE`: An on-call schedule.
    member type_ : (AWS::SSMContacts::ContactType | ::String), "Type", converter: AWS::SSMContacts::Converters::ContactType, required: true

    # **Required.**
    # A list of stages. A contact has an engagement plan with stages that
    # contact specified contact channels. An escalation plan uses stages
    # that contact specified contacts.
    member plan : AWS::SSMContacts::Plan, "Plan", required: true

    # Adds a tag to the target. You can only tag resources created in the
    # first Region of your replication set.
    member tags : ::Array(AWS::SSMContacts::Tag), "Tags"

    # A token ensuring that the operation is called only once with the
    # specified details.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created contact or escalation
    # plan.
    member contact_arn : ::String, "ContactArn", required: true

    define_shape_methods
  end

  class CreateRotationOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation to create an override
    # for.
    member rotation_id : ::String, "RotationId", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the contacts to replace those in
    # the current on-call rotation with.
    #
    # If you want to include any current team members in the override shift,
    # you must include their ARNs in the new contact ID list.
    member new_contact_ids : ::Array(::String), "NewContactIds", required: true

    # **Required.**
    # The date and time when the override goes into effect.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time when the override ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A token that ensures that the operation is called only once with the
    # specified details.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods
  end

  class CreateRotationOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created rotation override.
    member rotation_override_id : ::String, "RotationOverrideId", required: true

    define_shape_methods
  end

  class CreateRotationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the rotation.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the contacts to add to the
    # rotation.
    #
    # **Note:**
    #
    # Only the `PERSONAL` contact type is supported. The contact types
    # `ESCALATION` and `ONCALL_SCHEDULE` are not supported for this
    # operation.
    #
    # The order that you list the contacts in is their shift order in the
    # rotation schedule. To change the order of the contact's shifts, use
    # the UpdateRotation operation.
    member contact_ids : ::Array(::String), "ContactIds", required: true

    # The date and time that the rotation goes into effect.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The time zone to base the rotation’s activity on in Internet
    # Assigned Numbers Authority (IANA) format. For example:
    # "America/Los_Angeles", "UTC", or "Asia/Seoul". For more information,
    # see the [Time Zone Database](https://www.iana.org/time-zones) on the
    # IANA website.
    #
    # **Note:**
    #
    # Designators for time zones that don’t support Daylight Savings Time
    # rules, such as Pacific Standard Time (PST), are not supported.
    member time_zone_id : ::String, "TimeZoneId", required: true

    # **Required.**
    # Information about the rule that specifies when a shift's team members
    # rotate.
    member recurrence : AWS::SSMContacts::RecurrenceSettings, "Recurrence", required: true

    # Optional metadata to assign to the rotation. Tags enable you to
    # categorize a resource in different ways, such as by purpose, owner, or
    # environment. For more information, see [Tagging Incident Manager
    # resources](https://docs.aws.amazon.com/incident-manager/latest/userguide/tagging.html)
    # in the *Incident Manager User Guide*.
    member tags : ::Array(AWS::SSMContacts::Tag), "Tags"

    # A token that ensures that the operation is called only once with the
    # specified details.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods
  end

  class CreateRotationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the created rotation.
    member rotation_arn : ::String, "RotationArn", required: true

    define_shape_methods
  end

  struct DataEncryptionExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation failed to due an encryption key error.
  class DataEncryptionException < ServiceError
    json_error DataEncryptionExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::DayOfWeek, DayOfWeek,
    {Mon, "MON", ""},
    {Tue, "TUE", ""},
    {Wed, "WED", ""},
    {Thu, "THU", ""},
    {Fri, "FRI", ""},
    {Sat, "SAT", ""},
    {Sun, "SUN", ""},
  )

  class DeactivateContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel you're
    # deactivating.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    define_shape_methods
  end

  class DeactivateContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    define_shape_methods
  end

  class DeleteContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact that you're deleting.
    member contact_id : ::String, "ContactId", required: true

    define_shape_methods
  end

  class DeleteContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRotationOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation that was overridden.
    member rotation_id : ::String, "RotationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the on-call rotation override to
    # delete.
    member rotation_override_id : ::String, "RotationOverrideId", required: true

    define_shape_methods
  end

  class DeleteRotationOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteRotationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the on-call rotation to delete.
    member rotation_id : ::String, "RotationId", required: true

    define_shape_methods
  end

  class DeleteRotationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about a resource that another resource is related to or
  # depends on.
  #
  # For example, if a contact is a member of a rotation, the rotation is a
  # dependent entity of the contact.
  class DependentEntity
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type of relationship between one resource and the other resource
    # that it is related to or depends on.
    member relation_type : ::String, "RelationType", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the dependent resources.
    member dependent_resource_ids : ::Array(::String), "DependentResourceIds", required: true

    define_shape_methods
  end

  class DescribeEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement you want the details
    # of.
    member engagement_id : ::String, "EngagementId", required: true

    define_shape_methods
  end

  class DescribeEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the escalation plan or contacts involved in the engagement.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The ARN of the engagement.
    member engagement_arn : ::String, "EngagementArn", required: true

    # **Required.**
    # The user that started the engagement.
    member sender : ::String, "Sender", required: true

    # **Required.**
    # The secure subject of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` and `EMAIL`.
    member subject : ::String, "Subject", required: true

    # **Required.**
    # The secure content of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` and `EMAIL`.
    member content : ::String, "Content", required: true

    # The insecure subject of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_subject : ::String, "PublicSubject"

    # The insecure content of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_content : ::String, "PublicContent"

    # The ARN of the incident in which the engagement occurred.
    member incident_id : ::String, "IncidentId"

    # The time that the engagement started.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the engagement ended.
    member stop_time : ::Time, "StopTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class DescribePageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ID of the engagement to a contact channel.
    member page_id : ::String, "PageId", required: true

    define_shape_methods
  end

  class DescribePageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement to a contact channel.
    member page_arn : ::String, "PageArn", required: true

    # **Required.**
    # The ARN of the engagement that engaged the contact channel.
    member engagement_arn : ::String, "EngagementArn", required: true

    # **Required.**
    # The ARN of the contact that was engaged.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The user that started the engagement.
    member sender : ::String, "Sender", required: true

    # **Required.**
    # The secure subject of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` and `EMAIL`.
    member subject : ::String, "Subject", required: true

    # **Required.**
    # The secure content of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` and `EMAIL`.
    member content : ::String, "Content", required: true

    # The insecure subject of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_subject : ::String, "PublicSubject"

    # The insecure content of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_content : ::String, "PublicContent"

    # The ARN of the incident that engaged the contact channel.
    member incident_id : ::String, "IncidentId"

    # The time the engagement was sent to the contact channel.
    member sent_time : ::Time, "SentTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the contact channel acknowledged the engagement.
    member read_time : ::Time, "ReadTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the contact channel received the engagement.
    member delivery_time : ::Time, "DeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Incident Manager reaching out to a contact or escalation plan to engage
  # contact during an incident.
  class Engagement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement.
    member engagement_arn : ::String, "EngagementArn", required: true

    # **Required.**
    # The ARN of the escalation plan or contact that Incident Manager is
    # engaging.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The user that started the engagement.
    member sender : ::String, "Sender", required: true

    # The ARN of the incident that's engaging the contact.
    member incident_id : ::String, "IncidentId"

    # The time that the engagement began.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the engagement ended.
    member stop_time : ::Time, "StopTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel you want
    # information about.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    define_shape_methods
  end

  class GetContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the contact that the channel belongs to.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The ARN of the contact channel.
    member contact_channel_arn : ::String, "ContactChannelArn", required: true

    # **Required.**
    # The name of the contact channel
    member name : ::String, "Name", required: true

    # **Required.**
    # The type of contact channel. The type is `SMS`, `VOICE`, or `EMAIL`.
    member type_ : (AWS::SSMContacts::ChannelType | ::String), "Type", converter: AWS::SSMContacts::Converters::ChannelType, required: true

    # **Required.**
    # The details that Incident Manager uses when trying to engage the
    # contact channel.
    member delivery_address : AWS::SSMContacts::ContactChannelAddress, "DeliveryAddress", required: true

    # A Boolean value indicating if the contact channel has been activated
    # or not.
    member activation_status : (AWS::SSMContacts::ActivationStatus | ::String), "ActivationStatus", converter: AWS::SSMContacts::Converters::ActivationStatus

    define_shape_methods
  end

  class GetContactPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member contact_arn : ::String, "ContactArn", required: true

    define_shape_methods
  end

  class GetContactPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ARN of the contact or escalation plan.
    member contact_arn : ::String, "ContactArn"

    # Details about the resource policy attached to the contact or
    # escalation plan.
    member policy : ::String, "Policy"

    define_shape_methods
  end

  class GetContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member contact_id : ::String, "ContactId", required: true

    define_shape_methods
  end

  class GetContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the contact or escalation plan.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The alias of the contact or escalation plan. The alias is unique and
    # identifiable.
    member alias_ : ::String, "Alias", required: true

    # **Required.**
    # The type of contact.
    member type_ : (AWS::SSMContacts::ContactType | ::String), "Type", converter: AWS::SSMContacts::Converters::ContactType, required: true

    # **Required.**
    # Details about the specific timing or stages and targets of the
    # escalation plan or engagement plan.
    member plan : AWS::SSMContacts::Plan, "Plan", required: true

    # The full name of the contact or escalation plan.
    member display_name : ::String, "DisplayName"

    define_shape_methods
  end

  class GetRotationOverrideRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the overridden rotation to retrieve
    # information about.
    member rotation_id : ::String, "RotationId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the on-call rotation override to
    # retrieve information about.
    member rotation_override_id : ::String, "RotationOverrideId", required: true

    define_shape_methods
  end

  class GetRotationOverrideResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the override to an on-call rotation.
    member rotation_override_id : ::String, "RotationOverrideId"

    # The Amazon Resource Name (ARN) of the on-call rotation that was
    # overridden.
    member rotation_arn : ::String, "RotationArn"

    # The Amazon Resource Names (ARNs) of the contacts assigned to the
    # override of the on-call rotation.
    member new_contact_ids : ::Array(::String), "NewContactIds"

    # The date and time when the override goes into effect.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the override ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    # The date and time when the override was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetRotationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the on-call rotation to retrieve
    # information about.
    member rotation_id : ::String, "RotationId", required: true

    define_shape_methods
  end

  class GetRotationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the on-call rotation.
    member rotation_arn : ::String, "RotationArn", required: true

    # **Required.**
    # The name of the on-call rotation.
    member name : ::String, "Name", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the contacts assigned to the
    # on-call rotation team.
    member contact_ids : ::Array(::String), "ContactIds", required: true

    # **Required.**
    # The specified start time for the on-call rotation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time zone that the rotation’s activity is based on, in Internet
    # Assigned Numbers Authority (IANA) format.
    member time_zone_id : ::String, "TimeZoneId", required: true

    # **Required.**
    # Specifies how long a rotation lasts before restarting at the beginning
    # of the shift order.
    member recurrence : AWS::SSMContacts::RecurrenceSettings, "Recurrence", required: true

    define_shape_methods
  end

  # Details about when an on-call rotation shift begins or ends.
  class HandOffTime
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The hour when an on-call rotation shift begins or ends.
    member hour_of_day : ::Int32, "HourOfDay", default: 0, required: true

    # **Required.**
    # The minute when an on-call rotation shift begins or ends.
    member minute_of_hour : ::Int32, "MinuteOfHour", default: 0, required: true

    define_shape_methods
  end

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Advice to clients on when the call can be safely retried
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # Unexpected error occurred while processing the request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  class ListContactChannelsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact.
    member contact_id : ::String, "ContactId", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of contact channels per page.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListContactChannelsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of contact channels related to the specified contact.
    member contact_channels : ::Array(AWS::SSMContacts::ContactChannel), "ContactChannels", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListContactsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of contacts and escalation plans per page of
    # results.
    member max_results : ::Int32, "MaxResults"

    # Used to list only contacts who's aliases start with the specified
    # prefix.
    member alias_prefix : ::String, "AliasPrefix"

    # The type of contact.
    member type_ : (AWS::SSMContacts::ContactType | ::String), "Type", converter: AWS::SSMContacts::Converters::ContactType

    define_shape_methods
  end

  class ListContactsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # A list of the contacts and escalation plans in your Incident Manager
    # account.
    member contacts : ::Array(AWS::SSMContacts::Contact), "Contacts"

    define_shape_methods
  end

  class ListEngagementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of engagements per page of results.
    member max_results : ::Int32, "MaxResults"

    # The Amazon Resource Name (ARN) of the incident you're listing
    # engagements for.
    member incident_id : ::String, "IncidentId"

    # The time range to lists engagements for an incident.
    member time_range_value : AWS::SSMContacts::TimeRange, "TimeRangeValue"

    define_shape_methods
  end

  class ListEngagementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of each engagement that occurred during the specified time
    # range of an incident.
    member engagements : ::Array(AWS::SSMContacts::Engagement), "Engagements", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPageReceiptsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement to a specific contact
    # channel.
    member page_id : ::String, "PageId", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of acknowledgements per page of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPageReceiptsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # A list of each acknowledgement.
    member receipts : ::Array(AWS::SSMContacts::Receipt), "Receipts"

    define_shape_methods
  end

  class ListPageResolutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact engaged for the
    # incident.
    member page_id : ::String, "PageId", required: true

    define_shape_methods
  end

  class ListPageResolutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about the resolution for an engagement.
    member page_resolutions : ::Array(AWS::SSMContacts::ResolutionContact), "PageResolutions", required: true

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPagesByContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact you are retrieving
    # engagements for.
    member contact_id : ::String, "ContactId", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of engagements to contact channels to list per page
    # of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPagesByContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of engagements to a contact's contact channel.
    member pages : ::Array(AWS::SSMContacts::Page), "Pages", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPagesByEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement.
    member engagement_id : ::String, "EngagementId", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    # The maximum number of engagements to contact channels to list per page
    # of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPagesByEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of engagements to contact channels.
    member pages : ::Array(AWS::SSMContacts::Page), "Pages", required: true

    # The pagination token to continue to the next page of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListPreviewRotationShiftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The date and time a rotation would begin. The first shift is
    # calculated from this date and time.
    member rotation_start_time : ::Time, "RotationStartTime", converter: AWS::JSON::EpochSecondsConverter

    # Used to filter the range of calculated shifts before sending the
    # response back to the user.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The date and time a rotation shift would end.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The contacts that would be assigned to a rotation.
    member members : ::Array(::String), "Members", required: true

    # **Required.**
    # The time zone the rotation’s activity would be based on, in Internet
    # Assigned Numbers Authority (IANA) format. For example:
    # "America/Los_Angeles", "UTC", or "Asia/Seoul".
    member time_zone_id : ::String, "TimeZoneId", required: true

    # **Required.**
    # Information about how long a rotation would last before restarting at
    # the beginning of the shift order.
    member recurrence : AWS::SSMContacts::RecurrenceSettings, "Recurrence", required: true

    # Information about changes that would be made in a rotation override.
    member overrides : ::Array(AWS::SSMContacts::PreviewOverride), "Overrides"

    # A token to start the list. This token is used to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that can be specified in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListPreviewRotationShiftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Details about a rotation shift, including times, types, and contacts.
    member rotation_shifts : ::Array(AWS::SSMContacts::RotationShift), "RotationShifts"

    # The token for the next set of items to return. This token is used to
    # get the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRotationOverridesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation to retrieve information
    # about.
    member rotation_id : ::String, "RotationId", required: true

    # **Required.**
    # The date and time for the beginning of a time range for listing
    # overrides.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The date and time for the end of a time range for listing overrides.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRotationOverridesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of rotation overrides in the specified time range.
    member rotation_overrides : ::Array(AWS::SSMContacts::RotationOverride), "RotationOverrides"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRotationShiftsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation to retrieve shift
    # information about.
    member rotation_id : ::String, "RotationId", required: true

    # The date and time for the beginning of the time range to list shifts
    # for.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # **Required.**
    # The date and time for the end of the time range to list shifts for.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRotationShiftsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about shifts that meet the filter criteria.
    member rotation_shifts : ::Array(AWS::SSMContacts::RotationShift), "RotationShifts"

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListRotationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A filter to include rotations in list results based on their common
    # prefix. For example, entering prod returns a list of all rotation
    # names that begin with `prod`, such as `production` and `prod-1`.
    member rotation_name_prefix : ::String, "RotationNamePrefix"

    # A token to start the list. Use this token to get the next set of
    # results.
    member next_token : ::String, "NextToken"

    # The maximum number of items to return for this call. The call also
    # returns a token that you can specify in a subsequent call to get the
    # next set of results.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListRotationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Information about rotations that meet the filter criteria.
    member rotations : ::Array(AWS::SSMContacts::Rotation), "Rotations", required: true

    # The token for the next set of items to return. Use this token to get
    # the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact, escalation plan,
    # rotation, or on-call schedule.
    member resource_arn : ::String, "ResourceARN", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tags related to the contact or escalation plan.
    member tags : ::Array(AWS::SSMContacts::Tag), "Tags"

    define_shape_methods
  end

  # Information about on-call rotations that recur monthly.
  class MonthlySetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The day of the month when monthly recurring on-call rotations begin.
    member day_of_month : ::Int32, "DayOfMonth", required: true

    # **Required.**
    # The time of day when a monthly recurring on-call shift rotation
    # begins.
    member hand_off_time : AWS::SSMContacts::HandOffTime, "HandOffTime", required: true

    define_shape_methods
  end

  # Incident Manager engaging a contact's contact channel.
  class Page
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the page to the contact channel.
    member page_arn : ::String, "PageArn", required: true

    # **Required.**
    # The ARN of the engagement that this page is part of.
    member engagement_arn : ::String, "EngagementArn", required: true

    # **Required.**
    # The ARN of the contact that Incident Manager is engaging.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The user that started the engagement.
    member sender : ::String, "Sender", required: true

    # The ARN of the incident that's engaging the contact channel.
    member incident_id : ::String, "IncidentId"

    # The time that Incident Manager engaged the contact channel.
    member sent_time : ::Time, "SentTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the message was delivered to the contact channel.
    member delivery_time : ::Time, "DeliveryTime", converter: AWS::JSON::EpochSecondsConverter

    # The time that the contact channel acknowledged engagement.
    member read_time : ::Time, "ReadTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Information about the stages and on-call rotation teams associated with
  # an escalation plan or engagement plan.
  class Plan
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of stages that the escalation plan or engagement plan uses to
    # engage contacts and contact methods.
    member stages : ::Array(AWS::SSMContacts::Stage), "Stages"

    # The Amazon Resource Names (ARNs) of the on-call rotations associated
    # with the plan.
    member rotation_ids : ::Array(::String), "RotationIds"

    define_shape_methods
  end

  # Information about contacts and times that an on-call override replaces.
  class PreviewOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about contacts to add to an on-call rotation override.
    member new_members : ::Array(::String), "NewMembers"

    # Information about the time a rotation override would begin.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Information about the time a rotation override would end.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class PutContactPolicyRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # Details of the resource policy.
    member policy : ::String, "Policy", required: true

    define_shape_methods
  end

  class PutContactPolicyResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Records events during an engagement.
  class Receipt
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The type follows the engagement cycle, `SENT`, `DELIVERED`, and
    # `READ`.
    member receipt_type : (AWS::SSMContacts::ReceiptType | ::String), "ReceiptType", converter: AWS::SSMContacts::Converters::ReceiptType, required: true

    # **Required.**
    # The time receipt was `SENT`, `DELIVERED`, or `READ`.
    member receipt_time : ::Time, "ReceiptTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Name (ARN) of the contact channel Incident Manager
    # engaged.
    member contact_channel_arn : ::String, "ContactChannelArn"

    # Information provided during the page acknowledgement.
    member receipt_info : ::String, "ReceiptInfo"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ReceiptType, ReceiptType,
    {Delivered, "DELIVERED", ""},
    {Error, "ERROR", ""},
    {Read, "READ", ""},
    {Sent, "SENT", ""},
    {Stop, "STOP", ""},
  )

  # Information about when an on-call rotation is in effect and how long the
  # rotation period lasts.
  class RecurrenceSettings
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The number of contacts, or shift team members designated to be on call
    # concurrently during a shift. For example, in an on-call schedule that
    # contains ten contacts, a value of `2` designates that two of them are
    # on call at any given time.
    member number_of_on_calls : ::Int32, "NumberOfOnCalls", required: true

    # **Required.**
    # The number of days, weeks, or months a single rotation lasts.
    member recurrence_multiplier : ::Int32, "RecurrenceMultiplier", required: true

    # Information about on-call rotations that recur monthly.
    member monthly_settings : ::Array(AWS::SSMContacts::MonthlySetting), "MonthlySettings"

    # Information about on-call rotations that recur weekly.
    member weekly_settings : ::Array(AWS::SSMContacts::WeeklySetting), "WeeklySettings"

    # Information about on-call rotations that recur daily.
    member daily_settings : ::Array(AWS::SSMContacts::HandOffTime), "DailySettings"

    # Information about the days of the week that the on-call rotation
    # coverage includes.
    member shift_coverages : ::Hash((AWS::SSMContacts::DayOfWeek | ::String), ::Array(AWS::SSMContacts::CoverageTime)), "ShiftCoverages", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::SSMContacts::DayOfWeek, AWS::JSON::IdentityConverter(::Array(AWS::SSMContacts::CoverageTime)))

    define_shape_methods
  end

  # Information about the engagement resolution steps. The resolution starts
  # from the first contact, which can be an escalation plan, then resolves
  # to an on-call rotation, and finally to a personal contact.
  #
  # The `ResolutionContact` structure describes the information for each
  # node or step in that process. It contains information about different
  # contact types, such as the escalation, rotation, and personal contacts.
  class ResolutionContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of a contact in the engagement
    # resolution process.
    member contact_arn : ::String, "ContactArn", required: true

    # **Required.**
    # The type of contact for a resolution step.
    member type_ : (AWS::SSMContacts::ContactType | ::String), "Type", converter: AWS::SSMContacts::Converters::ContactType, required: true

    # The stage in the escalation plan that resolves to this contact.
    member stage_index : ::Int32, "StageIndex"

    define_shape_methods
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Hypothetical resource identifier that was not found
    member resource_id : ::String, "ResourceId"

    # **Required.**
    # Hypothetical resource type that was not found
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Request references a resource that doesn't exist.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # Information about a rotation in an on-call schedule.
  class Rotation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation.
    member rotation_arn : ::String, "RotationArn", required: true

    # **Required.**
    # The name of the rotation.
    member name : ::String, "Name", required: true

    # The Amazon Resource Names (ARNs) of the contacts assigned to the
    # rotation team.
    member contact_ids : ::Array(::String), "ContactIds"

    # The date and time the rotation becomes active.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time zone the rotation’s activity is based on, in Internet
    # Assigned Numbers Authority (IANA) format. For example:
    # "America/Los_Angeles", "UTC", or "Asia/Seoul".
    member time_zone_id : ::String, "TimeZoneId"

    # Information about when an on-call rotation is in effect and how long
    # the rotation period lasts.
    member recurrence : AWS::SSMContacts::RecurrenceSettings, "Recurrence"

    define_shape_methods
  end

  # Information about an override specified for an on-call rotation.
  class RotationOverride
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the override to an on-call rotation.
    member rotation_override_id : ::String, "RotationOverrideId", required: true

    # **Required.**
    # The Amazon Resource Names (ARNs) of the contacts assigned to the
    # override of the on-call rotation.
    member new_contact_ids : ::Array(::String), "NewContactIds", required: true

    # **Required.**
    # The time a rotation override begins.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time a rotation override ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time a rotation override was created.
    member create_time : ::Time, "CreateTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    define_shape_methods
  end

  # Information about a shift that belongs to an on-call rotation.
  class RotationShift
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time a shift rotation begins.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # **Required.**
    # The time a shift rotation ends.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter, required: true

    # The Amazon Resource Names (ARNs) of the contacts who are part of the
    # shift rotation.
    member contact_ids : ::Array(::String), "ContactIds"

    # The type of shift rotation.
    member type_ : (AWS::SSMContacts::ShiftType | ::String), "Type", converter: AWS::SSMContacts::Converters::ShiftType

    # Additional information about an on-call rotation shift.
    member shift_details : AWS::SSMContacts::ShiftDetails, "ShiftDetails"

    define_shape_methods
  end

  class SendActivationCodeRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    define_shape_methods
  end

  class SendActivationCodeResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # **Required.**
    # Service Quotas requirement to identify originating service
    member quota_code : ::String, "QuotaCode"

    # **Required.**
    # Service Quotas requirement to identify originating quota
    member service_code : ::String, "ServiceCode"

    # Identifier of the resource affected
    member resource_id : ::String, "ResourceId"

    # Type of the resource affected
    member resource_type : ::String, "ResourceType"

    define_shape_methods
  end

  # Request would cause a service quota to be exceeded.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Information about overrides to an on-call rotation shift.
  class ShiftDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resources Names (ARNs) of the contacts who were replaced in
    # a shift when an override was created. If the override is deleted,
    # these contacts are restored to the shift.
    member overridden_contact_ids : ::Array(::String), "OverriddenContactIds", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ShiftType, ShiftType,
    {Regular, "REGULAR", ""},
    {Overridden, "OVERRIDDEN", ""},
  )

  # A set amount of time that an escalation plan or engagement plan engages
  # the specified contacts or contact methods.
  class Stage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The time to wait until beginning the next stage. The duration can only
    # be set to 0 if a target is specified.
    member duration_in_minutes : ::Int32, "DurationInMinutes", required: true

    # **Required.**
    # The contacts or contact methods that the escalation plan or engagement
    # plan is engaging.
    member targets : ::Array(AWS::SSMContacts::Target), "Targets", required: true

    define_shape_methods
  end

  class StartEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact being engaged.
    member contact_id : ::String, "ContactId", required: true

    # **Required.**
    # The user that started the engagement.
    member sender : ::String, "Sender", required: true

    # **Required.**
    # The secure subject of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` or `EMAIL`.
    member subject : ::String, "Subject", required: true

    # **Required.**
    # The secure content of the message that was sent to the contact. Use
    # this field for engagements to `VOICE` or `EMAIL`.
    member content : ::String, "Content", required: true

    # The insecure subject of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_subject : ::String, "PublicSubject"

    # The insecure content of the message that was sent to the contact. Use
    # this field for engagements to `SMS`.
    member public_content : ::String, "PublicContent"

    # The ARN of the incident that the engagement is part of.
    member incident_id : ::String, "IncidentId"

    # A token ensuring that the operation is called only once with the
    # specified details.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class StartEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The ARN of the engagement.
    member engagement_arn : ::String, "EngagementArn", required: true

    define_shape_methods
  end

  class StopEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the engagement.
    member engagement_id : ::String, "EngagementId", required: true

    # The reason that you're stopping the engagement.
    member reason : ::String, "Reason"

    define_shape_methods
  end

  class StopEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # A container of a key-value name pair.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the object key.
    member key : ::String, "Key"

    # Value of the tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # A list of tags that you are adding to the contact or escalation plan.
    member tags : ::Array(AWS::SSMContacts::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # The contact or contact channel that's being engaged.
  class Target
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the contact channel that Incident Manager engages.
    member channel_target_info : AWS::SSMContacts::ChannelTargetInfo, "ChannelTargetInfo"

    # Information about the contact that Incident Manager engages.
    member contact_target_info : AWS::SSMContacts::ContactTargetInfo, "ContactTargetInfo"

    define_shape_methods
  end

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Service Quotas requirement to identify originating service
    member quota_code : ::String, "QuotaCode"

    # Service Quotas requirement to identify originating quota
    member service_code : ::String, "ServiceCode"

    # Advice to clients on when the call can be safely retried
    member retry_after_seconds : ::Int32, "RetryAfterSeconds"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # A range of between two set times
  class TimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The start of the time range.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The end of the time range.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan.
    member resource_arn : ::String, "ResourceARN", required: true

    # **Required.**
    # The key of the tag that you want to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateContactChannelRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact channel you want to
    # update.
    member contact_channel_id : ::String, "ContactChannelId", required: true

    # The name of the contact channel.
    member name : ::String, "Name"

    # The details that Incident Manager uses when trying to engage the
    # contact channel.
    member delivery_address : AWS::SSMContacts::ContactChannelAddress, "DeliveryAddress"

    define_shape_methods
  end

  class UpdateContactChannelResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateContactRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the contact or escalation plan
    # you're updating.
    member contact_id : ::String, "ContactId", required: true

    # The full name of the contact or escalation plan.
    member display_name : ::String, "DisplayName"

    # A list of stages. A contact has an engagement plan with stages for
    # specified contact channels. An escalation plan uses these stages to
    # contact specified contacts.
    member plan : AWS::SSMContacts::Plan, "Plan"

    define_shape_methods
  end

  class UpdateContactResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateRotationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the rotation to update.
    member rotation_id : ::String, "RotationId", required: true

    # The Amazon Resource Names (ARNs) of the contacts to include in the
    # updated rotation.
    #
    # **Note:**
    #
    # Only the `PERSONAL` contact type is supported. The contact types
    # `ESCALATION` and `ONCALL_SCHEDULE` are not supported for this
    # operation.
    #
    # The order in which you list the contacts is their shift order in the
    # rotation schedule.
    member contact_ids : ::Array(::String), "ContactIds"

    # The date and time the rotation goes into effect.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time zone to base the updated rotation’s activity on, in
    # Internet Assigned Numbers Authority (IANA) format. For example:
    # "America/Los_Angeles", "UTC", or "Asia/Seoul". For more information,
    # see the [Time Zone Database](https://www.iana.org/time-zones) on the
    # IANA website.
    #
    # **Note:**
    #
    # Designators for time zones that don’t support Daylight Savings Time
    # Rules, such as Pacific Standard Time (PST), aren't supported.
    member time_zone_id : ::String, "TimeZoneId"

    # **Required.**
    # Information about how long the updated rotation lasts before
    # restarting at the beginning of the shift order.
    member recurrence : AWS::SSMContacts::RecurrenceSettings, "Recurrence", required: true

    define_shape_methods
  end

  class UpdateRotationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "Message"

    # Reason the request failed validation
    member reason : (AWS::SSMContacts::ValidationExceptionReason | ::String), "Reason", converter: AWS::SSMContacts::Converters::ValidationExceptionReason

    # The fields that caused the error
    member fields : ::Array(AWS::SSMContacts::ValidationExceptionField), "Fields"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Provides information about which field caused the exception.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the field that caused the exception.
    member name : ::String, "Name", required: true

    # **Required.**
    # Information about what caused the field to cause an exception.
    member message : ::String, "Message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::SSMContacts::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "UNKNOWN_OPERATION", ""},
    {CannotParse, "CANNOT_PARSE", ""},
    {FieldValidationFailed, "FIELD_VALIDATION_FAILED", ""},
    {Other, "OTHER", ""},
  )

  # Information about rotations that recur weekly.
  class WeeklySetting
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The day of the week when weekly recurring on-call shift rotations
    # begins.
    member day_of_week : (AWS::SSMContacts::DayOfWeek | ::String), "DayOfWeek", converter: AWS::SSMContacts::Converters::DayOfWeek, required: true

    # **Required.**
    # The time of day when a weekly recurring on-call shift rotation begins.
    member hand_off_time : AWS::SSMContacts::HandOffTime, "HandOffTime", required: true

    define_shape_methods
  end
end
