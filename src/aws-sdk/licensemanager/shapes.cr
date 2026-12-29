require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::LicenseManager
  class AcceptGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    define_shape_methods
  end

  class AcceptGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant ARN.
    member grant_arn : ::String, "GrantArn"

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # Grant version.
    member version : ::String, "Version"

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Access to resource denied.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ActivationOverrideBehavior, ActivationOverrideBehavior,
    {DistributedGrantsOnly, "DISTRIBUTED_GRANTS_ONLY", ""},
    {AllGrantsPermittedByIssuer, "ALL_GRANTS_PERMITTED_BY_ISSUER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::AllowedOperation, AllowedOperation,
    {CreateGrant, "CreateGrant", ""},
    {CheckoutLicense, "CheckoutLicense", ""},
    {CheckoutBorrowLicense, "CheckoutBorrowLicense", ""},
    {CheckInLicense, "CheckInLicense", ""},
    {ExtendConsumptionLicense, "ExtendConsumptionLicense", ""},
    {ListPurchasedLicenses, "ListPurchasedLicenses", ""},
    {CreateToken, "CreateToken", ""},
    {ListReceivedLicenses, "ListReceivedLicenses", ""},
  )

  # AND rule statement.
  class AndRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Matching rule statements.
    member matching_rule_statements : ::Array(AWS::LicenseManager::MatchingRuleStatement), "MatchingRuleStatements"

    # Script rule statements.
    member script_rule_statements : ::Array(AWS::LicenseManager::ScriptRuleStatement), "ScriptRuleStatements"

    define_shape_methods
  end

  # Asset.
  class Asset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the asset.
    member asset_arn : ::String, "AssetArn"

    # Latest asset discovery time.
    member latest_asset_discovery_time : ::Time, "LatestAssetDiscoveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct AuthorizationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The Amazon Web Services user account does not have permission to perform
  # the action. Check the IAM policy associated with this account.
  class AuthorizationException < ServiceError
    json_error AuthorizationExceptionPayload, message: message, message_key: "Message"
  end

  # Describes automated discovery.
  class AutomatedDiscoveryInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Time that automated discovery last ran.
    member last_run_time : ::Time, "LastRunTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details about a borrow configuration.
  class BorrowConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates whether early check-ins are allowed.
    member allow_early_check_in : ::Bool, "AllowEarlyCheckIn", required: true

    # **Required.**
    # Maximum time for the borrow configuration, in minutes.
    member max_time_to_live_in_minutes : ::Int32, "MaxTimeToLiveInMinutes", required: true

    define_shape_methods
  end

  class CheckInLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License consumption token.
    member license_consumption_token : ::String, "LicenseConsumptionToken", required: true

    # License beneficiary.
    member beneficiary : ::String, "Beneficiary"

    define_shape_methods
  end

  class CheckInLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class CheckoutBorrowLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license. The license must use the
    # borrow consumption configuration.
    member license_arn : ::String, "LicenseArn", required: true

    # **Required.**
    # License entitlements. Partial checkouts are not supported.
    member entitlements : ::Array(AWS::LicenseManager::EntitlementData), "Entitlements", required: true

    # **Required.**
    # Digital signature method. The possible value is JSON Web Signature
    # (JWS) algorithm PS384. For more information, see [RFC 7518 Digital
    # Signature with
    # RSASSA-PSS](https://tools.ietf.org/html/rfc7518#section-3.5).
    member digital_signature_method : (AWS::LicenseManager::DigitalSignatureMethod | ::String), "DigitalSignatureMethod", converter: AWS::LicenseManager::Converters::DigitalSignatureMethod, required: true

    # Node ID.
    member node_id : ::String, "NodeId"

    # Information about constraints.
    member checkout_metadata : ::Array(AWS::LicenseManager::Metadata), "CheckoutMetadata"

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class CheckoutBorrowLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn"

    # License consumption token.
    member license_consumption_token : ::String, "LicenseConsumptionToken"

    # Allowed license entitlements.
    member entitlements_allowed : ::Array(AWS::LicenseManager::EntitlementData), "EntitlementsAllowed"

    # Node ID.
    member node_id : ::String, "NodeId"

    # Signed token.
    member signed_token : ::String, "SignedToken"

    # Date and time at which the license checkout is issued.
    member issued_at : ::String, "IssuedAt"

    # Date and time at which the license checkout expires.
    member expiration : ::String, "Expiration"

    # Information about constraints.
    member checkout_metadata : ::Array(AWS::LicenseManager::Metadata), "CheckoutMetadata"

    define_shape_methods
  end

  class CheckoutLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Product SKU.
    member product_sku : ::String, "ProductSKU", required: true

    # **Required.**
    # Checkout type.
    member checkout_type : (AWS::LicenseManager::CheckoutType | ::String), "CheckoutType", converter: AWS::LicenseManager::Converters::CheckoutType, required: true

    # **Required.**
    # Key fingerprint identifying the license.
    member key_fingerprint : ::String, "KeyFingerprint", required: true

    # **Required.**
    # License entitlements.
    member entitlements : ::Array(AWS::LicenseManager::EntitlementData), "Entitlements", required: true

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # License beneficiary.
    member beneficiary : ::String, "Beneficiary"

    # Node ID.
    member node_id : ::String, "NodeId"

    define_shape_methods
  end

  class CheckoutLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Checkout type.
    member checkout_type : (AWS::LicenseManager::CheckoutType | ::String), "CheckoutType", converter: AWS::LicenseManager::Converters::CheckoutType

    # License consumption token.
    member license_consumption_token : ::String, "LicenseConsumptionToken"

    # Allowed license entitlements.
    member entitlements_allowed : ::Array(AWS::LicenseManager::EntitlementData), "EntitlementsAllowed"

    # Signed token.
    member signed_token : ::String, "SignedToken"

    # Node ID.
    member node_id : ::String, "NodeId"

    # Date and time at which the license checkout is issued.
    member issued_at : ::String, "IssuedAt"

    # Date and time at which the license checkout expires.
    member expiration : ::String, "Expiration"

    # Amazon Resource Name (ARN) of the checkout license.
    member license_arn : ::String, "LicenseArn"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::CheckoutType, CheckoutType,
    {Provisional, "PROVISIONAL", ""},
    {Perpetual, "PERPETUAL", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There was a conflict processing the request. Try your request again.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # Details about license consumption.
  class ConsumedLicenseSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Resource type of the resource consuming a license.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # Number of licenses consumed by the resource.
    member consumed_licenses : ::Int64, "ConsumedLicenses"

    define_shape_methods
  end

  # Details about a consumption configuration.
  class ConsumptionConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Renewal frequency.
    member renew_type : (AWS::LicenseManager::RenewType | ::String), "RenewType", converter: AWS::LicenseManager::Converters::RenewType

    # Details about a provisional configuration.
    member provisional_configuration : AWS::LicenseManager::ProvisionalConfiguration, "ProvisionalConfiguration"

    # Details about a borrow configuration.
    member borrow_configuration : AWS::LicenseManager::BorrowConfiguration, "BorrowConfiguration"

    define_shape_methods
  end

  class CreateGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Grant name.
    member grant_name : ::String, "GrantName", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    # **Required.**
    # The grant principals. You can specify one of the following as an
    # Amazon Resource Name (ARN):
    #
    # - An Amazon Web Services account, which includes only the account
    #   specified.
    #
    # - An organizational unit (OU), which includes all accounts in the OU.
    #
    # - An organization, which will include all accounts across your
    #   organization.
    member principals : ::Array(::String), "Principals", required: true

    # **Required.**
    # Home Region of the grant.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # Allowed operations for the grant.
    member allowed_operations : ::Array((AWS::LicenseManager::AllowedOperation | ::String)), "AllowedOperations", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::AllowedOperation), required: true

    # Tags to add to the grant. For more information about tagging support
    # in License Manager, see the
    # [TagResource](https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html)
    # operation.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    # The type of grant to create. For more information about each type, see
    # the preceding description of this operation. Valid values:
    #
    # - `BuyerGrant` - The default grant type if you don't specify a value.
    #   Conveys the entitlement to use the license.
    # - `DelegateGrant` - Gives the grantee read-only visibility into the
    #   licenses and grants that you have distributed to buyers, with no
    #   entitlement to use them.
    member grant_type : (AWS::LicenseManager::GrantType | ::String), "GrantType", converter: AWS::LicenseManager::Converters::GrantType

    # The options for the grant: the status to set after creation, and how
    # activating the grant affects other active grants for the same product.
    member options : AWS::LicenseManager::Options, "Options"

    define_shape_methods
  end

  class CreateGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant ARN.
    member grant_arn : ::String, "GrantArn"

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # Grant version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateGrantVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    # Grant name.
    member grant_name : ::String, "GrantName"

    # Allowed operations for the grant.
    member allowed_operations : ::Array((AWS::LicenseManager::AllowedOperation | ::String)), "AllowedOperations", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::AllowedOperation)

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # Grant status reason.
    member status_reason : ::String, "StatusReason"

    # Current version of the grant.
    member source_version : ::String, "SourceVersion"

    # The options specified for the grant.
    member options : AWS::LicenseManager::Options, "Options"

    define_shape_methods
  end

  class CreateGrantVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant ARN.
    member grant_arn : ::String, "GrantArn"

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # New version of the grant.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateLicenseAssetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset group name.
    member name : ::String, "Name", required: true

    # License asset group description.
    member description : ::String, "Description"

    # **Required.**
    # License asset group configurations.
    member license_asset_group_configurations : ::Array(AWS::LicenseManager::LicenseAssetGroupConfiguration), "LicenseAssetGroupConfigurations", required: true

    # **Required.**
    # ARNs of associated license asset rulesets.
    member associated_license_asset_ruleset_ar_ns : ::Array(::String), "AssociatedLicenseAssetRulesetARNs", required: true

    # License asset group properties.
    member properties : ::Array(AWS::LicenseManager::LicenseAssetGroupProperty), "Properties"

    # Tags to add to the license asset group.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class CreateLicenseAssetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    # **Required.**
    # License asset group status.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  class CreateLicenseAssetRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset ruleset name.
    member name : ::String, "Name", required: true

    # License asset ruleset description.
    member description : ::String, "Description"

    # **Required.**
    # License asset rules.
    member rules : ::Array(AWS::LicenseManager::LicenseAssetRule), "Rules", required: true

    # Tags to add to the license asset ruleset.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class CreateLicenseAssetRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    define_shape_methods
  end

  class CreateLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the license configuration.
    member name : ::String, "Name", required: true

    # Description of the license configuration.
    member description : ::String, "Description"

    # **Required.**
    # Dimension used to track the license inventory.
    member license_counting_type : (AWS::LicenseManager::LicenseCountingType | ::String), "LicenseCountingType", converter: AWS::LicenseManager::Converters::LicenseCountingType, required: true

    # Number of licenses managed by the license configuration.
    member license_count : ::Int64, "LicenseCount"

    # Indicates whether hard or soft license enforcement is used. Exceeding
    # a hard limit blocks the launch of new instances.
    member license_count_hard_limit : ::Bool, "LicenseCountHardLimit"

    # License rules. The syntax is #name=value (for example,
    # #allowedTenancy=EC2-DedicatedHost). The available rules vary by
    # dimension, as follows.
    #
    # - `Cores` dimension: `allowedTenancy` | `licenseAffinityToHost` |
    #   `maximumCores` | `minimumCores`
    # - `Instances` dimension: `allowedTenancy` | `maximumVcpus` |
    #   `minimumVcpus`
    # - `Sockets` dimension: `allowedTenancy` | `licenseAffinityToHost` |
    #   `maximumSockets` | `minimumSockets`
    # - `vCPUs` dimension: `allowedTenancy` | `honorVcpuOptimization` |
    #   `maximumVcpus` | `minimumVcpus`
    #
    # The unit for `licenseAffinityToHost` is days and the range is 1 to
    # 180. The possible values for `allowedTenancy` are `EC2-Default`,
    # `EC2-DedicatedHost`, and `EC2-DedicatedInstance`. The possible values
    # for `honorVcpuOptimization` are `True` and `False`.
    member license_rules : ::Array(::String), "LicenseRules"

    # Tags to add to the license configuration.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    # When true, disassociates a resource when software is uninstalled.
    member disassociate_when_not_found : ::Bool, "DisassociateWhenNotFound"

    # Product information.
    member product_information_list : ::Array(AWS::LicenseManager::ProductInformation), "ProductInformationList"

    # License configuration expiry.
    member license_expiry : ::Int64, "LicenseExpiry"

    define_shape_methods
  end

  class CreateLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn"

    define_shape_methods
  end

  class CreateLicenseConversionTaskForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource you are converting the
    # license type for.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Information that identifies the license type you are converting from.
    #
    # For the structure of the source license, see [Convert a license type
    # using the
    # CLI](https://docs.aws.amazon.com/license-manager/latest/userguide/conversion-procedures.html#conversion-cli)
    # in the *License Manager User Guide*.
    member source_license_context : AWS::LicenseManager::LicenseConversionContext, "SourceLicenseContext", required: true

    # **Required.**
    # Information that identifies the license type you are converting to.
    # For the structure of the destination license, see [Convert a license
    # type using the
    # CLI](https://docs.aws.amazon.com/license-manager/latest/userguide/conversion-procedures.html#conversion-cli)
    # in the *License Manager User Guide*.
    member destination_license_context : AWS::LicenseManager::LicenseConversionContext, "DestinationLicenseContext", required: true

    define_shape_methods
  end

  class CreateLicenseConversionTaskForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the created license type conversion task.
    member license_conversion_task_id : ::String, "LicenseConversionTaskId"

    define_shape_methods
  end

  class CreateLicenseManagerReportGeneratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the report generator.
    member report_generator_name : ::String, "ReportGeneratorName", required: true

    # **Required.**
    # Type of reports to generate. The following report types an be
    # generated:
    #
    # - License configuration report - Reports the number and details of
    #   consumed licenses for a license configuration.
    # - Resource report - Reports the tracked licenses and resource
    #   consumption for a license configuration.
    member type_ : ::Array((AWS::LicenseManager::ReportType | ::String)), "Type", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::ReportType), required: true

    # **Required.**
    # Defines the type of license configuration the report generator tracks.
    member report_context : AWS::LicenseManager::ReportContext, "ReportContext", required: true

    # **Required.**
    # Frequency by which reports are generated. Reports can be generated
    # daily, monthly, or weekly.
    member report_frequency : AWS::LicenseManager::ReportFrequency, "ReportFrequency", required: true

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # Description of the report generator.
    member description : ::String, "Description"

    # Tags to add to the report generator.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateLicenseManagerReportGeneratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the new report generator.
    member license_manager_report_generator_arn : ::String, "LicenseManagerReportGeneratorArn"

    define_shape_methods
  end

  class CreateLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License name.
    member license_name : ::String, "LicenseName", required: true

    # **Required.**
    # Product name.
    member product_name : ::String, "ProductName", required: true

    # **Required.**
    # Product SKU.
    member product_sku : ::String, "ProductSKU", required: true

    # **Required.**
    # License issuer.
    member issuer : AWS::LicenseManager::Issuer, "Issuer", required: true

    # **Required.**
    # Home Region for the license.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # Date and time range during which the license is valid, in ISO8601-UTC
    # format.
    member validity : AWS::LicenseManager::DatetimeRange, "Validity", required: true

    # **Required.**
    # License entitlements.
    member entitlements : ::Array(AWS::LicenseManager::Entitlement), "Entitlements", required: true

    # **Required.**
    # License beneficiary.
    member beneficiary : ::String, "Beneficiary", required: true

    # **Required.**
    # Configuration for consumption of the license. Choose a provisional
    # configuration for workloads running with continuous connectivity.
    # Choose a borrow configuration for workloads with offline usage.
    member consumption_configuration : AWS::LicenseManager::ConsumptionConfiguration, "ConsumptionConfiguration", required: true

    # Information about the license.
    member license_metadata : ::Array(AWS::LicenseManager::Metadata), "LicenseMetadata"

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # Tags to add to the license. For more information about tagging support
    # in License Manager, see the
    # [TagResource](https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html)
    # operation.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    define_shape_methods
  end

  class CreateLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn"

    # License status.
    member status : (AWS::LicenseManager::LicenseStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseStatus

    # License version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class CreateLicenseVersionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    # **Required.**
    # License name.
    member license_name : ::String, "LicenseName", required: true

    # **Required.**
    # Product name.
    member product_name : ::String, "ProductName", required: true

    # **Required.**
    # License issuer.
    member issuer : AWS::LicenseManager::Issuer, "Issuer", required: true

    # **Required.**
    # Home Region of the license.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # Date and time range during which the license is valid, in ISO8601-UTC
    # format.
    member validity : AWS::LicenseManager::DatetimeRange, "Validity", required: true

    # Information about the license.
    member license_metadata : ::Array(AWS::LicenseManager::Metadata), "LicenseMetadata"

    # **Required.**
    # License entitlements.
    member entitlements : ::Array(AWS::LicenseManager::Entitlement), "Entitlements", required: true

    # **Required.**
    # Configuration for consumption of the license. Choose a provisional
    # configuration for workloads running with continuous connectivity.
    # Choose a borrow configuration for workloads with offline usage.
    member consumption_configuration : AWS::LicenseManager::ConsumptionConfiguration, "ConsumptionConfiguration", required: true

    # **Required.**
    # License status.
    member status : (AWS::LicenseManager::LicenseStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseStatus, required: true

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # Current version of the license.
    member source_version : ::String, "SourceVersion"

    # Specifies whether to reset the license usage for the new license
    # version. If you don't specify a value, the license usage is not reset.
    member reset_usage : ::Bool, "ResetUsage"

    define_shape_methods
  end

  class CreateLicenseVersionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License ARN.
    member license_arn : ::String, "LicenseArn"

    # New version of the license.
    member version : ::String, "Version"

    # License status.
    member status : (AWS::LicenseManager::LicenseStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseStatus

    define_shape_methods
  end

  class CreateTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license. The ARN is mapped to the
    # aud claim of the JWT token.
    member license_arn : ::String, "LicenseArn", required: true

    # Amazon Resource Name (ARN) of the IAM roles to embed in the token.
    # License Manager does not check whether the roles are in use.
    member role_arns : ::Array(::String), "RoleArns"

    # Token expiration, in days, counted from token creation. The default is
    # 365 days.
    member expiration_in_days : ::Int32, "ExpirationInDays"

    # Data specified by the caller to be included in the JWT token. The data
    # is mapped to the amr claim of the JWT token.
    member token_properties : ::Array(::String), "TokenProperties"

    # **Required.**
    # Idempotency token, valid for 10 minutes.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class CreateTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token ID.
    member token_id : ::String, "TokenId"

    # Token type.
    member token_type : (AWS::LicenseManager::TokenType | ::String), "TokenType", converter: AWS::LicenseManager::Converters::TokenType

    # Refresh token, encoded as a JWT token.
    member token : ::String, "Token"

    define_shape_methods
  end

  # Status information for cross-account discovery service.
  class CrossAccountDiscoveryServiceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status message for cross-account discovery service.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Status information for cross-region discovery.
  class CrossRegionDiscoveryStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Map of region status messages for cross-region discovery.
    member message : ::Hash(::String, AWS::LicenseManager::RegionStatus), "Message"

    define_shape_methods
  end

  # Describes a time range, in ISO8601-UTC format.
  class DatetimeRange
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Start of the time range.
    member begin_ : ::String, "Begin", required: true

    # End of the time range.
    member end_ : ::String, "End"

    define_shape_methods
  end

  class DeleteGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    # The Status reason for the delete request.
    member status_reason : ::String, "StatusReason"

    # **Required.**
    # Current version of the grant.
    member version : ::String, "Version", required: true

    define_shape_methods
  end

  class DeleteGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant ARN.
    member grant_arn : ::String, "GrantArn"

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # Grant version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class DeleteLicenseAssetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    define_shape_methods
  end

  class DeleteLicenseAssetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset group status.
    member status : (AWS::LicenseManager::LicenseAssetGroupStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseAssetGroupStatus, required: true

    define_shape_methods
  end

  class DeleteLicenseAssetRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    define_shape_methods
  end

  class DeleteLicenseAssetRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    define_shape_methods
  end

  class DeleteLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLicenseManagerReportGeneratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the report generator to be deleted.
    member license_manager_report_generator_arn : ::String, "LicenseManagerReportGeneratorArn", required: true

    define_shape_methods
  end

  class DeleteLicenseManagerReportGeneratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class DeleteLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    # **Required.**
    # Current version of the license.
    member source_version : ::String, "SourceVersion", required: true

    define_shape_methods
  end

  class DeleteLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License status.
    member status : (AWS::LicenseManager::LicenseDeletionStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseDeletionStatus

    # Date when the license is deleted.
    member deletion_date : ::String, "DeletionDate"

    define_shape_methods
  end

  class DeleteTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Token ID.
    member token_id : ::String, "TokenId", required: true

    define_shape_methods
  end

  class DeleteTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::DigitalSignatureMethod, DigitalSignatureMethod,
    {JwtPs384, "JWT_PS384", ""},
  )

  # Describes a resource entitled for use with a license.
  class Entitlement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Entitlement name.
    member name : ::String, "Name", required: true

    # **Required.**
    # Entitlement unit.
    member unit : (AWS::LicenseManager::EntitlementUnit | ::String), "Unit", converter: AWS::LicenseManager::Converters::EntitlementUnit, required: true

    # Entitlement resource. Use only if the unit is None.
    member value : ::String, "Value"

    # Maximum entitlement count. Use if the unit is not None.
    member max_count : ::Int64, "MaxCount"

    # Indicates whether overages are allowed.
    member overage : ::Bool, "Overage"

    # Indicates whether check-ins are allowed.
    member allow_check_in : ::Bool, "AllowCheckIn"

    define_shape_methods
  end

  # Data associated with an entitlement resource.
  class EntitlementData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Entitlement data name.
    member name : ::String, "Name", required: true

    # **Required.**
    # Entitlement data unit.
    member unit : (AWS::LicenseManager::EntitlementDataUnit | ::String), "Unit", converter: AWS::LicenseManager::Converters::EntitlementDataUnit, required: true

    # Entitlement data value.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::EntitlementDataUnit, EntitlementDataUnit,
    {Count, "Count", ""},
    {None, "None", ""},
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {BytesPerSecond, "Bytes/Second", ""},
    {KilobytesPerSecond, "Kilobytes/Second", ""},
    {MegabytesPerSecond, "Megabytes/Second", ""},
    {GigabytesPerSecond, "Gigabytes/Second", ""},
    {TerabytesPerSecond, "Terabytes/Second", ""},
    {BitsPerSecond, "Bits/Second", ""},
    {KilobitsPerSecond, "Kilobits/Second", ""},
    {MegabitsPerSecond, "Megabits/Second", ""},
    {GigabitsPerSecond, "Gigabits/Second", ""},
    {TerabitsPerSecond, "Terabits/Second", ""},
    {CountPerSecond, "Count/Second", ""},
  )

  struct EntitlementNotAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The entitlement is not allowed.
  class EntitlementNotAllowedException < ServiceError
    json_error EntitlementNotAllowedExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::EntitlementUnit, EntitlementUnit,
    {Count, "Count", ""},
    {None, "None", ""},
    {Seconds, "Seconds", ""},
    {Microseconds, "Microseconds", ""},
    {Milliseconds, "Milliseconds", ""},
    {Bytes, "Bytes", ""},
    {Kilobytes, "Kilobytes", ""},
    {Megabytes, "Megabytes", ""},
    {Gigabytes, "Gigabytes", ""},
    {Terabytes, "Terabytes", ""},
    {Bits, "Bits", ""},
    {Kilobits, "Kilobits", ""},
    {Megabits, "Megabits", ""},
    {Gigabits, "Gigabits", ""},
    {Terabits, "Terabits", ""},
    {Percent, "Percent", ""},
    {BytesPerSecond, "Bytes/Second", ""},
    {KilobytesPerSecond, "Kilobytes/Second", ""},
    {MegabytesPerSecond, "Megabytes/Second", ""},
    {GigabytesPerSecond, "Gigabytes/Second", ""},
    {TerabytesPerSecond, "Terabytes/Second", ""},
    {BitsPerSecond, "Bits/Second", ""},
    {KilobitsPerSecond, "Kilobits/Second", ""},
    {MegabitsPerSecond, "Megabits/Second", ""},
    {GigabitsPerSecond, "Gigabits/Second", ""},
    {TerabitsPerSecond, "Terabits/Second", ""},
    {CountPerSecond, "Count/Second", ""},
  )

  # Usage associated with an entitlement resource.
  class EntitlementUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Entitlement usage name.
    member name : ::String, "Name", required: true

    # **Required.**
    # Resource usage consumed.
    member consumed_value : ::String, "ConsumedValue", required: true

    # **Required.**
    # Entitlement usage unit.
    member unit : (AWS::LicenseManager::EntitlementDataUnit | ::String), "Unit", converter: AWS::LicenseManager::Converters::EntitlementDataUnit, required: true

    # Maximum entitlement usage count.
    member max_count : ::String, "MaxCount"

    define_shape_methods
  end

  class ExtendLicenseConsumptionRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License consumption token.
    member license_consumption_token : ::String, "LicenseConsumptionToken", required: true

    # Checks whether you have the required permissions for the action,
    # without actually making the request. Provides an error response if you
    # do not have the required permissions.
    member dry_run : ::Bool, "DryRun"

    define_shape_methods
  end

  class ExtendLicenseConsumptionResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License consumption token.
    member license_consumption_token : ::String, "LicenseConsumptionToken"

    # Date and time at which the license consumption expires.
    member expiration : ::String, "Expiration"

    define_shape_methods
  end

  struct FailedDependencyExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    member error_code : ::String, "ErrorCode"

    define_shape_methods
  end

  # A dependency required to run the API is missing.
  class FailedDependencyException < ServiceError
    json_error FailedDependencyExceptionPayload, message: message, message_key: "Message"
  end

  # A filter name and value pair that is used to return more specific
  # results from a describe operation. Filters can be used to match a set of
  # resources by specific criteria, such as tags, attributes, or IDs.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the filter. Filter names are case-sensitive.
    member name : ::String, "Name"

    # The value of the filter, which is case-sensitive. You can only specify
    # one value for the filter.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  struct FilterLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The request uses too many filters or too many filter values.
  class FilterLimitExceededException < ServiceError
    json_error FilterLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  class GetAccessTokenRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Refresh token, encoded as a JWT token.
    member token : ::String, "Token", required: true

    # Token properties to validate against those present in the JWT token.
    member token_properties : ::Array(::String), "TokenProperties"

    define_shape_methods
  end

  class GetAccessTokenResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Temporary access token.
    member access_token : ::String, "AccessToken"

    define_shape_methods
  end

  class GetGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    # Grant version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant details.
    member grant : AWS::LicenseManager::Grant, "Grant"

    define_shape_methods
  end

  class GetLicenseAssetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    define_shape_methods
  end

  class GetLicenseAssetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset group.
    member license_asset_group : AWS::LicenseManager::LicenseAssetGroup, "LicenseAssetGroup", required: true

    define_shape_methods
  end

  class GetLicenseAssetRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    define_shape_methods
  end

  class GetLicenseAssetRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset ruleset.
    member license_asset_ruleset : AWS::LicenseManager::LicenseAssetRuleset, "LicenseAssetRuleset", required: true

    define_shape_methods
  end

  class GetLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    define_shape_methods
  end

  class GetLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ID for the license configuration.
    member license_configuration_id : ::String, "LicenseConfigurationId"

    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn"

    # Name of the license configuration.
    member name : ::String, "Name"

    # Description of the license configuration.
    member description : ::String, "Description"

    # Dimension for which the licenses are counted.
    member license_counting_type : (AWS::LicenseManager::LicenseCountingType | ::String), "LicenseCountingType", converter: AWS::LicenseManager::Converters::LicenseCountingType

    # License rules.
    member license_rules : ::Array(::String), "LicenseRules"

    # Number of available licenses.
    member license_count : ::Int64, "LicenseCount"

    # Sets the number of available licenses as a hard limit.
    member license_count_hard_limit : ::Bool, "LicenseCountHardLimit"

    # Number of licenses assigned to resources.
    member consumed_licenses : ::Int64, "ConsumedLicenses"

    # License configuration status.
    member status : ::String, "Status"

    # Account ID of the owner of the license configuration.
    member owner_account_id : ::String, "OwnerAccountId"

    # Summaries of the licenses consumed by resources.
    member consumed_license_summary_list : ::Array(AWS::LicenseManager::ConsumedLicenseSummary), "ConsumedLicenseSummaryList"

    # Summaries of the managed resources.
    member managed_resource_summary_list : ::Array(AWS::LicenseManager::ManagedResourceSummary), "ManagedResourceSummaryList"

    # Tags for the license configuration.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    # Product information.
    member product_information_list : ::Array(AWS::LicenseManager::ProductInformation), "ProductInformationList"

    # Automated discovery information.
    member automated_discovery_information : AWS::LicenseManager::AutomatedDiscoveryInformation, "AutomatedDiscoveryInformation"

    # When true, disassociates a resource when software is uninstalled.
    member disassociate_when_not_found : ::Bool, "DisassociateWhenNotFound"

    # License Expiry.
    member license_expiry : ::Int64, "LicenseExpiry"

    define_shape_methods
  end

  class GetLicenseConversionTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ID of the license type conversion task to retrieve information on.
    member license_conversion_task_id : ::String, "LicenseConversionTaskId", required: true

    define_shape_methods
  end

  class GetLicenseConversionTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the license type conversion task.
    member license_conversion_task_id : ::String, "LicenseConversionTaskId"

    # Amazon Resource Names (ARN) of the resources the license conversion
    # task is associated with.
    member resource_arn : ::String, "ResourceArn"

    # Information about the license type converted from.
    member source_license_context : AWS::LicenseManager::LicenseConversionContext, "SourceLicenseContext"

    # Information about the license type converted to.
    member destination_license_context : AWS::LicenseManager::LicenseConversionContext, "DestinationLicenseContext"

    # The status message for the conversion task.
    member status_message : ::String, "StatusMessage"

    # Status of the license type conversion task.
    member status : (AWS::LicenseManager::LicenseConversionTaskStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseConversionTaskStatus

    # Time at which the license type conversion task was started .
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # Amount of time to complete the license type conversion.
    member license_conversion_time : ::Time, "LicenseConversionTime", converter: AWS::JSON::EpochSecondsConverter

    # Time at which the license type conversion task was completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  class GetLicenseManagerReportGeneratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the report generator.
    member license_manager_report_generator_arn : ::String, "LicenseManagerReportGeneratorArn", required: true

    define_shape_methods
  end

  class GetLicenseManagerReportGeneratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A report generator that creates periodic reports about your license
    # configurations.
    member report_generator : AWS::LicenseManager::ReportGenerator, "ReportGenerator"

    define_shape_methods
  end

  class GetLicenseRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    # License version.
    member version : ::String, "Version"

    define_shape_methods
  end

  class GetLicenseResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License details.
    member license : AWS::LicenseManager::License, "License"

    define_shape_methods
  end

  class GetLicenseUsageRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    define_shape_methods
  end

  class GetLicenseUsageResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License usage details.
    member license_usage : AWS::LicenseManager::LicenseUsage, "LicenseUsage"

    define_shape_methods
  end

  class GetServiceSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class GetServiceSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Regional S3 bucket path for storing reports, license trail event data,
    # discovery data, and so on.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # SNS topic configured to receive notifications from License Manager.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # Indicates whether Organizations is integrated with License Manager for
    # cross-account discovery.
    member organization_configuration : AWS::LicenseManager::OrganizationConfiguration, "OrganizationConfiguration"

    # Indicates whether cross-account discovery is enabled.
    member enable_cross_accounts_discovery : ::Bool, "EnableCrossAccountsDiscovery"

    # Amazon Resource Name (ARN) of the resource share. The License Manager
    # management account provides member accounts with access to this share.
    member license_manager_resource_share_arn : ::String, "LicenseManagerResourceShareArn"

    # Cross region discovery home region.
    member cross_region_discovery_home_region : ::String, "CrossRegionDiscoveryHomeRegion"

    # Cross region discovery source regions.
    member cross_region_discovery_source_regions : ::Array(::String), "CrossRegionDiscoverySourceRegions"

    # Service status.
    member service_status : AWS::LicenseManager::ServiceStatus, "ServiceStatus"

    define_shape_methods
  end

  # Describes a grant.
  class Grant
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    # **Required.**
    # Grant name.
    member grant_name : ::String, "GrantName", required: true

    # **Required.**
    # Parent ARN.
    member parent_arn : ::String, "ParentArn", required: true

    # **Required.**
    # License ARN.
    member license_arn : ::String, "LicenseArn", required: true

    # **Required.**
    # The grantee principal ARN.
    member grantee_principal_arn : ::String, "GranteePrincipalArn", required: true

    # **Required.**
    # Home Region of the grant.
    member home_region : ::String, "HomeRegion", required: true

    # **Required.**
    # Grant status.
    member grant_status : (AWS::LicenseManager::GrantStatus | ::String), "GrantStatus", converter: AWS::LicenseManager::Converters::GrantStatus, required: true

    # **Required.**
    # Grant version.
    member version : ::String, "Version", required: true

    # **Required.**
    # Granted operations.
    member granted_operations : ::Array((AWS::LicenseManager::AllowedOperation | ::String)), "GrantedOperations", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::AllowedOperation), required: true

    # Grant status reason.
    member status_reason : ::String, "StatusReason"

    # The options specified for the grant.
    member options : AWS::LicenseManager::Options, "Options"

    # The type of the grant. Valid values:
    #
    # - `BuyerGrant` - Grants the entitlement to use the license.
    # - `DelegateGrant` - Gives the grantee read-only visibility into the
    #   licenses and grants distributed to buyers, with no entitlement to
    #   use them.
    member grant_type : (AWS::LicenseManager::GrantType | ::String), "GrantType", converter: AWS::LicenseManager::Converters::GrantType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::GrantStatus, GrantStatus,
    {PendingWorkflow, "PENDING_WORKFLOW", ""},
    {PendingAccept, "PENDING_ACCEPT", ""},
    {Rejected, "REJECTED", ""},
    {Active, "ACTIVE", ""},
    {FailedWorkflow, "FAILED_WORKFLOW", ""},
    {Deleted, "DELETED", ""},
    {PendingDelete, "PENDING_DELETE", ""},
    {Disabled, "DISABLED", ""},
    {WorkflowCompleted, "WORKFLOW_COMPLETED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::GrantType, GrantType,
    {BuyerGrant, "BuyerGrant", ""},
    {DelegateGrant, "DelegateGrant", ""},
  )

  # Describes a license that is granted to a grantee.
  class GrantedLicense
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn"

    # License name.
    member license_name : ::String, "LicenseName"

    # Product name.
    member product_name : ::String, "ProductName"

    # Product SKU.
    member product_sku : ::String, "ProductSKU"

    # Granted license issuer.
    member issuer : AWS::LicenseManager::IssuerDetails, "Issuer"

    # Home Region of the granted license.
    member home_region : ::String, "HomeRegion"

    # Granted license status.
    member status : (AWS::LicenseManager::LicenseStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseStatus

    # Date and time range during which the granted license is valid, in
    # ISO8601-UTC format.
    member validity : AWS::LicenseManager::DatetimeRange, "Validity"

    # Granted license beneficiary.
    member beneficiary : ::String, "Beneficiary"

    # License entitlements.
    member entitlements : ::Array(AWS::LicenseManager::Entitlement), "Entitlements"

    # Configuration for consumption of the license.
    member consumption_configuration : AWS::LicenseManager::ConsumptionConfiguration, "ConsumptionConfiguration"

    # Granted license metadata.
    member license_metadata : ::Array(AWS::LicenseManager::Metadata), "LicenseMetadata"

    # Creation time of the granted license.
    member create_time : ::String, "CreateTime"

    # Version of the granted license.
    member version : ::String, "Version"

    # Granted license received metadata.
    member received_metadata : AWS::LicenseManager::ReceivedMetadata, "ReceivedMetadata"

    define_shape_methods
  end

  # Instance rule statement.
  class InstanceRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AND rule statement.
    member and_rule_statement : AWS::LicenseManager::AndRuleStatement, "AndRuleStatement"

    # OR rule statement.
    member or_rule_statement : AWS::LicenseManager::OrRuleStatement, "OrRuleStatement"

    # Matching rule statement.
    member matching_rule_statement : AWS::LicenseManager::MatchingRuleStatement, "MatchingRuleStatement"

    # Script rule statement.
    member script_rule_statement : AWS::LicenseManager::ScriptRuleStatement, "ScriptRuleStatement"

    define_shape_methods
  end

  struct InvalidParameterValueExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameter values are not valid.
  class InvalidParameterValueException < ServiceError
    json_error InvalidParameterValueExceptionPayload, message: message, message_key: "Message"
  end

  struct InvalidResourceStateExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # License Manager cannot allocate a license to a resource because of its
  # state.
  #
  # For example, you cannot allocate a license to an instance in the process
  # of shutting down.
  class InvalidResourceStateException < ServiceError
    json_error InvalidResourceStateExceptionPayload, message: message, message_key: "Message"
  end

  # An inventory filter.
  class InventoryFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Name of the filter.
    member name : ::String, "Name", required: true

    # **Required.**
    # Condition of the filter.
    member condition : (AWS::LicenseManager::InventoryFilterCondition | ::String), "Condition", converter: AWS::LicenseManager::Converters::InventoryFilterCondition, required: true

    # Value of the filter.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::InventoryFilterCondition, InventoryFilterCondition,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
    {BeginsWith, "BEGINS_WITH", ""},
    {Contains, "CONTAINS", ""},
  )

  # Details about the issuer of a license.
  class Issuer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Issuer name.
    member name : ::String, "Name", required: true

    # Asymmetric KMS key from Key Management Service. The KMS key must have
    # a key usage of sign and verify, and support the RSASSA-PSS SHA-256
    # signing algorithm.
    member sign_key : ::String, "SignKey"

    define_shape_methods
  end

  # Details associated with the issuer of a license.
  class IssuerDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Issuer name.
    member name : ::String, "Name"

    # Asymmetric KMS key from Key Management Service. The KMS key must have
    # a key usage of sign and verify, and support the RSASSA-PSS SHA-256
    # signing algorithm.
    member sign_key : ::String, "SignKey"

    # Issuer key fingerprint.
    member key_fingerprint : ::String, "KeyFingerprint"

    define_shape_methods
  end

  # Software license that is managed in License Manager.
  class License
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn"

    # License name.
    member license_name : ::String, "LicenseName"

    # Product name.
    member product_name : ::String, "ProductName"

    # Product SKU.
    member product_sku : ::String, "ProductSKU"

    # License issuer.
    member issuer : AWS::LicenseManager::IssuerDetails, "Issuer"

    # Home Region of the license.
    member home_region : ::String, "HomeRegion"

    # License status.
    member status : (AWS::LicenseManager::LicenseStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseStatus

    # Date and time range during which the license is valid, in ISO8601-UTC
    # format.
    member validity : AWS::LicenseManager::DatetimeRange, "Validity"

    # License beneficiary.
    member beneficiary : ::String, "Beneficiary"

    # License entitlements.
    member entitlements : ::Array(AWS::LicenseManager::Entitlement), "Entitlements"

    # Configuration for consumption of the license.
    member consumption_configuration : AWS::LicenseManager::ConsumptionConfiguration, "ConsumptionConfiguration"

    # License metadata.
    member license_metadata : ::Array(AWS::LicenseManager::Metadata), "LicenseMetadata"

    # License creation time.
    member create_time : ::String, "CreateTime"

    # License version.
    member version : ::String, "Version"

    define_shape_methods
  end

  # License asset group.
  class LicenseAssetGroup
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset group name.
    member name : ::String, "Name", required: true

    # **Required.**
    # ARNs of associated license asset rulesets.
    member associated_license_asset_ruleset_ar_ns : ::Array(::String), "AssociatedLicenseAssetRulesetARNs", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    # **Required.**
    # License asset group status.
    member status : (AWS::LicenseManager::LicenseAssetGroupStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseAssetGroupStatus, required: true

    # License asset group description.
    member description : ::String, "Description"

    # License asset group configurations.
    member license_asset_group_configurations : ::Array(AWS::LicenseManager::LicenseAssetGroupConfiguration), "LicenseAssetGroupConfigurations"

    # License asset group properties.
    member properties : ::Array(AWS::LicenseManager::LicenseAssetGroupProperty), "Properties"

    # License asset group status message.
    member status_message : ::String, "StatusMessage"

    # Latest usage analysis time.
    member latest_usage_analysis_time : ::Time, "LatestUsageAnalysisTime", converter: AWS::JSON::EpochSecondsConverter

    # Latest resource discovery time.
    member latest_resource_discovery_time : ::Time, "LatestResourceDiscoveryTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # License asset group configuration.
  class LicenseAssetGroupConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License Asset Group Configuration Usage dimension.
    member usage_dimension : ::String, "UsageDimension"

    define_shape_methods
  end

  # License asset group property.
  class LicenseAssetGroupProperty
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Property key.
    member key : ::String, "Key", required: true

    # **Required.**
    # Property value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # License asset group status. Allowed values are
  #
  # - `ACTIVE`
  # - `DISABLED`
  # - `DELETED`
  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseAssetGroupStatus, LicenseAssetGroupStatus,
    {Active, "ACTIVE", ""},
    {Disabled, "DISABLED", ""},
    {Deleted, "DELETED", ""},
  )

  # License asset rule.
  class LicenseAssetRule
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Rule statement.
    member rule_statement : AWS::LicenseManager::RuleStatement, "RuleStatement", required: true

    define_shape_methods
  end

  # License asset ruleset.
  class LicenseAssetRuleset
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # License asset ruleset name.
    member name : ::String, "Name", required: true

    # **Required.**
    # License asset rules.
    member rules : ::Array(AWS::LicenseManager::LicenseAssetRule), "Rules", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    # License asset ruleset description.
    member description : ::String, "Description"

    define_shape_methods
  end

  # A license configuration is an abstraction of a customer license
  # agreement that can be consumed and enforced by License Manager.
  # Components include specifications for the license type (licensing by
  # instance, socket, CPU, or vCPU), allowed tenancy (shared tenancy,
  # Dedicated Instance, Dedicated Host, or all of these), host affinity (how
  # long a VM must be associated with a host), and the number of licenses
  # purchased and used.
  class LicenseConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique ID of the license configuration.
    member license_configuration_id : ::String, "LicenseConfigurationId"

    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn"

    # Name of the license configuration.
    member name : ::String, "Name"

    # Description of the license configuration.
    member description : ::String, "Description"

    # Dimension to use to track the license inventory.
    member license_counting_type : (AWS::LicenseManager::LicenseCountingType | ::String), "LicenseCountingType", converter: AWS::LicenseManager::Converters::LicenseCountingType

    # License rules.
    member license_rules : ::Array(::String), "LicenseRules"

    # Number of licenses managed by the license configuration.
    member license_count : ::Int64, "LicenseCount"

    # Number of available licenses as a hard limit.
    member license_count_hard_limit : ::Bool, "LicenseCountHardLimit"

    # When true, disassociates a resource when software is uninstalled.
    member disassociate_when_not_found : ::Bool, "DisassociateWhenNotFound"

    # Number of licenses consumed.
    member consumed_licenses : ::Int64, "ConsumedLicenses"

    # Status of the license configuration.
    member status : ::String, "Status"

    # Account ID of the license configuration's owner.
    member owner_account_id : ::String, "OwnerAccountId"

    # Summaries for licenses consumed by various resources.
    member consumed_license_summary_list : ::Array(AWS::LicenseManager::ConsumedLicenseSummary), "ConsumedLicenseSummaryList"

    # Summaries for managed resources.
    member managed_resource_summary_list : ::Array(AWS::LicenseManager::ManagedResourceSummary), "ManagedResourceSummaryList"

    # Product information.
    member product_information_list : ::Array(AWS::LicenseManager::ProductInformation), "ProductInformationList"

    # Automated discovery information.
    member automated_discovery_information : AWS::LicenseManager::AutomatedDiscoveryInformation, "AutomatedDiscoveryInformation"

    # License configuration expiry time in Unix timestamp format.
    member license_expiry : ::Int64, "LicenseExpiry"

    define_shape_methods
  end

  # Describes an association with a license configuration.
  class LicenseConfigurationAssociation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # Type of server resource.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # ID of the Amazon Web Services account that owns the resource consuming
    # licenses.
    member resource_owner_id : ::String, "ResourceOwnerId"

    # Time when the license configuration was associated with the resource.
    member association_time : ::Time, "AssociationTime", converter: AWS::JSON::EpochSecondsConverter

    # Scope of AMI associations. The possible value is `cross-account`.
    member ami_association_scope : ::String, "AmiAssociationScope"

    define_shape_methods
  end

  # License configuration rule statement.
  class LicenseConfigurationRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AND rule statement.
    member and_rule_statement : AWS::LicenseManager::AndRuleStatement, "AndRuleStatement"

    # OR rule statement.
    member or_rule_statement : AWS::LicenseManager::OrRuleStatement, "OrRuleStatement"

    # Matching rule statement.
    member matching_rule_statement : AWS::LicenseManager::MatchingRuleStatement, "MatchingRuleStatement"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseConfigurationStatus, LicenseConfigurationStatus,
    {Available, "AVAILABLE", ""},
    {Disabled, "DISABLED", ""},
  )

  # Details about the usage of a resource associated with a license
  # configuration.
  class LicenseConfigurationUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # Type of resource.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # Status of the resource.
    member resource_status : ::String, "ResourceStatus"

    # ID of the account that owns the resource.
    member resource_owner_id : ::String, "ResourceOwnerId"

    # Time when the license configuration was initially associated with the
    # resource.
    member association_time : ::Time, "AssociationTime", converter: AWS::JSON::EpochSecondsConverter

    # Number of licenses consumed by the resource.
    member consumed_licenses : ::Int64, "ConsumedLicenses"

    define_shape_methods
  end

  # Information about a license type conversion task.
  class LicenseConversionContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Usage operation value that corresponds to the license type you are
    # converting your resource from. For more information about which
    # platforms correspond to which usage operation values see [Sample data:
    # usage operation by
    # platform](https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/billing-info-fields.html#billing-info)
    member usage_operation : ::String, "UsageOperation"

    # Product codes referred to in the license conversion process.
    member product_codes : ::Array(AWS::LicenseManager::ProductCodeListItem), "ProductCodes"

    define_shape_methods
  end

  # Information about a license type conversion task.
  class LicenseConversionTask
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID of the license type conversion task.
    member license_conversion_task_id : ::String, "LicenseConversionTaskId"

    # The Amazon Resource Name (ARN) of the resource associated with the
    # license type conversion task.
    member resource_arn : ::String, "ResourceArn"

    # Information about the license type this conversion task converted
    # from.
    member source_license_context : AWS::LicenseManager::LicenseConversionContext, "SourceLicenseContext"

    # Information about the license type this conversion task converted to.
    member destination_license_context : AWS::LicenseManager::LicenseConversionContext, "DestinationLicenseContext"

    # The status of the conversion task.
    member status : (AWS::LicenseManager::LicenseConversionTaskStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseConversionTaskStatus

    # The status message for the conversion task.
    member status_message : ::String, "StatusMessage"

    # The time the conversion task was started at.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the usage operation value of the resource was changed.
    member license_conversion_time : ::Time, "LicenseConversionTime", converter: AWS::JSON::EpochSecondsConverter

    # The time the conversion task was completed.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseConversionTaskStatus, LicenseConversionTaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseCountingType, LicenseCountingType,
    {Vcpu, "vCPU", ""},
    {Instance, "Instance", ""},
    {Core, "Core", ""},
    {Socket, "Socket", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseDeletionStatus, LicenseDeletionStatus,
    {PendingDelete, "PENDING_DELETE", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes the failure of a license operation.
  class LicenseOperationFailure
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # Resource type.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # Error message.
    member error_message : ::String, "ErrorMessage"

    # Failure time.
    member failure_time : ::Time, "FailureTime", converter: AWS::JSON::EpochSecondsConverter

    # Name of the operation.
    member operation_name : ::String, "OperationName"

    # ID of the Amazon Web Services account that owns the resource.
    member resource_owner_id : ::String, "ResourceOwnerId"

    # The requester is "License Manager Automated Discovery".
    member operation_requested_by : ::String, "OperationRequestedBy"

    # Reserved.
    member metadata_list : ::Array(AWS::LicenseManager::Metadata), "MetadataList"

    define_shape_methods
  end

  # License rule statement.
  class LicenseRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # AND rule statement.
    member and_rule_statement : AWS::LicenseManager::AndRuleStatement, "AndRuleStatement"

    # OR rule statement.
    member or_rule_statement : AWS::LicenseManager::OrRuleStatement, "OrRuleStatement"

    # Matching rule statement.
    member matching_rule_statement : AWS::LicenseManager::MatchingRuleStatement, "MatchingRuleStatement"

    define_shape_methods
  end

  # Details for associating a license configuration with a resource.
  class LicenseSpecification
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    # Scope of AMI associations. The possible value is `cross-account`.
    member ami_association_scope : ::String, "AmiAssociationScope"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::LicenseStatus, LicenseStatus,
    {Available, "AVAILABLE", ""},
    {PendingAvailable, "PENDING_AVAILABLE", ""},
    {Deactivated, "DEACTIVATED", ""},
    {Suspended, "SUSPENDED", ""},
    {Expired, "EXPIRED", ""},
    {PendingDelete, "PENDING_DELETE", ""},
    {Deleted, "DELETED", ""},
  )

  # Describes the entitlement usage associated with a license.
  class LicenseUsage
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License entitlement usages.
    member entitlement_usages : ::Array(AWS::LicenseManager::EntitlementUsage), "EntitlementUsages"

    define_shape_methods
  end

  struct LicenseUsageExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # You do not have enough licenses available to support a new resource
  # launch.
  class LicenseUsageException < ServiceError
    json_error LicenseUsageExceptionPayload, message: message, message_key: "Message"
  end

  class ListAssetsForLicenseAssetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    # **Required.**
    # Asset type. The possible values are `Instance` | `License` |
    # `LicenseConfiguration`.
    member asset_type : ::String, "AssetType", required: true

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssetsForLicenseAssetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Assets.
    member assets : ::Array(AWS::LicenseManager::Asset), "Assets"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociationsForLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of a license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListAssociationsForLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the associations for the license configuration.
    member license_configuration_associations : ::Array(AWS::LicenseManager::LicenseConfigurationAssociation), "LicenseConfigurationAssociations"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListDistributedGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Names (ARNs) of the grants.
    member grant_arns : ::Array(::String), "GrantArns"

    # Filters to scope the results. The following filters are supported:
    #
    # - `LicenseArn`
    # - `GrantStatus`
    # - `GranteePrincipalARN`
    # - `ProductSKU`
    # - `LicenseIssuerName`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListDistributedGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Distributed grant details.
    member grants : ::Array(AWS::LicenseManager::Grant), "Grants"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFailuresForLicenseConfigurationOperationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListFailuresForLicenseConfigurationOperationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License configuration operations that failed.
    member license_operation_failure_list : ::Array(AWS::LicenseManager::LicenseOperationFailure), "LicenseOperationFailureList"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseAssetGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to scope the results. Following filters are supported
    #
    # - `LicenseAssetRulesetArn`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseAssetGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License asset groups.
    member license_asset_groups : ::Array(AWS::LicenseManager::LicenseAssetGroup), "LicenseAssetGroups"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseAssetRulesetsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to scope the results. Following filters are supported
    #
    # - `Name`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Specifies whether to show License Manager managed license asset
    # rulesets.
    member show_aws_managed_license_asset_rulesets : ::Bool, "ShowAWSManagedLicenseAssetRulesets"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseAssetRulesetsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License asset rulesets.
    member license_asset_rulesets : ::Array(AWS::LicenseManager::LicenseAssetRuleset), "LicenseAssetRulesets"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseConfigurationsForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License configuration ARNs.
    member license_configuration_arns : ::Array(::String), "LicenseConfigurationArns"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Filters to scope the results.
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    define_shape_methods
  end

  class ListLicenseConfigurationsForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License configurations.
    member license_configurations : ::Array(AWS::LicenseManager::LicenseConfiguration), "LicenseConfigurations"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseConfigurationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Names (ARN) of the license configurations.
    member license_configuration_arns : ::Array(::String), "LicenseConfigurationArns"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Filters to scope the results. The following filters and logical
    # operators are supported:
    #
    # - `licenseCountingType` - The dimension for which licenses are
    #   counted. Possible values are `vCPU` | `Instance` | `Core` |
    #   `Socket`.
    # - `enforceLicenseCount` - A Boolean value that indicates whether hard
    #   license enforcement is used.
    # - `usagelimitExceeded` - A Boolean value that indicates whether the
    #   available licenses have been exceeded.
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    define_shape_methods
  end

  class ListLicenseConfigurationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the license configurations.
    member license_configurations : ::Array(AWS::LicenseManager::LicenseConfiguration), "LicenseConfigurations"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseConversionTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Filters to scope the results. Valid filters are `ResourceArns` and
    # `Status`.
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    define_shape_methods
  end

  class ListLicenseConversionTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the license configuration tasks for your account.
    member license_conversion_tasks : ::Array(AWS::LicenseManager::LicenseConversionTask), "LicenseConversionTasks"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseManagerReportGeneratorsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to scope the results. The following filters are supported:
    #
    # - `LicenseConfigurationArn`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLicenseManagerReportGeneratorsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A report generator that creates periodic reports about your license
    # configurations.
    member report_generators : ::Array(AWS::LicenseManager::ReportGenerator), "ReportGenerators"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseSpecificationsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of a resource that has an associated
    # license configuration.
    member resource_arn : ::String, "ResourceArn", required: true

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseSpecificationsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License configurations associated with a resource.
    member license_specifications : ::Array(AWS::LicenseManager::LicenseSpecification), "LicenseSpecifications"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicenseVersionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn", required: true

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLicenseVersionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License details.
    member licenses : ::Array(AWS::LicenseManager::License), "Licenses"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListLicensesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Names (ARNs) of the licenses.
    member license_arns : ::Array(::String), "LicenseArns"

    # Filters to scope the results. The following filters are supported:
    #
    # - `Beneficiary`
    # - `ProductSKU`
    # - `Fingerprint`
    # - `Status`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListLicensesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License details.
    member licenses : ::Array(AWS::LicenseManager::License), "Licenses"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReceivedGrantsForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the received license.
    member license_arn : ::String, "LicenseArn", required: true

    # Filters to scope the results. The following filters are supported:
    #
    # - `ParentArn`
    # - `GranteePrincipalArn`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReceivedGrantsForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the grants the organization has received.
    member grants : ::Array(AWS::LicenseManager::Grant), "Grants"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReceivedGrantsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Names (ARNs) of the grants.
    member grant_arns : ::Array(::String), "GrantArns"

    # Filters to scope the results. The following filters are supported:
    #
    # - `ProductSKU`
    # - `LicenseIssuerName`
    # - `LicenseArn`
    # - `GrantStatus`
    # - `GranterAccountId`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReceivedGrantsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Received grant details.
    member grants : ::Array(AWS::LicenseManager::Grant), "Grants"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReceivedLicensesForOrganizationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters to scope the results. The following filters are supported:
    #
    # - `Beneficiary`
    # - `ProductSKU`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReceivedLicensesForOrganizationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Lists the licenses the organization has received.
    member licenses : ::Array(AWS::LicenseManager::GrantedLicense), "Licenses"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListReceivedLicensesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Names (ARNs) of the licenses.
    member license_arns : ::Array(::String), "LicenseArns"

    # Filters to scope the results. The following filters are supported:
    #
    # - `ProductSKU`
    # - `Status`
    # - `Fingerprint`
    # - `IssuerName`
    # - `Beneficiary`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListReceivedLicensesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Received license details.
    member licenses : ::Array(AWS::LicenseManager::GrantedLicense), "Licenses"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListResourceInventoryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Filters to scope the results. The following filters and logical
    # operators are supported:
    #
    # - `account_id` - The ID of the Amazon Web Services account that owns
    #   the resource. Logical operators are `EQUALS` | `NOT_EQUALS`.
    # - `application_name` - The name of the application. Logical operators
    #   are `EQUALS` | `BEGINS_WITH`.
    # - `license_included` - The type of license included. Logical operators
    #   are `EQUALS` | `NOT_EQUALS`. Possible values are
    #   `sql-server-enterprise` | `sql-server-standard` | `sql-server-web` |
    #   `windows-server-datacenter`.
    # - `platform` - The platform of the resource. Logical operators are
    #   `EQUALS` | `BEGINS_WITH`.
    # - `resource_id` - The ID of the resource. Logical operators are
    #   `EQUALS` | `NOT_EQUALS`.
    # - `tag:` - The key/value combination of a tag assigned to the
    #   resource. Logical operators are `EQUALS` (single account) or
    #   `EQUALS` | `NOT_EQUALS` (cross account).
    member filters : ::Array(AWS::LicenseManager::InventoryFilter), "Filters"

    define_shape_methods
  end

  class ListResourceInventoryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the resources.
    member resource_inventory_list : ::Array(AWS::LicenseManager::ResourceInventory), "ResourceInventoryList"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the tags.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    define_shape_methods
  end

  class ListTokensRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token IDs.
    member token_ids : ::Array(::String), "TokenIds"

    # Filters to scope the results. The following filter is supported:
    #
    # - `LicenseArns`
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    define_shape_methods
  end

  class ListTokensResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Received token details.
    member tokens : ::Array(AWS::LicenseManager::TokenData), "Tokens"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  class ListUsageForLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    # Maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    # Filters to scope the results. The following filters and logical
    # operators are supported:
    #
    # - `resourceArn` - The ARN of the license configuration resource.
    # - `resourceType` - The resource type (`EC2_INSTANCE` | `EC2_HOST` |
    #   `EC2_AMI` | `SYSTEMS_MANAGER_MANAGED_INSTANCE`).
    # - `resourceAccount` - The ID of the account that owns the resource.
    member filters : ::Array(AWS::LicenseManager::Filter), "Filters"

    define_shape_methods
  end

  class ListUsageForLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the license configurations.
    member license_configuration_usage_list : ::Array(AWS::LicenseManager::LicenseConfigurationUsage), "LicenseConfigurationUsageList"

    # Token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Summary information about a managed resource.
  class ManagedResourceSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Type of resource associated with a license.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # Number of resources associated with licenses.
    member association_count : ::Int64, "AssociationCount"

    define_shape_methods
  end

  # Matching rule statement.
  class MatchingRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Key to match.
    #
    # The following keys and are supported when the RuleStatement type is
    # `Instance`:
    #
    # - `Platform` - The name of the platform. Logical operators are
    #   `EQUALS` and `NOT_EQUALS`.
    # - `EC2BillingProduct` - The billing product code. Logical operators
    #   are `EQUALS` and `NOT_EQUALS`. Possible values are:
    #   `windows-server-enterprise` | `windows-byol` | `rhel` | `rhel-byol`
    #   | `rhel-high-availability` | `ubuntu-pro` | `suse-linux` |
    #   `sql-server-standard` | `sql-server-enterprise`.
    # - `MarketPlaceProductCode` - The Marketplace product code. Logical
    #   operators are `EQUALS` and `NOT_EQUALS`.
    # - `AMIId` - The ID of the AMI. Logical operators are `EQUALS` and
    #   `NOT_EQUALS`.
    # - `InstanceType` - The instance type. Logical operators are `EQUALS`
    #   and `NOT_EQUALS`.
    # - `InstanceId` - The ID of the instance. Logical operators are
    #   `EQUALS` and `NOT_EQUALS`.
    # - `HostId` - The ID of the host. Logical operators are `EQUALS` and
    #   `NOT_EQUALS`.
    # - `AccountId` - The ID of the account. Logical operators are `EQUALS`
    #   and `NOT_EQUALS`.
    #
    # The following keys and are supported when the RuleStatement type is
    # `License`:
    #
    # - `LicenseArn` - The ARN of a Managed Entitlement License. Logical
    #   operators are `EQUALS` and `NOT_EQUALS`.
    # - `ProductSKU` - The productSKU of the license. Logical operators are
    #   `EQUALS` and `NOT_EQUALS`.
    # - `Issuer` - The issuer of the license. Logical operators are `EQUALS`
    #   and `NOT_EQUALS`.
    # - `Beneficiary` - The beneficiary of the license. Logical operators
    #   are `EQUALS` and `NOT_EQUALS`.
    # - `LicenseStatus` - The status of the license. Logical operators are
    #   `EQUALS` and `NOT_EQUALS`.
    # - `HomeRegion` - The home region of the license. Logical operators are
    #   `EQUALS` and `NOT_EQUALS`.
    #
    # The following keys and are supported when the RuleStatement type is
    # `License Configuration`:
    #
    # - `LicenseConfigurationArn` - The ARN of a self-managed license
    #   configuration. Logical operators are `EQUALS` and `NOT_EQUALS`.
    # - `AccountId` - The account of the license configuration. Logical
    #   operators are `EQUALS` and `NOT_EQUALS`.
    member key_to_match : ::String, "KeyToMatch", required: true

    # **Required.**
    # Constraint.
    member constraint : ::String, "Constraint", required: true

    # **Required.**
    # Value to match.
    member value_to_match : ::Array(::String), "ValueToMatch", required: true

    define_shape_methods
  end

  # Describes key/value pairs.
  class Metadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The key name.
    member name : ::String, "Name"

    # The value.
    member value : ::String, "Value"

    define_shape_methods
  end

  struct NoEntitlementsAllowedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # There are no entitlements found for this license, or the entitlement
  # maximum count is reached.
  class NoEntitlementsAllowedException < ServiceError
    json_error NoEntitlementsAllowedExceptionPayload, message: message, message_key: "Message"
  end

  # The options you can specify when you create a grant or a new version of
  # a grant, such as activation override behavior. For more information, see
  # [Granted licenses in License
  # Manager](https://docs.aws.amazon.com/license-manager/latest/userguide/granted-licenses.html)
  # in the *License Manager User Guide*.
  class Options
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An activation option for your grant that determines the behavior of
    # activating a grant. Activation options can only be used with granted
    # licenses sourced from the Amazon Web Services Marketplace.
    # Additionally, the operation must activate the grant. For the
    # `CreateGrantVersion` operation, specify `ACTIVE` for the `Status`
    # parameter. For the `CreateGrant` operation, specify `ACTIVE` for the
    # `DesiredStatus` option.
    #
    # - As a license administrator, you can optionally specify an
    #   `ActivationOverrideBehavior` when activating a grant.
    # - As a grantor, you can optionally specify an
    #   `ActivationOverrideBehavior` when you activate a grant for a grantee
    #   account in your organization.
    # - As a grantee, if the grantor creating the distributed grant
    #   doesn’t specify an `ActivationOverrideBehavior`, you can
    #   optionally specify one when you are activating the grant.
    #
    # DISTRIBUTED_GRANTS_ONLY
    #
    # Use this value to activate a grant without replacing any member
    # account’s active grants for the same product.
    #
    # ALL_GRANTS_PERMITTED_BY_ISSUER
    #
    # Use this value to activate a grant and disable other active grants in
    # any member accounts for the same product. This action will also
    # replace their previously activated grants with this activated grant.
    member activation_override_behavior : (AWS::LicenseManager::ActivationOverrideBehavior | ::String), "ActivationOverrideBehavior", converter: AWS::LicenseManager::Converters::ActivationOverrideBehavior

    # The status of the grant after License Manager creates it. The only
    # supported value is `ACTIVE`. Specify `ACTIVE` to create and activate
    # the grant in one request.
    #
    # You can specify this option only for the `CreateGrant` operation, and
    # only when the grant principal is an organization or an organizational
    # unit (OU). To change the status of an existing grant, use the `Status`
    # parameter of the `CreateGrantVersion` operation.
    member desired_status : (AWS::LicenseManager::GrantStatus | ::String), "DesiredStatus", converter: AWS::LicenseManager::Converters::GrantStatus

    define_shape_methods
  end

  # OR rule statement.
  class OrRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Matching rule statements.
    member matching_rule_statements : ::Array(AWS::LicenseManager::MatchingRuleStatement), "MatchingRuleStatements"

    # Script rule statements.
    member script_rule_statements : ::Array(AWS::LicenseManager::ScriptRuleStatement), "ScriptRuleStatements"

    define_shape_methods
  end

  # Configuration information for Organizations.
  class OrganizationConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Enables Organizations integration.
    member enable_integration : ::Bool, "EnableIntegration", default: false, required: true

    define_shape_methods
  end

  # A list item that contains a product code.
  class ProductCodeListItem
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The product code ID
    member product_code_id : ::String, "ProductCodeId", required: true

    # **Required.**
    # The product code type
    member product_code_type : (AWS::LicenseManager::ProductCodeType | ::String), "ProductCodeType", converter: AWS::LicenseManager::Converters::ProductCodeType, required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ProductCodeType, ProductCodeType,
    {Marketplace, "marketplace", ""},
  )

  # Describes product information for a license configuration.
  class ProductInformation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Resource type. The possible values are `SSM_MANAGED` | `RDS`.
    member resource_type : ::String, "ResourceType", required: true

    # **Required.**
    # A Product information filter consists of a
    # `ProductInformationFilterComparator` which is a logical operator, a
    # `ProductInformationFilterName` which specifies the type of filter
    # being declared, and a `ProductInformationFilterValue` that specifies
    # the value to filter on.
    #
    # Accepted values for `ProductInformationFilterName` are listed here
    # along with descriptions and valid options for
    # `ProductInformationFilterComparator`.
    #
    # The following filters and are supported when the resource type is
    # `SSM_MANAGED`:
    #
    # - `Application Name` - The name of the application. Logical operator
    #   is `EQUALS`.
    # - `Application Publisher` - The publisher of the application. Logical
    #   operator is `EQUALS`.
    # - `Application Version` - The version of the application. Logical
    #   operator is `EQUALS`.
    # - `Platform Name` - The name of the platform. Logical operator is
    #   `EQUALS`.
    # - `Platform Type` - The platform type. Logical operator is `EQUALS`.
    # - `Tag:key` - The key of a tag attached to an Amazon Web Services
    #   resource you wish to exclude from automated discovery. Logical
    #   operator is `NOT_EQUALS`. The key for your tag must be appended to
    #   `Tag:` following the example: `Tag:name-of-your-key`.
    #   `ProductInformationFilterValue` is optional if you are not using
    #   values for the key.
    # - `AccountId` - The 12-digit ID of an Amazon Web Services account you
    #   wish to exclude from automated discovery. Logical operator is
    #   `NOT_EQUALS`.
    # - `License Included` - The type of license included. Logical operators
    #   are `EQUALS` and `NOT_EQUALS`. Possible values are:
    #   `sql-server-enterprise` | `sql-server-standard` | `sql-server-web` |
    #   `windows-server-datacenter`.
    #
    # The following filters and logical operators are supported when the
    # resource type is `RDS`:
    #
    # - `Engine Edition` - The edition of the database engine. Logical
    #   operator is `EQUALS`. Possible values are: `oracle-ee` | `oracle-se`
    #   | `oracle-se1` | `oracle-se2` | `db2-se` | `db2-ae`.
    # - `License Pack` - The license pack. Logical operator is `EQUALS`.
    #   Possible values are: `data guard` | `diagnostic pack sqlt` | `tuning
    #   pack sqlt` | `ols` | `olap`.
    member product_information_filter_list : ::Array(AWS::LicenseManager::ProductInformationFilter), "ProductInformationFilterList", required: true

    define_shape_methods
  end

  # Describes product information filters.
  class ProductInformationFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Filter name.
    member product_information_filter_name : ::String, "ProductInformationFilterName", required: true

    # **Required.**
    # Logical operator.
    member product_information_filter_comparator : ::String, "ProductInformationFilterComparator", required: true

    # Filter value.
    member product_information_filter_value : ::Array(::String), "ProductInformationFilterValue"

    define_shape_methods
  end

  # Details about a provisional configuration.
  class ProvisionalConfiguration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Maximum time for the provisional configuration, in minutes.
    member max_time_to_live_in_minutes : ::Int32, "MaxTimeToLiveInMinutes", required: true

    define_shape_methods
  end

  struct RateLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Too many requests have been submitted. Try again after a brief wait.
  class RateLimitExceededException < ServiceError
    json_error RateLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Metadata associated with received licenses and grants.
  class ReceivedMetadata
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Received status.
    member received_status : (AWS::LicenseManager::ReceivedStatus | ::String), "ReceivedStatus", converter: AWS::LicenseManager::Converters::ReceivedStatus

    # Received status reason.
    member received_status_reason : ::String, "ReceivedStatusReason"

    # Allowed operations.
    member allowed_operations : ::Array((AWS::LicenseManager::AllowedOperation | ::String)), "AllowedOperations", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::AllowedOperation)

    # The type of the grant through which the license was received. Valid
    # values:
    #
    # - `BuyerGrant` - Grants you the entitlement to use the license.
    # - `DelegateGrant` - Gives you read-only visibility into the licenses
    #   and grants distributed to buyers, with no entitlement to use them.
    member grant_type : (AWS::LicenseManager::GrantType | ::String), "GrantType", converter: AWS::LicenseManager::Converters::GrantType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ReceivedStatus, ReceivedStatus,
    {PendingWorkflow, "PENDING_WORKFLOW", ""},
    {PendingAccept, "PENDING_ACCEPT", ""},
    {Rejected, "REJECTED", ""},
    {Active, "ACTIVE", ""},
    {FailedWorkflow, "FAILED_WORKFLOW", ""},
    {Deleted, "DELETED", ""},
    {Disabled, "DISABLED", ""},
    {WorkflowCompleted, "WORKFLOW_COMPLETED", ""},
  )

  struct RedirectExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member location : ::String, "Location"

    member message : ::String, "Message"

    define_shape_methods
  end

  # This is not the correct Region for the resource. Try again.
  class RedirectException < ServiceError
    json_error RedirectExceptionPayload, message: message, message_key: "Message"
  end

  # Status information for a specific region.
  class RegionStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status value for the region.
    member status : ::String, "Status"

    define_shape_methods
  end

  class RejectGrantRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the grant.
    member grant_arn : ::String, "GrantArn", required: true

    define_shape_methods
  end

  class RejectGrantResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Grant ARN.
    member grant_arn : ::String, "GrantArn"

    # Grant status.
    member status : (AWS::LicenseManager::GrantStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::GrantStatus

    # Grant version.
    member version : ::String, "Version"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::RenewType, RenewType,
    {None, "None", ""},
    {Weekly, "Weekly", ""},
    {Monthly, "Monthly", ""},
  )

  # Details of the license configuration that this generator reports on.
  class ReportContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the license configuration that this
    # generator reports on.
    member license_configuration_arns : ::Array(::String), "licenseConfigurationArns", default: ::Array(::String).new

    # Amazon Resource Names (ARNs) of the license asset groups to include in
    # the report.
    member license_asset_group_arns : ::Array(::String), "licenseAssetGroupArns"

    # Start date for the report data collection period.
    member report_start_date : ::Time, "reportStartDate", converter: AWS::JSON::EpochSecondsConverter

    # End date for the report data collection period.
    member report_end_date : ::Time, "reportEndDate", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  # Details about how frequently reports are generated.
  class ReportFrequency
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Number of times within the frequency period that a report is
    # generated. The only supported value is `1`.
    member value : ::Int32, "value"

    # Time period between each report. The period can be daily, weekly, or
    # monthly.
    member period : (AWS::LicenseManager::ReportFrequencyType | ::String), "period", converter: AWS::LicenseManager::Converters::ReportFrequencyType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ReportFrequencyType, ReportFrequencyType,
    {Day, "DAY", ""},
    {Week, "WEEK", ""},
    {Month, "MONTH", ""},
    {OneTime, "ONE_TIME", ""},
  )

  # Describe the details of a report generator.
  class ReportGenerator
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the report generator.
    member report_generator_name : ::String, "ReportGeneratorName"

    # Type of reports that are generated.
    member report_type : ::Array((AWS::LicenseManager::ReportType | ::String)), "ReportType", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::ReportType)

    # License configuration type for this generator.
    member report_context : AWS::LicenseManager::ReportContext, "ReportContext"

    # Details about how frequently reports are generated.
    member report_frequency : AWS::LicenseManager::ReportFrequency, "ReportFrequency"

    # Amazon Resource Name (ARN) of the report generator.
    member license_manager_report_generator_arn : ::String, "LicenseManagerReportGeneratorArn"

    # Status of the last report generation attempt.
    member last_run_status : ::String, "LastRunStatus"

    # Failure message for the last report generation attempt.
    member last_run_failure_reason : ::String, "LastRunFailureReason"

    # Time the last report was generated at.
    member last_report_generation_time : ::String, "LastReportGenerationTime"

    # The Amazon Web Services account ID used to create the report
    # generator.
    member report_creator_account : ::String, "ReportCreatorAccount"

    # Description of the report generator.
    member description : ::String, "Description"

    # Details of the S3 bucket that report generator reports are published
    # to.
    member s3_location : AWS::LicenseManager::S3Location, "S3Location"

    # Time the report was created.
    member create_time : ::String, "CreateTime"

    # Tags associated with the report generator.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ReportType, ReportType,
    {LicenseConfigurationSummaryReport, "LicenseConfigurationSummaryReport", ""},
    {LicenseConfigurationUsageReport, "LicenseConfigurationUsageReport", ""},
    {LicenseAssetGroupUsageReport, "LicenseAssetGroupUsageReport", ""},
  )

  # Details about a resource.
  class ResourceInventory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # ID of the resource.
    member resource_id : ::String, "ResourceId"

    # Type of resource.
    member resource_type : (AWS::LicenseManager::ResourceType | ::String), "ResourceType", converter: AWS::LicenseManager::Converters::ResourceType

    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn"

    # Platform of the resource.
    member platform : ::String, "Platform"

    # Platform version of the resource in the inventory.
    member platform_version : ::String, "PlatformVersion"

    # ID of the account that owns the resource.
    member resource_owning_account_id : ::String, "ResourceOwningAccountId"

    # List of Marketplace product codes associated with the resource.
    member marketplace_product_codes : ::Array(::String), "MarketplaceProductCodes"

    # Usage operation value that corresponds to the license type for billing
    # purposes.
    member usage_operation : ::String, "UsageOperation"

    # Amazon Machine Image (AMI) ID associated with the resource.
    member ami_id : ::String, "AmiId"

    # Dedicated Host ID where the resource is running.
    member host_id : ::String, "HostId"

    # Region where the resource is located.
    member region : ::String, "Region"

    # EC2 instance type of the resource.
    member instance_type : ::String, "InstanceType"

    define_shape_methods
  end

  struct ResourceLimitExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # Your resource limits have been exceeded.
  class ResourceLimitExceededException < ServiceError
    json_error ResourceLimitExceededExceptionPayload, message: message, message_key: "Message"
  end

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The resource cannot be found.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::ResourceType, ResourceType,
    {Ec2Instance, "EC2_INSTANCE", ""},
    {Ec2Host, "EC2_HOST", ""},
    {Ec2Ami, "EC2_AMI", ""},
    {Rds, "RDS", ""},
    {SystemsManagerManagedInstance, "SYSTEMS_MANAGER_MANAGED_INSTANCE", ""},
  )

  # Rule statement.
  class RuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License configuration rule statement.
    member license_configuration_rule_statement : AWS::LicenseManager::LicenseConfigurationRuleStatement, "LicenseConfigurationRuleStatement"

    # License rule statement.
    member license_rule_statement : AWS::LicenseManager::LicenseRuleStatement, "LicenseRuleStatement"

    # Instance rule statement.
    member instance_rule_statement : AWS::LicenseManager::InstanceRuleStatement, "InstanceRuleStatement"

    define_shape_methods
  end

  # Details of the S3 bucket that report generator reports are published to.
  class S3Location
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Name of the S3 bucket reports are published to.
    member bucket : ::String, "bucket"

    # Prefix of the S3 bucket reports are published to.
    member key_prefix : ::String, "keyPrefix"

    define_shape_methods
  end

  # Rule statement that uses a script to evaluate license asset conditions.
  class ScriptRuleStatement
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Key name to match against in the script rule evaluation.
    member key_to_match : ::String, "KeyToMatch", required: true

    # **Required.**
    # Script code used to evaluate the rule condition.
    member script : ::String, "Script", required: true

    define_shape_methods
  end

  struct ServerInternalExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The server experienced an internal error. Try again.
  class ServerInternalException < ServiceError
    json_error ServerInternalExceptionPayload, message: message, message_key: "Message"
  end

  # Overall service status information for License Manager.
  class ServiceStatus
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Status of cross-account discovery service.
    member cross_account_discovery : AWS::LicenseManager::CrossAccountDiscoveryServiceStatus, "CrossAccountDiscovery"

    # Status of cross-region discovery service.
    member cross_region_discovery : AWS::LicenseManager::CrossRegionDiscoveryStatus, "CrossRegionDiscovery"

    define_shape_methods
  end

  # Details about the tags for a resource. For more information about
  # tagging support in License Manager, see the
  # [TagResource](https://docs.aws.amazon.com/license-manager/latest/APIReference/API_TagResource.html)
  # operation.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The tag key.
    member key : ::String, "Key"

    # The tag value.
    member value : ::String, "Value"

    define_shape_methods
  end

  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource. The following examples
    # provide an example ARN for each supported resource in License Manager:
    #
    # - Licenses -
    #   `arn:aws:license-manager::111122223333:license:l-EXAMPLE2da7646d6861033667f20e895`
    # - Grants -
    #   `arn:aws:license-manager::111122223333:grant:g-EXAMPLE7b19f4a0ab73679b0beb52707`
    # - License configurations -
    #   `arn:aws:license-manager:us-east-1:111122223333:license-configuration:lic-EXAMPLE6a788d4c8acd4264ff0ecf2ed2d`
    # - Report generators -
    #   `arn:aws:license-manager:us-east-1:111122223333:report-generator:r-EXAMPLE825b4a4f8fe5a3e0c88824e5fc6`
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # One or more tags.
    member tags : ::Array(AWS::LicenseManager::Tag), "Tags", required: true

    define_shape_methods
  end

  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Describes a token.
  class TokenData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Token ID.
    member token_id : ::String, "TokenId"

    # Type of token generated. The supported value is `REFRESH_TOKEN`.
    member token_type : ::String, "TokenType"

    # Amazon Resource Name (ARN) of the license.
    member license_arn : ::String, "LicenseArn"

    # Token expiration time, in ISO8601-UTC format.
    member expiration_time : ::String, "ExpirationTime"

    # Data specified by the caller.
    member token_properties : ::Array(::String), "TokenProperties"

    # Amazon Resource Names (ARN) of the roles included in the token.
    member role_arns : ::Array(::String), "RoleArns"

    # Token status. The possible values are `AVAILABLE` and `DELETED`.
    member status : ::String, "Status"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::LicenseManager::TokenType, TokenType,
    {RefreshToken, "REFRESH_TOKEN", ""},
  )

  struct UnsupportedDigitalSignatureMethodExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The digital signature method is unsupported. Try your request again.
  class UnsupportedDigitalSignatureMethodException < ServiceError
    json_error UnsupportedDigitalSignatureMethodExceptionPayload, message: message, message_key: "Message"
  end

  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # Keys identifying the tags to remove.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLicenseAssetGroupRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License asset group name.
    member name : ::String, "Name"

    # License asset group description.
    member description : ::String, "Description"

    # License asset group configurations.
    member license_asset_group_configurations : ::Array(AWS::LicenseManager::LicenseAssetGroupConfiguration), "LicenseAssetGroupConfigurations"

    # **Required.**
    # ARNs of associated license asset rulesets.
    member associated_license_asset_ruleset_ar_ns : ::Array(::String), "AssociatedLicenseAssetRulesetARNs", required: true

    # License asset group properties.
    member properties : ::Array(AWS::LicenseManager::LicenseAssetGroupProperty), "Properties"

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    # License asset group status. The possible values are `ACTIVE` |
    # `DISABLED`.
    member status : (AWS::LicenseManager::LicenseAssetGroupStatus | ::String), "Status", converter: AWS::LicenseManager::Converters::LicenseAssetGroupStatus

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class UpdateLicenseAssetGroupResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset group.
    member license_asset_group_arn : ::String, "LicenseAssetGroupArn", required: true

    # **Required.**
    # License asset group status.
    member status : ::String, "Status", required: true

    define_shape_methods
  end

  class UpdateLicenseAssetRulesetRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # License asset ruleset name.
    member name : ::String, "Name"

    # License asset ruleset description.
    member description : ::String, "Description"

    # **Required.**
    # License asset rules.
    member rules : ::Array(AWS::LicenseManager::LicenseAssetRule), "Rules", required: true

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods
  end

  class UpdateLicenseAssetRulesetResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license asset ruleset.
    member license_asset_ruleset_arn : ::String, "LicenseAssetRulesetArn", required: true

    define_shape_methods
  end

  class UpdateLicenseConfigurationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the license configuration.
    member license_configuration_arn : ::String, "LicenseConfigurationArn", required: true

    # New status of the license configuration.
    member license_configuration_status : (AWS::LicenseManager::LicenseConfigurationStatus | ::String), "LicenseConfigurationStatus", converter: AWS::LicenseManager::Converters::LicenseConfigurationStatus

    # New license rule. The only rule that you can add after you create a
    # license configuration is licenseAffinityToHost.
    member license_rules : ::Array(::String), "LicenseRules"

    # New number of licenses managed by the license configuration.
    member license_count : ::Int64, "LicenseCount"

    # New hard limit of the number of available licenses.
    member license_count_hard_limit : ::Bool, "LicenseCountHardLimit"

    # New name of the license configuration.
    member name : ::String, "Name"

    # New description of the license configuration.
    member description : ::String, "Description"

    # New product information.
    member product_information_list : ::Array(AWS::LicenseManager::ProductInformation), "ProductInformationList"

    # When true, disassociates a resource when software is uninstalled.
    member disassociate_when_not_found : ::Bool, "DisassociateWhenNotFound"

    # License configuration expiry time.
    member license_expiry : ::Int64, "LicenseExpiry"

    define_shape_methods
  end

  class UpdateLicenseConfigurationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLicenseManagerReportGeneratorRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the report generator to update.
    member license_manager_report_generator_arn : ::String, "LicenseManagerReportGeneratorArn", required: true

    # **Required.**
    # Name of the report generator.
    member report_generator_name : ::String, "ReportGeneratorName", required: true

    # **Required.**
    # Type of reports to generate. The following report types are supported:
    #
    # - License configuration report - Reports the number and details of
    #   consumed licenses for a license configuration.
    # - Resource report - Reports the tracked licenses and resource
    #   consumption for a license configuration.
    member type_ : ::Array((AWS::LicenseManager::ReportType | ::String)), "Type", converter: ::JSON::ArrayConverter(AWS::LicenseManager::Converters::ReportType), required: true

    # **Required.**
    # The report context.
    member report_context : AWS::LicenseManager::ReportContext, "ReportContext", required: true

    # **Required.**
    # Frequency by which reports are generated.
    member report_frequency : AWS::LicenseManager::ReportFrequency, "ReportFrequency", required: true

    # **Required.**
    # Unique, case-sensitive identifier that you provide to ensure the
    # idempotency of the request.
    member client_token : ::String, "ClientToken", required: true

    # Description of the report generator.
    member description : ::String, "Description"

    define_shape_methods
  end

  class UpdateLicenseManagerReportGeneratorResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateLicenseSpecificationsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Amazon Resource Name (ARN) of the Amazon Web Services resource.
    member resource_arn : ::String, "ResourceArn", required: true

    # ARNs of the license configurations to add.
    member add_license_specifications : ::Array(AWS::LicenseManager::LicenseSpecification), "AddLicenseSpecifications"

    # ARNs of the license configurations to remove.
    member remove_license_specifications : ::Array(AWS::LicenseManager::LicenseSpecification), "RemoveLicenseSpecifications"

    define_shape_methods
  end

  class UpdateLicenseSpecificationsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  class UpdateServiceSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Amazon Resource Name (ARN) of the Amazon S3 bucket where the License
    # Manager information is stored.
    member s3_bucket_arn : ::String, "S3BucketArn"

    # Amazon Resource Name (ARN) of the Amazon SNS topic used for License
    # Manager alerts.
    member sns_topic_arn : ::String, "SnsTopicArn"

    # Enables integration with Organizations for cross-account discovery.
    member organization_configuration : AWS::LicenseManager::OrganizationConfiguration, "OrganizationConfiguration"

    # Activates cross-account discovery.
    member enable_cross_accounts_discovery : ::Bool, "EnableCrossAccountsDiscovery"

    # Cross region discovery enabled source regions.
    member enabled_discovery_source_regions : ::Array(::String), "EnabledDiscoverySourceRegions"

    define_shape_methods
  end

  class UpdateServiceSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    member message : ::String, "Message"

    define_shape_methods
  end

  # The provided input is not valid. Try your request again.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end
end
