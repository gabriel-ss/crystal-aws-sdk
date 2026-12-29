require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::ServiceQuotas
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("ServiceQuotasV20190624", "servicequotas", "1.1", config, sdk_id: "Service Quotas")
    end

    # Associates your quota request template with your organization. When a
    # new Amazon Web Services account is created in your organization, the
    # quota increase requests in the template are automatically applied to
    # the account. You can add a quota increase request for any adjustable
    # quota to your template.
    json_operation associate_service_quota_template, "AssociateServiceQuotaTemplate", ::AWS::ServiceQuotas::AssociateServiceQuotaTemplateRequest, ::AWS::ServiceQuotas::AssociateServiceQuotaTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, NoAvailableOrganizationException, OrganizationNotInAllFeaturesModeException, ServiceException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Creates a Support case for an existing quota increase request. This
    # call only creates a Support case if the request has a `Pending`
    # status.
    json_operation create_support_case, "CreateSupportCase", ::AWS::ServiceQuotas::CreateSupportCaseRequest, ::AWS::ServiceQuotas::CreateSupportCaseResponse,
      errors: [AccessDeniedException, DependencyAccessDeniedException, IllegalArgumentException, InvalidResourceStateException, NoSuchResourceException, ResourceAlreadyExistsException, ServiceException, TooManyRequestsException]

    # Deletes the quota increase request for the specified quota from your
    # quota request template.
    json_operation delete_service_quota_increase_request_from_template, "DeleteServiceQuotaIncreaseRequestFromTemplate", ::AWS::ServiceQuotas::DeleteServiceQuotaIncreaseRequestFromTemplateRequest, ::AWS::ServiceQuotas::DeleteServiceQuotaIncreaseRequestFromTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, IllegalArgumentException, NoAvailableOrganizationException, NoSuchResourceException, ServiceException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Disables your quota request template. After a template is disabled,
    # the quota increase requests in the template are not applied to new
    # Amazon Web Services accounts in your organization. Disabling a quota
    # request template does not apply its quota increase requests.
    json_operation disassociate_service_quota_template, "DisassociateServiceQuotaTemplate", ::AWS::ServiceQuotas::DisassociateServiceQuotaTemplateRequest, ::AWS::ServiceQuotas::DisassociateServiceQuotaTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, NoAvailableOrganizationException, ServiceException, ServiceQuotaTemplateNotInUseException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Retrieves the status of the association for the quota request
    # template.
    json_operation get_association_for_service_quota_template, "GetAssociationForServiceQuotaTemplate", ::AWS::ServiceQuotas::GetAssociationForServiceQuotaTemplateRequest, ::AWS::ServiceQuotas::GetAssociationForServiceQuotaTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, NoAvailableOrganizationException, ServiceException, ServiceQuotaTemplateNotInUseException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Retrieves information about your [Service Quotas Automatic
    # Management](https://docs.aws.amazon.com/servicequotas/latest/userguide/automatic-management.html)
    # configuration. Automatic Management monitors your Service Quotas
    # utilization and notifies you before you run out of your allocated
    # quotas.
    json_operation get_auto_management_configuration, "GetAutoManagementConfiguration", ::AWS::ServiceQuotas::GetAutoManagementConfigurationRequest, ::AWS::ServiceQuotas::GetAutoManagementConfigurationResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves the default value for the specified quota. The default value
    # does not reflect any quota increases.
    json_operation get_aws_default_service_quota, "GetAWSDefaultServiceQuota", ::AWS::ServiceQuotas::GetAWSDefaultServiceQuotaRequest, ::AWS::ServiceQuotas::GetAWSDefaultServiceQuotaResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves the quota utilization report for your Amazon Web Services
    # account. This operation returns paginated results showing your quota
    # usage across all Amazon Web Services services, sorted by utilization
    # percentage in descending order (highest utilization first).
    #
    # You must first initiate a report using the
    # `StartQuotaUtilizationReport` operation. The report generation process
    # is asynchronous and may take several seconds to complete. Poll this
    # operation periodically to check the status and retrieve results when
    # the report is ready.
    #
    # Each report contains up to 1,000 quota records per page. Use the
    # `NextToken` parameter to retrieve additional pages of results. Reports
    # are automatically deleted after 15 minutes.
    json_operation get_quota_utilization_report, "GetQuotaUtilizationReport", ::AWS::ServiceQuotas::GetQuotaUtilizationReportRequest, ::AWS::ServiceQuotas::GetQuotaUtilizationReportResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves information about the specified quota increase request.
    json_operation get_requested_service_quota_change, "GetRequestedServiceQuotaChange", ::AWS::ServiceQuotas::GetRequestedServiceQuotaChangeRequest, ::AWS::ServiceQuotas::GetRequestedServiceQuotaChangeResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves the applied quota value for the specified account-level or
    # resource-level quota. For some quotas, only the default values are
    # available. If the applied quota value is not available for a quota,
    # the quota is not retrieved.
    json_operation get_service_quota, "GetServiceQuota", ::AWS::ServiceQuotas::GetServiceQuotaRequest, ::AWS::ServiceQuotas::GetServiceQuotaResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves information about the specified quota increase request in
    # your quota request template.
    json_operation get_service_quota_increase_request_from_template, "GetServiceQuotaIncreaseRequestFromTemplate", ::AWS::ServiceQuotas::GetServiceQuotaIncreaseRequestFromTemplateRequest, ::AWS::ServiceQuotas::GetServiceQuotaIncreaseRequestFromTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, IllegalArgumentException, NoAvailableOrganizationException, NoSuchResourceException, ServiceException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Lists the default values for the quotas for the specified Amazon Web
    # Services service. A default value does not reflect any quota
    # increases.
    json_operation list_aws_default_service_quotas, "ListAWSDefaultServiceQuotas", ::AWS::ServiceQuotas::ListAWSDefaultServiceQuotasRequest, ::AWS::ServiceQuotas::ListAWSDefaultServiceQuotasResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves the quota increase requests for the specified Amazon Web
    # Services service. Filter responses to return quota requests at either
    # the account level, resource level, or all levels. Responses include
    # any open or closed requests within 90 days.
    json_operation list_requested_service_quota_change_history, "ListRequestedServiceQuotaChangeHistory", ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryRequest, ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Retrieves the quota increase requests for the specified quota. Filter
    # responses to return quota requests at either the account level,
    # resource level, or all levels.
    json_operation list_requested_service_quota_change_history_by_quota, "ListRequestedServiceQuotaChangeHistoryByQuota", ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaRequest, ::AWS::ServiceQuotas::ListRequestedServiceQuotaChangeHistoryByQuotaResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Lists the quota increase requests in the specified quota request
    # template.
    json_operation list_service_quota_increase_requests_in_template, "ListServiceQuotaIncreaseRequestsInTemplate", ::AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateRequest, ::AWS::ServiceQuotas::ListServiceQuotaIncreaseRequestsInTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, IllegalArgumentException, NoAvailableOrganizationException, ServiceException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Lists the applied quota values for the specified Amazon Web Services
    # service. For some quotas, only the default values are available. If
    # the applied quota value is not available for a quota, the quota is not
    # retrieved. Filter responses to return applied quota values at either
    # the account level, resource level, or all levels.
    json_operation list_service_quotas, "ListServiceQuotas", ::AWS::ServiceQuotas::ListServiceQuotasRequest, ::AWS::ServiceQuotas::ListServiceQuotasResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Lists the names and codes for the Amazon Web Services services
    # integrated with Service Quotas.
    json_operation list_services, "ListServices", ::AWS::ServiceQuotas::ListServicesRequest, ::AWS::ServiceQuotas::ListServicesResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, ServiceException, TooManyRequestsException]

    # Returns a list of the tags assigned to the specified applied quota.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::ServiceQuotas::ListTagsForResourceRequest, ::AWS::ServiceQuotas::ListTagsForResourceResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Adds a quota increase request to your quota request template.
    json_operation put_service_quota_increase_request_into_template, "PutServiceQuotaIncreaseRequestIntoTemplate", ::AWS::ServiceQuotas::PutServiceQuotaIncreaseRequestIntoTemplateRequest, ::AWS::ServiceQuotas::PutServiceQuotaIncreaseRequestIntoTemplateResponse,
      errors: [AccessDeniedException, AWSServiceAccessNotEnabledException, DependencyAccessDeniedException, IllegalArgumentException, NoAvailableOrganizationException, NoSuchResourceException, QuotaExceededException, ServiceException, TemplatesNotAvailableInRegionException, TooManyRequestsException]

    # Submits a quota increase request for the specified quota at the
    # account or resource level.
    json_operation request_service_quota_increase, "RequestServiceQuotaIncrease", ::AWS::ServiceQuotas::RequestServiceQuotaIncreaseRequest, ::AWS::ServiceQuotas::RequestServiceQuotaIncreaseResponse,
      errors: [AccessDeniedException, DependencyAccessDeniedException, IllegalArgumentException, InvalidResourceStateException, NoSuchResourceException, QuotaExceededException, ResourceAlreadyExistsException, ServiceException, TooManyRequestsException]

    # Starts [Service Quotas Automatic
    # Management](https://docs.aws.amazon.com/servicequotas/latest/userguide/automatic-management.html)
    # for an Amazon Web Services account, including notification preferences
    # and excluded quotas configurations. Automatic Management monitors your
    # Service Quotas utilization and notifies you before you run out of your
    # allocated quotas.
    json_operation start_auto_management, "StartAutoManagement", ::AWS::ServiceQuotas::StartAutoManagementRequest, ::AWS::ServiceQuotas::StartAutoManagementResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Initiates the generation of a quota utilization report for your Amazon
    # Web Services account. This asynchronous operation analyzes your quota
    # usage across all Amazon Web Services services and returns a unique
    # report identifier that you can use to retrieve the results.
    #
    # The report generation process may take several seconds to complete,
    # depending on the number of quotas in your account. Use the
    # `GetQuotaUtilizationReport` operation to check the status and retrieve
    # the results when the report is ready.
    json_operation start_quota_utilization_report, "StartQuotaUtilizationReport", ::AWS::ServiceQuotas::StartQuotaUtilizationReportRequest, ::AWS::ServiceQuotas::StartQuotaUtilizationReportResponse,
      errors: [AccessDeniedException, IllegalArgumentException, InvalidPaginationTokenException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Stops [Service Quotas Automatic
    # Management](https://docs.aws.amazon.com/servicequotas/latest/userguide/automatic-management.html)
    # for an Amazon Web Services account and removes all associated
    # configurations. Automatic Management monitors your Service Quotas
    # utilization and notifies you before you run out of your allocated
    # quotas.
    json_operation stop_auto_management, "StopAutoManagement", ::AWS::ServiceQuotas::StopAutoManagementRequest, ::AWS::ServiceQuotas::StopAutoManagementResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Adds tags to the specified applied quota. You can include one or more
    # tags to add to the quota.
    json_operation tag_resource, "TagResource", ::AWS::ServiceQuotas::TagResourceRequest, ::AWS::ServiceQuotas::TagResourceResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TagPolicyViolationException, TooManyRequestsException, TooManyTagsException]

    # Removes tags from the specified applied quota. You can specify one or
    # more tags to remove.
    json_operation untag_resource, "UntagResource", ::AWS::ServiceQuotas::UntagResourceRequest, ::AWS::ServiceQuotas::UntagResourceResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    # Updates your [Service Quotas Automatic
    # Management](https://docs.aws.amazon.com/servicequotas/latest/userguide/automatic-management.html)
    # configuration, including notification preferences and excluded quotas.
    # Automatic Management monitors your Service Quotas utilization and
    # notifies you before you run out of your allocated quotas.
    json_operation update_auto_management, "UpdateAutoManagement", ::AWS::ServiceQuotas::UpdateAutoManagementRequest, ::AWS::ServiceQuotas::UpdateAutoManagementResponse,
      errors: [AccessDeniedException, IllegalArgumentException, NoSuchResourceException, ServiceException, TooManyRequestsException]

    def list_aws_default_service_quotas_pages(input : ListAWSDefaultServiceQuotasRequest) : ::Iterator(ListAWSDefaultServiceQuotasResponse)
      Paginators::ListAWSDefaultServiceQuotas.new(self, input)
    end

    define_kwargs_overload(:list_aws_default_service_quotas_pages, ListAWSDefaultServiceQuotasRequest, ::Iterator(ListAWSDefaultServiceQuotasResponse))

    def list_aws_default_service_quotas_each_item(input : ListAWSDefaultServiceQuotasRequest) : ::Iterator(ServiceQuota)
      list_aws_default_service_quotas_pages(input).flat_map do |page|
        page.quotas || ::Array(ServiceQuota?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_aws_default_service_quotas_each_item, ListAWSDefaultServiceQuotasRequest, ::Iterator(ServiceQuota))

    def list_requested_service_quota_change_history_pages(input : ListRequestedServiceQuotaChangeHistoryRequest) : ::Iterator(ListRequestedServiceQuotaChangeHistoryResponse)
      Paginators::ListRequestedServiceQuotaChangeHistory.new(self, input)
    end

    define_kwargs_overload(:list_requested_service_quota_change_history_pages, ListRequestedServiceQuotaChangeHistoryRequest, ::Iterator(ListRequestedServiceQuotaChangeHistoryResponse))

    def list_requested_service_quota_change_history_each_item(input : ListRequestedServiceQuotaChangeHistoryRequest) : ::Iterator(RequestedServiceQuotaChange)
      list_requested_service_quota_change_history_pages(input).flat_map do |page|
        page.requested_quotas || ::Array(RequestedServiceQuotaChange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_requested_service_quota_change_history_each_item, ListRequestedServiceQuotaChangeHistoryRequest, ::Iterator(RequestedServiceQuotaChange))

    def list_requested_service_quota_change_history_by_quota_pages(input : ListRequestedServiceQuotaChangeHistoryByQuotaRequest) : ::Iterator(ListRequestedServiceQuotaChangeHistoryByQuotaResponse)
      Paginators::ListRequestedServiceQuotaChangeHistoryByQuota.new(self, input)
    end

    define_kwargs_overload(:list_requested_service_quota_change_history_by_quota_pages, ListRequestedServiceQuotaChangeHistoryByQuotaRequest, ::Iterator(ListRequestedServiceQuotaChangeHistoryByQuotaResponse))

    def list_requested_service_quota_change_history_by_quota_each_item(input : ListRequestedServiceQuotaChangeHistoryByQuotaRequest) : ::Iterator(RequestedServiceQuotaChange)
      list_requested_service_quota_change_history_by_quota_pages(input).flat_map do |page|
        page.requested_quotas || ::Array(RequestedServiceQuotaChange?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_requested_service_quota_change_history_by_quota_each_item, ListRequestedServiceQuotaChangeHistoryByQuotaRequest, ::Iterator(RequestedServiceQuotaChange))

    def list_service_quota_increase_requests_in_template_pages(input : ListServiceQuotaIncreaseRequestsInTemplateRequest) : ::Iterator(ListServiceQuotaIncreaseRequestsInTemplateResponse)
      Paginators::ListServiceQuotaIncreaseRequestsInTemplate.new(self, input)
    end

    define_kwargs_overload(:list_service_quota_increase_requests_in_template_pages, ListServiceQuotaIncreaseRequestsInTemplateRequest, ::Iterator(ListServiceQuotaIncreaseRequestsInTemplateResponse))

    def list_service_quota_increase_requests_in_template_each_item(input : ListServiceQuotaIncreaseRequestsInTemplateRequest) : ::Iterator(ServiceQuotaIncreaseRequestInTemplate)
      list_service_quota_increase_requests_in_template_pages(input).flat_map do |page|
        page.service_quota_increase_request_in_template_list || ::Array(ServiceQuotaIncreaseRequestInTemplate?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_quota_increase_requests_in_template_each_item, ListServiceQuotaIncreaseRequestsInTemplateRequest, ::Iterator(ServiceQuotaIncreaseRequestInTemplate))

    def list_service_quotas_pages(input : ListServiceQuotasRequest) : ::Iterator(ListServiceQuotasResponse)
      Paginators::ListServiceQuotas.new(self, input)
    end

    define_kwargs_overload(:list_service_quotas_pages, ListServiceQuotasRequest, ::Iterator(ListServiceQuotasResponse))

    def list_service_quotas_each_item(input : ListServiceQuotasRequest) : ::Iterator(ServiceQuota)
      list_service_quotas_pages(input).flat_map do |page|
        page.quotas || ::Array(ServiceQuota?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_quotas_each_item, ListServiceQuotasRequest, ::Iterator(ServiceQuota))

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(ServiceInfo)
      list_services_pages(input).flat_map do |page|
        page.services || ::Array(ServiceInfo?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(ServiceInfo))
    OPERATIONS = {
      {name: :associate_service_quota_template, input: AssociateServiceQuotaTemplateRequest, output: AssociateServiceQuotaTemplateResponse, kind: :request},
      {name: :create_support_case, input: CreateSupportCaseRequest, output: CreateSupportCaseResponse, kind: :request},
      {name: :delete_service_quota_increase_request_from_template, input: DeleteServiceQuotaIncreaseRequestFromTemplateRequest, output: DeleteServiceQuotaIncreaseRequestFromTemplateResponse, kind: :request},
      {name: :disassociate_service_quota_template, input: DisassociateServiceQuotaTemplateRequest, output: DisassociateServiceQuotaTemplateResponse, kind: :request},
      {name: :get_association_for_service_quota_template, input: GetAssociationForServiceQuotaTemplateRequest, output: GetAssociationForServiceQuotaTemplateResponse, kind: :request},
      {name: :get_auto_management_configuration, input: GetAutoManagementConfigurationRequest, output: GetAutoManagementConfigurationResponse, kind: :request},
      {name: :get_aws_default_service_quota, input: GetAWSDefaultServiceQuotaRequest, output: GetAWSDefaultServiceQuotaResponse, kind: :request},
      {name: :get_quota_utilization_report, input: GetQuotaUtilizationReportRequest, output: GetQuotaUtilizationReportResponse, kind: :request},
      {name: :get_requested_service_quota_change, input: GetRequestedServiceQuotaChangeRequest, output: GetRequestedServiceQuotaChangeResponse, kind: :request},
      {name: :get_service_quota, input: GetServiceQuotaRequest, output: GetServiceQuotaResponse, kind: :request},
      {name: :get_service_quota_increase_request_from_template, input: GetServiceQuotaIncreaseRequestFromTemplateRequest, output: GetServiceQuotaIncreaseRequestFromTemplateResponse, kind: :request},
      {name: :list_aws_default_service_quotas, input: ListAWSDefaultServiceQuotasRequest, output: ListAWSDefaultServiceQuotasResponse, kind: :request},
      {name: :list_requested_service_quota_change_history, input: ListRequestedServiceQuotaChangeHistoryRequest, output: ListRequestedServiceQuotaChangeHistoryResponse, kind: :request},
      {name: :list_requested_service_quota_change_history_by_quota, input: ListRequestedServiceQuotaChangeHistoryByQuotaRequest, output: ListRequestedServiceQuotaChangeHistoryByQuotaResponse, kind: :request},
      {name: :list_service_quota_increase_requests_in_template, input: ListServiceQuotaIncreaseRequestsInTemplateRequest, output: ListServiceQuotaIncreaseRequestsInTemplateResponse, kind: :request},
      {name: :list_service_quotas, input: ListServiceQuotasRequest, output: ListServiceQuotasResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :put_service_quota_increase_request_into_template, input: PutServiceQuotaIncreaseRequestIntoTemplateRequest, output: PutServiceQuotaIncreaseRequestIntoTemplateResponse, kind: :request},
      {name: :request_service_quota_increase, input: RequestServiceQuotaIncreaseRequest, output: RequestServiceQuotaIncreaseResponse, kind: :request},
      {name: :start_auto_management, input: StartAutoManagementRequest, output: StartAutoManagementResponse, kind: :request},
      {name: :start_quota_utilization_report, input: StartQuotaUtilizationReportRequest, output: StartQuotaUtilizationReportResponse, kind: :request},
      {name: :stop_auto_management, input: StopAutoManagementRequest, output: StopAutoManagementResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_auto_management, input: UpdateAutoManagementRequest, output: UpdateAutoManagementResponse, kind: :request},
    }
  end
end
