require "../core/clients/cbor"
require "../core/errors"
require "./service_error"

module AWS::ServiceCatalog
  class Client
    include CborClient

    def initialize(config = Config.default)
      super("AWS242ServiceCatalogService", "servicecatalog", config, sdk_id: "Service Catalog")
    end

    # Accepts an offer to share the specified portfolio.
    cbor_operation accept_portfolio_share, "AcceptPortfolioShare", ::AWS::ServiceCatalog::AcceptPortfolioShareRequest, ::AWS::ServiceCatalog::AcceptPortfolioShareResponse,
      errors: [InvalidParametersException, LimitExceededException, ResourceNotFoundException]

    # Associates the specified budget with the specified resource.
    cbor_operation associate_budget_with_resource, "AssociateBudgetWithResource", ::AWS::ServiceCatalog::AssociateBudgetWithResourceRequest, ::AWS::ServiceCatalog::AssociateBudgetWithResourceResponse,
      errors: [DuplicateResourceException, InvalidParametersException, LimitExceededException, ResourceNotFoundException]

    # Associates the specified principal ARN with the specified portfolio.
    #
    # If you share the portfolio with principal name sharing enabled, the
    # `PrincipalARN` association is included in the share.
    #
    # The `PortfolioID`, `PrincipalARN`, and `PrincipalType` parameters are
    # required.
    #
    # You can associate a maximum of 10 Principals with a portfolio using
    # `PrincipalType` as `IAM_PATTERN`.
    #
    # **Note:**
    #
    # When you associate a principal with portfolio, a potential privilege
    # escalation path may occur when that portfolio is then shared with
    # other accounts. For a user in a recipient account who is *not* an
    # Service Catalog Admin, but still has the ability to create Principals
    # (Users/Groups/Roles), that user could create a role that matches a
    # principal name association for the portfolio. Although this user may
    # not know which principal names are associated through Service Catalog,
    # they may be able to guess the user. If this potential escalation path
    # is a concern, then Service Catalog recommends using `PrincipalType` as
    # `IAM`. With this configuration, the `PrincipalARN` must already exist
    # in the recipient account before it can be associated.
    cbor_operation associate_principal_with_portfolio, "AssociatePrincipalWithPortfolio", ::AWS::ServiceCatalog::AssociatePrincipalWithPortfolioRequest, ::AWS::ServiceCatalog::AssociatePrincipalWithPortfolioResponse,
      errors: [InvalidParametersException, LimitExceededException, ResourceNotFoundException]

    # Associates the specified product with the specified portfolio.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation associate_product_with_portfolio, "AssociateProductWithPortfolio", ::AWS::ServiceCatalog::AssociateProductWithPortfolioRequest, ::AWS::ServiceCatalog::AssociateProductWithPortfolioResponse,
      errors: [InvalidParametersException, LimitExceededException, ResourceNotFoundException]

    # Associates a self-service action with a provisioning artifact.
    cbor_operation associate_service_action_with_provisioning_artifact, "AssociateServiceActionWithProvisioningArtifact", ::AWS::ServiceCatalog::AssociateServiceActionWithProvisioningArtifactRequest, ::AWS::ServiceCatalog::AssociateServiceActionWithProvisioningArtifactResponse,
      errors: [DuplicateResourceException, InvalidParametersException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Associate the specified TagOption with the specified portfolio or
    # product.
    cbor_operation associate_tag_option_with_resource, "AssociateTagOptionWithResource", ::AWS::ServiceCatalog::AssociateTagOptionWithResourceRequest, ::AWS::ServiceCatalog::AssociateTagOptionWithResourceResponse,
      errors: [DuplicateResourceException, InvalidParametersException, InvalidStateException, LimitExceededException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Associates multiple self-service actions with provisioning artifacts.
    cbor_operation batch_associate_service_action_with_provisioning_artifact, "BatchAssociateServiceActionWithProvisioningArtifact", ::AWS::ServiceCatalog::BatchAssociateServiceActionWithProvisioningArtifactRequest, ::AWS::ServiceCatalog::BatchAssociateServiceActionWithProvisioningArtifactResponse,
      errors: [InvalidParametersException]

    # Disassociates a batch of self-service actions from the specified
    # provisioning artifact.
    cbor_operation batch_disassociate_service_action_from_provisioning_artifact, "BatchDisassociateServiceActionFromProvisioningArtifact", ::AWS::ServiceCatalog::BatchDisassociateServiceActionFromProvisioningArtifactRequest, ::AWS::ServiceCatalog::BatchDisassociateServiceActionFromProvisioningArtifactResponse,
      errors: [InvalidParametersException]

    # Copies the specified source product to the specified target product or
    # a new product.
    #
    # You can copy a product to the same account or another account. You can
    # copy a product to the same Region or another Region. If you copy a
    # product to another account, you must first share the product in a
    # portfolio using CreatePortfolioShare.
    #
    # This operation is performed asynchronously. To track the progress of
    # the operation, use DescribeCopyProductStatus.
    cbor_operation copy_product, "CopyProduct", ::AWS::ServiceCatalog::CopyProductRequest, ::AWS::ServiceCatalog::CopyProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Creates a constraint.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation create_constraint, "CreateConstraint", ::AWS::ServiceCatalog::CreateConstraintRequest, ::AWS::ServiceCatalog::CreateConstraintResponse,
      errors: [DuplicateResourceException, InvalidParametersException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Creates a portfolio.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation create_portfolio, "CreatePortfolio", ::AWS::ServiceCatalog::CreatePortfolioRequest, ::AWS::ServiceCatalog::CreatePortfolioResponse,
      errors: [InvalidParametersException, LimitExceededException, TagOptionNotMigratedException],
      idempotency_token: true

    # Shares the specified portfolio with the specified account or
    # organization node. Shares to an organization node can only be created
    # by the management account of an organization or by a delegated
    # administrator. You can share portfolios to an organization, an
    # organizational unit, or a specific account.
    #
    # Note that if a delegated admin is de-registered, they can no longer
    # create portfolio shares.
    #
    # `AWSOrganizationsAccess` must be enabled in order to create a
    # portfolio share to an organization node.
    #
    # You can't share a shared resource, including portfolios that contain a
    # shared product.
    #
    # If the portfolio share with the specified account or organization node
    # already exists, this action will have no effect and will not return an
    # error. To update an existing share, you must use the
    # `UpdatePortfolioShare` API instead.
    #
    # **Note:**
    #
    # When you associate a principal with portfolio, a potential privilege
    # escalation path may occur when that portfolio is then shared with
    # other accounts. For a user in a recipient account who is *not* an
    # Service Catalog Admin, but still has the ability to create Principals
    # (Users/Groups/Roles), that user could create a role that matches a
    # principal name association for the portfolio. Although this user may
    # not know which principal names are associated through Service Catalog,
    # they may be able to guess the user. If this potential escalation path
    # is a concern, then Service Catalog recommends using `PrincipalType` as
    # `IAM`. With this configuration, the `PrincipalARN` must already exist
    # in the recipient account before it can be associated.
    cbor_operation create_portfolio_share, "CreatePortfolioShare", ::AWS::ServiceCatalog::CreatePortfolioShareRequest, ::AWS::ServiceCatalog::CreatePortfolioShareResponse,
      errors: [InvalidParametersException, InvalidStateException, LimitExceededException, OperationNotSupportedException, ResourceNotFoundException]

    # Creates a product.
    #
    # A delegated admin is authorized to invoke this command.
    #
    # The user or role that performs this operation must have the
    # `cloudformation:GetTemplate` IAM policy permission. This policy
    # permission is required when using the `ImportFromPhysicalId` template
    # source in the information data section.
    cbor_operation create_product, "CreateProduct", ::AWS::ServiceCatalog::CreateProductRequest, ::AWS::ServiceCatalog::CreateProductResponse,
      errors: [InvalidParametersException, LimitExceededException, TagOptionNotMigratedException],
      idempotency_token: true

    # Creates a plan.
    #
    # A plan includes the list of resources to be created (when provisioning
    # a new product) or modified (when updating a provisioned product) when
    # the plan is executed.
    #
    # You can create one plan for each provisioned product. To create a plan
    # for an existing provisioned product, the product status must be
    # AVAILABLE or TAINTED.
    #
    # To view the resource changes in the change set, use
    # DescribeProvisionedProductPlan. To create or modify the provisioned
    # product, use ExecuteProvisionedProductPlan.
    cbor_operation create_provisioned_product_plan, "CreateProvisionedProductPlan", ::AWS::ServiceCatalog::CreateProvisionedProductPlanRequest, ::AWS::ServiceCatalog::CreateProvisionedProductPlanResponse,
      errors: [InvalidParametersException, InvalidStateException, ResourceNotFoundException],
      idempotency_token: true

    # Creates a provisioning artifact (also known as a version) for the
    # specified product.
    #
    # You cannot create a provisioning artifact for a product that was
    # shared with you.
    #
    # The user or role that performs this operation must have the
    # `cloudformation:GetTemplate` IAM policy permission. This policy
    # permission is required when using the `ImportFromPhysicalId` template
    # source in the information data section.
    cbor_operation create_provisioning_artifact, "CreateProvisioningArtifact", ::AWS::ServiceCatalog::CreateProvisioningArtifactRequest, ::AWS::ServiceCatalog::CreateProvisioningArtifactResponse,
      errors: [InvalidParametersException, LimitExceededException, ResourceNotFoundException],
      idempotency_token: true

    # Creates a self-service action.
    cbor_operation create_service_action, "CreateServiceAction", ::AWS::ServiceCatalog::CreateServiceActionRequest, ::AWS::ServiceCatalog::CreateServiceActionResponse,
      errors: [InvalidParametersException, LimitExceededException],
      idempotency_token: true

    # Creates a TagOption.
    cbor_operation create_tag_option, "CreateTagOption", ::AWS::ServiceCatalog::CreateTagOptionRequest, ::AWS::ServiceCatalog::CreateTagOptionResponse,
      errors: [DuplicateResourceException, LimitExceededException, TagOptionNotMigratedException]

    # Deletes the specified constraint.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation delete_constraint, "DeleteConstraint", ::AWS::ServiceCatalog::DeleteConstraintRequest, ::AWS::ServiceCatalog::DeleteConstraintResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Deletes the specified portfolio.
    #
    # You cannot delete a portfolio if it was shared with you or if it has
    # associated products, users, constraints, or shared accounts.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation delete_portfolio, "DeletePortfolio", ::AWS::ServiceCatalog::DeletePortfolioRequest, ::AWS::ServiceCatalog::DeletePortfolioResponse,
      errors: [InvalidParametersException, ResourceInUseException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Stops sharing the specified portfolio with the specified account or
    # organization node. Shares to an organization node can only be deleted
    # by the management account of an organization or by a delegated
    # administrator.
    #
    # Note that if a delegated admin is de-registered, portfolio shares
    # created from that account are removed.
    cbor_operation delete_portfolio_share, "DeletePortfolioShare", ::AWS::ServiceCatalog::DeletePortfolioShareRequest, ::AWS::ServiceCatalog::DeletePortfolioShareResponse,
      errors: [InvalidParametersException, InvalidStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Deletes the specified product.
    #
    # You cannot delete a product if it was shared with you or is associated
    # with a portfolio.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation delete_product, "DeleteProduct", ::AWS::ServiceCatalog::DeleteProductRequest, ::AWS::ServiceCatalog::DeleteProductResponse,
      errors: [InvalidParametersException, ResourceInUseException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Deletes the specified plan.
    cbor_operation delete_provisioned_product_plan, "DeleteProvisionedProductPlan", ::AWS::ServiceCatalog::DeleteProvisionedProductPlanRequest, ::AWS::ServiceCatalog::DeleteProvisionedProductPlanResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Deletes the specified provisioning artifact (also known as a version)
    # for the specified product.
    #
    # You cannot delete a provisioning artifact associated with a product
    # that was shared with you. You cannot delete the last provisioning
    # artifact for a product, because a product must have at least one
    # provisioning artifact.
    cbor_operation delete_provisioning_artifact, "DeleteProvisioningArtifact", ::AWS::ServiceCatalog::DeleteProvisioningArtifactRequest, ::AWS::ServiceCatalog::DeleteProvisioningArtifactResponse,
      errors: [InvalidParametersException, ResourceInUseException, ResourceNotFoundException]

    # Deletes a self-service action.
    cbor_operation delete_service_action, "DeleteServiceAction", ::AWS::ServiceCatalog::DeleteServiceActionRequest, ::AWS::ServiceCatalog::DeleteServiceActionResponse,
      errors: [InvalidParametersException, ResourceInUseException, ResourceNotFoundException],
      idempotency_token: true

    # Deletes the specified TagOption.
    #
    # You cannot delete a TagOption if it is associated with a product or
    # portfolio.
    cbor_operation delete_tag_option, "DeleteTagOption", ::AWS::ServiceCatalog::DeleteTagOptionRequest, ::AWS::ServiceCatalog::DeleteTagOptionResponse,
      errors: [ResourceInUseException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Gets information about the specified constraint.
    cbor_operation describe_constraint, "DescribeConstraint", ::AWS::ServiceCatalog::DescribeConstraintRequest, ::AWS::ServiceCatalog::DescribeConstraintResponse,
      errors: [ResourceNotFoundException]

    # Gets the status of the specified copy product operation.
    cbor_operation describe_copy_product_status, "DescribeCopyProductStatus", ::AWS::ServiceCatalog::DescribeCopyProductStatusRequest, ::AWS::ServiceCatalog::DescribeCopyProductStatusResponse,
      errors: [ResourceNotFoundException]

    # Gets information about the specified portfolio.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation describe_portfolio, "DescribePortfolio", ::AWS::ServiceCatalog::DescribePortfolioRequest, ::AWS::ServiceCatalog::DescribePortfolioResponse,
      errors: [ResourceNotFoundException]

    # Returns a summary of each of the portfolio shares that were created
    # for the specified portfolio.
    #
    # You can use this API to determine which accounts or organizational
    # nodes this portfolio have been shared, whether the recipient entity
    # has imported the share, and whether TagOptions are included with the
    # share.
    #
    # The `PortfolioId` and `Type` parameters are both required.
    cbor_operation describe_portfolio_shares, "DescribePortfolioShares", ::AWS::ServiceCatalog::DescribePortfolioSharesRequest, ::AWS::ServiceCatalog::DescribePortfolioSharesResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets the status of the specified portfolio share operation. This API
    # can only be called by the management account in the organization or by
    # a delegated admin.
    cbor_operation describe_portfolio_share_status, "DescribePortfolioShareStatus", ::AWS::ServiceCatalog::DescribePortfolioShareStatusRequest, ::AWS::ServiceCatalog::DescribePortfolioShareStatusResponse,
      errors: [InvalidParametersException, OperationNotSupportedException, ResourceNotFoundException]

    # Gets information about the specified product.
    #
    # **Note:**
    #
    # Running this operation with administrator access results in a failure.
    # DescribeProductAsAdmin should be used instead.
    cbor_operation describe_product, "DescribeProduct", ::AWS::ServiceCatalog::DescribeProductRequest, ::AWS::ServiceCatalog::DescribeProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified product. This operation is run
    # with administrator access.
    cbor_operation describe_product_as_admin, "DescribeProductAsAdmin", ::AWS::ServiceCatalog::DescribeProductAsAdminRequest, ::AWS::ServiceCatalog::DescribeProductAsAdminResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified product.
    cbor_operation describe_product_view, "DescribeProductView", ::AWS::ServiceCatalog::DescribeProductViewRequest, ::AWS::ServiceCatalog::DescribeProductViewResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified provisioned product.
    cbor_operation describe_provisioned_product, "DescribeProvisionedProduct", ::AWS::ServiceCatalog::DescribeProvisionedProductRequest, ::AWS::ServiceCatalog::DescribeProvisionedProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the resource changes for the specified plan.
    cbor_operation describe_provisioned_product_plan, "DescribeProvisionedProductPlan", ::AWS::ServiceCatalog::DescribeProvisionedProductPlanRequest, ::AWS::ServiceCatalog::DescribeProvisionedProductPlanResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified provisioning artifact (also known
    # as a version) for the specified product.
    cbor_operation describe_provisioning_artifact, "DescribeProvisioningArtifact", ::AWS::ServiceCatalog::DescribeProvisioningArtifactRequest, ::AWS::ServiceCatalog::DescribeProvisioningArtifactResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the configuration required to provision the
    # specified product using the specified provisioning artifact.
    #
    # If the output contains a TagOption key with an empty list of values,
    # there is a TagOption conflict for that key. The end user cannot take
    # action to fix the conflict, and launch is not blocked. In subsequent
    # calls to ProvisionProduct, do not include conflicted TagOption keys as
    # tags, or this causes the error "Parameter validation failed: Missing
    # required parameter in Tags[*N*]:*Value*". Tag the provisioned product
    # with the value `sc-tagoption-conflict-portfolioId-productId`.
    cbor_operation describe_provisioning_parameters, "DescribeProvisioningParameters", ::AWS::ServiceCatalog::DescribeProvisioningParametersRequest, ::AWS::ServiceCatalog::DescribeProvisioningParametersResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified request operation.
    #
    # Use this operation after calling a request operation (for example,
    # ProvisionProduct, TerminateProvisionedProduct, or
    # UpdateProvisionedProduct).
    #
    # **Note:**
    #
    # If a provisioned product was transferred to a new owner using
    # UpdateProvisionedProductProperties, the new owner will be able to
    # describe all past records for that product. The previous owner will no
    # longer be able to describe the records, but will be able to use
    # ListRecordHistory to see the product's history from when he was the
    # owner.
    cbor_operation describe_record, "DescribeRecord", ::AWS::ServiceCatalog::DescribeRecordRequest, ::AWS::ServiceCatalog::DescribeRecordResponse,
      errors: [ResourceNotFoundException]

    # Describes a self-service action.
    cbor_operation describe_service_action, "DescribeServiceAction", ::AWS::ServiceCatalog::DescribeServiceActionRequest, ::AWS::ServiceCatalog::DescribeServiceActionResponse,
      errors: [ResourceNotFoundException]

    # Finds the default parameters for a specific self-service action on a
    # specific provisioned product and returns a map of the results to the
    # user.
    cbor_operation describe_service_action_execution_parameters, "DescribeServiceActionExecutionParameters", ::AWS::ServiceCatalog::DescribeServiceActionExecutionParametersRequest, ::AWS::ServiceCatalog::DescribeServiceActionExecutionParametersResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the specified TagOption.
    cbor_operation describe_tag_option, "DescribeTagOption", ::AWS::ServiceCatalog::DescribeTagOptionRequest, ::AWS::ServiceCatalog::DescribeTagOptionResponse,
      errors: [ResourceNotFoundException, TagOptionNotMigratedException]

    # Disable portfolio sharing through the Organizations service. This
    # command will not delete your current shares, but prevents you from
    # creating new shares throughout your organization. Current shares are
    # not kept in sync with your organization structure if the structure
    # changes after calling this API. Only the management account in the
    # organization can call this API.
    #
    # You cannot call this API if there are active delegated administrators
    # in the organization.
    #
    # Note that a delegated administrator is not authorized to invoke
    # `DisableAWSOrganizationsAccess`.
    #
    # **Important:**
    #
    # If you share an Service Catalog portfolio in an organization within
    # Organizations, and then disable Organizations access for Service
    # Catalog, the portfolio access permissions will not sync with the
    # latest changes to the organization structure. Specifically, accounts
    # that you removed from the organization after disabling Service Catalog
    # access will retain access to the previously shared portfolio.
    cbor_operation disable_aws_organizations_access, "DisableAWSOrganizationsAccess", ::AWS::ServiceCatalog::DisableAWSOrganizationsAccessRequest, ::AWS::ServiceCatalog::DisableAWSOrganizationsAccessResponse,
      errors: [InvalidStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Disassociates the specified budget from the specified resource.
    cbor_operation disassociate_budget_from_resource, "DisassociateBudgetFromResource", ::AWS::ServiceCatalog::DisassociateBudgetFromResourceRequest, ::AWS::ServiceCatalog::DisassociateBudgetFromResourceResponse,
      errors: [ResourceNotFoundException]

    # Disassociates a previously associated principal ARN from a specified
    # portfolio.
    #
    # The `PrincipalType` and `PrincipalARN` must match the
    # `AssociatePrincipalWithPortfolio` call request details. For example,
    # to disassociate an association created with a `PrincipalARN` of
    # `PrincipalType` IAM you must use the `PrincipalType` IAM when calling
    # `DisassociatePrincipalFromPortfolio`.
    #
    # For portfolios that have been shared with principal name sharing
    # enabled: after disassociating a principal, share recipient accounts
    # will no longer be able to provision products in this portfolio using a
    # role matching the name of the associated principal.
    #
    # For more information, review
    # [associate-principal-with-portfolio](https://docs.aws.amazon.com/cli/latest/reference/servicecatalog/associate-principal-with-portfolio.html#options)
    # in the Amazon Web Services CLI Command Reference.
    #
    # **Note:**
    #
    # If you disassociate a principal from a portfolio, with PrincipalType
    # as `IAM`, the same principal will still have access to the portfolio
    # if it matches one of the associated principals of type `IAM_PATTERN`.
    # To fully remove access for a principal, verify all the associated
    # Principals of type `IAM_PATTERN`, and then ensure you disassociate any
    # `IAM_PATTERN` principals that match the principal whose access you are
    # removing.
    cbor_operation disassociate_principal_from_portfolio, "DisassociatePrincipalFromPortfolio", ::AWS::ServiceCatalog::DisassociatePrincipalFromPortfolioRequest, ::AWS::ServiceCatalog::DisassociatePrincipalFromPortfolioResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Disassociates the specified product from the specified portfolio.
    #
    # A delegated admin is authorized to invoke this command.
    cbor_operation disassociate_product_from_portfolio, "DisassociateProductFromPortfolio", ::AWS::ServiceCatalog::DisassociateProductFromPortfolioRequest, ::AWS::ServiceCatalog::DisassociateProductFromPortfolioResponse,
      errors: [InvalidParametersException, ResourceInUseException, ResourceNotFoundException]

    # Disassociates the specified self-service action association from the
    # specified provisioning artifact.
    cbor_operation disassociate_service_action_from_provisioning_artifact, "DisassociateServiceActionFromProvisioningArtifact", ::AWS::ServiceCatalog::DisassociateServiceActionFromProvisioningArtifactRequest, ::AWS::ServiceCatalog::DisassociateServiceActionFromProvisioningArtifactResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Disassociates the specified TagOption from the specified resource.
    cbor_operation disassociate_tag_option_from_resource, "DisassociateTagOptionFromResource", ::AWS::ServiceCatalog::DisassociateTagOptionFromResourceRequest, ::AWS::ServiceCatalog::DisassociateTagOptionFromResourceResponse,
      errors: [ResourceNotFoundException, TagOptionNotMigratedException]

    # Enable portfolio sharing feature through Organizations. This API will
    # allow Service Catalog to receive updates on your organization in order
    # to sync your shares with the current structure. This API can only be
    # called by the management account in the organization.
    #
    # When you call this API, Service Catalog calls
    # `organizations:EnableAWSServiceAccess` on your behalf so that your
    # shares stay in sync with any changes in your Organizations structure.
    #
    # Note that a delegated administrator is not authorized to invoke
    # `EnableAWSOrganizationsAccess`.
    #
    # **Important:**
    #
    # If you have previously disabled Organizations access for Service
    # Catalog, and then enable access again, the portfolio access
    # permissions might not sync with the latest changes to the organization
    # structure. Specifically, accounts that you removed from the
    # organization after disabling Service Catalog access, and before you
    # enabled access again, can retain access to the previously shared
    # portfolio. As a result, an account that has been removed from the
    # organization might still be able to create or manage Amazon Web
    # Services resources when it is no longer authorized to do so. Amazon
    # Web Services is working to resolve this issue.
    cbor_operation enable_aws_organizations_access, "EnableAWSOrganizationsAccess", ::AWS::ServiceCatalog::EnableAWSOrganizationsAccessRequest, ::AWS::ServiceCatalog::EnableAWSOrganizationsAccessResponse,
      errors: [InvalidStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Provisions or modifies a product based on the resource changes for the
    # specified plan.
    cbor_operation execute_provisioned_product_plan, "ExecuteProvisionedProductPlan", ::AWS::ServiceCatalog::ExecuteProvisionedProductPlanRequest, ::AWS::ServiceCatalog::ExecuteProvisionedProductPlanResponse,
      errors: [InvalidParametersException, InvalidStateException, ResourceNotFoundException],
      idempotency_token: true

    # Executes a self-service action against a provisioned product.
    cbor_operation execute_provisioned_product_service_action, "ExecuteProvisionedProductServiceAction", ::AWS::ServiceCatalog::ExecuteProvisionedProductServiceActionRequest, ::AWS::ServiceCatalog::ExecuteProvisionedProductServiceActionResponse,
      errors: [InvalidParametersException, InvalidStateException, ResourceNotFoundException],
      idempotency_token: true

    # Get the Access Status for Organizations portfolio share feature. This
    # API can only be called by the management account in the organization
    # or by a delegated admin.
    cbor_operation get_aws_organizations_access_status, "GetAWSOrganizationsAccessStatus", ::AWS::ServiceCatalog::GetAWSOrganizationsAccessStatusRequest, ::AWS::ServiceCatalog::GetAWSOrganizationsAccessStatusResponse,
      errors: [OperationNotSupportedException, ResourceNotFoundException]

    # This API takes either a `ProvisonedProductId` or a
    # `ProvisionedProductName`, along with a list of one or more output
    # keys, and responds with the key/value pairs of those outputs.
    cbor_operation get_provisioned_product_outputs, "GetProvisionedProductOutputs", ::AWS::ServiceCatalog::GetProvisionedProductOutputsRequest, ::AWS::ServiceCatalog::GetProvisionedProductOutputsResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Requests the import of a resource as an Service Catalog provisioned
    # product that is associated to an Service Catalog product and
    # provisioning artifact. Once imported, all supported governance actions
    # are supported on the provisioned product.
    #
    # Resource import only supports CloudFormation stack ARNs.
    # CloudFormation StackSets, and non-root nested stacks, are not
    # supported.
    #
    # The CloudFormation stack must have one of the following statuses to be
    # imported: `CREATE_COMPLETE`, `UPDATE_COMPLETE`,
    # `UPDATE_ROLLBACK_COMPLETE`, `IMPORT_COMPLETE`, and
    # `IMPORT_ROLLBACK_COMPLETE`.
    #
    # Import of the resource requires that the CloudFormation stack template
    # matches the associated Service Catalog product provisioning artifact.
    #
    # **Note:**
    #
    # When you import an existing CloudFormation stack into a portfolio,
    # Service Catalog does not apply the product's associated constraints
    # during the import process. Service Catalog applies the constraints
    # after you call `UpdateProvisionedProduct` for the provisioned product.
    #
    # The user or role that performs this operation must have the
    # `cloudformation:GetTemplate` and `cloudformation:DescribeStacks` IAM
    # policy permissions.
    #
    # You can only import one provisioned product at a time. The product's
    # CloudFormation stack must have the `IMPORT_COMPLETE` status before you
    # import another.
    cbor_operation import_as_provisioned_product, "ImportAsProvisionedProduct", ::AWS::ServiceCatalog::ImportAsProvisionedProductRequest, ::AWS::ServiceCatalog::ImportAsProvisionedProductResponse,
      errors: [DuplicateResourceException, InvalidParametersException, InvalidStateException, ResourceNotFoundException],
      idempotency_token: true

    # Lists all imported portfolios for which account-to-account shares were
    # accepted by this account. By specifying the `PortfolioShareType`, you
    # can list portfolios for which organizational shares were accepted by
    # this account.
    cbor_operation list_accepted_portfolio_shares, "ListAcceptedPortfolioShares", ::AWS::ServiceCatalog::ListAcceptedPortfolioSharesRequest, ::AWS::ServiceCatalog::ListAcceptedPortfolioSharesResponse,
      errors: [InvalidParametersException, OperationNotSupportedException]

    # Lists all the budgets associated to the specified resource.
    cbor_operation list_budgets_for_resource, "ListBudgetsForResource", ::AWS::ServiceCatalog::ListBudgetsForResourceRequest, ::AWS::ServiceCatalog::ListBudgetsForResourceResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the constraints for the specified portfolio and product.
    cbor_operation list_constraints_for_portfolio, "ListConstraintsForPortfolio", ::AWS::ServiceCatalog::ListConstraintsForPortfolioRequest, ::AWS::ServiceCatalog::ListConstraintsForPortfolioResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the paths to the specified product. A path describes how the
    # user gets access to a specified product and is necessary when
    # provisioning a product. A path also determines the constraints that
    # are put on a product. A path is dependent on a specific product,
    # porfolio, and principal.
    #
    # **Note:**
    #
    # When provisioning a product that's been added to a portfolio, you must
    # grant your user, group, or role access to the portfolio. For more
    # information, see [Granting users
    # access](https://docs.aws.amazon.com/servicecatalog/latest/adminguide/catalogs_portfolios_users.html)
    # in the *Service Catalog User Guide*.
    cbor_operation list_launch_paths, "ListLaunchPaths", ::AWS::ServiceCatalog::ListLaunchPathsRequest, ::AWS::ServiceCatalog::ListLaunchPathsResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the organization nodes that have access to the specified
    # portfolio. This API can only be called by the management account in
    # the organization or by a delegated admin.
    #
    # If a delegated admin is de-registered, they can no longer perform this
    # operation.
    cbor_operation list_organization_portfolio_access, "ListOrganizationPortfolioAccess", ::AWS::ServiceCatalog::ListOrganizationPortfolioAccessRequest, ::AWS::ServiceCatalog::ListOrganizationPortfolioAccessResponse,
      errors: [InvalidParametersException, OperationNotSupportedException, ResourceNotFoundException]

    # Lists the account IDs that have access to the specified portfolio.
    #
    # A delegated admin can list the accounts that have access to the shared
    # portfolio. Note that if a delegated admin is de-registered, they can
    # no longer perform this operation.
    cbor_operation list_portfolio_access, "ListPortfolioAccess", ::AWS::ServiceCatalog::ListPortfolioAccessRequest, ::AWS::ServiceCatalog::ListPortfolioAccessResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists all portfolios in the catalog.
    cbor_operation list_portfolios, "ListPortfolios", ::AWS::ServiceCatalog::ListPortfoliosRequest, ::AWS::ServiceCatalog::ListPortfoliosResponse,
      errors: [InvalidParametersException]

    # Lists all portfolios that the specified product is associated with.
    cbor_operation list_portfolios_for_product, "ListPortfoliosForProduct", ::AWS::ServiceCatalog::ListPortfoliosForProductRequest, ::AWS::ServiceCatalog::ListPortfoliosForProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists all `PrincipalARN`s and corresponding `PrincipalType`s
    # associated with the specified portfolio.
    cbor_operation list_principals_for_portfolio, "ListPrincipalsForPortfolio", ::AWS::ServiceCatalog::ListPrincipalsForPortfolioRequest, ::AWS::ServiceCatalog::ListPrincipalsForPortfolioResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the plans for the specified provisioned product or all plans to
    # which the user has access.
    cbor_operation list_provisioned_product_plans, "ListProvisionedProductPlans", ::AWS::ServiceCatalog::ListProvisionedProductPlansRequest, ::AWS::ServiceCatalog::ListProvisionedProductPlansResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists all provisioning artifacts (also known as versions) for the
    # specified product.
    cbor_operation list_provisioning_artifacts, "ListProvisioningArtifacts", ::AWS::ServiceCatalog::ListProvisioningArtifactsRequest, ::AWS::ServiceCatalog::ListProvisioningArtifactsResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists all provisioning artifacts (also known as versions) for the
    # specified self-service action.
    cbor_operation list_provisioning_artifacts_for_service_action, "ListProvisioningArtifactsForServiceAction", ::AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionRequest, ::AWS::ServiceCatalog::ListProvisioningArtifactsForServiceActionResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the specified requests or all performed requests.
    cbor_operation list_record_history, "ListRecordHistory", ::AWS::ServiceCatalog::ListRecordHistoryRequest, ::AWS::ServiceCatalog::ListRecordHistoryResponse,
      errors: [InvalidParametersException]

    # Lists the resources associated with the specified TagOption.
    cbor_operation list_resources_for_tag_option, "ListResourcesForTagOption", ::AWS::ServiceCatalog::ListResourcesForTagOptionRequest, ::AWS::ServiceCatalog::ListResourcesForTagOptionResponse,
      errors: [InvalidParametersException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Lists all self-service actions.
    cbor_operation list_service_actions, "ListServiceActions", ::AWS::ServiceCatalog::ListServiceActionsRequest, ::AWS::ServiceCatalog::ListServiceActionsResponse,
      errors: [InvalidParametersException]

    # Returns a paginated list of self-service actions associated with the
    # specified Product ID and Provisioning Artifact ID.
    cbor_operation list_service_actions_for_provisioning_artifact, "ListServiceActionsForProvisioningArtifact", ::AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactRequest, ::AWS::ServiceCatalog::ListServiceActionsForProvisioningArtifactResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Returns summary information about stack instances that are associated
    # with the specified `CFN_STACKSET` type provisioned product. You can
    # filter for stack instances that are associated with a specific Amazon
    # Web Services account name or Region.
    cbor_operation list_stack_instances_for_provisioned_product, "ListStackInstancesForProvisionedProduct", ::AWS::ServiceCatalog::ListStackInstancesForProvisionedProductRequest, ::AWS::ServiceCatalog::ListStackInstancesForProvisionedProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Lists the specified TagOptions or all TagOptions.
    cbor_operation list_tag_options, "ListTagOptions", ::AWS::ServiceCatalog::ListTagOptionsRequest, ::AWS::ServiceCatalog::ListTagOptionsResponse,
      errors: [InvalidParametersException, TagOptionNotMigratedException]

    # Notifies the result of the provisioning engine execution.
    cbor_operation notify_provision_product_engine_workflow_result, "NotifyProvisionProductEngineWorkflowResult", ::AWS::ServiceCatalog::NotifyProvisionProductEngineWorkflowResultRequest, ::AWS::ServiceCatalog::NotifyProvisionProductEngineWorkflowResultResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Notifies the result of the terminate engine execution.
    cbor_operation notify_terminate_provisioned_product_engine_workflow_result, "NotifyTerminateProvisionedProductEngineWorkflowResult", ::AWS::ServiceCatalog::NotifyTerminateProvisionedProductEngineWorkflowResultRequest, ::AWS::ServiceCatalog::NotifyTerminateProvisionedProductEngineWorkflowResultResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Notifies the result of the update engine execution.
    cbor_operation notify_update_provisioned_product_engine_workflow_result, "NotifyUpdateProvisionedProductEngineWorkflowResult", ::AWS::ServiceCatalog::NotifyUpdateProvisionedProductEngineWorkflowResultRequest, ::AWS::ServiceCatalog::NotifyUpdateProvisionedProductEngineWorkflowResultResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Provisions the specified product.
    #
    # A provisioned product is a resourced instance of a product. For
    # example, provisioning a product that's based on an CloudFormation
    # template launches an CloudFormation stack and its underlying
    # resources. You can check the status of this request using
    # DescribeRecord.
    #
    # If the request contains a tag key with an empty list of values,
    # there's a tag conflict for that key. Don't include conflicted keys as
    # tags, or this will cause the error "Parameter validation failed:
    # Missing required parameter in Tags[*N*]:*Value*".
    #
    # **Note:**
    #
    # When provisioning a product that's been added to a portfolio, you must
    # grant your user, group, or role access to the portfolio. For more
    # information, see [Granting users
    # access](https://docs.aws.amazon.com/servicecatalog/latest/adminguide/catalogs_portfolios_users.html)
    # in the *Service Catalog User Guide*.
    cbor_operation provision_product, "ProvisionProduct", ::AWS::ServiceCatalog::ProvisionProductRequest, ::AWS::ServiceCatalog::ProvisionProductResponse,
      errors: [DuplicateResourceException, InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Rejects an offer to share the specified portfolio.
    cbor_operation reject_portfolio_share, "RejectPortfolioShare", ::AWS::ServiceCatalog::RejectPortfolioShareRequest, ::AWS::ServiceCatalog::RejectPortfolioShareResponse,
      errors: [ResourceNotFoundException]

    # Lists the provisioned products that are available (not terminated).
    #
    # To use additional filtering, see SearchProvisionedProducts.
    cbor_operation scan_provisioned_products, "ScanProvisionedProducts", ::AWS::ServiceCatalog::ScanProvisionedProductsRequest, ::AWS::ServiceCatalog::ScanProvisionedProductsResponse,
      errors: [InvalidParametersException]

    # Gets information about the products to which the caller has access.
    cbor_operation search_products, "SearchProducts", ::AWS::ServiceCatalog::SearchProductsRequest, ::AWS::ServiceCatalog::SearchProductsResponse,
      errors: [InvalidParametersException]

    # Gets information about the products for the specified portfolio or all
    # products.
    cbor_operation search_products_as_admin, "SearchProductsAsAdmin", ::AWS::ServiceCatalog::SearchProductsAsAdminRequest, ::AWS::ServiceCatalog::SearchProductsAsAdminResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Gets information about the provisioned products that meet the
    # specified criteria.
    cbor_operation search_provisioned_products, "SearchProvisionedProducts", ::AWS::ServiceCatalog::SearchProvisionedProductsRequest, ::AWS::ServiceCatalog::SearchProvisionedProductsResponse,
      errors: [InvalidParametersException]

    # Terminates the specified provisioned product.
    #
    # This operation does not delete any records associated with the
    # provisioned product.
    #
    # You can check the status of this request using DescribeRecord.
    cbor_operation terminate_provisioned_product, "TerminateProvisionedProduct", ::AWS::ServiceCatalog::TerminateProvisionedProductRequest, ::AWS::ServiceCatalog::TerminateProvisionedProductResponse,
      errors: [ResourceNotFoundException],
      idempotency_token: true

    # Updates the specified constraint.
    cbor_operation update_constraint, "UpdateConstraint", ::AWS::ServiceCatalog::UpdateConstraintRequest, ::AWS::ServiceCatalog::UpdateConstraintResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Updates the specified portfolio.
    #
    # You cannot update a product that was shared with you.
    cbor_operation update_portfolio, "UpdatePortfolio", ::AWS::ServiceCatalog::UpdatePortfolioRequest, ::AWS::ServiceCatalog::UpdatePortfolioResponse,
      errors: [InvalidParametersException, LimitExceededException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Updates the specified portfolio share. You can use this API to enable
    # or disable `TagOptions` sharing or Principal sharing for an existing
    # portfolio share.
    #
    # The portfolio share cannot be updated if the `CreatePortfolioShare`
    # operation is `IN_PROGRESS`, as the share is not available to recipient
    # entities. In this case, you must wait for the portfolio share to be
    # completed.
    #
    # You must provide the `accountId` or organization node in the input,
    # but not both.
    #
    # If the portfolio is shared to both an external account and an
    # organization node, and both shares need to be updated, you must invoke
    # `UpdatePortfolioShare` separately for each share type.
    #
    # This API cannot be used for removing the portfolio share. You must use
    # `DeletePortfolioShare` API for that action.
    #
    # **Note:**
    #
    # When you associate a principal with portfolio, a potential privilege
    # escalation path may occur when that portfolio is then shared with
    # other accounts. For a user in a recipient account who is *not* an
    # Service Catalog Admin, but still has the ability to create Principals
    # (Users/Groups/Roles), that user could create a role that matches a
    # principal name association for the portfolio. Although this user may
    # not know which principal names are associated through Service Catalog,
    # they may be able to guess the user. If this potential escalation path
    # is a concern, then Service Catalog recommends using `PrincipalType` as
    # `IAM`. With this configuration, the `PrincipalARN` must already exist
    # in the recipient account before it can be associated.
    cbor_operation update_portfolio_share, "UpdatePortfolioShare", ::AWS::ServiceCatalog::UpdatePortfolioShareRequest, ::AWS::ServiceCatalog::UpdatePortfolioShareResponse,
      errors: [InvalidParametersException, InvalidStateException, OperationNotSupportedException, ResourceNotFoundException]

    # Updates the specified product.
    cbor_operation update_product, "UpdateProduct", ::AWS::ServiceCatalog::UpdateProductRequest, ::AWS::ServiceCatalog::UpdateProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException, TagOptionNotMigratedException]

    # Requests updates to the configuration of the specified provisioned
    # product.
    #
    # If there are tags associated with the object, they cannot be updated
    # or added. Depending on the specific updates requested, this operation
    # can update with no interruption, with some interruption, or replace
    # the provisioned product entirely.
    #
    # You can check the status of this request using DescribeRecord.
    cbor_operation update_provisioned_product, "UpdateProvisionedProduct", ::AWS::ServiceCatalog::UpdateProvisionedProductRequest, ::AWS::ServiceCatalog::UpdateProvisionedProductResponse,
      errors: [InvalidParametersException, ResourceNotFoundException],
      idempotency_token: true

    # Requests updates to the properties of the specified provisioned
    # product.
    cbor_operation update_provisioned_product_properties, "UpdateProvisionedProductProperties", ::AWS::ServiceCatalog::UpdateProvisionedProductPropertiesRequest, ::AWS::ServiceCatalog::UpdateProvisionedProductPropertiesResponse,
      errors: [InvalidParametersException, InvalidStateException, ResourceNotFoundException],
      idempotency_token: true

    # Updates the specified provisioning artifact (also known as a version)
    # for the specified product.
    #
    # You cannot update a provisioning artifact for a product that was
    # shared with you.
    cbor_operation update_provisioning_artifact, "UpdateProvisioningArtifact", ::AWS::ServiceCatalog::UpdateProvisioningArtifactRequest, ::AWS::ServiceCatalog::UpdateProvisioningArtifactResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Updates a self-service action.
    cbor_operation update_service_action, "UpdateServiceAction", ::AWS::ServiceCatalog::UpdateServiceActionRequest, ::AWS::ServiceCatalog::UpdateServiceActionResponse,
      errors: [InvalidParametersException, ResourceNotFoundException]

    # Updates the specified TagOption.
    cbor_operation update_tag_option, "UpdateTagOption", ::AWS::ServiceCatalog::UpdateTagOptionRequest, ::AWS::ServiceCatalog::UpdateTagOptionResponse,
      errors: [DuplicateResourceException, InvalidParametersException, ResourceNotFoundException, TagOptionNotMigratedException]

    def describe_portfolio_shares_pages(input : DescribePortfolioSharesRequest) : ::Iterator(DescribePortfolioSharesResponse)
      Paginators::DescribePortfolioShares.new(self, input)
    end

    define_kwargs_overload(:describe_portfolio_shares_pages, DescribePortfolioSharesRequest, ::Iterator(DescribePortfolioSharesResponse))

    def describe_portfolio_shares_each_item(input : DescribePortfolioSharesRequest) : ::Iterator(PortfolioShareDetail)
      describe_portfolio_shares_pages(input).flat_map do |page|
        page.portfolio_share_details || ::Array(PortfolioShareDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:describe_portfolio_shares_each_item, DescribePortfolioSharesRequest, ::Iterator(PortfolioShareDetail))

    def get_provisioned_product_outputs_pages(input : GetProvisionedProductOutputsRequest) : ::Iterator(GetProvisionedProductOutputsResponse)
      Paginators::GetProvisionedProductOutputs.new(self, input)
    end

    define_kwargs_overload(:get_provisioned_product_outputs_pages, GetProvisionedProductOutputsRequest, ::Iterator(GetProvisionedProductOutputsResponse))

    def get_provisioned_product_outputs_each_item(input : GetProvisionedProductOutputsRequest) : ::Iterator(RecordOutput)
      get_provisioned_product_outputs_pages(input).flat_map do |page|
        page.outputs || ::Array(RecordOutput?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:get_provisioned_product_outputs_each_item, GetProvisionedProductOutputsRequest, ::Iterator(RecordOutput))

    def list_accepted_portfolio_shares_pages(input : ListAcceptedPortfolioSharesRequest) : ::Iterator(ListAcceptedPortfolioSharesResponse)
      Paginators::ListAcceptedPortfolioShares.new(self, input)
    end

    define_kwargs_overload(:list_accepted_portfolio_shares_pages, ListAcceptedPortfolioSharesRequest, ::Iterator(ListAcceptedPortfolioSharesResponse))

    def list_accepted_portfolio_shares_each_item(input : ListAcceptedPortfolioSharesRequest) : ::Iterator(PortfolioDetail)
      list_accepted_portfolio_shares_pages(input).flat_map do |page|
        page.portfolio_details || ::Array(PortfolioDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_accepted_portfolio_shares_each_item, ListAcceptedPortfolioSharesRequest, ::Iterator(PortfolioDetail))

    def list_budgets_for_resource_pages(input : ListBudgetsForResourceRequest) : ::Iterator(ListBudgetsForResourceResponse)
      Paginators::ListBudgetsForResource.new(self, input)
    end

    define_kwargs_overload(:list_budgets_for_resource_pages, ListBudgetsForResourceRequest, ::Iterator(ListBudgetsForResourceResponse))

    def list_budgets_for_resource_each_item(input : ListBudgetsForResourceRequest) : ::Iterator(BudgetDetail)
      list_budgets_for_resource_pages(input).flat_map do |page|
        page.budgets || ::Array(BudgetDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_budgets_for_resource_each_item, ListBudgetsForResourceRequest, ::Iterator(BudgetDetail))

    def list_constraints_for_portfolio_pages(input : ListConstraintsForPortfolioRequest) : ::Iterator(ListConstraintsForPortfolioResponse)
      Paginators::ListConstraintsForPortfolio.new(self, input)
    end

    define_kwargs_overload(:list_constraints_for_portfolio_pages, ListConstraintsForPortfolioRequest, ::Iterator(ListConstraintsForPortfolioResponse))

    def list_constraints_for_portfolio_each_item(input : ListConstraintsForPortfolioRequest) : ::Iterator(ConstraintDetail)
      list_constraints_for_portfolio_pages(input).flat_map do |page|
        page.constraint_details || ::Array(ConstraintDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_constraints_for_portfolio_each_item, ListConstraintsForPortfolioRequest, ::Iterator(ConstraintDetail))

    def list_launch_paths_pages(input : ListLaunchPathsRequest) : ::Iterator(ListLaunchPathsResponse)
      Paginators::ListLaunchPaths.new(self, input)
    end

    define_kwargs_overload(:list_launch_paths_pages, ListLaunchPathsRequest, ::Iterator(ListLaunchPathsResponse))

    def list_launch_paths_each_item(input : ListLaunchPathsRequest) : ::Iterator(LaunchPathSummary)
      list_launch_paths_pages(input).flat_map do |page|
        page.launch_path_summaries || ::Array(LaunchPathSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_launch_paths_each_item, ListLaunchPathsRequest, ::Iterator(LaunchPathSummary))

    def list_organization_portfolio_access_pages(input : ListOrganizationPortfolioAccessRequest) : ::Iterator(ListOrganizationPortfolioAccessResponse)
      Paginators::ListOrganizationPortfolioAccess.new(self, input)
    end

    define_kwargs_overload(:list_organization_portfolio_access_pages, ListOrganizationPortfolioAccessRequest, ::Iterator(ListOrganizationPortfolioAccessResponse))

    def list_organization_portfolio_access_each_item(input : ListOrganizationPortfolioAccessRequest) : ::Iterator(OrganizationNode)
      list_organization_portfolio_access_pages(input).flat_map do |page|
        page.organization_nodes || ::Array(OrganizationNode?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_organization_portfolio_access_each_item, ListOrganizationPortfolioAccessRequest, ::Iterator(OrganizationNode))

    def list_portfolio_access_pages(input : ListPortfolioAccessRequest) : ::Iterator(ListPortfolioAccessResponse)
      Paginators::ListPortfolioAccess.new(self, input)
    end

    define_kwargs_overload(:list_portfolio_access_pages, ListPortfolioAccessRequest, ::Iterator(ListPortfolioAccessResponse))

    def list_portfolio_access_each_item(input : ListPortfolioAccessRequest) : ::Iterator(::String)
      list_portfolio_access_pages(input).flat_map do |page|
        page.account_ids || ::Array(::String?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portfolio_access_each_item, ListPortfolioAccessRequest, ::Iterator(::String))

    def list_portfolios_pages(input : ListPortfoliosRequest) : ::Iterator(ListPortfoliosResponse)
      Paginators::ListPortfolios.new(self, input)
    end

    define_kwargs_overload(:list_portfolios_pages, ListPortfoliosRequest, ::Iterator(ListPortfoliosResponse))

    def list_portfolios_each_item(input : ListPortfoliosRequest) : ::Iterator(PortfolioDetail)
      list_portfolios_pages(input).flat_map do |page|
        page.portfolio_details || ::Array(PortfolioDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portfolios_each_item, ListPortfoliosRequest, ::Iterator(PortfolioDetail))

    def list_portfolios_for_product_pages(input : ListPortfoliosForProductRequest) : ::Iterator(ListPortfoliosForProductResponse)
      Paginators::ListPortfoliosForProduct.new(self, input)
    end

    define_kwargs_overload(:list_portfolios_for_product_pages, ListPortfoliosForProductRequest, ::Iterator(ListPortfoliosForProductResponse))

    def list_portfolios_for_product_each_item(input : ListPortfoliosForProductRequest) : ::Iterator(PortfolioDetail)
      list_portfolios_for_product_pages(input).flat_map do |page|
        page.portfolio_details || ::Array(PortfolioDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_portfolios_for_product_each_item, ListPortfoliosForProductRequest, ::Iterator(PortfolioDetail))

    def list_principals_for_portfolio_pages(input : ListPrincipalsForPortfolioRequest) : ::Iterator(ListPrincipalsForPortfolioResponse)
      Paginators::ListPrincipalsForPortfolio.new(self, input)
    end

    define_kwargs_overload(:list_principals_for_portfolio_pages, ListPrincipalsForPortfolioRequest, ::Iterator(ListPrincipalsForPortfolioResponse))

    def list_principals_for_portfolio_each_item(input : ListPrincipalsForPortfolioRequest) : ::Iterator(Principal)
      list_principals_for_portfolio_pages(input).flat_map do |page|
        page.principals || ::Array(Principal?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_principals_for_portfolio_each_item, ListPrincipalsForPortfolioRequest, ::Iterator(Principal))

    def list_provisioned_product_plans_pages(input : ListProvisionedProductPlansRequest) : ::Iterator(ListProvisionedProductPlansResponse)
      Paginators::ListProvisionedProductPlans.new(self, input)
    end

    define_kwargs_overload(:list_provisioned_product_plans_pages, ListProvisionedProductPlansRequest, ::Iterator(ListProvisionedProductPlansResponse))

    def list_provisioned_product_plans_each_item(input : ListProvisionedProductPlansRequest) : ::Iterator(ProvisionedProductPlanSummary)
      list_provisioned_product_plans_pages(input).flat_map do |page|
        page.provisioned_product_plans || ::Array(ProvisionedProductPlanSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioned_product_plans_each_item, ListProvisionedProductPlansRequest, ::Iterator(ProvisionedProductPlanSummary))

    def list_provisioning_artifacts_for_service_action_pages(input : ListProvisioningArtifactsForServiceActionRequest) : ::Iterator(ListProvisioningArtifactsForServiceActionResponse)
      Paginators::ListProvisioningArtifactsForServiceAction.new(self, input)
    end

    define_kwargs_overload(:list_provisioning_artifacts_for_service_action_pages, ListProvisioningArtifactsForServiceActionRequest, ::Iterator(ListProvisioningArtifactsForServiceActionResponse))

    def list_provisioning_artifacts_for_service_action_each_item(input : ListProvisioningArtifactsForServiceActionRequest) : ::Iterator(ProvisioningArtifactView)
      list_provisioning_artifacts_for_service_action_pages(input).flat_map do |page|
        page.provisioning_artifact_views || ::Array(ProvisioningArtifactView?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_provisioning_artifacts_for_service_action_each_item, ListProvisioningArtifactsForServiceActionRequest, ::Iterator(ProvisioningArtifactView))

    def list_record_history_pages(input : ListRecordHistoryRequest) : ::Iterator(ListRecordHistoryResponse)
      Paginators::ListRecordHistory.new(self, input)
    end

    define_kwargs_overload(:list_record_history_pages, ListRecordHistoryRequest, ::Iterator(ListRecordHistoryResponse))

    def list_record_history_each_item(input : ListRecordHistoryRequest) : ::Iterator(RecordDetail)
      list_record_history_pages(input).flat_map do |page|
        page.record_details || ::Array(RecordDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_record_history_each_item, ListRecordHistoryRequest, ::Iterator(RecordDetail))

    def list_resources_for_tag_option_pages(input : ListResourcesForTagOptionRequest) : ::Iterator(ListResourcesForTagOptionResponse)
      Paginators::ListResourcesForTagOption.new(self, input)
    end

    define_kwargs_overload(:list_resources_for_tag_option_pages, ListResourcesForTagOptionRequest, ::Iterator(ListResourcesForTagOptionResponse))

    def list_resources_for_tag_option_each_item(input : ListResourcesForTagOptionRequest) : ::Iterator(ResourceDetail)
      list_resources_for_tag_option_pages(input).flat_map do |page|
        page.resource_details || ::Array(ResourceDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_resources_for_tag_option_each_item, ListResourcesForTagOptionRequest, ::Iterator(ResourceDetail))

    def list_service_actions_pages(input : ListServiceActionsRequest) : ::Iterator(ListServiceActionsResponse)
      Paginators::ListServiceActions.new(self, input)
    end

    define_kwargs_overload(:list_service_actions_pages, ListServiceActionsRequest, ::Iterator(ListServiceActionsResponse))

    def list_service_actions_each_item(input : ListServiceActionsRequest) : ::Iterator(ServiceActionSummary)
      list_service_actions_pages(input).flat_map do |page|
        page.service_action_summaries || ::Array(ServiceActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_actions_each_item, ListServiceActionsRequest, ::Iterator(ServiceActionSummary))

    def list_service_actions_for_provisioning_artifact_pages(input : ListServiceActionsForProvisioningArtifactRequest) : ::Iterator(ListServiceActionsForProvisioningArtifactResponse)
      Paginators::ListServiceActionsForProvisioningArtifact.new(self, input)
    end

    define_kwargs_overload(:list_service_actions_for_provisioning_artifact_pages, ListServiceActionsForProvisioningArtifactRequest, ::Iterator(ListServiceActionsForProvisioningArtifactResponse))

    def list_service_actions_for_provisioning_artifact_each_item(input : ListServiceActionsForProvisioningArtifactRequest) : ::Iterator(ServiceActionSummary)
      list_service_actions_for_provisioning_artifact_pages(input).flat_map do |page|
        page.service_action_summaries || ::Array(ServiceActionSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_service_actions_for_provisioning_artifact_each_item, ListServiceActionsForProvisioningArtifactRequest, ::Iterator(ServiceActionSummary))

    def list_stack_instances_for_provisioned_product_pages(input : ListStackInstancesForProvisionedProductRequest) : ::Iterator(ListStackInstancesForProvisionedProductResponse)
      Paginators::ListStackInstancesForProvisionedProduct.new(self, input)
    end

    define_kwargs_overload(:list_stack_instances_for_provisioned_product_pages, ListStackInstancesForProvisionedProductRequest, ::Iterator(ListStackInstancesForProvisionedProductResponse))

    def list_stack_instances_for_provisioned_product_each_item(input : ListStackInstancesForProvisionedProductRequest) : ::Iterator(StackInstance)
      list_stack_instances_for_provisioned_product_pages(input).flat_map do |page|
        page.stack_instances || ::Array(StackInstance?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_stack_instances_for_provisioned_product_each_item, ListStackInstancesForProvisionedProductRequest, ::Iterator(StackInstance))

    def list_tag_options_pages(input : ListTagOptionsRequest) : ::Iterator(ListTagOptionsResponse)
      Paginators::ListTagOptions.new(self, input)
    end

    define_kwargs_overload(:list_tag_options_pages, ListTagOptionsRequest, ::Iterator(ListTagOptionsResponse))

    def list_tag_options_each_item(input : ListTagOptionsRequest) : ::Iterator(TagOptionDetail)
      list_tag_options_pages(input).flat_map do |page|
        page.tag_option_details || ::Array(TagOptionDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:list_tag_options_each_item, ListTagOptionsRequest, ::Iterator(TagOptionDetail))

    def scan_provisioned_products_pages(input : ScanProvisionedProductsRequest) : ::Iterator(ScanProvisionedProductsResponse)
      Paginators::ScanProvisionedProducts.new(self, input)
    end

    define_kwargs_overload(:scan_provisioned_products_pages, ScanProvisionedProductsRequest, ::Iterator(ScanProvisionedProductsResponse))

    def scan_provisioned_products_each_item(input : ScanProvisionedProductsRequest) : ::Iterator(ProvisionedProductDetail)
      scan_provisioned_products_pages(input).flat_map do |page|
        page.provisioned_products || ::Array(ProvisionedProductDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:scan_provisioned_products_each_item, ScanProvisionedProductsRequest, ::Iterator(ProvisionedProductDetail))

    def search_products_pages(input : SearchProductsRequest) : ::Iterator(SearchProductsResponse)
      Paginators::SearchProducts.new(self, input)
    end

    define_kwargs_overload(:search_products_pages, SearchProductsRequest, ::Iterator(SearchProductsResponse))

    def search_products_each_item(input : SearchProductsRequest) : ::Iterator(ProductViewSummary)
      search_products_pages(input).flat_map do |page|
        page.product_view_summaries || ::Array(ProductViewSummary?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_products_each_item, SearchProductsRequest, ::Iterator(ProductViewSummary))

    def search_products_as_admin_pages(input : SearchProductsAsAdminRequest) : ::Iterator(SearchProductsAsAdminResponse)
      Paginators::SearchProductsAsAdmin.new(self, input)
    end

    define_kwargs_overload(:search_products_as_admin_pages, SearchProductsAsAdminRequest, ::Iterator(SearchProductsAsAdminResponse))

    def search_products_as_admin_each_item(input : SearchProductsAsAdminRequest) : ::Iterator(ProductViewDetail)
      search_products_as_admin_pages(input).flat_map do |page|
        page.product_view_details || ::Array(ProductViewDetail?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_products_as_admin_each_item, SearchProductsAsAdminRequest, ::Iterator(ProductViewDetail))

    def search_provisioned_products_pages(input : SearchProvisionedProductsRequest) : ::Iterator(SearchProvisionedProductsResponse)
      Paginators::SearchProvisionedProducts.new(self, input)
    end

    define_kwargs_overload(:search_provisioned_products_pages, SearchProvisionedProductsRequest, ::Iterator(SearchProvisionedProductsResponse))

    def search_provisioned_products_each_item(input : SearchProvisionedProductsRequest) : ::Iterator(ProvisionedProductAttribute)
      search_provisioned_products_pages(input).flat_map do |page|
        page.provisioned_products || ::Array(ProvisionedProductAttribute?).new
      end.compact_map(&.itself)
    end

    define_kwargs_overload(:search_provisioned_products_each_item, SearchProvisionedProductsRequest, ::Iterator(ProvisionedProductAttribute))
    OPERATIONS = {
      {name: :accept_portfolio_share, input: AcceptPortfolioShareRequest, output: AcceptPortfolioShareResponse, kind: :request},
      {name: :associate_budget_with_resource, input: AssociateBudgetWithResourceRequest, output: AssociateBudgetWithResourceResponse, kind: :request},
      {name: :associate_principal_with_portfolio, input: AssociatePrincipalWithPortfolioRequest, output: AssociatePrincipalWithPortfolioResponse, kind: :request},
      {name: :associate_product_with_portfolio, input: AssociateProductWithPortfolioRequest, output: AssociateProductWithPortfolioResponse, kind: :request},
      {name: :associate_service_action_with_provisioning_artifact, input: AssociateServiceActionWithProvisioningArtifactRequest, output: AssociateServiceActionWithProvisioningArtifactResponse, kind: :request},
      {name: :associate_tag_option_with_resource, input: AssociateTagOptionWithResourceRequest, output: AssociateTagOptionWithResourceResponse, kind: :request},
      {name: :batch_associate_service_action_with_provisioning_artifact, input: BatchAssociateServiceActionWithProvisioningArtifactRequest, output: BatchAssociateServiceActionWithProvisioningArtifactResponse, kind: :request},
      {name: :batch_disassociate_service_action_from_provisioning_artifact, input: BatchDisassociateServiceActionFromProvisioningArtifactRequest, output: BatchDisassociateServiceActionFromProvisioningArtifactResponse, kind: :request},
      {name: :copy_product, input: CopyProductRequest, output: CopyProductResponse, kind: :request},
      {name: :create_constraint, input: CreateConstraintRequest, output: CreateConstraintResponse, kind: :request},
      {name: :create_portfolio, input: CreatePortfolioRequest, output: CreatePortfolioResponse, kind: :request},
      {name: :create_portfolio_share, input: CreatePortfolioShareRequest, output: CreatePortfolioShareResponse, kind: :request},
      {name: :create_product, input: CreateProductRequest, output: CreateProductResponse, kind: :request},
      {name: :create_provisioned_product_plan, input: CreateProvisionedProductPlanRequest, output: CreateProvisionedProductPlanResponse, kind: :request},
      {name: :create_provisioning_artifact, input: CreateProvisioningArtifactRequest, output: CreateProvisioningArtifactResponse, kind: :request},
      {name: :create_service_action, input: CreateServiceActionRequest, output: CreateServiceActionResponse, kind: :request},
      {name: :create_tag_option, input: CreateTagOptionRequest, output: CreateTagOptionResponse, kind: :request},
      {name: :delete_constraint, input: DeleteConstraintRequest, output: DeleteConstraintResponse, kind: :request},
      {name: :delete_portfolio, input: DeletePortfolioRequest, output: DeletePortfolioResponse, kind: :request},
      {name: :delete_portfolio_share, input: DeletePortfolioShareRequest, output: DeletePortfolioShareResponse, kind: :request},
      {name: :delete_product, input: DeleteProductRequest, output: DeleteProductResponse, kind: :request},
      {name: :delete_provisioned_product_plan, input: DeleteProvisionedProductPlanRequest, output: DeleteProvisionedProductPlanResponse, kind: :request},
      {name: :delete_provisioning_artifact, input: DeleteProvisioningArtifactRequest, output: DeleteProvisioningArtifactResponse, kind: :request},
      {name: :delete_service_action, input: DeleteServiceActionRequest, output: DeleteServiceActionResponse, kind: :request},
      {name: :delete_tag_option, input: DeleteTagOptionRequest, output: DeleteTagOptionResponse, kind: :request},
      {name: :describe_constraint, input: DescribeConstraintRequest, output: DescribeConstraintResponse, kind: :request},
      {name: :describe_copy_product_status, input: DescribeCopyProductStatusRequest, output: DescribeCopyProductStatusResponse, kind: :request},
      {name: :describe_portfolio, input: DescribePortfolioRequest, output: DescribePortfolioResponse, kind: :request},
      {name: :describe_portfolio_shares, input: DescribePortfolioSharesRequest, output: DescribePortfolioSharesResponse, kind: :request},
      {name: :describe_portfolio_share_status, input: DescribePortfolioShareStatusRequest, output: DescribePortfolioShareStatusResponse, kind: :request},
      {name: :describe_product, input: DescribeProductRequest, output: DescribeProductResponse, kind: :request},
      {name: :describe_product_as_admin, input: DescribeProductAsAdminRequest, output: DescribeProductAsAdminResponse, kind: :request},
      {name: :describe_product_view, input: DescribeProductViewRequest, output: DescribeProductViewResponse, kind: :request},
      {name: :describe_provisioned_product, input: DescribeProvisionedProductRequest, output: DescribeProvisionedProductResponse, kind: :request},
      {name: :describe_provisioned_product_plan, input: DescribeProvisionedProductPlanRequest, output: DescribeProvisionedProductPlanResponse, kind: :request},
      {name: :describe_provisioning_artifact, input: DescribeProvisioningArtifactRequest, output: DescribeProvisioningArtifactResponse, kind: :request},
      {name: :describe_provisioning_parameters, input: DescribeProvisioningParametersRequest, output: DescribeProvisioningParametersResponse, kind: :request},
      {name: :describe_record, input: DescribeRecordRequest, output: DescribeRecordResponse, kind: :request},
      {name: :describe_service_action, input: DescribeServiceActionRequest, output: DescribeServiceActionResponse, kind: :request},
      {name: :describe_service_action_execution_parameters, input: DescribeServiceActionExecutionParametersRequest, output: DescribeServiceActionExecutionParametersResponse, kind: :request},
      {name: :describe_tag_option, input: DescribeTagOptionRequest, output: DescribeTagOptionResponse, kind: :request},
      {name: :disable_aws_organizations_access, input: DisableAWSOrganizationsAccessRequest, output: DisableAWSOrganizationsAccessResponse, kind: :request},
      {name: :disassociate_budget_from_resource, input: DisassociateBudgetFromResourceRequest, output: DisassociateBudgetFromResourceResponse, kind: :request},
      {name: :disassociate_principal_from_portfolio, input: DisassociatePrincipalFromPortfolioRequest, output: DisassociatePrincipalFromPortfolioResponse, kind: :request},
      {name: :disassociate_product_from_portfolio, input: DisassociateProductFromPortfolioRequest, output: DisassociateProductFromPortfolioResponse, kind: :request},
      {name: :disassociate_service_action_from_provisioning_artifact, input: DisassociateServiceActionFromProvisioningArtifactRequest, output: DisassociateServiceActionFromProvisioningArtifactResponse, kind: :request},
      {name: :disassociate_tag_option_from_resource, input: DisassociateTagOptionFromResourceRequest, output: DisassociateTagOptionFromResourceResponse, kind: :request},
      {name: :enable_aws_organizations_access, input: EnableAWSOrganizationsAccessRequest, output: EnableAWSOrganizationsAccessResponse, kind: :request},
      {name: :execute_provisioned_product_plan, input: ExecuteProvisionedProductPlanRequest, output: ExecuteProvisionedProductPlanResponse, kind: :request},
      {name: :execute_provisioned_product_service_action, input: ExecuteProvisionedProductServiceActionRequest, output: ExecuteProvisionedProductServiceActionResponse, kind: :request},
      {name: :get_aws_organizations_access_status, input: GetAWSOrganizationsAccessStatusRequest, output: GetAWSOrganizationsAccessStatusResponse, kind: :request},
      {name: :get_provisioned_product_outputs, input: GetProvisionedProductOutputsRequest, output: GetProvisionedProductOutputsResponse, kind: :request},
      {name: :import_as_provisioned_product, input: ImportAsProvisionedProductRequest, output: ImportAsProvisionedProductResponse, kind: :request},
      {name: :list_accepted_portfolio_shares, input: ListAcceptedPortfolioSharesRequest, output: ListAcceptedPortfolioSharesResponse, kind: :request},
      {name: :list_budgets_for_resource, input: ListBudgetsForResourceRequest, output: ListBudgetsForResourceResponse, kind: :request},
      {name: :list_constraints_for_portfolio, input: ListConstraintsForPortfolioRequest, output: ListConstraintsForPortfolioResponse, kind: :request},
      {name: :list_launch_paths, input: ListLaunchPathsRequest, output: ListLaunchPathsResponse, kind: :request},
      {name: :list_organization_portfolio_access, input: ListOrganizationPortfolioAccessRequest, output: ListOrganizationPortfolioAccessResponse, kind: :request},
      {name: :list_portfolio_access, input: ListPortfolioAccessRequest, output: ListPortfolioAccessResponse, kind: :request},
      {name: :list_portfolios, input: ListPortfoliosRequest, output: ListPortfoliosResponse, kind: :request},
      {name: :list_portfolios_for_product, input: ListPortfoliosForProductRequest, output: ListPortfoliosForProductResponse, kind: :request},
      {name: :list_principals_for_portfolio, input: ListPrincipalsForPortfolioRequest, output: ListPrincipalsForPortfolioResponse, kind: :request},
      {name: :list_provisioned_product_plans, input: ListProvisionedProductPlansRequest, output: ListProvisionedProductPlansResponse, kind: :request},
      {name: :list_provisioning_artifacts, input: ListProvisioningArtifactsRequest, output: ListProvisioningArtifactsResponse, kind: :request},
      {name: :list_provisioning_artifacts_for_service_action, input: ListProvisioningArtifactsForServiceActionRequest, output: ListProvisioningArtifactsForServiceActionResponse, kind: :request},
      {name: :list_record_history, input: ListRecordHistoryRequest, output: ListRecordHistoryResponse, kind: :request},
      {name: :list_resources_for_tag_option, input: ListResourcesForTagOptionRequest, output: ListResourcesForTagOptionResponse, kind: :request},
      {name: :list_service_actions, input: ListServiceActionsRequest, output: ListServiceActionsResponse, kind: :request},
      {name: :list_service_actions_for_provisioning_artifact, input: ListServiceActionsForProvisioningArtifactRequest, output: ListServiceActionsForProvisioningArtifactResponse, kind: :request},
      {name: :list_stack_instances_for_provisioned_product, input: ListStackInstancesForProvisionedProductRequest, output: ListStackInstancesForProvisionedProductResponse, kind: :request},
      {name: :list_tag_options, input: ListTagOptionsRequest, output: ListTagOptionsResponse, kind: :request},
      {name: :notify_provision_product_engine_workflow_result, input: NotifyProvisionProductEngineWorkflowResultRequest, output: NotifyProvisionProductEngineWorkflowResultResponse, kind: :request},
      {name: :notify_terminate_provisioned_product_engine_workflow_result, input: NotifyTerminateProvisionedProductEngineWorkflowResultRequest, output: NotifyTerminateProvisionedProductEngineWorkflowResultResponse, kind: :request},
      {name: :notify_update_provisioned_product_engine_workflow_result, input: NotifyUpdateProvisionedProductEngineWorkflowResultRequest, output: NotifyUpdateProvisionedProductEngineWorkflowResultResponse, kind: :request},
      {name: :provision_product, input: ProvisionProductRequest, output: ProvisionProductResponse, kind: :request},
      {name: :reject_portfolio_share, input: RejectPortfolioShareRequest, output: RejectPortfolioShareResponse, kind: :request},
      {name: :scan_provisioned_products, input: ScanProvisionedProductsRequest, output: ScanProvisionedProductsResponse, kind: :request},
      {name: :search_products, input: SearchProductsRequest, output: SearchProductsResponse, kind: :request},
      {name: :search_products_as_admin, input: SearchProductsAsAdminRequest, output: SearchProductsAsAdminResponse, kind: :request},
      {name: :search_provisioned_products, input: SearchProvisionedProductsRequest, output: SearchProvisionedProductsResponse, kind: :request},
      {name: :terminate_provisioned_product, input: TerminateProvisionedProductRequest, output: TerminateProvisionedProductResponse, kind: :request},
      {name: :update_constraint, input: UpdateConstraintRequest, output: UpdateConstraintResponse, kind: :request},
      {name: :update_portfolio, input: UpdatePortfolioRequest, output: UpdatePortfolioResponse, kind: :request},
      {name: :update_portfolio_share, input: UpdatePortfolioShareRequest, output: UpdatePortfolioShareResponse, kind: :request},
      {name: :update_product, input: UpdateProductRequest, output: UpdateProductResponse, kind: :request},
      {name: :update_provisioned_product, input: UpdateProvisionedProductRequest, output: UpdateProvisionedProductResponse, kind: :request},
      {name: :update_provisioned_product_properties, input: UpdateProvisionedProductPropertiesRequest, output: UpdateProvisionedProductPropertiesResponse, kind: :request},
      {name: :update_provisioning_artifact, input: UpdateProvisioningArtifactRequest, output: UpdateProvisioningArtifactResponse, kind: :request},
      {name: :update_service_action, input: UpdateServiceActionRequest, output: UpdateServiceActionResponse, kind: :request},
      {name: :update_tag_option, input: UpdateTagOptionRequest, output: UpdateTagOptionResponse, kind: :request},
    }
  end
end
