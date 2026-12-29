require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::SSMContacts
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("SSMContacts", "ssm-contacts", "1.1", config, sdk_id: "SSM Contacts")
    end

    # Used to acknowledge an engagement to a contact channel during an
    # incident.
    json_operation accept_page, "AcceptPage", ::AWS::SSMContacts::AcceptPageRequest, ::AWS::SSMContacts::AcceptPageResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Activates a contact's contact channel. Incident Manager can't engage a
    # contact until the contact channel has been activated.
    json_operation activate_contact_channel, "ActivateContactChannel", ::AWS::SSMContacts::ActivateContactChannelRequest, ::AWS::SSMContacts::ActivateContactChannelResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Contacts are either the contacts that Incident Manager engages during
    # an incident or the escalation plans that Incident Manager uses to
    # engage contacts in phases during an incident.
    json_operation create_contact, "CreateContact", ::AWS::SSMContacts::CreateContactRequest, ::AWS::SSMContacts::CreateContactResponse,
      errors: [AccessDeniedException, ConflictException, DataEncryptionException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      idempotency_token: true

    # A contact channel is the method that Incident Manager uses to engage
    # your contact.
    json_operation create_contact_channel, "CreateContactChannel", ::AWS::SSMContacts::CreateContactChannelRequest, ::AWS::SSMContacts::CreateContactChannelResponse,
      errors: [AccessDeniedException, ConflictException, DataEncryptionException, InternalServerException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Creates a rotation in an on-call schedule.
    json_operation create_rotation, "CreateRotation", ::AWS::SSMContacts::CreateRotationRequest, ::AWS::SSMContacts::CreateRotationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Creates an override for a rotation in an on-call schedule.
    json_operation create_rotation_override, "CreateRotationOverride", ::AWS::SSMContacts::CreateRotationOverrideRequest, ::AWS::SSMContacts::CreateRotationOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # To no longer receive Incident Manager engagements to a contact
    # channel, you can deactivate the channel.
    json_operation deactivate_contact_channel, "DeactivateContactChannel", ::AWS::SSMContacts::DeactivateContactChannelRequest, ::AWS::SSMContacts::DeactivateContactChannelResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # To remove a contact from Incident Manager, you can delete the contact.
    # However, deleting a contact does not remove it from escalation plans
    # and related response plans. Deleting an escalation plan also does not
    # remove it from all related response plans. To modify an escalation
    # plan, we recommend using the UpdateContact action to specify a
    # different existing contact.
    json_operation delete_contact, "DeleteContact", ::AWS::SSMContacts::DeleteContactRequest, ::AWS::SSMContacts::DeleteContactResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # To stop receiving engagements on a contact channel, you can delete the
    # channel from a contact. Deleting the contact channel does not remove
    # it from the contact's engagement plan, but the stage that includes the
    # channel will be ignored. If you delete the only contact channel for a
    # contact, you'll no longer be able to engage that contact during an
    # incident.
    json_operation delete_contact_channel, "DeleteContactChannel", ::AWS::SSMContacts::DeleteContactChannelRequest, ::AWS::SSMContacts::DeleteContactChannelResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes a rotation from the system. If a rotation belongs to more than
    # one on-call schedule, this operation deletes it from all of them.
    json_operation delete_rotation, "DeleteRotation", ::AWS::SSMContacts::DeleteRotationRequest, ::AWS::SSMContacts::DeleteRotationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Deletes an existing override for an on-call rotation.
    json_operation delete_rotation_override, "DeleteRotationOverride", ::AWS::SSMContacts::DeleteRotationOverrideRequest, ::AWS::SSMContacts::DeleteRotationOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Incident Manager uses engagements to engage contacts and escalation
    # plans during an incident. Use this command to describe the engagement
    # that occurred during an incident.
    json_operation describe_engagement, "DescribeEngagement", ::AWS::SSMContacts::DescribeEngagementRequest, ::AWS::SSMContacts::DescribeEngagementResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists details of the engagement to a contact channel.
    json_operation describe_page, "DescribePage", ::AWS::SSMContacts::DescribePageRequest, ::AWS::SSMContacts::DescribePageResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about the specified contact or escalation plan.
    json_operation get_contact, "GetContact", ::AWS::SSMContacts::GetContactRequest, ::AWS::SSMContacts::GetContactResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # List details about a specific contact channel.
    json_operation get_contact_channel, "GetContactChannel", ::AWS::SSMContacts::GetContactChannelRequest, ::AWS::SSMContacts::GetContactChannelResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves the resource policies attached to the specified contact or
    # escalation plan.
    json_operation get_contact_policy, "GetContactPolicy", ::AWS::SSMContacts::GetContactPolicyRequest, ::AWS::SSMContacts::GetContactPolicyResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about an on-call rotation.
    json_operation get_rotation, "GetRotation", ::AWS::SSMContacts::GetRotationRequest, ::AWS::SSMContacts::GetRotationResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves information about an override to an on-call rotation.
    json_operation get_rotation_override, "GetRotationOverride", ::AWS::SSMContacts::GetRotationOverrideRequest, ::AWS::SSMContacts::GetRotationOverrideResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all contact channels for the specified contact.
    json_operation list_contact_channels, "ListContactChannels", ::AWS::SSMContacts::ListContactChannelsRequest, ::AWS::SSMContacts::ListContactChannelsResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists all contacts and escalation plans in Incident Manager.
    json_operation list_contacts, "ListContacts", ::AWS::SSMContacts::ListContactsRequest, ::AWS::SSMContacts::ListContactsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all engagements that have happened in an incident.
    json_operation list_engagements, "ListEngagements", ::AWS::SSMContacts::ListEngagementsRequest, ::AWS::SSMContacts::ListEngagementsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Lists all of the engagements to contact channels that have been
    # acknowledged.
    json_operation list_page_receipts, "ListPageReceipts", ::AWS::SSMContacts::ListPageReceiptsRequest, ::AWS::SSMContacts::ListPageReceiptsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns the resolution path of an engagement. For example, the
    # escalation plan engaged in an incident might target an on-call
    # schedule that includes several contacts in a rotation, but just one
    # contact on-call when the incident starts. The resolution path
    # indicates the hierarchy of *escalation plan > on-call schedule >
    # contact*.
    json_operation list_page_resolutions, "ListPageResolutions", ::AWS::SSMContacts::ListPageResolutionsRequest, ::AWS::SSMContacts::ListPageResolutionsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the engagements to a contact's contact channels.
    json_operation list_pages_by_contact, "ListPagesByContact", ::AWS::SSMContacts::ListPagesByContactRequest, ::AWS::SSMContacts::ListPagesByContactResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the engagements to contact channels that occurred by engaging a
    # contact.
    json_operation list_pages_by_engagement, "ListPagesByEngagement", ::AWS::SSMContacts::ListPagesByEngagementRequest, ::AWS::SSMContacts::ListPagesByEngagementResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of shifts based on rotation configuration parameters.
    #
    # **Note:**
    #
    # The Incident Manager primarily uses this operation to populate the
    # **Preview** calendar. It is not typically run by end users.
    json_operation list_preview_rotation_shifts, "ListPreviewRotationShifts", ::AWS::SSMContacts::ListPreviewRotationShiftsRequest, ::AWS::SSMContacts::ListPreviewRotationShiftsResponse,
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Retrieves a list of overrides currently specified for an on-call
    # rotation.
    json_operation list_rotation_overrides, "ListRotationOverrides", ::AWS::SSMContacts::ListRotationOverridesRequest, ::AWS::SSMContacts::ListRotationOverridesResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Retrieves a list of on-call rotations.
    json_operation list_rotations, "ListRotations", ::AWS::SSMContacts::ListRotationsRequest, ::AWS::SSMContacts::ListRotationsResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Returns a list of shifts generated by an existing rotation in the
    # system.
    json_operation list_rotation_shifts, "ListRotationShifts", ::AWS::SSMContacts::ListRotationShiftsRequest, ::AWS::SSMContacts::ListRotationShiftsResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Lists the tags of a contact, escalation plan, rotation, or on-call
    # schedule.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::SSMContacts::ListTagsForResourceRequest, ::AWS::SSMContacts::ListTagsForResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Adds a resource policy to the specified contact or escalation plan.
    # The resource policy is used to share the contact or escalation plan
    # using Resource Access Manager (RAM). For more information about
    # cross-account sharing, see [Setting up cross-account
    # functionality](https://docs.aws.amazon.com/incident-manager/latest/userguide/xa.html).
    json_operation put_contact_policy, "PutContactPolicy", ::AWS::SSMContacts::PutContactPolicyRequest, ::AWS::SSMContacts::PutContactPolicyResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Sends an activation code to a contact channel. The contact can use
    # this code to activate the contact channel in the console or with the
    # `ActivateChannel` operation. Incident Manager can't engage a contact
    # channel until it has been activated.
    json_operation send_activation_code, "SendActivationCode", ::AWS::SSMContacts::SendActivationCodeRequest, ::AWS::SSMContacts::SendActivationCodeResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Starts an engagement to a contact or escalation plan. The engagement
    # engages each contact specified in the incident.
    json_operation start_engagement, "StartEngagement", ::AWS::SSMContacts::StartEngagementRequest, ::AWS::SSMContacts::StartEngagementResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      idempotency_token: true

    # Stops an engagement before it finishes the final stage of the
    # escalation plan or engagement plan. Further contacts aren't engaged.
    json_operation stop_engagement, "StopEngagement", ::AWS::SSMContacts::StopEngagementRequest, ::AWS::SSMContacts::StopEngagementResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Tags a contact or escalation plan. You can tag only contacts and
    # escalation plans in the first region of your replication set.
    json_operation tag_resource, "TagResource", ::AWS::SSMContacts::TagResourceRequest, ::AWS::SSMContacts::TagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Removes tags from the specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::SSMContacts::UntagResourceRequest, ::AWS::SSMContacts::UntagResourceResponse,
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the contact or escalation plan specified.
    json_operation update_contact, "UpdateContact", ::AWS::SSMContacts::UpdateContactRequest, ::AWS::SSMContacts::UpdateContactResponse,
      errors: [AccessDeniedException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException]

    # Updates a contact's contact channel.
    json_operation update_contact_channel, "UpdateContactChannel", ::AWS::SSMContacts::UpdateContactChannelRequest, ::AWS::SSMContacts::UpdateContactChannelResponse,
      errors: [AccessDeniedException, ConflictException, DataEncryptionException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    # Updates the information specified for an on-call rotation.
    json_operation update_rotation, "UpdateRotation", ::AWS::SSMContacts::UpdateRotationRequest, ::AWS::SSMContacts::UpdateRotationResponse,
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException]

    def list_contact_channels_pages(input : ListContactChannelsRequest) : ::Iterator(ListContactChannelsResponse)
      Paginators::ListContactChannels.new(self, input)
    end

    define_kwargs_overload(:list_contact_channels_pages, ListContactChannelsRequest, ::Iterator(ListContactChannelsResponse))

    def list_contact_channels_each_item(input : ListContactChannelsRequest) : ::Iterator(ContactChannel)
      list_contact_channels_pages(input).flat_map do |page|
        page.contact_channels || ::Array(ContactChannel?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contact_channels_each_item, ListContactChannelsRequest, ::Iterator(ContactChannel))

    def list_contacts_pages(input : ListContactsRequest) : ::Iterator(ListContactsResponse)
      Paginators::ListContacts.new(self, input)
    end

    define_kwargs_overload(:list_contacts_pages, ListContactsRequest, ::Iterator(ListContactsResponse))

    def list_contacts_each_item(input : ListContactsRequest) : ::Iterator(Contact)
      list_contacts_pages(input).flat_map do |page|
        page.contacts || ::Array(Contact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_contacts_each_item, ListContactsRequest, ::Iterator(Contact))

    def list_engagements_pages(input : ListEngagementsRequest) : ::Iterator(ListEngagementsResponse)
      Paginators::ListEngagements.new(self, input)
    end

    define_kwargs_overload(:list_engagements_pages, ListEngagementsRequest, ::Iterator(ListEngagementsResponse))

    def list_engagements_each_item(input : ListEngagementsRequest) : ::Iterator(Engagement)
      list_engagements_pages(input).flat_map do |page|
        page.engagements || ::Array(Engagement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_engagements_each_item, ListEngagementsRequest, ::Iterator(Engagement))

    def list_page_receipts_pages(input : ListPageReceiptsRequest) : ::Iterator(ListPageReceiptsResponse)
      Paginators::ListPageReceipts.new(self, input)
    end

    define_kwargs_overload(:list_page_receipts_pages, ListPageReceiptsRequest, ::Iterator(ListPageReceiptsResponse))

    def list_page_receipts_each_item(input : ListPageReceiptsRequest) : ::Iterator(Receipt)
      list_page_receipts_pages(input).flat_map do |page|
        page.receipts || ::Array(Receipt?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_page_receipts_each_item, ListPageReceiptsRequest, ::Iterator(Receipt))

    def list_page_resolutions_pages(input : ListPageResolutionsRequest) : ::Iterator(ListPageResolutionsResponse)
      Paginators::ListPageResolutions.new(self, input)
    end

    define_kwargs_overload(:list_page_resolutions_pages, ListPageResolutionsRequest, ::Iterator(ListPageResolutionsResponse))

    def list_page_resolutions_each_item(input : ListPageResolutionsRequest) : ::Iterator(ResolutionContact)
      list_page_resolutions_pages(input).flat_map do |page|
        page.page_resolutions || ::Array(ResolutionContact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_page_resolutions_each_item, ListPageResolutionsRequest, ::Iterator(ResolutionContact))

    def list_pages_by_contact_pages(input : ListPagesByContactRequest) : ::Iterator(ListPagesByContactResponse)
      Paginators::ListPagesByContact.new(self, input)
    end

    define_kwargs_overload(:list_pages_by_contact_pages, ListPagesByContactRequest, ::Iterator(ListPagesByContactResponse))

    def list_pages_by_contact_each_item(input : ListPagesByContactRequest) : ::Iterator(Page)
      list_pages_by_contact_pages(input).flat_map do |page|
        page.pages || ::Array(Page?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pages_by_contact_each_item, ListPagesByContactRequest, ::Iterator(Page))

    def list_pages_by_engagement_pages(input : ListPagesByEngagementRequest) : ::Iterator(ListPagesByEngagementResponse)
      Paginators::ListPagesByEngagement.new(self, input)
    end

    define_kwargs_overload(:list_pages_by_engagement_pages, ListPagesByEngagementRequest, ::Iterator(ListPagesByEngagementResponse))

    def list_pages_by_engagement_each_item(input : ListPagesByEngagementRequest) : ::Iterator(Page)
      list_pages_by_engagement_pages(input).flat_map do |page|
        page.pages || ::Array(Page?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_pages_by_engagement_each_item, ListPagesByEngagementRequest, ::Iterator(Page))

    def list_preview_rotation_shifts_pages(input : ListPreviewRotationShiftsRequest) : ::Iterator(ListPreviewRotationShiftsResponse)
      Paginators::ListPreviewRotationShifts.new(self, input)
    end

    define_kwargs_overload(:list_preview_rotation_shifts_pages, ListPreviewRotationShiftsRequest, ::Iterator(ListPreviewRotationShiftsResponse))

    def list_preview_rotation_shifts_each_item(input : ListPreviewRotationShiftsRequest) : ::Iterator(RotationShift)
      list_preview_rotation_shifts_pages(input).flat_map do |page|
        page.rotation_shifts || ::Array(RotationShift?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_preview_rotation_shifts_each_item, ListPreviewRotationShiftsRequest, ::Iterator(RotationShift))

    def list_rotation_overrides_pages(input : ListRotationOverridesRequest) : ::Iterator(ListRotationOverridesResponse)
      Paginators::ListRotationOverrides.new(self, input)
    end

    define_kwargs_overload(:list_rotation_overrides_pages, ListRotationOverridesRequest, ::Iterator(ListRotationOverridesResponse))

    def list_rotation_overrides_each_item(input : ListRotationOverridesRequest) : ::Iterator(RotationOverride)
      list_rotation_overrides_pages(input).flat_map do |page|
        page.rotation_overrides || ::Array(RotationOverride?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rotation_overrides_each_item, ListRotationOverridesRequest, ::Iterator(RotationOverride))

    def list_rotations_pages(input : ListRotationsRequest) : ::Iterator(ListRotationsResponse)
      Paginators::ListRotations.new(self, input)
    end

    define_kwargs_overload(:list_rotations_pages, ListRotationsRequest, ::Iterator(ListRotationsResponse))

    def list_rotations_each_item(input : ListRotationsRequest) : ::Iterator(Rotation)
      list_rotations_pages(input).flat_map do |page|
        page.rotations || ::Array(Rotation?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rotations_each_item, ListRotationsRequest, ::Iterator(Rotation))

    def list_rotation_shifts_pages(input : ListRotationShiftsRequest) : ::Iterator(ListRotationShiftsResponse)
      Paginators::ListRotationShifts.new(self, input)
    end

    define_kwargs_overload(:list_rotation_shifts_pages, ListRotationShiftsRequest, ::Iterator(ListRotationShiftsResponse))

    def list_rotation_shifts_each_item(input : ListRotationShiftsRequest) : ::Iterator(RotationShift)
      list_rotation_shifts_pages(input).flat_map do |page|
        page.rotation_shifts || ::Array(RotationShift?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_rotation_shifts_each_item, ListRotationShiftsRequest, ::Iterator(RotationShift))
    OPERATIONS = {
      {name: :accept_page, input: AcceptPageRequest, output: AcceptPageResponse, kind: :request},
      {name: :activate_contact_channel, input: ActivateContactChannelRequest, output: ActivateContactChannelResponse, kind: :request},
      {name: :create_contact, input: CreateContactRequest, output: CreateContactResponse, kind: :request},
      {name: :create_contact_channel, input: CreateContactChannelRequest, output: CreateContactChannelResponse, kind: :request},
      {name: :create_rotation, input: CreateRotationRequest, output: CreateRotationResponse, kind: :request},
      {name: :create_rotation_override, input: CreateRotationOverrideRequest, output: CreateRotationOverrideResponse, kind: :request},
      {name: :deactivate_contact_channel, input: DeactivateContactChannelRequest, output: DeactivateContactChannelResponse, kind: :request},
      {name: :delete_contact, input: DeleteContactRequest, output: DeleteContactResponse, kind: :request},
      {name: :delete_contact_channel, input: DeleteContactChannelRequest, output: DeleteContactChannelResponse, kind: :request},
      {name: :delete_rotation, input: DeleteRotationRequest, output: DeleteRotationResponse, kind: :request},
      {name: :delete_rotation_override, input: DeleteRotationOverrideRequest, output: DeleteRotationOverrideResponse, kind: :request},
      {name: :describe_engagement, input: DescribeEngagementRequest, output: DescribeEngagementResponse, kind: :request},
      {name: :describe_page, input: DescribePageRequest, output: DescribePageResponse, kind: :request},
      {name: :get_contact, input: GetContactRequest, output: GetContactResponse, kind: :request},
      {name: :get_contact_channel, input: GetContactChannelRequest, output: GetContactChannelResponse, kind: :request},
      {name: :get_contact_policy, input: GetContactPolicyRequest, output: GetContactPolicyResponse, kind: :request},
      {name: :get_rotation, input: GetRotationRequest, output: GetRotationResponse, kind: :request},
      {name: :get_rotation_override, input: GetRotationOverrideRequest, output: GetRotationOverrideResponse, kind: :request},
      {name: :list_contact_channels, input: ListContactChannelsRequest, output: ListContactChannelsResponse, kind: :request},
      {name: :list_contacts, input: ListContactsRequest, output: ListContactsResponse, kind: :request},
      {name: :list_engagements, input: ListEngagementsRequest, output: ListEngagementsResponse, kind: :request},
      {name: :list_page_receipts, input: ListPageReceiptsRequest, output: ListPageReceiptsResponse, kind: :request},
      {name: :list_page_resolutions, input: ListPageResolutionsRequest, output: ListPageResolutionsResponse, kind: :request},
      {name: :list_pages_by_contact, input: ListPagesByContactRequest, output: ListPagesByContactResponse, kind: :request},
      {name: :list_pages_by_engagement, input: ListPagesByEngagementRequest, output: ListPagesByEngagementResponse, kind: :request},
      {name: :list_preview_rotation_shifts, input: ListPreviewRotationShiftsRequest, output: ListPreviewRotationShiftsResponse, kind: :request},
      {name: :list_rotation_overrides, input: ListRotationOverridesRequest, output: ListRotationOverridesResponse, kind: :request},
      {name: :list_rotations, input: ListRotationsRequest, output: ListRotationsResponse, kind: :request},
      {name: :list_rotation_shifts, input: ListRotationShiftsRequest, output: ListRotationShiftsResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_contact_policy, input: PutContactPolicyRequest, output: PutContactPolicyResponse, kind: :request},
      {name: :send_activation_code, input: SendActivationCodeRequest, output: SendActivationCodeResponse, kind: :request},
      {name: :start_engagement, input: StartEngagementRequest, output: StartEngagementResponse, kind: :request},
      {name: :stop_engagement, input: StopEngagementRequest, output: StopEngagementResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_contact, input: UpdateContactRequest, output: UpdateContactResponse, kind: :request},
      {name: :update_contact_channel, input: UpdateContactChannelRequest, output: UpdateContactChannelResponse, kind: :request},
      {name: :update_rotation, input: UpdateRotationRequest, output: UpdateRotationResponse, kind: :request},
    }
  end
end
