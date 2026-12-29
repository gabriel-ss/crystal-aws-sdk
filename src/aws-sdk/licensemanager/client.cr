require "../core/clients/json"
require "../core/codecs/http_field"
require "../core/errors"
require "./service_error"

module AWS::LicenseManager
  class Client
    include JSONClient

    def initialize(config = Config.default)
      super("AWSLicenseManager", "license-manager", "1.1", config, sdk_id: "License Manager")
    end

    # Accepts the specified grant.
    json_operation accept_grant, "AcceptGrant", ::AWS::LicenseManager::AcceptGrantRequest, ::AWS::LicenseManager::AcceptGrantResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Checks in the specified license. Check in a license when it is no
    # longer in use.
    json_operation check_in_license, "CheckInLicense", ::AWS::LicenseManager::CheckInLicenseRequest, ::AWS::LicenseManager::CheckInLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, InvalidParameterValueException, RateLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Checks out the specified license for offline use.
    json_operation checkout_borrow_license, "CheckoutBorrowLicense", ::AWS::LicenseManager::CheckoutBorrowLicenseRequest, ::AWS::LicenseManager::CheckoutBorrowLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, EntitlementNotAllowedException, InvalidParameterValueException, NoEntitlementsAllowedException, RateLimitExceededException, RedirectException, ResourceNotFoundException, ServerInternalException, UnsupportedDigitalSignatureMethodException, ValidationException]

    # Checks out the specified license.
    #
    # **Note:**
    #
    # If the account that created the license is the same that is performing
    # the check out, you must specify the account as the beneficiary.
    json_operation checkout_license, "CheckoutLicense", ::AWS::LicenseManager::CheckoutLicenseRequest, ::AWS::LicenseManager::CheckoutLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, NoEntitlementsAllowedException, RateLimitExceededException, RedirectException, ResourceNotFoundException, ServerInternalException, UnsupportedDigitalSignatureMethodException, ValidationException]

    # Creates a grant for the specified license. A grant shares the use of
    # license entitlements with a specific Amazon Web Services account, an
    # organization, or an organizational unit (OU). For more information,
    # see [Granted licenses in License
    # Manager](https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html)
    # in the *License Manager User Guide*.
    #
    # Set the type of grant with the `GrantType` field:
    #
    # - `BuyerGrant` - The default grant type, created by the seller when a
    #   customer subscribes to a product. The seller creates a license for
    #   the subscription and a buyer grant for the customer. With a buyer
    #   grant, the customer can use, consume, and distribute the license,
    #   according to the permissions the seller sets in the product
    #   contract.
    # - `DelegateGrant` - A delegate grant gives the grantee read-only
    #   visibility into the licenses and grants that you have distributed to
    #   buyers for a product. The grantee can monitor that activity on your
    #   behalf, and can also listen for the related Amazon EventBridge
    #   events. A delegate grant conveys no entitlement to use the licenses,
    #   and its only allowed operation is `ListReceivedLicenses`. You must
    #   create the delegate grant, and its license, from the same Amazon Web
    #   Services account that you used to create those buyer licenses and
    #   grants.
    json_operation create_grant, "CreateGrant", ::AWS::LicenseManager::CreateGrantRequest, ::AWS::LicenseManager::CreateGrantResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Creates a new version of the specified grant. For more information,
    # see [Granted licenses in License
    # Manager](https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html)
    # in the *License Manager User Guide*.
    json_operation create_grant_version, "CreateGrantVersion", ::AWS::LicenseManager::CreateGrantVersionRequest, ::AWS::LicenseManager::CreateGrantVersionResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Creates a license.
    json_operation create_license, "CreateLicense", ::AWS::LicenseManager::CreateLicenseRequest, ::AWS::LicenseManager::CreateLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, RedirectException, ServerInternalException, ValidationException]

    # Creates a license asset group.
    json_operation create_license_asset_group, "CreateLicenseAssetGroup", ::AWS::LicenseManager::CreateLicenseAssetGroupRequest, ::AWS::LicenseManager::CreateLicenseAssetGroupResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Creates a license asset ruleset.
    json_operation create_license_asset_ruleset, "CreateLicenseAssetRuleset", ::AWS::LicenseManager::CreateLicenseAssetRulesetRequest, ::AWS::LicenseManager::CreateLicenseAssetRulesetResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Creates a license configuration.
    #
    # A license configuration is an abstraction of a customer license
    # agreement that can be consumed and enforced by License Manager.
    # Components include specifications for the license type (licensing by
    # instance, socket, CPU, or vCPU), allowed tenancy (shared tenancy,
    # Dedicated Instance, Dedicated Host, or all of these), license affinity
    # to host (how long a license must be associated with a host), and the
    # number of licenses purchased and used.
    json_operation create_license_configuration, "CreateLicenseConfiguration", ::AWS::LicenseManager::CreateLicenseConfigurationRequest, ::AWS::LicenseManager::CreateLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException]

    # Creates a new license conversion task.
    json_operation create_license_conversion_task_for_resource, "CreateLicenseConversionTaskForResource", ::AWS::LicenseManager::CreateLicenseConversionTaskForResourceRequest, ::AWS::LicenseManager::CreateLicenseConversionTaskForResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Creates a report generator.
    json_operation create_license_manager_report_generator, "CreateLicenseManagerReportGenerator", ::AWS::LicenseManager::CreateLicenseManagerReportGeneratorRequest, ::AWS::LicenseManager::CreateLicenseManagerReportGeneratorResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Creates a new version of the specified license.
    json_operation create_license_version, "CreateLicenseVersion", ::AWS::LicenseManager::CreateLicenseVersionRequest, ::AWS::LicenseManager::CreateLicenseVersionResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, RateLimitExceededException, RedirectException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Creates a long-lived token.
    #
    # A refresh token is a JWT token used to get an access token. With an
    # access token, you can call AssumeRoleWithWebIdentity to get role
    # credentials that you can use to call License Manager to manage the
    # specified license.
    json_operation create_token, "CreateToken", ::AWS::LicenseManager::CreateTokenRequest, ::AWS::LicenseManager::CreateTokenResponse,
      errors: [AccessDeniedException, AuthorizationException, RateLimitExceededException, RedirectException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Deletes the specified grant.
    json_operation delete_grant, "DeleteGrant", ::AWS::LicenseManager::DeleteGrantRequest, ::AWS::LicenseManager::DeleteGrantResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Deletes the specified license.
    json_operation delete_license, "DeleteLicense", ::AWS::LicenseManager::DeleteLicenseRequest, ::AWS::LicenseManager::DeleteLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, InvalidParameterValueException, RateLimitExceededException, RedirectException, ServerInternalException, ValidationException]

    # Deletes a license asset group.
    json_operation delete_license_asset_group, "DeleteLicenseAssetGroup", ::AWS::LicenseManager::DeleteLicenseAssetGroupRequest, ::AWS::LicenseManager::DeleteLicenseAssetGroupResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Deletes a license asset ruleset.
    json_operation delete_license_asset_ruleset, "DeleteLicenseAssetRuleset", ::AWS::LicenseManager::DeleteLicenseAssetRulesetRequest, ::AWS::LicenseManager::DeleteLicenseAssetRulesetResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Deletes the specified license configuration.
    #
    # You cannot delete a license configuration that is in use.
    json_operation delete_license_configuration, "DeleteLicenseConfiguration", ::AWS::LicenseManager::DeleteLicenseConfigurationRequest, ::AWS::LicenseManager::DeleteLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Deletes the specified report generator.
    #
    # This action deletes the report generator, which stops it from
    # generating future reports. The action cannot be reversed. It has no
    # effect on the previous reports from this generator.
    json_operation delete_license_manager_report_generator, "DeleteLicenseManagerReportGenerator", ::AWS::LicenseManager::DeleteLicenseManagerReportGeneratorRequest, ::AWS::LicenseManager::DeleteLicenseManagerReportGeneratorResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Deletes the specified token. Must be called in the license home
    # Region.
    json_operation delete_token, "DeleteToken", ::AWS::LicenseManager::DeleteTokenRequest, ::AWS::LicenseManager::DeleteTokenResponse,
      errors: [AccessDeniedException, AuthorizationException, RateLimitExceededException, RedirectException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Extends the expiration date for license consumption.
    json_operation extend_license_consumption, "ExtendLicenseConsumption", ::AWS::LicenseManager::ExtendLicenseConsumptionRequest, ::AWS::LicenseManager::ExtendLicenseConsumptionResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Gets a temporary access token to use with AssumeRoleWithWebIdentity.
    # Access tokens are valid for one hour.
    json_operation get_access_token, "GetAccessToken", ::AWS::LicenseManager::GetAccessTokenRequest, ::AWS::LicenseManager::GetAccessTokenResponse,
      errors: [AccessDeniedException, AuthorizationException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Gets detailed information about the specified grant.
    json_operation get_grant, "GetGrant", ::AWS::LicenseManager::GetGrantRequest, ::AWS::LicenseManager::GetGrantResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Gets detailed information about the specified license.
    json_operation get_license, "GetLicense", ::AWS::LicenseManager::GetLicenseRequest, ::AWS::LicenseManager::GetLicenseResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Gets a license asset group.
    json_operation get_license_asset_group, "GetLicenseAssetGroup", ::AWS::LicenseManager::GetLicenseAssetGroupRequest, ::AWS::LicenseManager::GetLicenseAssetGroupResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Gets a license asset ruleset.
    json_operation get_license_asset_ruleset, "GetLicenseAssetRuleset", ::AWS::LicenseManager::GetLicenseAssetRulesetRequest, ::AWS::LicenseManager::GetLicenseAssetRulesetResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Gets detailed information about the specified license configuration.
    json_operation get_license_configuration, "GetLicenseConfiguration", ::AWS::LicenseManager::GetLicenseConfigurationRequest, ::AWS::LicenseManager::GetLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Gets information about the specified license type conversion task.
    json_operation get_license_conversion_task, "GetLicenseConversionTask", ::AWS::LicenseManager::GetLicenseConversionTaskRequest, ::AWS::LicenseManager::GetLicenseConversionTaskResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Gets information about the specified report generator.
    json_operation get_license_manager_report_generator, "GetLicenseManagerReportGenerator", ::AWS::LicenseManager::GetLicenseManagerReportGeneratorRequest, ::AWS::LicenseManager::GetLicenseManagerReportGeneratorResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Gets detailed information about the usage of the specified license.
    json_operation get_license_usage, "GetLicenseUsage", ::AWS::LicenseManager::GetLicenseUsageRequest, ::AWS::LicenseManager::GetLicenseUsageResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Gets the License Manager settings for the current Region.
    json_operation get_service_settings, "GetServiceSettings", ::AWS::LicenseManager::GetServiceSettingsRequest, ::AWS::LicenseManager::GetServiceSettingsResponse,
      errors: [AccessDeniedException, AuthorizationException, RateLimitExceededException, ServerInternalException]

    # Lists assets for a license asset group.
    json_operation list_assets_for_license_asset_group, "ListAssetsForLicenseAssetGroup", ::AWS::LicenseManager::ListAssetsForLicenseAssetGroupRequest, ::AWS::LicenseManager::ListAssetsForLicenseAssetGroupResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Lists the resource associations for the specified license
    # configuration.
    #
    # Resource associations need not consume licenses from a license
    # configuration. For example, an AMI or a stopped instance might not
    # consume a license (depending on the license rules).
    json_operation list_associations_for_license_configuration, "ListAssociationsForLicenseConfiguration", ::AWS::LicenseManager::ListAssociationsForLicenseConfigurationRequest, ::AWS::LicenseManager::ListAssociationsForLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, FilterLimitExceededException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists the grants distributed for the specified license.
    json_operation list_distributed_grants, "ListDistributedGrants", ::AWS::LicenseManager::ListDistributedGrantsRequest, ::AWS::LicenseManager::ListDistributedGrantsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Lists the license configuration operations that failed.
    json_operation list_failures_for_license_configuration_operations, "ListFailuresForLicenseConfigurationOperations", ::AWS::LicenseManager::ListFailuresForLicenseConfigurationOperationsRequest, ::AWS::LicenseManager::ListFailuresForLicenseConfigurationOperationsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists license asset groups.
    json_operation list_license_asset_groups, "ListLicenseAssetGroups", ::AWS::LicenseManager::ListLicenseAssetGroupsRequest, ::AWS::LicenseManager::ListLicenseAssetGroupsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Lists license asset rulesets.
    json_operation list_license_asset_rulesets, "ListLicenseAssetRulesets", ::AWS::LicenseManager::ListLicenseAssetRulesetsRequest, ::AWS::LicenseManager::ListLicenseAssetRulesetsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Lists the license configurations for your account.
    json_operation list_license_configurations, "ListLicenseConfigurations", ::AWS::LicenseManager::ListLicenseConfigurationsRequest, ::AWS::LicenseManager::ListLicenseConfigurationsResponse,
      errors: [AccessDeniedException, AuthorizationException, FilterLimitExceededException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists license configurations for an organization.
    json_operation list_license_configurations_for_organization, "ListLicenseConfigurationsForOrganization", ::AWS::LicenseManager::ListLicenseConfigurationsForOrganizationRequest, ::AWS::LicenseManager::ListLicenseConfigurationsForOrganizationResponse,
      errors: [AccessDeniedException, AuthorizationException, FilterLimitExceededException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists the license type conversion tasks for your account.
    json_operation list_license_conversion_tasks, "ListLicenseConversionTasks", ::AWS::LicenseManager::ListLicenseConversionTasksRequest, ::AWS::LicenseManager::ListLicenseConversionTasksResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists the report generators for your account.
    json_operation list_license_manager_report_generators, "ListLicenseManagerReportGenerators", ::AWS::LicenseManager::ListLicenseManagerReportGeneratorsRequest, ::AWS::LicenseManager::ListLicenseManagerReportGeneratorsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Lists the licenses for your account.
    json_operation list_licenses, "ListLicenses", ::AWS::LicenseManager::ListLicensesRequest, ::AWS::LicenseManager::ListLicensesResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Describes the license configurations for the specified resource.
    json_operation list_license_specifications_for_resource, "ListLicenseSpecificationsForResource", ::AWS::LicenseManager::ListLicenseSpecificationsForResourceRequest, ::AWS::LicenseManager::ListLicenseSpecificationsForResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists all versions of the specified license.
    json_operation list_license_versions, "ListLicenseVersions", ::AWS::LicenseManager::ListLicenseVersionsRequest, ::AWS::LicenseManager::ListLicenseVersionsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists grants that are received. Received grants are grants created
    # while specifying the recipient as this Amazon Web Services account,
    # your organization, or an organizational unit (OU) to which this member
    # account belongs.
    json_operation list_received_grants, "ListReceivedGrants", ::AWS::LicenseManager::ListReceivedGrantsRequest, ::AWS::LicenseManager::ListReceivedGrantsResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Lists the grants received for all accounts in the organization.
    json_operation list_received_grants_for_organization, "ListReceivedGrantsForOrganization", ::AWS::LicenseManager::ListReceivedGrantsForOrganizationRequest, ::AWS::LicenseManager::ListReceivedGrantsForOrganizationResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Lists received licenses.
    json_operation list_received_licenses, "ListReceivedLicenses", ::AWS::LicenseManager::ListReceivedLicensesRequest, ::AWS::LicenseManager::ListReceivedLicensesResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Lists the licenses received for all accounts in the organization.
    json_operation list_received_licenses_for_organization, "ListReceivedLicensesForOrganization", ::AWS::LicenseManager::ListReceivedLicensesForOrganizationRequest, ::AWS::LicenseManager::ListReceivedLicensesForOrganizationResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Lists resources managed using Systems Manager inventory.
    json_operation list_resource_inventory, "ListResourceInventory", ::AWS::LicenseManager::ListResourceInventoryRequest, ::AWS::LicenseManager::ListResourceInventoryResponse,
      errors: [AccessDeniedException, AuthorizationException, FailedDependencyException, FilterLimitExceededException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Lists the tags for the specified resource. For more information about
    # tagging support in License Manager, see the
    # [TagResource](https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html)
    # operation.
    json_operation list_tags_for_resource, "ListTagsForResource", ::AWS::LicenseManager::ListTagsForResourceRequest, ::AWS::LicenseManager::ListTagsForResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Lists your tokens.
    json_operation list_tokens, "ListTokens", ::AWS::LicenseManager::ListTokensRequest, ::AWS::LicenseManager::ListTokensResponse,
      errors: [AccessDeniedException, AuthorizationException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Lists all license usage records for a license configuration,
    # displaying license consumption details by resource at a selected point
    # in time. Use this action to audit the current license consumption for
    # any license inventory and configuration.
    json_operation list_usage_for_license_configuration, "ListUsageForLicenseConfiguration", ::AWS::LicenseManager::ListUsageForLicenseConfigurationRequest, ::AWS::LicenseManager::ListUsageForLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, FilterLimitExceededException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException]

    # Rejects the specified grant.
    json_operation reject_grant, "RejectGrant", ::AWS::LicenseManager::RejectGrantRequest, ::AWS::LicenseManager::RejectGrantResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException, ValidationException]

    # Adds the specified tags to the specified resource. The following
    # resources support tagging in License Manager:
    #
    # - Licenses
    # - Grants
    # - License configurations
    # - Report generators
    json_operation tag_resource, "TagResource", ::AWS::LicenseManager::TagResourceRequest, ::AWS::LicenseManager::TagResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Removes the specified tags from the specified resource.
    json_operation untag_resource, "UntagResource", ::AWS::LicenseManager::UntagResourceRequest, ::AWS::LicenseManager::UntagResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Updates a license asset group.
    json_operation update_license_asset_group, "UpdateLicenseAssetGroup", ::AWS::LicenseManager::UpdateLicenseAssetGroupRequest, ::AWS::LicenseManager::UpdateLicenseAssetGroupResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Updates a license asset ruleset.
    json_operation update_license_asset_ruleset, "UpdateLicenseAssetRuleset", ::AWS::LicenseManager::UpdateLicenseAssetRulesetRequest, ::AWS::LicenseManager::UpdateLicenseAssetRulesetResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    # Modifies the attributes of an existing license configuration.
    json_operation update_license_configuration, "UpdateLicenseConfiguration", ::AWS::LicenseManager::UpdateLicenseConfigurationRequest, ::AWS::LicenseManager::UpdateLicenseConfigurationResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ServerInternalException]

    # Updates a report generator.
    #
    # After you make changes to a report generator, it starts generating new
    # reports within 60 minutes of being updated.
    json_operation update_license_manager_report_generator, "UpdateLicenseManagerReportGenerator", ::AWS::LicenseManager::UpdateLicenseManagerReportGeneratorRequest, ::AWS::LicenseManager::UpdateLicenseManagerReportGeneratorResponse,
      errors: [AccessDeniedException, AuthorizationException, InvalidParameterValueException, RateLimitExceededException, ResourceLimitExceededException, ResourceNotFoundException, ServerInternalException, ValidationException]

    # Adds or removes the specified license configurations for the specified
    # Amazon Web Services resource.
    #
    # You can update the license specifications of AMIs, instances, and
    # hosts. You cannot update the license specifications for launch
    # templates and CloudFormation templates, as they send license
    # configurations to the operation that creates the resource.
    json_operation update_license_specifications_for_resource, "UpdateLicenseSpecificationsForResource", ::AWS::LicenseManager::UpdateLicenseSpecificationsForResourceRequest, ::AWS::LicenseManager::UpdateLicenseSpecificationsForResourceResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, InvalidParameterValueException, InvalidResourceStateException, LicenseUsageException, RateLimitExceededException, ServerInternalException]

    # Updates License Manager settings for the current Region.
    json_operation update_service_settings, "UpdateServiceSettings", ::AWS::LicenseManager::UpdateServiceSettingsRequest, ::AWS::LicenseManager::UpdateServiceSettingsResponse,
      errors: [AccessDeniedException, AuthorizationException, ConflictException, InvalidParameterValueException, RateLimitExceededException, ServerInternalException, ValidationException]

    OPERATIONS = {
      {name: :accept_grant, input: AcceptGrantRequest, output: AcceptGrantResponse, kind: :request},
      {name: :check_in_license, input: CheckInLicenseRequest, output: CheckInLicenseResponse, kind: :request},
      {name: :checkout_borrow_license, input: CheckoutBorrowLicenseRequest, output: CheckoutBorrowLicenseResponse, kind: :request},
      {name: :checkout_license, input: CheckoutLicenseRequest, output: CheckoutLicenseResponse, kind: :request},
      {name: :create_grant, input: CreateGrantRequest, output: CreateGrantResponse, kind: :request},
      {name: :create_grant_version, input: CreateGrantVersionRequest, output: CreateGrantVersionResponse, kind: :request},
      {name: :create_license, input: CreateLicenseRequest, output: CreateLicenseResponse, kind: :request},
      {name: :create_license_asset_group, input: CreateLicenseAssetGroupRequest, output: CreateLicenseAssetGroupResponse, kind: :request},
      {name: :create_license_asset_ruleset, input: CreateLicenseAssetRulesetRequest, output: CreateLicenseAssetRulesetResponse, kind: :request},
      {name: :create_license_configuration, input: CreateLicenseConfigurationRequest, output: CreateLicenseConfigurationResponse, kind: :request},
      {name: :create_license_conversion_task_for_resource, input: CreateLicenseConversionTaskForResourceRequest, output: CreateLicenseConversionTaskForResourceResponse, kind: :request},
      {name: :create_license_manager_report_generator, input: CreateLicenseManagerReportGeneratorRequest, output: CreateLicenseManagerReportGeneratorResponse, kind: :request},
      {name: :create_license_version, input: CreateLicenseVersionRequest, output: CreateLicenseVersionResponse, kind: :request},
      {name: :create_token, input: CreateTokenRequest, output: CreateTokenResponse, kind: :request},
      {name: :delete_grant, input: DeleteGrantRequest, output: DeleteGrantResponse, kind: :request},
      {name: :delete_license, input: DeleteLicenseRequest, output: DeleteLicenseResponse, kind: :request},
      {name: :delete_license_asset_group, input: DeleteLicenseAssetGroupRequest, output: DeleteLicenseAssetGroupResponse, kind: :request},
      {name: :delete_license_asset_ruleset, input: DeleteLicenseAssetRulesetRequest, output: DeleteLicenseAssetRulesetResponse, kind: :request},
      {name: :delete_license_configuration, input: DeleteLicenseConfigurationRequest, output: DeleteLicenseConfigurationResponse, kind: :request},
      {name: :delete_license_manager_report_generator, input: DeleteLicenseManagerReportGeneratorRequest, output: DeleteLicenseManagerReportGeneratorResponse, kind: :request},
      {name: :delete_token, input: DeleteTokenRequest, output: DeleteTokenResponse, kind: :request},
      {name: :extend_license_consumption, input: ExtendLicenseConsumptionRequest, output: ExtendLicenseConsumptionResponse, kind: :request},
      {name: :get_access_token, input: GetAccessTokenRequest, output: GetAccessTokenResponse, kind: :request},
      {name: :get_grant, input: GetGrantRequest, output: GetGrantResponse, kind: :request},
      {name: :get_license, input: GetLicenseRequest, output: GetLicenseResponse, kind: :request},
      {name: :get_license_asset_group, input: GetLicenseAssetGroupRequest, output: GetLicenseAssetGroupResponse, kind: :request},
      {name: :get_license_asset_ruleset, input: GetLicenseAssetRulesetRequest, output: GetLicenseAssetRulesetResponse, kind: :request},
      {name: :get_license_configuration, input: GetLicenseConfigurationRequest, output: GetLicenseConfigurationResponse, kind: :request},
      {name: :get_license_conversion_task, input: GetLicenseConversionTaskRequest, output: GetLicenseConversionTaskResponse, kind: :request},
      {name: :get_license_manager_report_generator, input: GetLicenseManagerReportGeneratorRequest, output: GetLicenseManagerReportGeneratorResponse, kind: :request},
      {name: :get_license_usage, input: GetLicenseUsageRequest, output: GetLicenseUsageResponse, kind: :request},
      {name: :get_service_settings, input: GetServiceSettingsRequest, output: GetServiceSettingsResponse, kind: :request},
      {name: :list_assets_for_license_asset_group, input: ListAssetsForLicenseAssetGroupRequest, output: ListAssetsForLicenseAssetGroupResponse, kind: :request},
      {name: :list_associations_for_license_configuration, input: ListAssociationsForLicenseConfigurationRequest, output: ListAssociationsForLicenseConfigurationResponse, kind: :request},
      {name: :list_distributed_grants, input: ListDistributedGrantsRequest, output: ListDistributedGrantsResponse, kind: :request},
      {name: :list_failures_for_license_configuration_operations, input: ListFailuresForLicenseConfigurationOperationsRequest, output: ListFailuresForLicenseConfigurationOperationsResponse, kind: :request},
      {name: :list_license_asset_groups, input: ListLicenseAssetGroupsRequest, output: ListLicenseAssetGroupsResponse, kind: :request},
      {name: :list_license_asset_rulesets, input: ListLicenseAssetRulesetsRequest, output: ListLicenseAssetRulesetsResponse, kind: :request},
      {name: :list_license_configurations, input: ListLicenseConfigurationsRequest, output: ListLicenseConfigurationsResponse, kind: :request},
      {name: :list_license_configurations_for_organization, input: ListLicenseConfigurationsForOrganizationRequest, output: ListLicenseConfigurationsForOrganizationResponse, kind: :request},
      {name: :list_license_conversion_tasks, input: ListLicenseConversionTasksRequest, output: ListLicenseConversionTasksResponse, kind: :request},
      {name: :list_license_manager_report_generators, input: ListLicenseManagerReportGeneratorsRequest, output: ListLicenseManagerReportGeneratorsResponse, kind: :request},
      {name: :list_licenses, input: ListLicensesRequest, output: ListLicensesResponse, kind: :request},
      {name: :list_license_specifications_for_resource, input: ListLicenseSpecificationsForResourceRequest, output: ListLicenseSpecificationsForResourceResponse, kind: :request},
      {name: :list_license_versions, input: ListLicenseVersionsRequest, output: ListLicenseVersionsResponse, kind: :request},
      {name: :list_received_grants, input: ListReceivedGrantsRequest, output: ListReceivedGrantsResponse, kind: :request},
      {name: :list_received_grants_for_organization, input: ListReceivedGrantsForOrganizationRequest, output: ListReceivedGrantsForOrganizationResponse, kind: :request},
      {name: :list_received_licenses, input: ListReceivedLicensesRequest, output: ListReceivedLicensesResponse, kind: :request},
      {name: :list_received_licenses_for_organization, input: ListReceivedLicensesForOrganizationRequest, output: ListReceivedLicensesForOrganizationResponse, kind: :request},
      {name: :list_resource_inventory, input: ListResourceInventoryRequest, output: ListResourceInventoryResponse, kind: :request},
      {name: :list_tags_for_resource, input: ListTagsForResourceRequest, output: ListTagsForResourceResponse, kind: :request},
      {name: :list_tokens, input: ListTokensRequest, output: ListTokensResponse, kind: :request},
      {name: :list_usage_for_license_configuration, input: ListUsageForLicenseConfigurationRequest, output: ListUsageForLicenseConfigurationResponse, kind: :request},
      {name: :reject_grant, input: RejectGrantRequest, output: RejectGrantResponse, kind: :request},
      {name: :tag_resource, input: TagResourceRequest, output: TagResourceResponse, kind: :request},
      {name: :untag_resource, input: UntagResourceRequest, output: UntagResourceResponse, kind: :request},
      {name: :update_license_asset_group, input: UpdateLicenseAssetGroupRequest, output: UpdateLicenseAssetGroupResponse, kind: :request},
      {name: :update_license_asset_ruleset, input: UpdateLicenseAssetRulesetRequest, output: UpdateLicenseAssetRulesetResponse, kind: :request},
      {name: :update_license_configuration, input: UpdateLicenseConfigurationRequest, output: UpdateLicenseConfigurationResponse, kind: :request},
      {name: :update_license_manager_report_generator, input: UpdateLicenseManagerReportGeneratorRequest, output: UpdateLicenseManagerReportGeneratorResponse, kind: :request},
      {name: :update_license_specifications_for_resource, input: UpdateLicenseSpecificationsForResourceRequest, output: UpdateLicenseSpecificationsForResourceResponse, kind: :request},
      {name: :update_service_settings, input: UpdateServiceSettingsRequest, output: UpdateServiceSettingsResponse, kind: :request},
    }
  end
end
