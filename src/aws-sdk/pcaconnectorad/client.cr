require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::PcaConnectorAd
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("", config, signing_name: "pca-connector-ad", sdk_id: "Pca Connector Ad")
    end

    private RETRYABLE_ERRORS_LISTTAGSFORRESOURCE                    = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTAGSFORRESOURCE                   = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_TAGRESOURCE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_TAGRESOURCE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UNTAGRESOURCE                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UNTAGRESOURCE                         = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATECONNECTOR                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATECONNECTOR                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETCONNECTOR                           = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETCONNECTOR                          = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETECONNECTOR                        = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETECONNECTOR                       = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTCONNECTORS                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTCONNECTORS                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATEDIRECTORYREGISTRATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATEDIRECTORYREGISTRATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETDIRECTORYREGISTRATION               = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETDIRECTORYREGISTRATION              = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETEDIRECTORYREGISTRATION            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETEDIRECTORYREGISTRATION           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTDIRECTORYREGISTRATIONS             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTDIRECTORYREGISTRATIONS            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETSERVICEPRINCIPALNAME                = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETSERVICEPRINCIPALNAME               = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETESERVICEPRINCIPALNAME             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETESERVICEPRINCIPALNAME            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATESERVICEPRINCIPALNAME             = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATESERVICEPRINCIPALNAME            = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTSERVICEPRINCIPALNAMES              = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTSERVICEPRINCIPALNAMES             = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATEGROUPACCESSCONTROLENTRY     = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTEMPLATEGROUPACCESSCONTROLENTRY    = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATEGROUPACCESSCONTROLENTRY  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETEMPLATEGROUPACCESSCONTROLENTRY = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEMPLATEGROUPACCESSCONTROLENTRY  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETEMPLATEGROUPACCESSCONTROLENTRY = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATEGROUPACCESSCONTROLENTRY  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETEMPLATEGROUPACCESSCONTROLENTRY = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTEMPLATEGROUPACCESSCONTROLENTRIES  = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTEMPLATEGROUPACCESSCONTROLENTRIES = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_CREATETEMPLATE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_CREATETEMPLATE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_GETTEMPLATE                            = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_GETTEMPLATE                           = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_UPDATETEMPLATE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_UPDATETEMPLATE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_DELETETEMPLATE                         = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_DELETETEMPLATE                        = ::Set(::String){"ThrottlingException"}
    private RETRYABLE_ERRORS_LISTTEMPLATES                          = ::Set(::String){"InternalServerException", "ThrottlingException"}
    private THROTTLING_ERRORS_LISTTEMPLATES                         = ::Set(::String){"ThrottlingException"}
    # Lists the tags, if any, that are associated with your resource.
    rest_operation list_tags_for_resource, "ListTagsForResource", ::AWS::PcaConnectorAd::ListTagsForResourceRequest, ::AWS::PcaConnectorAd::ListTagsForResourceResponse, "GET", "/tags/{ResourceArn}", path_shape: "ListTagsForResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTAGSFORRESOURCE, throttling_error_codes: THROTTLING_ERRORS_LISTTAGSFORRESOURCE}

    # Adds one or more tags to your resource.
    rest_operation tag_resource, "TagResource", ::AWS::PcaConnectorAd::TagResourceRequest, nil, "POST", "/tags/{ResourceArn}", return_type: Nil, path_shape: "TagResourceRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_TAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_TAGRESOURCE}

    # Removes one or more tags from your resource.
    rest_operation untag_resource, "UntagResource", ::AWS::PcaConnectorAd::UntagResourceRequest, nil, "DELETE", "/tags/{ResourceArn}", return_type: Nil, path_shape: "UntagResourceRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UNTAGRESOURCE, throttling_error_codes: THROTTLING_ERRORS_UNTAGRESOURCE}

    # Creates a connector between Amazon Web Services Private CA and an
    # Active Directory. You must specify the private CA, directory ID, and
    # security groups.
    rest_operation create_connector, "CreateConnector", ::AWS::PcaConnectorAd::CreateConnectorRequest, ::AWS::PcaConnectorAd::CreateConnectorResponse, "POST", "/connectors",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_CREATECONNECTOR},
      idempotency_token: true

    # Lists information about your connector. You specify the connector on
    # input by its ARN (Amazon Resource Name).
    rest_operation get_connector, "GetConnector", ::AWS::PcaConnectorAd::GetConnectorRequest, ::AWS::PcaConnectorAd::GetConnectorResponse, "GET", "/connectors/{ConnectorArn}", path_shape: "GetConnectorRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETCONNECTOR, throttling_error_codes: THROTTLING_ERRORS_GETCONNECTOR}

    # Deletes a connector for Active Directory. You must provide the Amazon
    # Resource Name (ARN) of the connector that you want to delete. You can
    # find the ARN by calling the
    # [https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_ListConnectors](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_ListConnectors)
    # action. Deleting a connector does not deregister your directory with
    # Amazon Web Services Private CA. You can deregister your directory by
    # calling the
    # [https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_DeleteDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_DeleteDirectoryRegistration)
    # action.
    rest_operation delete_connector, "DeleteConnector", ::AWS::PcaConnectorAd::DeleteConnectorRequest, nil, "DELETE", "/connectors/{ConnectorArn}", return_type: Nil, path_shape: "DeleteConnectorRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETECONNECTOR, throttling_error_codes: THROTTLING_ERRORS_DELETECONNECTOR}

    # Lists the connectors that you created by using the
    # [https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateConnector)
    # action.
    rest_operation list_connectors, "ListConnectors", ::AWS::PcaConnectorAd::ListConnectorsRequest, ::AWS::PcaConnectorAd::ListConnectorsResponse, "GET", "/connectors",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTCONNECTORS, throttling_error_codes: THROTTLING_ERRORS_LISTCONNECTORS}

    # Creates a directory registration that authorizes communication between
    # Amazon Web Services Private CA and an Active Directory
    rest_operation create_directory_registration, "CreateDirectoryRegistration", ::AWS::PcaConnectorAd::CreateDirectoryRegistrationRequest, ::AWS::PcaConnectorAd::CreateDirectoryRegistrationResponse, "POST", "/directoryRegistrations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATEDIRECTORYREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_CREATEDIRECTORYREGISTRATION},
      idempotency_token: true

    # A structure that contains information about your directory
    # registration.
    rest_operation get_directory_registration, "GetDirectoryRegistration", ::AWS::PcaConnectorAd::GetDirectoryRegistrationRequest, ::AWS::PcaConnectorAd::GetDirectoryRegistrationResponse, "GET", "/directoryRegistrations/{DirectoryRegistrationArn}", path_shape: "GetDirectoryRegistrationRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETDIRECTORYREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_GETDIRECTORYREGISTRATION}

    # Deletes a directory registration. Deleting a directory registration
    # deauthorizes Amazon Web Services Private CA with the directory.
    rest_operation delete_directory_registration, "DeleteDirectoryRegistration", ::AWS::PcaConnectorAd::DeleteDirectoryRegistrationRequest, nil, "DELETE", "/directoryRegistrations/{DirectoryRegistrationArn}", return_type: Nil, path_shape: "DeleteDirectoryRegistrationRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETEDIRECTORYREGISTRATION, throttling_error_codes: THROTTLING_ERRORS_DELETEDIRECTORYREGISTRATION}

    # Lists the directory registrations that you created by using the
    # [https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateDirectoryRegistration)
    # action.
    rest_operation list_directory_registrations, "ListDirectoryRegistrations", ::AWS::PcaConnectorAd::ListDirectoryRegistrationsRequest, ::AWS::PcaConnectorAd::ListDirectoryRegistrationsResponse, "GET", "/directoryRegistrations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTDIRECTORYREGISTRATIONS, throttling_error_codes: THROTTLING_ERRORS_LISTDIRECTORYREGISTRATIONS}

    # Lists the service principal name that the connector uses to
    # authenticate with Active Directory.
    rest_operation get_service_principal_name, "GetServicePrincipalName", ::AWS::PcaConnectorAd::GetServicePrincipalNameRequest, ::AWS::PcaConnectorAd::GetServicePrincipalNameResponse, "GET", "/directoryRegistrations/{DirectoryRegistrationArn}/servicePrincipalNames/{ConnectorArn}", path_shape: "GetServicePrincipalNameRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETSERVICEPRINCIPALNAME, throttling_error_codes: THROTTLING_ERRORS_GETSERVICEPRINCIPALNAME}

    # Deletes the service principal name (SPN) used by a connector to
    # authenticate with your Active Directory.
    rest_operation delete_service_principal_name, "DeleteServicePrincipalName", ::AWS::PcaConnectorAd::DeleteServicePrincipalNameRequest, nil, "DELETE", "/directoryRegistrations/{DirectoryRegistrationArn}/servicePrincipalNames/{ConnectorArn}", return_type: Nil, path_shape: "DeleteServicePrincipalNameRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETESERVICEPRINCIPALNAME, throttling_error_codes: THROTTLING_ERRORS_DELETESERVICEPRINCIPALNAME}

    # Creates a service principal name (SPN) for the service account in
    # Active Directory. Kerberos authentication uses SPNs to associate a
    # service instance with a service sign-in account.
    rest_operation create_service_principal_name, "CreateServicePrincipalName", ::AWS::PcaConnectorAd::CreateServicePrincipalNameRequest, nil, "POST", "/directoryRegistrations/{DirectoryRegistrationArn}/servicePrincipalNames/{ConnectorArn}", return_type: Nil, path_shape: "CreateServicePrincipalNameRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATESERVICEPRINCIPALNAME, throttling_error_codes: THROTTLING_ERRORS_CREATESERVICEPRINCIPALNAME},
      idempotency_token: true

    # Lists the service principal names that the connector uses to
    # authenticate with Active Directory.
    rest_operation list_service_principal_names, "ListServicePrincipalNames", ::AWS::PcaConnectorAd::ListServicePrincipalNamesRequest, ::AWS::PcaConnectorAd::ListServicePrincipalNamesResponse, "GET", "/directoryRegistrations/{DirectoryRegistrationArn}/servicePrincipalNames", path_shape: "ListServicePrincipalNamesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTSERVICEPRINCIPALNAMES, throttling_error_codes: THROTTLING_ERRORS_LISTSERVICEPRINCIPALNAMES}

    # Retrieves the group access control entries for a template.
    rest_operation get_template_group_access_control_entry, "GetTemplateGroupAccessControlEntry", ::AWS::PcaConnectorAd::GetTemplateGroupAccessControlEntryRequest, ::AWS::PcaConnectorAd::GetTemplateGroupAccessControlEntryResponse, "GET", "/templates/{TemplateArn}/accessControlEntries/{GroupSecurityIdentifier}", path_shape: "GetTemplateGroupAccessControlEntryRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATEGROUPACCESSCONTROLENTRY, throttling_error_codes: THROTTLING_ERRORS_GETTEMPLATEGROUPACCESSCONTROLENTRY}

    # Update a group access control entry you created using
    # [CreateTemplateGroupAccessControlEntry](https://docs.aws.amazon.com/pca-connector-ad/latest/APIReference/API_CreateTemplateGroupAccessControlEntry.html).
    rest_operation update_template_group_access_control_entry, "UpdateTemplateGroupAccessControlEntry", ::AWS::PcaConnectorAd::UpdateTemplateGroupAccessControlEntryRequest, nil, "PATCH", "/templates/{TemplateArn}/accessControlEntries/{GroupSecurityIdentifier}", return_type: Nil, path_shape: "UpdateTemplateGroupAccessControlEntryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATEGROUPACCESSCONTROLENTRY, throttling_error_codes: THROTTLING_ERRORS_UPDATETEMPLATEGROUPACCESSCONTROLENTRY}

    # Deletes a group access control entry.
    rest_operation delete_template_group_access_control_entry, "DeleteTemplateGroupAccessControlEntry", ::AWS::PcaConnectorAd::DeleteTemplateGroupAccessControlEntryRequest, nil, "DELETE", "/templates/{TemplateArn}/accessControlEntries/{GroupSecurityIdentifier}", return_type: Nil, path_shape: "DeleteTemplateGroupAccessControlEntryRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATEGROUPACCESSCONTROLENTRY, throttling_error_codes: THROTTLING_ERRORS_DELETETEMPLATEGROUPACCESSCONTROLENTRY}

    # Create a group access control entry. Allow or deny Active Directory
    # groups from enrolling and/or autoenrolling with the template based on
    # the group security identifiers (SIDs).
    rest_operation create_template_group_access_control_entry, "CreateTemplateGroupAccessControlEntry", ::AWS::PcaConnectorAd::CreateTemplateGroupAccessControlEntryRequest, nil, "POST", "/templates/{TemplateArn}/accessControlEntries", return_type: Nil, path_shape: "CreateTemplateGroupAccessControlEntryRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATEGROUPACCESSCONTROLENTRY, throttling_error_codes: THROTTLING_ERRORS_CREATETEMPLATEGROUPACCESSCONTROLENTRY},
      idempotency_token: true

    # Lists group access control entries you created.
    rest_operation list_template_group_access_control_entries, "ListTemplateGroupAccessControlEntries", ::AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesRequest, ::AWS::PcaConnectorAd::ListTemplateGroupAccessControlEntriesResponse, "GET", "/templates/{TemplateArn}/accessControlEntries", path_shape: "ListTemplateGroupAccessControlEntriesRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATEGROUPACCESSCONTROLENTRIES, throttling_error_codes: THROTTLING_ERRORS_LISTTEMPLATEGROUPACCESSCONTROLENTRIES}

    # Creates an Active Directory compatible certificate template. The
    # connectors issues certificates using these templates based on the
    # requester’s Active Directory group membership.
    rest_operation create_template, "CreateTemplate", ::AWS::PcaConnectorAd::CreateTemplateRequest, ::AWS::PcaConnectorAd::CreateTemplateResponse, "POST", "/templates",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ServiceQuotaExceededException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_CREATETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_CREATETEMPLATE},
      idempotency_token: true

    # Retrieves a certificate template that the connector uses to issue
    # certificates from a private CA.
    rest_operation get_template, "GetTemplate", ::AWS::PcaConnectorAd::GetTemplateRequest, ::AWS::PcaConnectorAd::GetTemplateResponse, "GET", "/templates/{TemplateArn}", path_shape: "GetTemplateRequest",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_GETTEMPLATE, throttling_error_codes: THROTTLING_ERRORS_GETTEMPLATE}

    # Update template configuration to define the information included in
    # certificates.
    rest_operation update_template, "UpdateTemplate", ::AWS::PcaConnectorAd::UpdateTemplateRequest, nil, "PATCH", "/templates/{TemplateArn}", return_type: Nil, path_shape: "UpdateTemplateRequest",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_UPDATETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_UPDATETEMPLATE}

    # Deletes a template. Certificates issued using the template are still
    # valid until they are revoked or expired.
    rest_operation delete_template, "DeleteTemplate", ::AWS::PcaConnectorAd::DeleteTemplateRequest, nil, "DELETE", "/templates/{TemplateArn}", return_type: Nil, path_shape: "DeleteTemplateRequest",
      errors: [AccessDeniedException, ConflictException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_DELETETEMPLATE, throttling_error_codes: THROTTLING_ERRORS_DELETETEMPLATE}

    # Lists the templates, if any, that are associated with a connector.
    rest_operation list_templates, "ListTemplates", ::AWS::PcaConnectorAd::ListTemplatesRequest, ::AWS::PcaConnectorAd::ListTemplatesResponse, "GET", "/templates",
      errors: [AccessDeniedException, InternalServerException, ResourceNotFoundException, ThrottlingException, ValidationException],
      traits: {retryable_error_codes: RETRYABLE_ERRORS_LISTTEMPLATES, throttling_error_codes: THROTTLING_ERRORS_LISTTEMPLATES}

    def list_connectors_pages(input : ListConnectorsRequest) : ::Iterator(ListConnectorsResponse)
      Paginators::ListConnectors.new(self, input)
    end

    define_kwargs_overload(:list_connectors_pages, ListConnectorsRequest, ::Iterator(ListConnectorsResponse))

    def list_connectors_each_item(input : ListConnectorsRequest) : ::Iterator(ConnectorSummary)
      list_connectors_pages(input).flat_map do |page|
        page.connectors || ::Array(ConnectorSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_connectors_each_item, ListConnectorsRequest, ::Iterator(ConnectorSummary))

    def list_directory_registrations_pages(input : ListDirectoryRegistrationsRequest) : ::Iterator(ListDirectoryRegistrationsResponse)
      Paginators::ListDirectoryRegistrations.new(self, input)
    end

    define_kwargs_overload(:list_directory_registrations_pages, ListDirectoryRegistrationsRequest, ::Iterator(ListDirectoryRegistrationsResponse))

    def list_directory_registrations_each_item(input : ListDirectoryRegistrationsRequest) : ::Iterator(DirectoryRegistrationSummary)
      list_directory_registrations_pages(input).flat_map do |page|
        page.directory_registrations || ::Array(DirectoryRegistrationSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_directory_registrations_each_item, ListDirectoryRegistrationsRequest, ::Iterator(DirectoryRegistrationSummary))

    def list_service_principal_names_pages(input : ListServicePrincipalNamesRequest) : ::Iterator(ListServicePrincipalNamesResponse)
      Paginators::ListServicePrincipalNames.new(self, input)
    end

    define_kwargs_overload(:list_service_principal_names_pages, ListServicePrincipalNamesRequest, ::Iterator(ListServicePrincipalNamesResponse))

    def list_service_principal_names_each_item(input : ListServicePrincipalNamesRequest) : ::Iterator(ServicePrincipalNameSummary)
      list_service_principal_names_pages(input).flat_map do |page|
        page.service_principal_names || ::Array(ServicePrincipalNameSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_principal_names_each_item, ListServicePrincipalNamesRequest, ::Iterator(ServicePrincipalNameSummary))

    def list_template_group_access_control_entries_pages(input : ListTemplateGroupAccessControlEntriesRequest) : ::Iterator(ListTemplateGroupAccessControlEntriesResponse)
      Paginators::ListTemplateGroupAccessControlEntries.new(self, input)
    end

    define_kwargs_overload(:list_template_group_access_control_entries_pages, ListTemplateGroupAccessControlEntriesRequest, ::Iterator(ListTemplateGroupAccessControlEntriesResponse))

    def list_template_group_access_control_entries_each_item(input : ListTemplateGroupAccessControlEntriesRequest) : ::Iterator(AccessControlEntrySummary)
      list_template_group_access_control_entries_pages(input).flat_map do |page|
        page.access_control_entries || ::Array(AccessControlEntrySummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_template_group_access_control_entries_each_item, ListTemplateGroupAccessControlEntriesRequest, ::Iterator(AccessControlEntrySummary))

    def list_templates_pages(input : ListTemplatesRequest) : ::Iterator(ListTemplatesResponse)
      Paginators::ListTemplates.new(self, input)
    end

    define_kwargs_overload(:list_templates_pages, ListTemplatesRequest, ::Iterator(ListTemplatesResponse))

    def list_templates_each_item(input : ListTemplatesRequest) : ::Iterator(TemplateSummary)
      list_templates_pages(input).flat_map do |page|
        page.templates || ::Array(TemplateSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_templates_each_item, ListTemplatesRequest, ::Iterator(TemplateSummary))
    OPERATIONS = {
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: Nil, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: Nil, kind: :request},
      {name: :create_connector, input: CreateConnectorRequest, output: CreateConnectorResponse, kind: :request},
      {name: :get_connector, input: GetConnectorRequest, output: GetConnectorResponse, kind: :request},
      {name: :delete_connector, input: DeleteConnectorRequest, output: Nil, kind: :request},
      {name: :list_connectors, input: ListConnectorsRequest, output: ListConnectorsResponse, kind: :request},
      {name: :create_directory_registration, input: CreateDirectoryRegistrationRequest, output: CreateDirectoryRegistrationResponse, kind: :request},
      {name: :get_directory_registration, input: GetDirectoryRegistrationRequest, output: GetDirectoryRegistrationResponse, kind: :request},
      {name: :delete_directory_registration, input: DeleteDirectoryRegistrationRequest, output: Nil, kind: :request},
      {name: :list_directory_registrations, input: ListDirectoryRegistrationsRequest, output: ListDirectoryRegistrationsResponse, kind: :request},
      {name: :get_service_principal_name, input: GetServicePrincipalNameRequest, output: GetServicePrincipalNameResponse, kind: :request},
      {name: :delete_service_principal_name, input: DeleteServicePrincipalNameRequest, output: Nil, kind: :request},
      {name: :create_service_principal_name, input: CreateServicePrincipalNameRequest, output: Nil, kind: :request},
      {name: :list_service_principal_names, input: ListServicePrincipalNamesRequest, output: ListServicePrincipalNamesResponse, kind: :request},
      {name: :get_template_group_access_control_entry, input: GetTemplateGroupAccessControlEntryRequest, output: GetTemplateGroupAccessControlEntryResponse, kind: :request},
      {name: :update_template_group_access_control_entry, input: UpdateTemplateGroupAccessControlEntryRequest, output: Nil, kind: :request},
      {name: :delete_template_group_access_control_entry, input: DeleteTemplateGroupAccessControlEntryRequest, output: Nil, kind: :request},
      {name: :create_template_group_access_control_entry, input: CreateTemplateGroupAccessControlEntryRequest, output: Nil, kind: :request},
      {name: :list_template_group_access_control_entries, input: ListTemplateGroupAccessControlEntriesRequest, output: ListTemplateGroupAccessControlEntriesResponse, kind: :request},
      {name: :create_template, input: CreateTemplateRequest, output: CreateTemplateResponse, kind: :request},
      {name: :get_template, input: GetTemplateRequest, output: GetTemplateResponse, kind: :request},
      {name: :update_template, input: UpdateTemplateRequest, output: Nil, kind: :request},
      {name: :delete_template, input: DeleteTemplateRequest, output: Nil, kind: :request},
      {name: :list_templates, input: ListTemplatesRequest, output: ListTemplatesResponse, kind: :request},
    }
  end
end
