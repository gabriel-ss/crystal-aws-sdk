require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::NotificationsContacts
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("notifications-contacts", config, sdk_id: "NotificationsContacts")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE   = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE  = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEEMAILCONTACT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEEMAILCONTACT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETEMAILCONTACT       = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETEMAILCONTACT      = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEEMAILCONTACT    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEEMAILCONTACT   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTEMAILCONTACTS     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTEMAILCONTACTS    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_ACTIVATEEMAILCONTACT  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_ACTIVATEEMAILCONTACT = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_SENDACTIVATIONCODE    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_SENDACTIVATIONCODE   = ::Set(::String){"ThrottlingException"}
    # Lists all of the tags associated with the Amazon Resource Name (ARN)
    # that you specify. The resource can be a user, server, or role.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::NotificationsContacts::ListTagsForResourceRequest, ::AWS::NotificationsContacts::ListTagsForResourceResponse, "GET", "/tags/{arn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Attaches a key-value pair to a resource, as identified by its Amazon
    # Resource Name (ARN). Taggable resources in AWS User Notifications
    # Contacts include email contacts.
    rest_operation tag_resource, "TagResource", ::AWS::NotificationsContacts::TagResourceRequest, ::AWS::NotificationsContacts::TagResourceResponse, "POST", "/tags/{arn}", path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Detaches a key-value pair from a resource, as identified by its Amazon
    # Resource Name (ARN). Taggable resources in AWS User Notifications
    # Contacts include email contacts..
    rest_operation untag_resource, "UntagResource", ::AWS::NotificationsContacts::UntagResourceRequest, ::AWS::NotificationsContacts::UntagResourceResponse, "DELETE", "/tags/{arn}", path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates an email contact for the provided email address.
    rest_operation create_email_contact, "CreateEmailContact", ::AWS::NotificationsContacts::CreateEmailContactRequest, ::AWS::NotificationsContacts::CreateEmailContactResponse, "POST", "/2022-09-19/emailcontacts",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEEMAILCONTACT, throttling_error_codes: THROTTLING_ERRORS_CREATEEMAILCONTACT}

    # Returns an email contact.
    rest_operation get_email_contact, "GetEmailContact", ::AWS::NotificationsContacts::GetEmailContactRequest, ::AWS::NotificationsContacts::GetEmailContactResponse, "GET", "/emailcontacts/{arn}", path_shape: "GetEmailContactRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_GETEMAILCONTACT, throttling_error_codes: THROTTLING_ERRORS_GETEMAILCONTACT}

    # Deletes an email contact.
    #
    # **Note:**
    #
    # Deleting an email contact removes it from all associated notification
    # configurations.
    rest_operation delete_email_contact, "DeleteEmailContact", ::AWS::NotificationsContacts::DeleteEmailContactRequest, ::AWS::NotificationsContacts::DeleteEmailContactResponse, "DELETE", "/emailcontacts/{arn}", path_shape: "DeleteEmailContactRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEEMAILCONTACT, throttling_error_codes: THROTTLING_ERRORS_DELETEEMAILCONTACT}

    # Lists all email contacts created under the Account.
    rest_operation list_email_contacts, "ListEmailContacts", ::AWS::NotificationsContacts::ListEmailContactsRequest, ::AWS::NotificationsContacts::ListEmailContactsResponse, "GET", "/emailcontacts",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {response_contains_sensitive: true, retryable_error_codes: RETRYABLE_ERRORS_LISTEMAILCONTACTS, throttling_error_codes: THROTTLING_ERRORS_LISTEMAILCONTACTS}

    # Activates an email contact using an activation code. This code is in
    # the activation email sent to the email address associated with this
    # email contact.
    rest_operation activate_email_contact, "ActivateEmailContact", ::AWS::NotificationsContacts::ActivateEmailContactRequest, ::AWS::NotificationsContacts::ActivateEmailContactResponse, "PUT", "/emailcontacts/{arn}/activate/{code}", path_shape: "ActivateEmailContactRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_ACTIVATEEMAILCONTACT, throttling_error_codes: THROTTLING_ERRORS_ACTIVATEEMAILCONTACT}

    # Sends an activation email to the email address associated with the
    # specified email contact.
    #
    # **Note:**
    #
    # It might take a few minutes for the activation email to arrive. If it
    # doesn't arrive, check in your spam folder or try sending another
    # activation email.
    rest_operation send_activation_code, "SendActivationCode", ::AWS::NotificationsContacts::SendActivationCodeRequest, ::AWS::NotificationsContacts::SendActivationCodeResponse, "POST", "/2022-10-31/emailcontacts/{arn}/activate/send", path_shape: "SendActivationCodeRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_SENDACTIVATIONCODE, throttling_error_codes: THROTTLING_ERRORS_SENDACTIVATIONCODE}

    def list_email_contacts_pages(input : ListEmailContactsRequest) : ::Iterator(ListEmailContactsResponse)
      Paginators::ListEmailContacts.new(self, input)
    end

    define_kwargs_overload(:list_email_contacts_pages, ListEmailContactsRequest, ::Iterator(ListEmailContactsResponse))

    def list_email_contacts_each_item(input : ListEmailContactsRequest) : ::Iterator(EmailContact)
      list_email_contacts_pages(input).flat_map do |page|
        page.email_contacts || ::Array(EmailContact?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_email_contacts_each_item, ListEmailContactsRequest, ::Iterator(EmailContact))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :create_email_contact, input: CreateEmailContactRequest, output: CreateEmailContactResponse, kind: :request},
      {name: :get_email_contact, input: GetEmailContactRequest, output: GetEmailContactResponse, kind: :request},
      {name: :delete_email_contact, input: DeleteEmailContactRequest, output: DeleteEmailContactResponse, kind: :request},
      {name: :list_email_contacts, input: ListEmailContactsRequest, output: ListEmailContactsResponse, kind: :request},
      {name: :activate_email_contact, input: ActivateEmailContactRequest, output: ActivateEmailContactResponse, kind: :request},
      {name: :send_activation_code, input: SendActivationCodeRequest, output: SendActivationCodeResponse, kind: :request},
    }
  end
end
