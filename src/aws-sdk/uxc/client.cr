require "../core/clients/rest_json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::Uxc
  class Client
    include RestJSONClient

    def initialize(config = Config.default)
      super("uxc", config, sdk_id: "uxc")
    end

    # Returns the current account customization settings, including account
    # color, visible services, and visible Regions. Settings that you have
    # not configured return their default values: visible Regions and
    # visible services return `null`, and account color returns `none`.
    #
    # **Note:**
    #
    # The `visibleServices` and `visibleRegions` settings control only the
    # appearance of services and Regions in the Amazon Web Services
    # Management Console. They do not restrict access through the CLI, SDKs,
    # or other APIs.
    rest_operation get_account_customizations, "GetAccountCustomizations", ::AWS::Uxc::GetAccountCustomizationsRequest, ::AWS::Uxc::GetAccountCustomizationsResponse, "GET", "/v1/account-customizations",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Returns a paginated list of Amazon Web Services service identifiers
    # that you can use as values for the `visibleServices` setting in
    # [UpdateAccountCustomizations](https://docs.aws.amazon.com/awsconsolehelpdocs/latest/APIReference/API_UpdateAccountCustomizations.html).
    # The available services vary by Amazon Web Services partition. Use
    # pagination to retrieve all results.
    #
    # **Note:**
    #
    # The `visibleServices` setting controls only the appearance of services
    # in the Amazon Web Services Management Console. It does not restrict
    # access through the CLI, SDKs, or other APIs.
    rest_operation list_services, "ListServices", ::AWS::Uxc::ListServicesRequest, ::AWS::Uxc::ListServicesResponse, "GET", "/v1/services",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    # Updates one or more account customization settings. You can update
    # account color, visible services, and visible Regions in a single
    # request. Only the settings that you include in the request body are
    # modified. Omitted settings remain unchanged. To reset a setting to its
    # default behavior, set the value to `null` for visible Regions and
    # visible services, or `none` for account color. This operation is
    # idempotent.
    #
    # **Note:**
    #
    # The `visibleServices` and `visibleRegions` settings control only the
    # appearance of services and Regions in the Amazon Web Services
    # Management Console. They do not restrict access through the CLI, SDKs,
    # or other APIs.
    rest_operation update_account_customizations, "UpdateAccountCustomizations", ::AWS::Uxc::UpdateAccountCustomizationsRequest, ::AWS::Uxc::UpdateAccountCustomizationsResponse, "PATCH", "/v1/account-customizations",
      body: input.to_json, content_type: "application/json",
      errors: [AccessDeniedException, InternalServerException, ThrottlingException, ValidationException]

    def list_services_pages(input : ListServicesRequest) : ::Iterator(ListServicesResponse)
      Paginators::ListServices.new(self, input)
    end

    define_kwargs_overload(:list_services_pages, ListServicesRequest, ::Iterator(ListServicesResponse))

    def list_services_each_item(input : ListServicesRequest) : ::Iterator(::String)
      list_services_pages(input).flat_map do |page|
        page.services || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_services_each_item, ListServicesRequest, ::Iterator(::String))
    OPERATIONS = {
      {name: :get_account_customizations, input: GetAccountCustomizationsRequest, output: GetAccountCustomizationsResponse, kind: :request},
      {name: :list_services, input: ListServicesRequest, output: ListServicesResponse, kind: :request},
      {name: :update_account_customizations, input: UpdateAccountCustomizationsRequest, output: UpdateAccountCustomizationsResponse, kind: :request},
    }
  end
end
