require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::MarketplaceEntitlementService
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWSMPEntitlementService", "entitlement.marketplace", config, signing_name: "aws-marketplace", sdk_id: "Marketplace Entitlement Service")
    end

    # GetEntitlements retrieves entitlement values for a given product. The
    # results can be filtered based on customer identifier, AWS account ID,
    # license ARN, or product dimensions.
    cbor_operation get_entitlements, "GetEntitlements", ::AWS::MarketplaceEntitlementService::GetEntitlementsRequest, ::AWS::MarketplaceEntitlementService::GetEntitlementsResponse,
      errors: [InternalServiceErrorException, InvalidParameterException, ThrottlingException]

    def get_entitlements_pages(input : GetEntitlementsRequest) : ::Iterator(GetEntitlementsResponse)
      Paginators::GetEntitlements.new(self, input)
    end

    define_kwargs_overload(:get_entitlements_pages, GetEntitlementsRequest, ::Iterator(GetEntitlementsResponse))

    def get_entitlements_each_item(input : GetEntitlementsRequest) : ::Iterator(Entitlement)
      get_entitlements_pages(input).flat_map do |page|
        page.entitlements || ::Array(Entitlement?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_entitlements_each_item, GetEntitlementsRequest, ::Iterator(Entitlement))
    OPERATIONS = {
      {name: :get_entitlements, input: GetEntitlementsRequest, output: GetEntitlementsResponse, kind: :request},
    }
  end
end
