require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::MigrationHubConfig
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSMigrationHubMultiAccountService", "migrationhub-config", "1.1", config, signing_name: "mgh", sdk_id: "MigrationHub Config")
    end

    # This API sets up the home region for the calling account only.
    json_operation create_home_region_control, "CreateHomeRegionControl", ::AWS::MigrationHubConfig::CreateHomeRegionControlRequest, ::AWS::MigrationHubConfig::CreateHomeRegionControlResponse,
      errors: [AccessDeniedException, DryRunOperation, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    # This operation deletes the home region configuration for the calling
    # account. The operation does not delete discovery or migration tracking
    # data in the home region.
    json_operation delete_home_region_control, "DeleteHomeRegionControl", ::AWS::MigrationHubConfig::DeleteHomeRegionControlRequest, ::AWS::MigrationHubConfig::DeleteHomeRegionControlResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    # This API permits filtering on the `ControlId` and `HomeRegion` fields.
    json_operation describe_home_region_controls, "DescribeHomeRegionControls", ::AWS::MigrationHubConfig::DescribeHomeRegionControlsRequest, ::AWS::MigrationHubConfig::DescribeHomeRegionControlsResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    # Returns the calling account’s home region, if configured. This API
    # is used by other AWS services to determine the regional endpoint for
    # calling AWS Application Discovery Service and Migration Hub. You must
    # call `GetHomeRegion` at least once before you call any other AWS
    # Application Discovery Service and AWS Migration Hub APIs, to obtain
    # the account's Migration Hub home region.
    json_operation get_home_region, "GetHomeRegion", ::AWS::MigrationHubConfig::GetHomeRegionRequest, ::AWS::MigrationHubConfig::GetHomeRegionResponse,
      errors: [AccessDeniedException, InternalServerError, InvalidInputException, ServiceUnavailableException, ThrottlingException]

    def describe_home_region_controls_pages(input : DescribeHomeRegionControlsRequest) : ::Iterator(DescribeHomeRegionControlsResponse)
      Paginators::DescribeHomeRegionControls.new(self, input)
    end

    define_kwargs_overload(:describe_home_region_controls_pages, DescribeHomeRegionControlsRequest, ::Iterator(DescribeHomeRegionControlsResponse))

    def describe_home_region_controls_each_item(input : DescribeHomeRegionControlsRequest) : ::Iterator(HomeRegionControl)
      describe_home_region_controls_pages(input).flat_map do |page|
        page.home_region_controls || ::Array(HomeRegionControl?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_home_region_controls_each_item, DescribeHomeRegionControlsRequest, ::Iterator(HomeRegionControl))
    OPERATIONS = {
      {name: :create_home_region_control, input: CreateHomeRegionControlRequest, output: CreateHomeRegionControlResponse, kind: :request},
      {name: :delete_home_region_control, input: DeleteHomeRegionControlRequest, output: DeleteHomeRegionControlResponse, kind: :request},
      {name: :describe_home_region_controls, input: DescribeHomeRegionControlsRequest, output: DescribeHomeRegionControlsResponse, kind: :request},
      {name: :get_home_region, input: GetHomeRegionRequest, output: GetHomeRegionResponse, kind: :request},
    }
  end
end
