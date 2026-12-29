require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::ServiceCatalog
  class AcceptPortfolioShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The type of shared portfolios to accept. The default is to accept
    # imported portfolios.
    #
    # - `AWS_ORGANIZATIONS` - Accept portfolios shared by the management
    #   account of your organization.
    # - `IMPORTED` - Accept imported portfolios.
    # - `AWS_SERVICECATALOG` - Not supported. (Throws
    #   ResourceNotFoundException.)
    #
    # For example, `aws servicecatalog accept-portfolio-share --portfolio-id
    # "port-2qwzkwxt3y5fk" --portfolio-share-type AWS_ORGANIZATIONS`
    member portfolio_share_type : (AWS::ServiceCatalog::PortfolioShareType | ::String), "PortfolioShareType", converter: AWS::ServiceCatalog::Converters::PortfolioShareType

    define_shape_methods
  end

  class AcceptPortfolioShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The access level to use to filter results.
  class AccessLevelFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The access level.
    #
    # - `Account` - Filter results based on the account.
    # - `Role` - Filter results based on the federated role of the specified
    #   user.
    # - `User` - Filter results based on the specified user.
    member key : (AWS::ServiceCatalog::AccessLevelFilterKey | ::String), "Key", converter: AWS::ServiceCatalog::Converters::AccessLevelFilterKey

    # The user to which the access level applies. The only supported value
    # is `self`.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::AccessLevelFilterKey, AccessLevelFilterKey,
    {Account, "Account", ""},
    {Role, "Role", ""},
    {User, "User", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::AccessStatus, AccessStatus,
    {Enabled, "ENABLED", ""},
    {UnderChange, "UNDER_CHANGE", ""},
    {Disabled, "DISABLED", ""},
  )

  class AssociateBudgetWithResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the budget you want to associate.
    member budget_name : ::String, "BudgetName", required: true

    # **Required.**
    # The resource identifier. Either a portfolio-id or a product-id.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class AssociateBudgetWithResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociatePrincipalWithPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # **Required.**
    # The ARN of the principal (user, role, or group). If the
    # `PrincipalType` is `IAM`, the supported value is a fully defined [IAM
    # Amazon Resource Name
    # (ARN)](https://docs.aws.amazon.com/IAM/latest/UserGuide/reference_identifiers.html#identifiers-arns).
    # If the `PrincipalType` is `IAM_PATTERN`, the supported value is an
    # `IAM` ARN *without an AccountID* in the following format:
    #
    # *arn:partition:iam:::resource-type/resource-id*
    #
    # The ARN resource-id can be either:
    #
    # - A fully formed resource-id. For example,
    #   *arn:aws:iam:::role/resource-name* or
    #   *arn:aws:iam:::role/resource-path/resource-name*
    # - A wildcard ARN. The wildcard ARN accepts `IAM_PATTERN` values with a
    #   "*" or "?" in the resource-id segment of the ARN. For example
    #   *arn:partition:service:::resource-type/resource-path/resource-name*.
    #   The new symbols are exclusive to the **resource-path** and
    #   **resource-name** and cannot replace the **resource-type** or other
    #   ARN values. The ARN path and principal name allow unlimited wildcard
    #   characters.
    #
    # Examples of an **acceptable** wildcard ARN:
    #
    # - arn:aws:iam:::role/ResourceName_*
    # - arn:aws:iam:::role/*/ResourceName_?
    #
    # Examples of an **unacceptable** wildcard ARN:
    #
    # - arn:aws:iam:::*/ResourceName
    #
    # You can associate multiple `IAM_PATTERN`s even if the account has no
    # principal with that name.
    #
    # The "?" wildcard character matches zero or one of any character. This
    # is similar to ".?" in regular regex context. The "*" wildcard
    # character matches any number of any characters. This is similar to
    # ".*" in regular regex context.
    #
    # In the IAM Principal ARN format
    # (*arn:partition:iam:::resource-type/resource-path/resource-name*),
    # valid resource-type values include **user/**, **group/**, or
    # **role/**. The "?" and "*" characters are allowed only after the
    # resource-type in the resource-id segment. You can use special
    # characters anywhere within the resource-id.
    #
    # The "*" character also matches the "/" character, allowing paths to be
    # formed *within* the resource-id. For example,
    # *arn:aws:iam:::role/*****/ResourceName_?* matches both
    # *arn:aws:iam:::role/pathA/pathB/ResourceName_1* and
    # *arn:aws:iam:::role/pathA/ResourceName_1*.
    member principal_arn : ::String, "PrincipalARN", required: true

    # **Required.**
    # The principal type. The supported value is `IAM` if you use a fully
    # defined Amazon Resource Name (ARN), or `IAM_PATTERN` if you use an ARN
    # with no `accountID`, with or without wildcard characters.
    member principal_type : (AWS::ServiceCatalog::PrincipalType | ::String), "PrincipalType", converter: AWS::ServiceCatalog::Converters::PrincipalType, required: true

    define_shape_methods
  end

  class AssociatePrincipalWithPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateProductWithPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The identifier of the source portfolio.
    member source_portfolio_id : ::String, "SourcePortfolioId"

    define_shape_methods
  end

  class AssociateProductWithPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateServiceActionWithProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests from the same Amazon Web Services account use the
    # same idempotency token, the same response is returned for each
    # repeated request.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class AssociateServiceActionWithProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class AssociateTagOptionWithResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifier.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The TagOption identifier.
    member tag_option_id : ::String, "TagOptionId", required: true

    define_shape_methods
  end

  class AssociateTagOptionWithResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class BatchAssociateServiceActionWithProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One or more associations, each consisting of the Action ID, the
    # Product ID, and the Provisioning Artifact ID.
    member service_action_associations : ::Array(AWS::ServiceCatalog::ServiceActionAssociation), "ServiceActionAssociations", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class BatchAssociateServiceActionWithProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains a list of errors, along with information to
    # help you identify the self-service action.
    member failed_service_action_associations : ::Array(AWS::ServiceCatalog::FailedServiceActionAssociation), "FailedServiceActionAssociations"

    define_shape_methods
  end

  class BatchDisassociateServiceActionFromProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # One or more associations, each consisting of the Action ID, the
    # Product ID, and the Provisioning Artifact ID.
    member service_action_associations : ::Array(AWS::ServiceCatalog::ServiceActionAssociation), "ServiceActionAssociations", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class BatchDisassociateServiceActionFromProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object that contains a list of errors, along with information to
    # help you identify the self-service action.
    member failed_service_action_associations : ::Array(AWS::ServiceCatalog::FailedServiceActionAssociation), "FailedServiceActionAssociations"

    define_shape_methods
  end

  # Information about a budget.
  class BudgetDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Name of the associated budget.
    member budget_name : ::String, "BudgetName"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ChangeAction, ChangeAction,
    {Add, "ADD", ""},
    {Modify, "MODIFY", ""},
    {Remove, "REMOVE", ""},
  )

  # Information about a CloudWatch dashboard.
  class CloudWatchDashboard
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the CloudWatch dashboard.
    member name : ::String, "Name"

    define_shape_methods
  end

  # The subtype containing details about the Codestar connection `Type`.
  class CodeStarParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The CodeStar ARN, which is the connection between Service Catalog and
    # the external repository.
    member connection_arn : ::String, "ConnectionArn", required: true

    # **Required.**
    # The specific repository where the product’s artifact-to-be-synced
    # resides, formatted as "Account/Repo."
    member repository : ::String, "Repository", required: true

    # **Required.**
    # The specific branch where the artifact resides.
    member branch : ::String, "Branch", required: true

    # **Required.**
    # The absolute path wehre the artifact resides within the repo and
    # branch, formatted as "folder/file.json."
    member artifact_path : ::String, "ArtifactPath", required: true

    define_shape_methods
  end

  # Information about a constraint.
  class ConstraintDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the constraint.
    member constraint_id : ::String, "ConstraintId"

    # The type of constraint.
    #
    # - `LAUNCH`
    # - `NOTIFICATION`
    # - STACKSET
    # - `TEMPLATE`
    member type_ : ::String, "Type"

    # The description of the constraint.
    member description : ::String, "Description"

    # The owner of the constraint.
    member owner : ::String, "Owner"

    # The identifier of the product the constraint applies to. Note that a
    # constraint applies to a specific instance of a product within a
    # certain portfolio.
    member product_id : ::String, "ProductId"

    # The identifier of the portfolio the product resides in. The constraint
    # applies only to the instance of the product that lives within this
    # portfolio.
    member portfolio_id : ::String, "PortfolioId"

    define_shape_methods
  end

  # Summary information about a constraint.
  class ConstraintSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The type of constraint.
    #
    # - `LAUNCH`
    # - `NOTIFICATION`
    # - STACKSET
    # - `TEMPLATE`
    member type_ : ::String, "Type"

    # The description of the constraint.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::CopyOption, CopyOption,
    {CopyTags, "CopyTags", ""},
  )

  class CopyProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The Amazon Resource Name (ARN) of the source product.
    member source_product_arn : ::String, "SourceProductArn", required: true

    # The identifier of the target product. By default, a new product is
    # created.
    member target_product_id : ::String, "TargetProductId"

    # A name for the target product. The default is the name of the source
    # product.
    member target_product_name : ::String, "TargetProductName"

    # The identifiers of the provisioning artifacts (also known as versions)
    # of the product to copy. By default, all provisioning artifacts are
    # copied.
    member source_provisioning_artifact_identifiers : ::Array(::Hash((AWS::ServiceCatalog::ProvisioningArtifactPropertyName | ::String), ::String)), "SourceProvisioningArtifactIdentifiers", converter: ::JSON::ArrayConverter(AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ProvisioningArtifactPropertyName, AWS::JSON::IdentityConverter(::String)))

    # The copy options. If the value is `CopyTags`, the tags from the source
    # product are copied to the target product.
    member copy_options : ::Array((AWS::ServiceCatalog::CopyOption | ::String)), "CopyOptions", converter: ::JSON::ArrayConverter(AWS::ServiceCatalog::Converters::CopyOption)

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CopyProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token to use to track the progress of the operation.
    member copy_product_token : ::String, "CopyProductToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::CopyProductStatus, CopyProductStatus,
    {Succeeded, "SUCCEEDED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Failed, "FAILED", ""},
  )

  class CreateConstraintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The constraint parameters, in JSON format. The syntax depends on the
    # constraint type as follows:
    #
    # LAUNCH
    #
    # You are required to specify either the `RoleArn` or the
    # `LocalRoleName` but can't use both.
    #
    # Specify the `RoleArn` property as follows:
    #
    # `{"RoleArn" : "arn:aws:iam::123456789012:role/LaunchRole"}`
    #
    # Specify the `LocalRoleName` property as follows:
    #
    # `{"LocalRoleName": "SCBasicLaunchRole"}`
    #
    # If you specify the `LocalRoleName` property, when an account uses the
    # launch constraint, the IAM role with that name in the account will be
    # used. This allows launch-role constraints to be account-agnostic so
    # the administrator can create fewer resources per shared account.
    #
    # **Note:**
    #
    # The given role name must exist in the account used to create the
    # launch constraint and the account of the user who launches a product
    # with this launch constraint.
    #
    # You cannot have both a `LAUNCH` and a `STACKSET` constraint.
    #
    # You also cannot have more than one `LAUNCH` constraint on a product
    # and portfolio.
    #
    # NOTIFICATION
    #
    # Specify the `NotificationArns` property as follows:
    #
    # `{"NotificationArns" : ["arn:aws:sns:us-east-1:123456789012:Topic"]}`
    #
    # RESOURCE_UPDATE
    #
    # Specify the `TagUpdatesOnProvisionedProduct` property as follows:
    #
    # `{"Version":"2.0","Properties":{"TagUpdateOnProvisionedProduct":"String"}}`
    #
    # The `TagUpdatesOnProvisionedProduct` property accepts a string value
    # of `ALLOWED` or `NOT_ALLOWED`.
    #
    # STACKSET
    #
    # Specify the `Parameters` property as follows:
    #
    # `{"Version": "String", "Properties": {"AccountList": [ "String" ],
    # "RegionList": [ "String" ], "AdminRole": "String", "ExecutionRole":
    # "String"}}`
    #
    # You cannot have both a `LAUNCH` and a `STACKSET` constraint.
    #
    # You also cannot have more than one `STACKSET` constraint on a product
    # and portfolio.
    #
    # Products with a `STACKSET` constraint will launch an CloudFormation
    # stack set.
    #
    # TEMPLATE
    #
    # Specify the `Rules` property. For more information, see [Template
    # Constraint
    # Rules](http://docs.aws.amazon.com/servicecatalog/latest/adminguide/reference-template_constraint_rules.html).
    member parameters : ::String, "Parameters", required: true

    # **Required.**
    # The type of constraint.
    #
    # - `LAUNCH`
    # - `NOTIFICATION`
    # - `RESOURCE_UPDATE`
    # - `STACKSET`
    # - `TEMPLATE`
    member type_ : ::String, "Type", required: true

    # The description of the constraint.
    member description : ::String, "Description"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateConstraintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the constraint.
    member constraint_detail : AWS::ServiceCatalog::ConstraintDetail, "ConstraintDetail"

    # The constraint parameters.
    member constraint_parameters : ::String, "ConstraintParameters"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    define_shape_methods
  end

  class CreatePortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The name to use for display purposes.
    member display_name : ::String, "DisplayName", required: true

    # The description of the portfolio.
    member description : ::String, "Description"

    # **Required.**
    # The name of the portfolio provider.
    member provider_name : ::String, "ProviderName", required: true

    # One or more tags.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreatePortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolio.
    member portfolio_detail : AWS::ServiceCatalog::PortfolioDetail, "PortfolioDetail"

    # Information about the tags associated with the portfolio.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    define_shape_methods
  end

  class CreatePortfolioShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The Amazon Web Services account ID. For example, `123456789012`.
    member account_id : ::String, "AccountId"

    # The organization node to whom you are going to share. When you pass
    # `OrganizationNode`, it creates `PortfolioShare` for all of the Amazon
    # Web Services accounts that are associated to the `OrganizationNode`.
    # The output returns a `PortfolioShareToken`, which enables the
    # administrator to monitor the status of the `PortfolioShare` creation
    # process.
    member organization_node : AWS::ServiceCatalog::OrganizationNode, "OrganizationNode"

    # Enables or disables `TagOptions` sharing when creating the portfolio
    # share. If this flag is not provided, TagOptions sharing is disabled.
    member share_tag_options : ::Bool, "ShareTagOptions"

    # This parameter is only supported for portfolios with an
    # **OrganizationalNode** Type of `ORGANIZATION` or
    # `ORGANIZATIONAL_UNIT`.
    #
    # Enables or disables `Principal` sharing when creating the portfolio
    # share. If you do **not** provide this flag, principal sharing is
    # disabled.
    #
    # When you enable Principal Name Sharing for a portfolio share, the
    # share recipient account end users with a principal that matches any of
    # the associated IAM patterns can provision products from the portfolio.
    # Once shared, the share recipient can view associations of
    # `PrincipalType`: `IAM_PATTERN` on their portfolio. You can create the
    # principals in the recipient account before or after creating the
    # share.
    member share_principals : ::Bool, "SharePrincipals"

    define_shape_methods
  end

  class CreatePortfolioShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The portfolio shares a unique identifier that only returns if the
    # portfolio is shared to an organization node.
    member portfolio_share_token : ::String, "PortfolioShareToken"

    define_shape_methods
  end

  class CreateProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The name of the product.
    member name : ::String, "Name", required: true

    # **Required.**
    # The owner of the product.
    member owner : ::String, "Owner", required: true

    # The description of the product.
    member description : ::String, "Description"

    # The distributor of the product.
    member distributor : ::String, "Distributor"

    # The support information about the product.
    member support_description : ::String, "SupportDescription"

    # The contact email for product support.
    member support_email : ::String, "SupportEmail"

    # The contact URL for product support.
    #
    # `^https?:\/\//`/ is the pattern used to validate SupportUrl.
    member support_url : ::String, "SupportUrl"

    # **Required.**
    # The type of product.
    member product_type : (AWS::ServiceCatalog::ProductType | ::String), "ProductType", converter: AWS::ServiceCatalog::Converters::ProductType, required: true

    # One or more tags.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # The configuration of the provisioning artifact.
    member provisioning_artifact_parameters : AWS::ServiceCatalog::ProvisioningArtifactProperties, "ProvisioningArtifactParameters"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # Specifies connection details for the created product and syncs the
    # product to the connection source artifact. This automatically manages
    # the product's artifacts based on changes to the source. The
    # `SourceConnection` parameter consists of the following sub-fields.
    #
    # - `Type`
    # - `ConnectionParamters`
    member source_connection : AWS::ServiceCatalog::SourceConnection, "SourceConnection"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product view.
    member product_view_detail : AWS::ServiceCatalog::ProductViewDetail, "ProductViewDetail"

    # Information about the provisioning artifact.
    member provisioning_artifact_detail : AWS::ServiceCatalog::ProvisioningArtifactDetail, "ProvisioningArtifactDetail"

    # Information about the tags associated with the product.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    define_shape_methods
  end

  class CreateProvisionedProductPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The name of the plan.
    member plan_name : ::String, "PlanName", required: true

    # **Required.**
    # The plan type.
    member plan_type : (AWS::ServiceCatalog::ProvisionedProductPlanType | ::String), "PlanType", converter: AWS::ServiceCatalog::Converters::ProvisionedProductPlanType, required: true

    # Passed to CloudFormation. The SNS topic ARNs to which to publish
    # stack-related events.
    member notification_arns : ::Array(::String), "NotificationArns"

    # The path identifier of the product. This value is optional if the
    # product has a default path, and required if the product has more than
    # one path. To list the paths for a product, use ListLaunchPaths.
    member path_id : ::String, "PathId"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # A user-friendly name for the provisioned product. This value must be
    # unique for the Amazon Web Services account and cannot be updated after
    # the product is provisioned.
    member provisioned_product_name : ::String, "ProvisionedProductName", required: true

    # **Required.**
    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # Parameters specified by the administrator that are required for
    # provisioning the product.
    member provisioning_parameters : ::Array(AWS::ServiceCatalog::UpdateProvisioningParameter), "ProvisioningParameters"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    # One or more tags.
    #
    # If the plan is for an existing provisioned product, the product must
    # have a `RESOURCE_UPDATE` constraint with
    # `TagUpdatesOnProvisionedProduct` set to `ALLOWED` to allow tag
    # updates.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProvisionedProductPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the plan.
    member plan_name : ::String, "PlanName"

    # The plan identifier.
    member plan_id : ::String, "PlanId"

    # The product identifier.
    member provision_product_id : ::String, "ProvisionProductId"

    # The user-friendly name of the provisioned product.
    member provisioned_product_name : ::String, "ProvisionedProductName"

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    define_shape_methods
  end

  class CreateProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The configuration for the provisioning artifact.
    member parameters : AWS::ServiceCatalog::ProvisioningArtifactProperties, "Parameters", required: true

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioning artifact.
    member provisioning_artifact_detail : AWS::ServiceCatalog::ProvisioningArtifactDetail, "ProvisioningArtifactDetail"

    # Specify the template source with one of the following options, but not
    # both. Keys accepted: [ `LoadTemplateFromURL`, `ImportFromPhysicalId`
    # ].
    #
    # Use the URL of the CloudFormation template in Amazon S3 or GitHub in
    # JSON format.
    #
    # `LoadTemplateFromURL`
    #
    # Use the URL of the CloudFormation template in Amazon S3 or GitHub in
    # JSON format.
    #
    # `ImportFromPhysicalId`
    #
    # Use the physical id of the resource that contains the template;
    # currently supports CloudFormation stack ARN.
    member info : ::Hash(::String, ::String), "Info"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    define_shape_methods
  end

  class CreateServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action name.
    member name : ::String, "Name", required: true

    # **Required.**
    # The service action definition type. For example, `SSM_AUTOMATION`.
    member definition_type : (AWS::ServiceCatalog::ServiceActionDefinitionType | ::String), "DefinitionType", converter: AWS::ServiceCatalog::Converters::ServiceActionDefinitionType, required: true

    # **Required.**
    # The self-service action definition. Can be one of the following:
    #
    # Name
    #
    # The name of the Amazon Web Services Systems Manager document (SSM
    # document). For example, `AWS-RestartEC2Instance`.
    #
    # If you are using a shared SSM document, you must provide the ARN
    # instead of the name.
    #
    # Version
    #
    # The Amazon Web Services Systems Manager automation document version.
    # For example, `"Version": "1"`
    #
    # AssumeRole
    #
    # The Amazon Resource Name (ARN) of the role that performs the
    # self-service actions on your behalf. For example, `"AssumeRole":
    # "arn:aws:iam::12345678910:role/ActionRole"`.
    #
    # To reuse the provisioned product launch role, set to `"AssumeRole":
    # "LAUNCH_ROLE"`.
    #
    # Parameters
    #
    # The list of parameters in JSON format.
    #
    # For example: `[{\"Name\":\"InstanceId\",\"Type\":\"TARGET\"}]` or
    # `[{\"Name\":\"InstanceId\",\"Type\":\"TEXT_VALUE\"}]`.
    member definition : ::Hash((AWS::ServiceCatalog::ServiceActionDefinitionKey | ::String), ::String), "Definition", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ServiceActionDefinitionKey, AWS::JSON::IdentityConverter(::String)), required: true

    # The self-service action description.
    member description : ::String, "Description"

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class CreateServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object containing information about the self-service action.
    member service_action_detail : AWS::ServiceCatalog::ServiceActionDetail, "ServiceActionDetail"

    define_shape_methods
  end

  class CreateTagOptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The TagOption key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The TagOption value.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  class CreateTagOptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the TagOption.
    member tag_option_detail : AWS::ServiceCatalog::TagOptionDetail, "TagOptionDetail"

    define_shape_methods
  end

  class DeleteConstraintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The identifier of the constraint.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteConstraintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeletePortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeletePortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeletePortfolioShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The Amazon Web Services account ID.
    member account_id : ::String, "AccountId"

    # The organization node to whom you are going to stop sharing.
    member organization_node : AWS::ServiceCatalog::OrganizationNode, "OrganizationNode"

    define_shape_methods
  end

  class DeletePortfolioShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The portfolio share unique identifier. This will only be returned if
    # delete is made to an organization node.
    member portfolio_share_token : ::String, "PortfolioShareToken"

    define_shape_methods
  end

  class DeleteProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProvisionedProductPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The plan identifier.
    member plan_id : ::String, "PlanId", required: true

    # If set to true, Service Catalog stops managing the specified
    # provisioned product even if it cannot delete the underlying resources.
    member ignore_errors : ::Bool, "IgnoreErrors"

    define_shape_methods
  end

  class DeleteProvisionedProductPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    define_shape_methods
  end

  class DeleteProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member id : ::String, "Id", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests from the same Amazon Web Services account use the
    # same idempotency token, the same response is returned for each
    # repeated request.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DeleteServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DeleteTagOptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The TagOption identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DeleteTagOptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DescribeConstraintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The identifier of the constraint.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeConstraintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the constraint.
    member constraint_detail : AWS::ServiceCatalog::ConstraintDetail, "ConstraintDetail"

    # The constraint parameters.
    member constraint_parameters : ::String, "ConstraintParameters"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    define_shape_methods
  end

  class DescribeCopyProductStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The token for the copy product operation. This token is returned by
    # CopyProduct.
    member copy_product_token : ::String, "CopyProductToken", required: true

    define_shape_methods
  end

  class DescribeCopyProductStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the copy product operation.
    member copy_product_status : (AWS::ServiceCatalog::CopyProductStatus | ::String), "CopyProductStatus", converter: AWS::ServiceCatalog::Converters::CopyProductStatus

    # The identifier of the copied product.
    member target_product_id : ::String, "TargetProductId"

    # The status message.
    member status_detail : ::String, "StatusDetail"

    define_shape_methods
  end

  class DescribePortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribePortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolio.
    member portfolio_detail : AWS::ServiceCatalog::PortfolioDetail, "PortfolioDetail"

    # Information about the tags associated with the portfolio.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # Information about the TagOptions associated with the portfolio.
    member tag_options : ::Array(AWS::ServiceCatalog::TagOptionDetail), "TagOptions"

    # Information about the associated budgets.
    member budgets : ::Array(AWS::ServiceCatalog::BudgetDetail), "Budgets"

    define_shape_methods
  end

  class DescribePortfolioShareStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The token for the portfolio share operation. This token is returned
    # either by CreatePortfolioShare or by DeletePortfolioShare.
    member portfolio_share_token : ::String, "PortfolioShareToken", required: true

    define_shape_methods
  end

  class DescribePortfolioShareStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token for the portfolio share operation. For example,
    # `share-6v24abcdefghi`.
    member portfolio_share_token : ::String, "PortfolioShareToken"

    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId"

    # Organization node identifier. It can be either account id,
    # organizational unit id or organization id.
    member organization_node_value : ::String, "OrganizationNodeValue"

    # Status of the portfolio share operation.
    member status : (AWS::ServiceCatalog::ShareStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::ShareStatus

    # Information about the portfolio share operation.
    member share_details : AWS::ServiceCatalog::ShareDetails, "ShareDetails"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::DescribePortfolioShareType, DescribePortfolioShareType,
    {Account, "ACCOUNT", ""},
    {Organization, "ORGANIZATION", ""},
    {OrganizationalUnit, "ORGANIZATIONAL_UNIT", ""},
    {OrganizationMemberAccount, "ORGANIZATION_MEMBER_ACCOUNT", ""},
  )

  class DescribePortfolioSharesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The unique identifier of the portfolio for which shares will be
    # retrieved.
    member portfolio_id : ::String, "PortfolioId", required: true

    # **Required.**
    # The type of portfolio share to summarize. This field acts as a filter
    # on the type of portfolio share, which can be one of the following:
    #
    # 1. `ACCOUNT` - Represents an external account to account share.
    #
    # 2. `ORGANIZATION` - Represents a share to an organization. This share
    # is available to every account in the organization.
    #
    # 3. `ORGANIZATIONAL_UNIT` - Represents a share to an organizational
    # unit.
    #
    # 4. `ORGANIZATION_MEMBER_ACCOUNT` - Represents a share to an account in
    # the organization.
    member type_ : (AWS::ServiceCatalog::DescribePortfolioShareType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::DescribePortfolioShareType, required: true

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class DescribePortfolioSharesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    # Summaries about each of the portfolio shares.
    member portfolio_share_details : ::Array(AWS::ServiceCatalog::PortfolioShareDetail), "PortfolioShareDetails"

    define_shape_methods
  end

  class DescribeProductAsAdminRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The product identifier.
    member id : ::String, "Id"

    # The product name.
    member name : ::String, "Name"

    # The unique identifier of the shared portfolio that the specified
    # product is associated with.
    #
    # You can provide this parameter to retrieve the shared TagOptions
    # associated with the product. If this parameter is provided and if
    # TagOptions sharing is enabled in the portfolio share, the API returns
    # both local and shared TagOptions associated with the product.
    # Otherwise only local TagOptions will be returned.
    member source_portfolio_id : ::String, "SourcePortfolioId"

    define_shape_methods
  end

  class DescribeProductAsAdminResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product view.
    member product_view_detail : AWS::ServiceCatalog::ProductViewDetail, "ProductViewDetail"

    # Information about the provisioning artifacts (also known as versions)
    # for the specified product.
    member provisioning_artifact_summaries : ::Array(AWS::ServiceCatalog::ProvisioningArtifactSummary), "ProvisioningArtifactSummaries"

    # Information about the tags associated with the product.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # Information about the TagOptions associated with the product.
    member tag_options : ::Array(AWS::ServiceCatalog::TagOptionDetail), "TagOptions"

    # Information about the associated budgets.
    member budgets : ::Array(AWS::ServiceCatalog::BudgetDetail), "Budgets"

    define_shape_methods
  end

  class DescribeProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The product identifier.
    member id : ::String, "Id"

    # The product name.
    member name : ::String, "Name"

    define_shape_methods
  end

  class DescribeProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the product view.
    member product_view_summary : AWS::ServiceCatalog::ProductViewSummary, "ProductViewSummary"

    # Information about the provisioning artifacts for the specified
    # product.
    member provisioning_artifacts : ::Array(AWS::ServiceCatalog::ProvisioningArtifact), "ProvisioningArtifacts"

    # Information about the associated budgets.
    member budgets : ::Array(AWS::ServiceCatalog::BudgetDetail), "Budgets"

    # Information about the associated launch paths.
    member launch_paths : ::Array(AWS::ServiceCatalog::LaunchPath), "LaunchPaths"

    define_shape_methods
  end

  class DescribeProductViewRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product view identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeProductViewResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the product.
    member product_view_summary : AWS::ServiceCatalog::ProductViewSummary, "ProductViewSummary"

    # Information about the provisioning artifacts for the product.
    member provisioning_artifacts : ::Array(AWS::ServiceCatalog::ProvisioningArtifact), "ProvisioningArtifacts"

    define_shape_methods
  end

  # DescribeProvisionedProductAPI input structure.
  #
  # AcceptLanguage - [Optional] The language code for localization.
  #
  # Id - [Optional] The provisioned product identifier.
  #
  # Name - [Optional] Another provisioned product identifier. Customers must
  # provide either Id or Name.
  class DescribeProvisionedProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The provisioned product identifier. You must provide the name or ID,
    # but not both.
    #
    # If you do not provide a name or ID, or you provide both name and ID,
    # an `InvalidParametersException` will occur.
    member id : ::String, "Id"

    # The name of the provisioned product. You must provide the name or ID,
    # but not both.
    #
    # If you do not provide a name or ID, or you provide both name and ID,
    # an `InvalidParametersException` will occur.
    member name : ::String, "Name"

    define_shape_methods
  end

  class DescribeProvisionedProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioned product.
    member provisioned_product_detail : AWS::ServiceCatalog::ProvisionedProductDetail, "ProvisionedProductDetail"

    # Any CloudWatch dashboards that were created when provisioning the
    # product.
    member cloud_watch_dashboards : ::Array(AWS::ServiceCatalog::CloudWatchDashboard), "CloudWatchDashboards"

    define_shape_methods
  end

  class DescribeProvisionedProductPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The plan identifier.
    member plan_id : ::String, "PlanId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class DescribeProvisionedProductPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the plan.
    member provisioned_product_plan_details : AWS::ServiceCatalog::ProvisionedProductPlanDetails, "ProvisionedProductPlanDetails"

    # Information about the resource changes that will occur when the plan
    # is executed.
    member resource_changes : ::Array(AWS::ServiceCatalog::ResourceChange), "ResourceChanges"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class DescribeProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The provisioning artifact name.
    member provisioning_artifact_name : ::String, "ProvisioningArtifactName"

    # The product name.
    member product_name : ::String, "ProductName"

    # Indicates whether a verbose level of detail is enabled.
    member verbose : ::Bool, "Verbose"

    # Indicates if the API call response does or does not include additional
    # details about the provisioning parameters.
    member include_provisioning_artifact_parameters : ::Bool, "IncludeProvisioningArtifactParameters"

    define_shape_methods
  end

  class DescribeProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioning artifact.
    member provisioning_artifact_detail : AWS::ServiceCatalog::ProvisioningArtifactDetail, "ProvisioningArtifactDetail"

    # The URL of the CloudFormation template in Amazon S3 or GitHub in JSON
    # format.
    member info : ::Hash(::String, ::String), "Info"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    # Information about the parameters used to provision the product.
    member provisioning_artifact_parameters : ::Array(AWS::ServiceCatalog::ProvisioningArtifactParameter), "ProvisioningArtifactParameters"

    define_shape_methods
  end

  class DescribeProvisioningParametersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The product identifier. You must provide the product name or ID, but
    # not both.
    member product_id : ::String, "ProductId"

    # The name of the product. You must provide the name or ID, but not
    # both.
    member product_name : ::String, "ProductName"

    # The identifier of the provisioning artifact. You must provide the name
    # or ID, but not both.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The name of the provisioning artifact. You must provide the name or
    # ID, but not both.
    member provisioning_artifact_name : ::String, "ProvisioningArtifactName"

    # The path identifier of the product. This value is optional if the
    # product has a default path, and required if the product has more than
    # one path. To list the paths for a product, use ListLaunchPaths. You
    # must provide the name or ID, but not both.
    member path_id : ::String, "PathId"

    # The name of the path. You must provide the name or ID, but not both.
    member path_name : ::String, "PathName"

    define_shape_methods
  end

  class DescribeProvisioningParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the parameters used to provision the product.
    member provisioning_artifact_parameters : ::Array(AWS::ServiceCatalog::ProvisioningArtifactParameter), "ProvisioningArtifactParameters"

    # Information about the constraints used to provision the product.
    member constraint_summaries : ::Array(AWS::ServiceCatalog::ConstraintSummary), "ConstraintSummaries"

    # Any additional metadata specifically related to the provisioning of
    # the product. For example, see the `Version` field of the
    # CloudFormation template.
    member usage_instructions : ::Array(AWS::ServiceCatalog::UsageInstruction), "UsageInstructions"

    # Information about the TagOptions associated with the resource.
    member tag_options : ::Array(AWS::ServiceCatalog::TagOptionSummary), "TagOptions"

    # An object that contains information about preferences, such as Regions
    # and accounts, for the provisioning artifact.
    member provisioning_artifact_preferences : AWS::ServiceCatalog::ProvisioningArtifactPreferences, "ProvisioningArtifactPreferences"

    # **Deprecated.** This property is deprecated and returns the Id and
    # Description of the Provisioning Artifact. Use
    # ProvisioningArtifactOutputKeys instead to get the Keys and
    # Descriptions of the outputs.
    #
    # The output of the provisioning artifact.
    member provisioning_artifact_outputs : ::Array(AWS::ServiceCatalog::ProvisioningArtifactOutput), "ProvisioningArtifactOutputs"

    # A list of the keys and descriptions of the outputs. These outputs can
    # be referenced from a provisioned product launched from this
    # provisioning artifact.
    member provisioning_artifact_output_keys : ::Array(AWS::ServiceCatalog::ProvisioningArtifactOutput), "ProvisioningArtifactOutputKeys"

    define_shape_methods
  end

  class DescribeRecordRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The record identifier of the provisioned product. This identifier is
    # returned by the request operation.
    member id : ::String, "Id", required: true

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class DescribeRecordResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    # Information about the product created as the result of a request. For
    # example, the output for a CloudFormation-backed product that creates
    # an S3 bucket would include the S3 bucket URL.
    member record_outputs : ::Array(AWS::ServiceCatalog::RecordOutput), "RecordOutputs"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class DescribeServiceActionExecutionParametersRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the provisioned product.
    member provisioned_product_id : ::String, "ProvisionedProductId", required: true

    # **Required.**
    # The self-service action identifier.
    member service_action_id : ::String, "ServiceActionId", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class DescribeServiceActionExecutionParametersResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameters of the self-service action.
    member service_action_parameters : ::Array(AWS::ServiceCatalog::ExecutionParameter), "ServiceActionParameters"

    define_shape_methods
  end

  class DescribeServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action identifier.
    member id : ::String, "Id", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class DescribeServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Detailed information about the self-service action.
    member service_action_detail : AWS::ServiceCatalog::ServiceActionDetail, "ServiceActionDetail"

    define_shape_methods
  end

  class DescribeTagOptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The TagOption identifier.
    member id : ::String, "Id", required: true

    define_shape_methods
  end

  class DescribeTagOptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the TagOption.
    member tag_option_detail : AWS::ServiceCatalog::TagOptionDetail, "TagOptionDetail"

    define_shape_methods
  end

  class DisableAWSOrganizationsAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisableAWSOrganizationsAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateBudgetFromResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The name of the budget you want to disassociate.
    member budget_name : ::String, "BudgetName", required: true

    # **Required.**
    # The resource identifier you want to disassociate from. Either a
    # portfolio-id or a product-id.
    member resource_id : ::String, "ResourceId", required: true

    define_shape_methods
  end

  class DisassociateBudgetFromResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociatePrincipalFromPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # **Required.**
    # The ARN of the principal (user, role, or group). This field allows an
    # ARN with no `accountID` with or without wildcard characters if
    # `PrincipalType` is `IAM_PATTERN`.
    member principal_arn : ::String, "PrincipalARN", required: true

    # The supported value is `IAM` if you use a fully defined ARN, or
    # `IAM_PATTERN` if you specify an `IAM` ARN with no AccountId, with or
    # without wildcard characters.
    member principal_type : (AWS::ServiceCatalog::PrincipalType | ::String), "PrincipalType", converter: AWS::ServiceCatalog::Converters::PrincipalType

    define_shape_methods
  end

  class DisassociatePrincipalFromPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateProductFromPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    define_shape_methods
  end

  class DisassociateProductFromPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateServiceActionFromProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests from the same Amazon Web Services account use the
    # same idempotency token, the same response is returned for each
    # repeated request.
    member idempotency_token : ::String, "IdempotencyToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class DisassociateServiceActionFromProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class DisassociateTagOptionFromResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The resource identifier.
    member resource_id : ::String, "ResourceId", required: true

    # **Required.**
    # The TagOption identifier.
    member tag_option_id : ::String, "TagOptionId", required: true

    define_shape_methods
  end

  class DisassociateTagOptionFromResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct DuplicateResourceExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource is a duplicate.
  class DuplicateResourceException < ServiceError
    cbor_error DuplicateResourceExceptionPayload, message: message
  end

  class EnableAWSOrganizationsAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class EnableAWSOrganizationsAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  # The ID for the provisioned product resources that are part of a resource
  # group.
  class EngineWorkflowResourceIdentifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The unique key-value pair for a tag that identifies provisioned
    # product resources.
    member unique_tag : AWS::ServiceCatalog::UniqueTagResourceIdentifier, "UniqueTag"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::EngineWorkflowStatus, EngineWorkflowStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::EvaluationType, EvaluationType,
    {Static, "STATIC", ""},
    {Dynamic, "DYNAMIC", ""},
  )

  class ExecuteProvisionedProductPlanRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The plan identifier.
    member plan_id : ::String, "PlanId", required: true

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExecuteProvisionedProductPlanResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the result of provisioning the product.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  class ExecuteProvisionedProductServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The identifier of the provisioned product.
    member provisioned_product_id : ::String, "ProvisionedProductId", required: true

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId", required: true

    # **Required.**
    # An idempotency token that uniquely identifies the execute request.
    member execute_token : ::String, "ExecuteToken", required: true

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # A map of all self-service action parameters and their values. If a
    # provided parameter is of a special type, such as `TARGET`, the
    # provided value will override the default value generated by Service
    # Catalog. If the parameters field is not provided, no additional
    # parameters are passed and default values will be used for any special
    # parameters such as `TARGET`.
    member parameters : ::Hash(::String, ::Array(::String)), "Parameters"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @execute_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ExecuteProvisionedProductServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object containing detailed information about the result of
    # provisioning the product.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  # Details of an execution parameter value that is passed to a self-service
  # action when executed on a provisioned product.
  class ExecutionParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the execution parameter.
    member name : ::String, "Name"

    # The execution parameter type.
    member type_ : ::String, "Type"

    # The default values for the execution parameter.
    member default_values : ::Array(::String), "DefaultValues"

    define_shape_methods
  end

  # An object containing information about the error, along with identifying
  # information about the self-service action and its associations.
  class FailedServiceActionAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId"

    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId"

    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The error code. Valid values are listed below.
    member error_code : (AWS::ServiceCatalog::ServiceActionAssociationErrorCode | ::String), "ErrorCode", converter: AWS::ServiceCatalog::Converters::ServiceActionAssociationErrorCode

    # A text description of the error.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  class GetAWSOrganizationsAccessStatusRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class GetAWSOrganizationsAccessStatusResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The status of the portfolio share feature.
    member access_status : (AWS::ServiceCatalog::AccessStatus | ::String), "AccessStatus", converter: AWS::ServiceCatalog::Converters::AccessStatus

    define_shape_methods
  end

  class GetProvisionedProductOutputsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The identifier of the provisioned product that you want the outputs
    # from.
    member provisioned_product_id : ::String, "ProvisionedProductId"

    # The name of the provisioned product that you want the outputs from.
    member provisioned_product_name : ::String, "ProvisionedProductName"

    # The list of keys that the API should return with their values. If none
    # are provided, the API will return all outputs of the provisioned
    # product.
    member output_keys : ::Array(::String), "OutputKeys"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class GetProvisionedProductOutputsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product created as the result of a request. For
    # example, the output for a CloudFormation-backed product that creates
    # an S3 bucket would include the S3 bucket URL.
    member outputs : ::Array(AWS::ServiceCatalog::RecordOutput), "Outputs"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ImportAsProvisionedProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # **Required.**
    # The user-friendly name of the provisioned product. The value must be
    # unique for the Amazon Web Services account. The name cannot be updated
    # after the product is provisioned.
    member provisioned_product_name : ::String, "ProvisionedProductName", required: true

    # **Required.**
    # The unique identifier of the resource to be imported. It only
    # currently supports CloudFormation stack IDs.
    member physical_id : ::String, "PhysicalId", required: true

    # **Required.**
    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ImportAsProvisionedProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  struct InvalidParametersExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # One or more parameters provided to the operation are not valid.
  class InvalidParametersException < ServiceError
    cbor_error InvalidParametersExceptionPayload, message: message
  end

  struct InvalidStateExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An attempt was made to modify a resource that is in a state that is not
  # valid. Check your resources to ensure that they are in valid states
  # before retrying the operation.
  class InvalidStateException < ServiceError
    cbor_error InvalidStateExceptionPayload, message: message
  end

  # Provides details about the product's connection sync and contains the
  # following sub-fields.
  #
  # - `LastSyncTime`
  # - `LastSyncStatus`
  # - `LastSyncStatusMessage`
  # - `LastSuccessfulSyncTime`
  # - `LastSuccessfulSyncProvisioningArtifactID`
  class LastSync
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The time of the last attempted sync from the repository to the Service
    # Catalog product.
    member last_sync_time : ::Time, "LastSyncTime", converter: AWS::JSON::EpochSecondsConverter

    # The current status of the sync. Responses include `SUCCEEDED` or
    # `FAILED`.
    member last_sync_status : (AWS::ServiceCatalog::LastSyncStatus | ::String), "LastSyncStatus", converter: AWS::ServiceCatalog::Converters::LastSyncStatus

    # The sync's status message.
    member last_sync_status_message : ::String, "LastSyncStatusMessage"

    # The time of the latest successful sync from the source repo artifact
    # to the Service Catalog product.
    member last_successful_sync_time : ::Time, "LastSuccessfulSyncTime", converter: AWS::JSON::EpochSecondsConverter

    # The ProvisioningArtifactID of the ProvisioningArtifact created from
    # the latest successful sync.
    member last_successful_sync_provisioning_artifact_id : ::String, "LastSuccessfulSyncProvisioningArtifactId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::LastSyncStatus, LastSyncStatus,
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # A launch path object.
  class LaunchPath
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the launch path.
    member id : ::String, "Id"

    # The name of the launch path.
    member name : ::String, "Name"

    define_shape_methods
  end

  # Summary information about a product path for a user.
  class LaunchPathSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the product path.
    member id : ::String, "Id"

    # The constraints on the portfolio-product relationship.
    member constraint_summaries : ::Array(AWS::ServiceCatalog::ConstraintSummary), "ConstraintSummaries"

    # The tags associated with this product path.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # The name of the portfolio that contains the product.
    member name : ::String, "Name"

    define_shape_methods
  end

  struct LimitExceededExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The current limits of the service would have been exceeded by this
  # operation. Decrease your resource use or increase your service limits
  # and retry the operation.
  class LimitExceededException < ServiceError
    cbor_error LimitExceededExceptionPayload, message: message
  end

  class ListAcceptedPortfolioSharesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The type of shared portfolios to list. The default is to list imported
    # portfolios.
    #
    # - `AWS_ORGANIZATIONS` - List portfolios accepted and shared via
    #   organizational sharing by the management account or delegated
    #   administrator of your organization.
    # - `AWS_SERVICECATALOG` - Deprecated type.
    # - `IMPORTED` - List imported portfolios that have been accepted and
    #   shared through account-to-account sharing.
    member portfolio_share_type : (AWS::ServiceCatalog::PortfolioShareType | ::String), "PortfolioShareType", converter: AWS::ServiceCatalog::Converters::PortfolioShareType

    define_shape_methods
  end

  class ListAcceptedPortfolioSharesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolios.
    member portfolio_details : ::Array(AWS::ServiceCatalog::PortfolioDetail), "PortfolioDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListBudgetsForResourceRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The resource identifier.
    member resource_id : ::String, "ResourceId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListBudgetsForResourceResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the associated budgets.
    member budgets : ::Array(AWS::ServiceCatalog::BudgetDetail), "Budgets"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListConstraintsForPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListConstraintsForPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the constraints.
    member constraint_details : ::Array(AWS::ServiceCatalog::ConstraintDetail), "ConstraintDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListLaunchPathsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListLaunchPathsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the launch path.
    member launch_path_summaries : ::Array(AWS::ServiceCatalog::LaunchPathSummary), "LaunchPathSummaries"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListOrganizationPortfolioAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier. For example, `port-2abcdext3y5fk`.
    member portfolio_id : ::String, "PortfolioId", required: true

    # **Required.**
    # The organization node type that will be returned in the output.
    #
    # - `ORGANIZATION` - Organization that has access to the portfolio.
    # - `ORGANIZATIONAL_UNIT` - Organizational unit that has access to the
    #   portfolio within your organization.
    # - `ACCOUNT` - Account that has access to the portfolio within your
    #   organization.
    member organization_node_type : (AWS::ServiceCatalog::OrganizationNodeType | ::String), "OrganizationNodeType", converter: AWS::ServiceCatalog::Converters::OrganizationNodeType, required: true

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListOrganizationPortfolioAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Displays information about the organization nodes.
    member organization_nodes : ::Array(AWS::ServiceCatalog::OrganizationNode), "OrganizationNodes"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListPortfolioAccessRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The ID of an organization node the portfolio is shared with. All
    # children of this node with an inherited portfolio share will be
    # returned.
    member organization_parent_id : ::String, "OrganizationParentId"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListPortfolioAccessResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the Amazon Web Services accounts with access to the
    # portfolio.
    member account_ids : ::Array(::String), "AccountIds"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListPortfoliosForProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListPortfoliosForProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolios.
    member portfolio_details : ::Array(AWS::ServiceCatalog::PortfolioDetail), "PortfolioDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListPortfoliosRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListPortfoliosResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolios.
    member portfolio_details : ::Array(AWS::ServiceCatalog::PortfolioDetail), "PortfolioDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListPrincipalsForPortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListPrincipalsForPortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The `PrincipalARN`s and corresponding `PrincipalType`s associated with
    # the portfolio.
    member principals : ::Array(AWS::ServiceCatalog::Principal), "Principals"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListProvisionedProductPlansRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The product identifier.
    member provision_product_id : ::String, "ProvisionProductId"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The access level to use to obtain results. The default is `User`.
    member access_level_filter : AWS::ServiceCatalog::AccessLevelFilter, "AccessLevelFilter"

    define_shape_methods
  end

  class ListProvisionedProductPlansResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the plans.
    member provisioned_product_plans : ::Array(AWS::ServiceCatalog::ProvisionedProductPlanSummary), "ProvisionedProductPlans"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListProvisioningArtifactsForServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class ListProvisioningArtifactsForServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An array of objects with information about product views and
    # provisioning artifacts.
    member provisioning_artifact_views : ::Array(AWS::ServiceCatalog::ProvisioningArtifactView), "ProvisioningArtifactViews"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListProvisioningArtifactsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    define_shape_methods
  end

  class ListProvisioningArtifactsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioning artifacts.
    member provisioning_artifact_details : ::Array(AWS::ServiceCatalog::ProvisioningArtifactDetail), "ProvisioningArtifactDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListRecordHistoryRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The access level to use to obtain results. The default is `User`.
    member access_level_filter : AWS::ServiceCatalog::AccessLevelFilter, "AccessLevelFilter"

    # The search filter to scope the results.
    member search_filter : AWS::ServiceCatalog::ListRecordHistorySearchFilter, "SearchFilter"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListRecordHistoryResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The records, in reverse chronological order.
    member record_details : ::Array(AWS::ServiceCatalog::RecordDetail), "RecordDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  # The search filter to use when listing history records.
  class ListRecordHistorySearchFilter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The filter key.
    #
    # - `product` - Filter results based on the specified product
    #   identifier.
    # - `provisionedproduct` - Filter results based on the provisioned
    #   product identifier.
    member key : ::String, "Key"

    # The filter value.
    member value : ::String, "Value"

    define_shape_methods
  end

  class ListResourcesForTagOptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The TagOption identifier.
    member tag_option_id : ::String, "TagOptionId", required: true

    # The resource type.
    #
    # - `Portfolio`
    # - `Product`
    member resource_type : ::String, "ResourceType"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListResourcesForTagOptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resources.
    member resource_details : ::Array(AWS::ServiceCatalog::ResourceDetail), "ResourceDetails"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListServiceActionsForProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class ListServiceActionsForProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object containing information about the self-service actions
    # associated with the provisioning artifact.
    member service_action_summaries : ::Array(AWS::ServiceCatalog::ServiceActionSummary), "ServiceActionSummaries"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListServiceActionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListServiceActionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # An object containing information about the service actions associated
    # with the provisioning artifact.
    member service_action_summaries : ::Array(AWS::ServiceCatalog::ServiceActionSummary), "ServiceActionSummaries"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class ListStackInstancesForProvisionedProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The identifier of the provisioned product.
    member provisioned_product_id : ::String, "ProvisionedProductId", required: true

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    define_shape_methods
  end

  class ListStackInstancesForProvisionedProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of stack instances.
    member stack_instances : ::Array(AWS::ServiceCatalog::StackInstance), "StackInstances"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  # Filters to use when listing TagOptions.
  class ListTagOptionsFilters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The TagOption key.
    member key : ::String, "Key"

    # The TagOption value.
    member value : ::String, "Value"

    # The active state.
    member active : ::Bool, "Active"

    define_shape_methods
  end

  class ListTagOptionsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The search filters. If no search filters are specified, the output
    # includes all TagOptions.
    member filters : AWS::ServiceCatalog::ListTagOptionsFilters, "Filters"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ListTagOptionsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the TagOptions.
    member tag_option_details : ::Array(AWS::ServiceCatalog::TagOptionDetail), "TagOptionDetails"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class NotifyProvisionProductEngineWorkflowResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The encrypted contents of the provisioning engine execution payload
    # that Service Catalog sends after the Terraform product provisioning
    # workflow starts.
    member workflow_token : ::String, "WorkflowToken", required: true

    # **Required.**
    # The identifier of the record.
    member record_id : ::String, "RecordId", required: true

    # **Required.**
    # The status of the provisioning engine execution.
    member status : (AWS::ServiceCatalog::EngineWorkflowStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::EngineWorkflowStatus, required: true

    # The reason why the provisioning engine execution failed.
    member failure_reason : ::String, "FailureReason"

    # The ID for the provisioned product resources that are part of a
    # resource group.
    member resource_identifier : AWS::ServiceCatalog::EngineWorkflowResourceIdentifier, "ResourceIdentifier"

    # The output of the provisioning engine execution.
    member outputs : ::Array(AWS::ServiceCatalog::RecordOutput), "Outputs"

    # **Required.**
    # The idempotency token that identifies the provisioning engine
    # execution.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class NotifyProvisionProductEngineWorkflowResultResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class NotifyTerminateProvisionedProductEngineWorkflowResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The encrypted contents of the terminate engine execution payload that
    # Service Catalog sends after the Terraform product terminate workflow
    # starts.
    member workflow_token : ::String, "WorkflowToken", required: true

    # **Required.**
    # The identifier of the record.
    member record_id : ::String, "RecordId", required: true

    # **Required.**
    # The status of the terminate engine execution.
    member status : (AWS::ServiceCatalog::EngineWorkflowStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::EngineWorkflowStatus, required: true

    # The reason why the terminate engine execution failed.
    member failure_reason : ::String, "FailureReason"

    # **Required.**
    # The idempotency token that identifies the terminate engine execution.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class NotifyTerminateProvisionedProductEngineWorkflowResultResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  class NotifyUpdateProvisionedProductEngineWorkflowResultRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The encrypted contents of the update engine execution payload that
    # Service Catalog sends after the Terraform product update workflow
    # starts.
    member workflow_token : ::String, "WorkflowToken", required: true

    # **Required.**
    # The identifier of the record.
    member record_id : ::String, "RecordId", required: true

    # **Required.**
    # The status of the update engine execution.
    member status : (AWS::ServiceCatalog::EngineWorkflowStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::EngineWorkflowStatus, required: true

    # The reason why the update engine execution failed.
    member failure_reason : ::String, "FailureReason"

    # The output of the update engine execution.
    member outputs : ::Array(AWS::ServiceCatalog::RecordOutput), "Outputs"

    # **Required.**
    # The idempotency token that identifies the update engine execution.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class NotifyUpdateProvisionedProductEngineWorkflowResultResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  struct OperationNotSupportedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The operation is not supported.
  class OperationNotSupportedException < ServiceError
    cbor_error OperationNotSupportedExceptionPayload, message: message
  end

  # Information about the organization node.
  class OrganizationNode
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The organization node type.
    member type_ : (AWS::ServiceCatalog::OrganizationNodeType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::OrganizationNodeType

    # The identifier of the organization node.
    member value : ::String, "Value"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::OrganizationNodeType, OrganizationNodeType,
    {Organization, "ORGANIZATION", ""},
    {OrganizationalUnit, "ORGANIZATIONAL_UNIT", ""},
    {Account, "ACCOUNT", ""},
  )

  # The constraints that the administrator has put on the parameter.
  class ParameterConstraints
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The values that the administrator has allowed for the parameter.
    member allowed_values : ::Array(::String), "AllowedValues"

    # A regular expression that represents the patterns that allow for
    # `String` types. The pattern must match the entire parameter value
    # provided.
    member allowed_pattern : ::String, "AllowedPattern"

    # A string that explains a constraint when the constraint is violated.
    # For example, without a constraint description, a parameter that has an
    # allowed pattern of `[A-Za-z0-9]+` displays the following error message
    # when the user specifies an invalid value:
    #
    # `Malformed input-Parameter MyParameter must match pattern
    # [A-Za-z0-9]+`
    #
    # By adding a constraint description, such as must only contain letters
    # (uppercase and lowercase) and numbers, you can display the following
    # customized error message:
    #
    # `Malformed input-Parameter MyParameter must only contain uppercase and
    # lowercase letters and numbers.`
    member constraint_description : ::String, "ConstraintDescription"

    # An integer value that determines the largest number of characters you
    # want to allow for `String` types.
    member max_length : ::String, "MaxLength"

    # An integer value that determines the smallest number of characters you
    # want to allow for `String` types.
    member min_length : ::String, "MinLength"

    # A numeric value that determines the largest numeric value you want to
    # allow for `Number` types.
    member max_value : ::String, "MaxValue"

    # A numeric value that determines the smallest numeric value you want to
    # allow for `Number` types.
    member min_value : ::String, "MinValue"

    define_shape_methods
  end

  # Information about a portfolio.
  class PortfolioDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The portfolio identifier.
    member id : ::String, "Id"

    # The ARN assigned to the portfolio.
    member arn : ::String, "ARN"

    # The name to use for display purposes.
    member display_name : ::String, "DisplayName"

    # The description of the portfolio.
    member description : ::String, "Description"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The name of the portfolio provider.
    member provider_name : ::String, "ProviderName"

    define_shape_methods
  end

  # Information about the portfolio share.
  class PortfolioShareDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the recipient entity that received the portfolio
    # share. The recipient entity can be one of the following:
    #
    # 1. An external account.
    #
    # 2. An organziation member account.
    #
    # 3. An organzational unit (OU).
    #
    # 4. The organization itself. (This shares with every account in the
    # organization).
    member principal_id : ::String, "PrincipalId"

    # The type of the portfolio share.
    member type_ : (AWS::ServiceCatalog::DescribePortfolioShareType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::DescribePortfolioShareType

    # Indicates whether the shared portfolio is imported by the recipient
    # account. If the recipient is in an organization node, the share is
    # automatically imported, and the field is always set to true.
    member accepted : ::Bool, "Accepted", default: false

    # Indicates whether TagOptions sharing is enabled or disabled for the
    # portfolio share.
    member share_tag_options : ::Bool, "ShareTagOptions", default: false

    # Indicates if `Principal` sharing is enabled or disabled for the
    # portfolio share.
    member share_principals : ::Bool, "SharePrincipals", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::PortfolioShareType, PortfolioShareType,
    {Imported, "IMPORTED", ""},
    {AwsServicecatalog, "AWS_SERVICECATALOG", ""},
    {AwsOrganizations, "AWS_ORGANIZATIONS", ""},
  )

  # Information about a principal.
  class Principal
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The ARN of the principal (user, role, or group). This field allows for
    # an ARN with no `accountID`, with or without wildcard characters if the
    # `PrincipalType` is an `IAM_PATTERN`.
    #
    # For more information, review
    # [associate-principal-with-portfolio](https://docs.aws.amazon.com/cli/latest/reference/servicecatalog/associate-principal-with-portfolio.html#options)
    # in the Amazon Web Services CLI Command Reference.
    member principal_arn : ::String, "PrincipalARN"

    # The principal type. The supported value is `IAM` if you use a fully
    # defined ARN, or `IAM_PATTERN` if you use an ARN with no `accountID`,
    # with or without wildcard characters.
    member principal_type : (AWS::ServiceCatalog::PrincipalType | ::String), "PrincipalType", converter: AWS::ServiceCatalog::Converters::PrincipalType

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::PrincipalType, PrincipalType,
    {Iam, "IAM", ""},
    {IamPattern, "IAM_PATTERN", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProductSource, ProductSource,
    {Account, "ACCOUNT", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProductType, ProductType,
    {CloudFormationTemplate, "CLOUD_FORMATION_TEMPLATE", ""},
    {Marketplace, "MARKETPLACE", ""},
    {TerraformOpenSource, "TERRAFORM_OPEN_SOURCE", ""},
    {TerraformCloud, "TERRAFORM_CLOUD", ""},
    {External, "EXTERNAL", ""},
  )

  # A single product view aggregation value/count pair, containing metadata
  # about each product to which the calling user has access.
  class ProductViewAggregationValue
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The value of the product view aggregation.
    member value : ::String, "Value"

    # An approximate count of the products that match the value.
    member approximate_count : ::Int32, "ApproximateCount", default: 0

    define_shape_methods
  end

  # Information about a product view.
  class ProductViewDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the product view.
    member product_view_summary : AWS::ServiceCatalog::ProductViewSummary, "ProductViewSummary"

    # The status of the product.
    #
    # - `AVAILABLE` - The product is ready for use.
    # - `CREATING` - Product creation has started; the product is not ready
    #   for use.
    # - `FAILED` - An action failed.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    # The ARN of the product.
    member product_arn : ::String, "ProductARN"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A top level `ProductViewDetail` response containing details about the
    # product’s connection. Service Catalog returns this field for the
    # `CreateProduct`, `UpdateProduct`, `DescribeProductAsAdmin`, and
    # `SearchProductAsAdmin` APIs. This response contains the same fields as
    # the `ConnectionParameters` request, with the addition of the
    # `LastSync` response.
    member source_connection : AWS::ServiceCatalog::SourceConnectionDetail, "SourceConnection"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProductViewFilterBy, ProductViewFilterBy,
    {FullTextSearch, "FullTextSearch", ""},
    {Owner, "Owner", ""},
    {ProductType, "ProductType", ""},
    {SourceProductId, "SourceProductId", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProductViewSortBy, ProductViewSortBy,
    {Title, "Title", ""},
    {VersionCount, "VersionCount", ""},
    {CreationDate, "CreationDate", ""},
  )

  # Summary information about a product view.
  class ProductViewSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The product view identifier.
    member id : ::String, "Id"

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The name of the product.
    member name : ::String, "Name"

    # The owner of the product. Contact the product administrator for the
    # significance of this value.
    member owner : ::String, "Owner"

    # Short description of the product.
    member short_description : ::String, "ShortDescription"

    # The product type. Contact the product administrator for the
    # significance of this value. If this value is `MARKETPLACE`, the
    # product was created by Amazon Web Services Marketplace.
    member type_ : (AWS::ServiceCatalog::ProductType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::ProductType

    # The distributor of the product. Contact the product administrator for
    # the significance of this value.
    member distributor : ::String, "Distributor"

    # Indicates whether the product has a default path. If the product does
    # not have a default path, call ListLaunchPaths to disambiguate between
    # paths. Otherwise, ListLaunchPaths is not required, and the output of
    # ProductViewSummary can be used directly with
    # DescribeProvisioningParameters.
    member has_default_path : ::Bool, "HasDefaultPath", default: false

    # The email contact information to obtain support for this Product.
    member support_email : ::String, "SupportEmail"

    # The description of the support for this Product.
    member support_description : ::String, "SupportDescription"

    # The URL information to obtain support for this Product.
    member support_url : ::String, "SupportUrl"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::PropertyKey, PropertyKey,
    {Owner, "OWNER", ""},
    {LaunchRole, "LAUNCH_ROLE", ""},
  )

  class ProvisionProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The product identifier. You must provide the name or ID, but not both.
    member product_id : ::String, "ProductId"

    # The name of the product. You must provide the name or ID, but not
    # both.
    member product_name : ::String, "ProductName"

    # The identifier of the provisioning artifact. You must provide the name
    # or ID, but not both.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The name of the provisioning artifact. You must provide the name or
    # ID, but not both.
    member provisioning_artifact_name : ::String, "ProvisioningArtifactName"

    # The path identifier of the product. This value is optional if the
    # product has a default path, and required if the product has more than
    # one path. To list the paths for a product, use ListLaunchPaths. You
    # must provide the name or ID, but not both.
    member path_id : ::String, "PathId"

    # The name of the path. You must provide the name or ID, but not both.
    member path_name : ::String, "PathName"

    # **Required.**
    # A user-friendly name for the provisioned product. This value must be
    # unique for the Amazon Web Services account and cannot be updated after
    # the product is provisioned.
    member provisioned_product_name : ::String, "ProvisionedProductName", required: true

    # Parameters specified by the administrator that are required for
    # provisioning the product.
    member provisioning_parameters : ::Array(AWS::ServiceCatalog::ProvisioningParameter), "ProvisioningParameters"

    # An object that contains information about the provisioning preferences
    # for a stack set.
    member provisioning_preferences : AWS::ServiceCatalog::ProvisioningPreferences, "ProvisioningPreferences"

    # One or more tags.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # Passed to CloudFormation. The SNS topic ARNs to which to publish
    # stack-related events.
    member notification_arns : ::Array(::String), "NotificationArns"

    # **Required.**
    # An idempotency token that uniquely identifies the provisioning
    # request.
    member provision_token : ::String, "ProvisionToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @provision_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class ProvisionProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the result of provisioning the product.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  # Information about a provisioned product.
  class ProvisionedProductAttribute
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user-friendly name of the provisioned product.
    member name : ::String, "Name"

    # The ARN of the provisioned product.
    member arn : ::String, "Arn"

    # The type of provisioned product. The supported values are `CFN_STACK`,
    # `CFN_STACKSET`, `TERRAFORM_OPEN_SOURCE`, `TERRAFORM_CLOUD`, and
    # `EXTERNAL`.
    member type_ : ::String, "Type"

    # The identifier of the provisioned product.
    member id : ::String, "Id"

    # The current status of the provisioned product.
    #
    # - `AVAILABLE` - Stable state, ready to perform any operation. The most
    #   recent operation succeeded and completed.
    # - `UNDER_CHANGE` - Transitive state. Operations performed might not
    #   have valid results. Wait for an `AVAILABLE` status before performing
    #   operations.
    # - `TAINTED` - Stable state, ready to perform any operation. The stack
    #   has completed the requested operation but is not exactly what was
    #   requested. For example, a request to update to a new version failed
    #   and the stack rolled back to the current version.
    # - `ERROR` - An unexpected error occurred. The provisioned product
    #   exists but the stack is not running. For example, CloudFormation
    #   received a parameter value that was not valid and could not launch
    #   the stack.
    # - `PLAN_IN_PROGRESS` - Transitive state. The plan operations were
    #   performed to provision a new product, but resources have not yet
    #   been created. After reviewing the list of resources to be created,
    #   execute the plan. Wait for an `AVAILABLE` status before performing
    #   operations.
    member status : (AWS::ServiceCatalog::ProvisionedProductStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::ProvisionedProductStatus

    # The current status message of the provisioned product.
    member status_message : ::String, "StatusMessage"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken"

    # The record identifier of the last request performed on this
    # provisioned product.
    member last_record_id : ::String, "LastRecordId"

    # The record identifier of the last request performed on this
    # provisioned product of the following types:
    #
    # - ProvisionProduct
    # - UpdateProvisionedProduct
    # - ExecuteProvisionedProductPlan
    # - TerminateProvisionedProduct
    member last_provisioning_record_id : ::String, "LastProvisioningRecordId"

    # The record identifier of the last successful request performed on this
    # provisioned product of the following types:
    #
    # - ProvisionProduct
    # - UpdateProvisionedProduct
    # - ExecuteProvisionedProductPlan
    # - TerminateProvisionedProduct
    member last_successful_provisioning_record_id : ::String, "LastSuccessfulProvisioningRecordId"

    # One or more tags.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # The assigned identifier for the resource, such as an EC2 instance ID
    # or an S3 bucket name.
    member physical_id : ::String, "PhysicalId"

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The name of the product.
    member product_name : ::String, "ProductName"

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The name of the provisioning artifact.
    member provisioning_artifact_name : ::String, "ProvisioningArtifactName"

    # The Amazon Resource Name (ARN) of the user.
    member user_arn : ::String, "UserArn"

    # The ARN of the user in the session. This ARN might contain a session
    # ID.
    member user_arn_session : ::String, "UserArnSession"

    define_shape_methods
  end

  # Information about a provisioned product.
  class ProvisionedProductDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The user-friendly name of the provisioned product.
    member name : ::String, "Name"

    # The ARN of the provisioned product.
    member arn : ::String, "Arn"

    # The type of provisioned product. The supported values are `CFN_STACK`,
    # `CFN_STACKSET`, `TERRAFORM_OPEN_SOURCE`, `TERRAFORM_CLOUD`, and
    # `EXTERNAL`.
    member type_ : ::String, "Type"

    # The identifier of the provisioned product.
    member id : ::String, "Id"

    # The current status of the provisioned product.
    #
    # - `AVAILABLE` - Stable state, ready to perform any operation. The most
    #   recent operation succeeded and completed.
    # - `UNDER_CHANGE` - Transitive state. Operations performed might not
    #   have valid results. Wait for an `AVAILABLE` status before performing
    #   operations.
    # - `TAINTED` - Stable state, ready to perform any operation. The stack
    #   has completed the requested operation but is not exactly what was
    #   requested. For example, a request to update to a new version failed
    #   and the stack rolled back to the current version.
    # - `ERROR` - An unexpected error occurred. The provisioned product
    #   exists but the stack is not running. For example, CloudFormation
    #   received a parameter value that was not valid and could not launch
    #   the stack.
    # - `PLAN_IN_PROGRESS` - Transitive state. The plan operations were
    #   performed to provision a new product, but resources have not yet
    #   been created. After reviewing the list of resources to be created,
    #   execute the plan. Wait for an `AVAILABLE` status before performing
    #   operations.
    member status : (AWS::ServiceCatalog::ProvisionedProductStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::ProvisionedProductStatus

    # The current status message of the provisioned product.
    member status_message : ::String, "StatusMessage"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # A unique identifier that you provide to ensure idempotency. If
    # multiple requests differ only by the idempotency token, the same
    # response is returned for each repeated request.
    member idempotency_token : ::String, "IdempotencyToken"

    # The record identifier of the last request performed on this
    # provisioned product.
    member last_record_id : ::String, "LastRecordId"

    # The record identifier of the last request performed on this
    # provisioned product of the following types:
    #
    # - ProvisionProduct
    # - UpdateProvisionedProduct
    # - ExecuteProvisionedProductPlan
    # - TerminateProvisionedProduct
    member last_provisioning_record_id : ::String, "LastProvisioningRecordId"

    # The record identifier of the last successful request performed on this
    # provisioned product of the following types:
    #
    # - ProvisionProduct
    # - UpdateProvisionedProduct
    # - ExecuteProvisionedProductPlan
    # - TerminateProvisionedProduct
    member last_successful_provisioning_record_id : ::String, "LastSuccessfulProvisioningRecordId"

    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId"

    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The ARN of the launch role associated with the provisioned product.
    member launch_role_arn : ::String, "LaunchRoleArn"

    define_shape_methods
  end

  # Information about a plan.
  class ProvisionedProductPlanDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The path identifier of the product. This value is optional if the
    # product has a default path, and required if the product has more than
    # one path. To list the paths for a product, use ListLaunchPaths.
    member path_id : ::String, "PathId"

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The name of the plan.
    member plan_name : ::String, "PlanName"

    # The plan identifier.
    member plan_id : ::String, "PlanId"

    # The product identifier.
    member provision_product_id : ::String, "ProvisionProductId"

    # The user-friendly name of the provisioned product.
    member provision_product_name : ::String, "ProvisionProductName"

    # The plan type.
    member plan_type : (AWS::ServiceCatalog::ProvisionedProductPlanType | ::String), "PlanType", converter: AWS::ServiceCatalog::Converters::ProvisionedProductPlanType

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The status.
    member status : (AWS::ServiceCatalog::ProvisionedProductPlanStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::ProvisionedProductPlanStatus

    # The UTC time stamp when the plan was last updated.
    member updated_time : ::Time, "UpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Passed to CloudFormation. The SNS topic ARNs to which to publish
    # stack-related events.
    member notification_arns : ::Array(::String), "NotificationArns"

    # Parameters specified by the administrator that are required for
    # provisioning the product.
    member provisioning_parameters : ::Array(AWS::ServiceCatalog::UpdateProvisioningParameter), "ProvisioningParameters"

    # One or more tags.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # The status message.
    member status_message : ::String, "StatusMessage"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisionedProductPlanStatus, ProvisionedProductPlanStatus,
    {CreateInProgress, "CREATE_IN_PROGRESS", ""},
    {CreateSuccess, "CREATE_SUCCESS", ""},
    {CreateFailed, "CREATE_FAILED", ""},
    {ExecuteInProgress, "EXECUTE_IN_PROGRESS", ""},
    {ExecuteSuccess, "EXECUTE_SUCCESS", ""},
    {ExecuteFailed, "EXECUTE_FAILED", ""},
  )

  # Summary information about a plan.
  class ProvisionedProductPlanSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the plan.
    member plan_name : ::String, "PlanName"

    # The plan identifier.
    member plan_id : ::String, "PlanId"

    # The product identifier.
    member provision_product_id : ::String, "ProvisionProductId"

    # The user-friendly name of the provisioned product.
    member provision_product_name : ::String, "ProvisionProductName"

    # The plan type.
    member plan_type : (AWS::ServiceCatalog::ProvisionedProductPlanType | ::String), "PlanType", converter: AWS::ServiceCatalog::Converters::ProvisionedProductPlanType

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisionedProductPlanType, ProvisionedProductPlanType,
    {Cloudformation, "CLOUDFORMATION", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisionedProductStatus, ProvisionedProductStatus,
    {Available, "AVAILABLE", ""},
    {UnderChange, "UNDER_CHANGE", ""},
    {Tainted, "TAINTED", ""},
    {Error, "ERROR", ""},
    {PlanInProgress, "PLAN_IN_PROGRESS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisionedProductViewFilterBy, ProvisionedProductViewFilterBy,
    {SearchQuery, "SearchQuery", ""},
  )

  # Information about a provisioning artifact. A provisioning artifact is
  # also known as a product version.
  class ProvisioningArtifact
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the provisioning artifact.
    member id : ::String, "Id"

    # The name of the provisioning artifact.
    member name : ::String, "Name"

    # The description of the provisioning artifact.
    member description : ::String, "Description"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Information set by the administrator to provide guidance to end users
    # about which provisioning artifacts to use.
    member guidance : (AWS::ServiceCatalog::ProvisioningArtifactGuidance | ::String), "Guidance", converter: AWS::ServiceCatalog::Converters::ProvisioningArtifactGuidance

    define_shape_methods
  end

  # Information about a provisioning artifact (also known as a version) for
  # a product.
  class ProvisioningArtifactDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the provisioning artifact.
    member id : ::String, "Id"

    # The name of the provisioning artifact.
    member name : ::String, "Name"

    # The description of the provisioning artifact.
    member description : ::String, "Description"

    # The type of provisioning artifact.
    #
    # - `CLOUD_FORMATION_TEMPLATE` - CloudFormation template
    # - `TERRAFORM_OPEN_SOURCE` - Terraform Open Source configuration file
    # - `TERRAFORM_CLOUD` - Terraform Cloud configuration file
    # - `EXTERNAL` - External configuration file
    member type_ : (AWS::ServiceCatalog::ProvisioningArtifactType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::ProvisioningArtifactType

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # Indicates whether the product version is active.
    member active : ::Bool, "Active"

    # Information set by the administrator to provide guidance to end users
    # about which provisioning artifacts to use.
    member guidance : (AWS::ServiceCatalog::ProvisioningArtifactGuidance | ::String), "Guidance", converter: AWS::ServiceCatalog::Converters::ProvisioningArtifactGuidance

    # Specifies the revision of the external artifact that was used to
    # automatically sync the Service Catalog product and create the
    # provisioning artifact. Service Catalog includes this response
    # parameter as a high level field to the existing
    # `ProvisioningArtifactDetail` type, which is returned as part of the
    # response for `CreateProduct`, `UpdateProduct`,
    # `DescribeProductAsAdmin`, `DescribeProvisioningArtifact`,
    # `ListProvisioningArtifact`, and `UpdateProvisioningArticat` APIs.
    #
    # This field only exists for Repo-Synced products.
    member source_revision : ::String, "SourceRevision"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisioningArtifactGuidance, ProvisioningArtifactGuidance,
    {Default, "DEFAULT", ""},
    {Deprecated, "DEPRECATED", ""},
  )

  # Provisioning artifact output.
  class ProvisioningArtifactOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The provisioning artifact output key.
    member key : ::String, "Key"

    # Description of the provisioning artifact output key.
    member description : ::String, "Description"

    define_shape_methods
  end

  # Information about a parameter used to provision a product.
  class ProvisioningArtifactParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameter key.
    member parameter_key : ::String, "ParameterKey"

    # The default value.
    member default_value : ::String, "DefaultValue"

    # The parameter type.
    member parameter_type : ::String, "ParameterType"

    # If this value is true, the value for this parameter is obfuscated from
    # view when the parameter is retrieved. This parameter is used to hide
    # sensitive information.
    member is_no_echo : ::Bool, "IsNoEcho", default: false

    # The description of the parameter.
    member description : ::String, "Description"

    # Constraints that the administrator has put on a parameter.
    member parameter_constraints : AWS::ServiceCatalog::ParameterConstraints, "ParameterConstraints"

    define_shape_methods
  end

  # The user-defined preferences that will be applied during product
  # provisioning, unless overridden by `ProvisioningPreferences` or
  # `UpdateProvisioningPreferences`.
  #
  # For more information on maximum concurrent accounts and failure
  # tolerance, see [Stack set operation
  # options](https://docs.aws.amazon.com/AWSCloudFormation/latest/UserGuide/stacksets-concepts.html#stackset-ops-options)
  # in the *CloudFormation User Guide*.
  class ProvisioningArtifactPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One or more Amazon Web Services accounts where stack instances are
    # deployed from the stack set. These accounts can be scoped in
    # `ProvisioningPreferences$StackSetAccounts` and
    # `UpdateProvisioningPreferences$StackSetAccounts`.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    member stack_set_accounts : ::Array(::String), "StackSetAccounts"

    # One or more Amazon Web Services Regions where stack instances are
    # deployed from the stack set. These Regions can be scoped in
    # `ProvisioningPreferences$StackSetRegions` and
    # `UpdateProvisioningPreferences$StackSetRegions`.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    member stack_set_regions : ::Array(::String), "StackSetRegions"

    define_shape_methods
  end

  # Information about a provisioning artifact (also known as a version) for
  # a product.
  class ProvisioningArtifactProperties
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the provisioning artifact (for example, v1 v2beta). No
    # spaces are allowed.
    member name : ::String, "Name"

    # The description of the provisioning artifact, including how it differs
    # from the previous provisioning artifact.
    member description : ::String, "Description"

    # Specify the template source with one of the following options, but not
    # both. Keys accepted: [ `LoadTemplateFromURL`, `ImportFromPhysicalId` ]
    #
    # The URL of the CloudFormation template in Amazon S3 or GitHub in JSON
    # format. Specify the URL in JSON format as follows:
    #
    # `"LoadTemplateFromURL":
    # "https://s3.amazonaws.com/cf-templates-ozkq9d3hgiq2-us-east-1/..."`
    #
    # `ImportFromPhysicalId`: The physical id of the resource that contains
    # the template. Currently only supports CloudFormation stack arn.
    # Specify the physical id in JSON format as follows:
    # `ImportFromPhysicalId:
    # “arn:aws:cloudformation:[us-east-1]:[accountId]:stack/[StackName]/[resourceId]`
    member info : ::Hash(::String, ::String), "Info"

    # The type of provisioning artifact.
    #
    # - `CLOUD_FORMATION_TEMPLATE` - CloudFormation template
    # - `TERRAFORM_OPEN_SOURCE` - Terraform Open Source configuration file
    # - `TERRAFORM_CLOUD` - Terraform Cloud configuration file
    # - `EXTERNAL` - External configuration file
    member type_ : (AWS::ServiceCatalog::ProvisioningArtifactType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::ProvisioningArtifactType

    # If set to true, Service Catalog stops validating the specified
    # provisioning artifact even if it is invalid.
    #
    # Service Catalog does not support template validation for the
    # `TERRAFORM_OS` product type.
    member disable_template_validation : ::Bool, "DisableTemplateValidation", default: false

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisioningArtifactPropertyName, ProvisioningArtifactPropertyName,
    {Id, "Id", ""},
  )

  # Summary information about a provisioning artifact (also known as a
  # version) for a product.
  class ProvisioningArtifactSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the provisioning artifact.
    member id : ::String, "Id"

    # The name of the provisioning artifact.
    member name : ::String, "Name"

    # The description of the provisioning artifact.
    member description : ::String, "Description"

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The metadata for the provisioning artifact. This is used with Amazon
    # Web Services Marketplace products.
    member provisioning_artifact_metadata : ::Hash(::String, ::String), "ProvisioningArtifactMetadata"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ProvisioningArtifactType, ProvisioningArtifactType,
    {CloudFormationTemplate, "CLOUD_FORMATION_TEMPLATE", ""},
    {MarketplaceAmi, "MARKETPLACE_AMI", ""},
    {MarketplaceCar, "MARKETPLACE_CAR", ""},
    {TerraformOpenSource, "TERRAFORM_OPEN_SOURCE", ""},
    {TerraformCloud, "TERRAFORM_CLOUD", ""},
    {External, "EXTERNAL", ""},
  )

  # An object that contains summary information about a product view and a
  # provisioning artifact.
  class ProvisioningArtifactView
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about a product view.
    member product_view_summary : AWS::ServiceCatalog::ProductViewSummary, "ProductViewSummary"

    # Information about a provisioning artifact. A provisioning artifact is
    # also known as a product version.
    member provisioning_artifact : AWS::ServiceCatalog::ProvisioningArtifact, "ProvisioningArtifact"

    define_shape_methods
  end

  # Information about a parameter used to provision a product.
  class ProvisioningParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameter key.
    member key : ::String, "Key"

    # The parameter value.
    member value : ::String, "Value"

    define_shape_methods
  end

  # The user-defined preferences that will be applied when updating a
  # provisioned product. Not all preferences are applicable to all
  # provisioned product type
  #
  # One or more Amazon Web Services accounts that will have access to the
  # provisioned product.
  #
  # Applicable only to a `CFN_STACKSET` provisioned product type.
  #
  # The Amazon Web Services accounts specified should be within the list of
  # accounts in the `STACKSET` constraint. To get the list of accounts in
  # the `STACKSET` constraint, use the `DescribeProvisioningParameters`
  # operation.
  #
  # If no values are specified, the default value is all accounts from the
  # `STACKSET` constraint.
  class ProvisioningPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One or more Amazon Web Services accounts where the provisioned product
    # will be available.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # The specified accounts should be within the list of accounts from the
    # `STACKSET` constraint. To get the list of accounts in the `STACKSET`
    # constraint, use the `DescribeProvisioningParameters` operation.
    #
    # If no values are specified, the default value is all acounts from the
    # `STACKSET` constraint.
    member stack_set_accounts : ::Array(::String), "StackSetAccounts"

    # One or more Amazon Web Services Regions where the provisioned product
    # will be available.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # The specified Regions should be within the list of Regions from the
    # `STACKSET` constraint. To get the list of Regions in the `STACKSET`
    # constraint, use the `DescribeProvisioningParameters` operation.
    #
    # If no values are specified, the default value is all Regions from the
    # `STACKSET` constraint.
    member stack_set_regions : ::Array(::String), "StackSetRegions"

    # The number of accounts, per Region, for which this operation can fail
    # before Service Catalog stops the operation in that Region. If the
    # operation is stopped in a Region, Service Catalog doesn't attempt the
    # operation in any subsequent Regions.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetFailureToleranceCount`
    # or `StackSetFailureTolerancePercentage`, but not both.
    #
    # The default value is `0` if no value is specified.
    member stack_set_failure_tolerance_count : ::Int32, "StackSetFailureToleranceCount"

    # The percentage of accounts, per Region, for which this stack operation
    # can fail before Service Catalog stops the operation in that Region. If
    # the operation is stopped in a Region, Service Catalog doesn't attempt
    # the operation in any subsequent Regions.
    #
    # When calculating the number of accounts based on the specified
    # percentage, Service Catalog rounds down to the next whole number.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetFailureToleranceCount`
    # or `StackSetFailureTolerancePercentage`, but not both.
    member stack_set_failure_tolerance_percentage : ::Int32, "StackSetFailureTolerancePercentage"

    # The maximum number of accounts in which to perform this operation at
    # one time. This is dependent on the value of
    # `StackSetFailureToleranceCount`. `StackSetMaxConcurrentCount` is at
    # most one more than the `StackSetFailureToleranceCount`.
    #
    # Note that this setting lets you specify the maximum for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetMaxConcurrentCount` or
    # `StackSetMaxConcurrentPercentage`, but not both.
    member stack_set_max_concurrency_count : ::Int32, "StackSetMaxConcurrencyCount"

    # The maximum percentage of accounts in which to perform this operation
    # at one time.
    #
    # When calculating the number of accounts based on the specified
    # percentage, Service Catalog rounds down to the next whole number. This
    # is true except in cases where rounding down would result is zero. In
    # this case, Service Catalog sets the number as `1` instead.
    #
    # Note that this setting lets you specify the maximum for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetMaxConcurrentCount` or
    # `StackSetMaxConcurrentPercentage`, but not both.
    member stack_set_max_concurrency_percentage : ::Int32, "StackSetMaxConcurrencyPercentage"

    define_shape_methods
  end

  # Information about a request operation.
  class RecordDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the record.
    member record_id : ::String, "RecordId"

    # The user-friendly name of the provisioned product.
    member provisioned_product_name : ::String, "ProvisionedProductName"

    # The status of the provisioned product.
    #
    # - `CREATED` - The request was created but the operation has not
    #   started.
    # - `IN_PROGRESS` - The requested operation is in progress.
    # - `IN_PROGRESS_IN_ERROR` - The provisioned product is under change but
    #   the requested operation failed and some remediation is occurring.
    #   For example, a rollback.
    # - `SUCCEEDED` - The requested operation has successfully completed.
    # - `FAILED` - The requested operation has unsuccessfully completed.
    #   Investigate using the error messages returned.
    member status : (AWS::ServiceCatalog::RecordStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::RecordStatus

    # The UTC time stamp of the creation time.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The time when the record was last updated.
    member updated_time : ::Time, "UpdatedTime", converter: AWS::JSON::EpochSecondsConverter

    # The type of provisioned product. The supported values are `CFN_STACK`,
    # `CFN_STACKSET`, `TERRAFORM_OPEN_SOURCE`, `TERRAFORM_CLOUD`, and
    # `EXTERNAL`.
    member provisioned_product_type : ::String, "ProvisionedProductType"

    # The record type.
    #
    # - `PROVISION_PRODUCT`
    # - `UPDATE_PROVISIONED_PRODUCT`
    # - `TERMINATE_PROVISIONED_PRODUCT`
    member record_type : ::String, "RecordType"

    # The identifier of the provisioned product.
    member provisioned_product_id : ::String, "ProvisionedProductId"

    # The product identifier.
    member product_id : ::String, "ProductId"

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The path identifier.
    member path_id : ::String, "PathId"

    # The errors that occurred.
    member record_errors : ::Array(AWS::ServiceCatalog::RecordError), "RecordErrors"

    # One or more tags.
    member record_tags : ::Array(AWS::ServiceCatalog::RecordTag), "RecordTags"

    # The ARN of the launch role associated with the provisioned product.
    member launch_role_arn : ::String, "LaunchRoleArn"

    define_shape_methods
  end

  # The error code and description resulting from an operation.
  class RecordError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The numeric value of the error.
    member code : ::String, "Code"

    # The description of the error.
    member description : ::String, "Description"

    define_shape_methods
  end

  # The output for the product created as the result of a request. For
  # example, the output for a CloudFormation-backed product that creates an
  # S3 bucket would include the S3 bucket URL.
  class RecordOutput
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The output key.
    member output_key : ::String, "OutputKey"

    # The output value.
    member output_value : ::String, "OutputValue"

    # The description of the output.
    member description : ::String, "Description"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::RecordStatus, RecordStatus,
    {Created, "CREATED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {InProgressInError, "IN_PROGRESS_IN_ERROR", ""},
    {Succeeded, "SUCCEEDED", ""},
    {Failed, "FAILED", ""},
  )

  # Information about a tag, which is a key-value pair.
  class RecordTag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The key for this tag.
    member key : ::String, "Key"

    # The value for this tag.
    member value : ::String, "Value"

    define_shape_methods
  end

  class RejectPortfolioShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The type of shared portfolios to reject. The default is to reject
    # imported portfolios.
    #
    # - `AWS_ORGANIZATIONS` - Reject portfolios shared by the management
    #   account of your organization.
    # - `IMPORTED` - Reject imported portfolios.
    # - `AWS_SERVICECATALOG` - Not supported. (Throws
    #   ResourceNotFoundException.)
    #
    # For example, `aws servicecatalog reject-portfolio-share --portfolio-id
    # "port-2qwzkwxt3y5fk" --portfolio-share-type AWS_ORGANIZATIONS`
    member portfolio_share_type : (AWS::ServiceCatalog::PortfolioShareType | ::String), "PortfolioShareType", converter: AWS::ServiceCatalog::Converters::PortfolioShareType

    define_shape_methods
  end

  class RejectPortfolioShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::Replacement, Replacement,
    {True, "TRUE", ""},
    {False, "FALSE", ""},
    {Conditional, "CONDITIONAL", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::RequiresRecreation, RequiresRecreation,
    {Never, "NEVER", ""},
    {Conditionally, "CONDITIONALLY", ""},
    {Always, "ALWAYS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ResourceAttribute, ResourceAttribute,
    {Properties, "PROPERTIES", ""},
    {Metadata, "METADATA", ""},
    {Creationpolicy, "CREATIONPOLICY", ""},
    {Updatepolicy, "UPDATEPOLICY", ""},
    {Deletionpolicy, "DELETIONPOLICY", ""},
    {Tags, "TAGS", ""},
  )

  # Information about a resource change that will occur when a plan is
  # executed.
  class ResourceChange
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The change action.
    member action : (AWS::ServiceCatalog::ChangeAction | ::String), "Action", converter: AWS::ServiceCatalog::Converters::ChangeAction

    # The ID of the resource, as defined in the CloudFormation template.
    member logical_resource_id : ::String, "LogicalResourceId"

    # The ID of the resource, if it was already created.
    member physical_resource_id : ::String, "PhysicalResourceId"

    # The type of resource.
    member resource_type : ::String, "ResourceType"

    # If the change type is `Modify`, indicates whether the existing
    # resource is deleted and replaced with a new one.
    member replacement : (AWS::ServiceCatalog::Replacement | ::String), "Replacement", converter: AWS::ServiceCatalog::Converters::Replacement

    # The change scope.
    member scope : ::Array((AWS::ServiceCatalog::ResourceAttribute | ::String)), "Scope", converter: ::JSON::ArrayConverter(AWS::ServiceCatalog::Converters::ResourceAttribute)

    # Information about the resource changes.
    member details : ::Array(AWS::ServiceCatalog::ResourceChangeDetail), "Details"

    define_shape_methods
  end

  # Information about a change to a resource attribute.
  class ResourceChangeDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the resource attribute to be modified.
    member target : AWS::ServiceCatalog::ResourceTargetDefinition, "Target"

    # For static evaluations, the value of the resource attribute will
    # change and the new value is known. For dynamic evaluations, the value
    # might change, and any new value will be determined when the plan is
    # updated.
    member evaluation : (AWS::ServiceCatalog::EvaluationType | ::String), "Evaluation", converter: AWS::ServiceCatalog::Converters::EvaluationType

    # The ID of the entity that caused the change.
    member causing_entity : ::String, "CausingEntity"

    define_shape_methods
  end

  # Information about a resource.
  class ResourceDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The identifier of the resource.
    member id : ::String, "Id"

    # The ARN of the resource.
    member arn : ::String, "ARN"

    # The name of the resource.
    member name : ::String, "Name"

    # The description of the resource.
    member description : ::String, "Description"

    # The creation time of the resource.
    member created_time : ::Time, "CreatedTime", converter: AWS::JSON::EpochSecondsConverter

    define_shape_methods
  end

  struct ResourceInUseExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # A resource that is currently in use. Ensure that the resource is not in
  # use and retry the operation.
  class ResourceInUseException < ServiceError
    cbor_error ResourceInUseExceptionPayload, message: message
  end

  struct ResourceNotFoundExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # The specified resource was not found.
  class ResourceNotFoundException < ServiceError
    cbor_error ResourceNotFoundExceptionPayload, message: message
  end

  # Information about a change to a resource attribute.
  class ResourceTargetDefinition
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The attribute to be changed.
    member attribute : (AWS::ServiceCatalog::ResourceAttribute | ::String), "Attribute", converter: AWS::ServiceCatalog::Converters::ResourceAttribute

    # If the attribute is `Properties`, the value is the name of the
    # property. Otherwise, the value is null.
    member name : ::String, "Name"

    # If the attribute is `Properties`, indicates whether a change to this
    # property causes the resource to be re-created.
    member requires_recreation : (AWS::ServiceCatalog::RequiresRecreation | ::String), "RequiresRecreation", converter: AWS::ServiceCatalog::Converters::RequiresRecreation

    define_shape_methods
  end

  class ScanProvisionedProductsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The access level to use to obtain results. The default is `User`.
    member access_level_filter : AWS::ServiceCatalog::AccessLevelFilter, "AccessLevelFilter"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class ScanProvisionedProductsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioned products.
    member provisioned_products : ::Array(AWS::ServiceCatalog::ProvisionedProductDetail), "ProvisionedProducts"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class SearchProductsAsAdminRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The portfolio identifier.
    member portfolio_id : ::String, "PortfolioId"

    # The search filters. If no search filters are specified, the output
    # includes all products to which the administrator has access.
    member filters : ::Hash((AWS::ServiceCatalog::ProductViewFilterBy | ::String), ::Array(::String)), "Filters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ProductViewFilterBy, AWS::JSON::IdentityConverter(::Array(::String)))

    # The sort field. If no value is specified, the results are not sorted.
    member sort_by : (AWS::ServiceCatalog::ProductViewSortBy | ::String), "SortBy", converter: AWS::ServiceCatalog::Converters::ProductViewSortBy

    # The sort order. If no value is specified, the results are not sorted.
    member sort_order : (AWS::ServiceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::ServiceCatalog::Converters::SortOrder

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # Access level of the source of the product.
    member product_source : (AWS::ServiceCatalog::ProductSource | ::String), "ProductSource", converter: AWS::ServiceCatalog::Converters::ProductSource

    define_shape_methods
  end

  class SearchProductsAsAdminResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product views.
    member product_view_details : ::Array(AWS::ServiceCatalog::ProductViewDetail), "ProductViewDetails"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class SearchProductsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The search filters. If no search filters are specified, the output
    # includes all products to which the caller has access.
    member filters : ::Hash((AWS::ServiceCatalog::ProductViewFilterBy | ::String), ::Array(::String)), "Filters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ProductViewFilterBy, AWS::JSON::IdentityConverter(::Array(::String)))

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The sort field. If no value is specified, the results are not sorted.
    member sort_by : (AWS::ServiceCatalog::ProductViewSortBy | ::String), "SortBy", converter: AWS::ServiceCatalog::Converters::ProductViewSortBy

    # The sort order. If no value is specified, the results are not sorted.
    member sort_order : (AWS::ServiceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::ServiceCatalog::Converters::SortOrder

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class SearchProductsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product views.
    member product_view_summaries : ::Array(AWS::ServiceCatalog::ProductViewSummary), "ProductViewSummaries"

    # The product view aggregations.
    member product_view_aggregations : ::Hash(::String, ::Array(AWS::ServiceCatalog::ProductViewAggregationValue)), "ProductViewAggregations"

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  class SearchProvisionedProductsRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The access level to use to obtain results. The default is `Account`.
    member access_level_filter : AWS::ServiceCatalog::AccessLevelFilter, "AccessLevelFilter"

    # The search filters.
    #
    # When the key is `SearchQuery`, the searchable fields are `arn`,
    # `createdTime`, `id`, `lastRecordId`, `idempotencyToken`, `name`,
    # `physicalId`, `productId`, `provisioningArtifactId`, `type`, `status`,
    # `tags`, `userArn`, `userArnSession`, `lastProvisioningRecordId`,
    # `lastSuccessfulProvisioningRecordId`, `productName`, and
    # `provisioningArtifactName`.
    #
    # Example: `"SearchQuery":["status:AVAILABLE"]`
    member filters : ::Hash((AWS::ServiceCatalog::ProvisionedProductViewFilterBy | ::String), ::Array(::String)), "Filters", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ProvisionedProductViewFilterBy, AWS::JSON::IdentityConverter(::Array(::String)))

    # The sort field. If no value is specified, the results are not sorted.
    # The valid values are `arn`, `id`, `name`, and `lastRecordId`.
    member sort_by : ::String, "SortBy"

    # The sort order. If no value is specified, the results are not sorted.
    member sort_order : (AWS::ServiceCatalog::SortOrder | ::String), "SortOrder", converter: AWS::ServiceCatalog::Converters::SortOrder

    # The maximum number of items to return with this call.
    member page_size : ::Int32, "PageSize"

    # The page token for the next set of results. To retrieve the first set
    # of results, use null.
    member page_token : ::String, "PageToken"

    define_shape_methods
  end

  class SearchProvisionedProductsResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioned products.
    member provisioned_products : ::Array(AWS::ServiceCatalog::ProvisionedProductAttribute), "ProvisionedProducts"

    # The number of provisioned products found.
    member total_results_count : ::Int32, "TotalResultsCount", default: 0

    # The page token to use to retrieve the next set of results. If there
    # are no additional results, this value is null.
    member next_page_token : ::String, "NextPageToken"

    define_shape_methods
  end

  # A self-service action association consisting of the Action ID, the
  # Product ID, and the Provisioning Artifact ID.
  class ServiceActionAssociation
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action identifier. For example, `act-fs7abcd89wxyz`.
    member service_action_id : ::String, "ServiceActionId", required: true

    # **Required.**
    # The product identifier. For example, `prod-abcdzk7xy33qa`.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact. For example,
    # `pa-4abcdjnxjj6ne`.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ServiceActionAssociationErrorCode, ServiceActionAssociationErrorCode,
    {DuplicateResourceException, "DUPLICATE_RESOURCE", ""},
    {InternalFailure, "INTERNAL_FAILURE", ""},
    {LimitExceededException, "LIMIT_EXCEEDED", ""},
    {ResourceNotFoundException, "RESOURCE_NOT_FOUND", ""},
    {ThrottlingException, "THROTTLING", ""},
    {InvalidParameterException, "INVALID_PARAMETER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ServiceActionDefinitionKey, ServiceActionDefinitionKey,
    {Name, "Name", ""},
    {Version, "Version", ""},
    {AssumeRole, "AssumeRole", ""},
    {Parameters, "Parameters", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ServiceActionDefinitionType, ServiceActionDefinitionType,
    {SsmAutomation, "SSM_AUTOMATION", ""},
  )

  # An object containing detailed information about the self-service action.
  class ServiceActionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Summary information about the self-service action.
    member service_action_summary : AWS::ServiceCatalog::ServiceActionSummary, "ServiceActionSummary"

    # A map that defines the self-service action.
    member definition : ::Hash((AWS::ServiceCatalog::ServiceActionDefinitionKey | ::String), ::String), "Definition", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ServiceActionDefinitionKey, AWS::JSON::IdentityConverter(::String))

    define_shape_methods
  end

  # Detailed information about the self-service action.
  class ServiceActionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The self-service action identifier.
    member id : ::String, "Id"

    # The self-service action name.
    member name : ::String, "Name"

    # The self-service action description.
    member description : ::String, "Description"

    # The self-service action definition type. For example,
    # `SSM_AUTOMATION`.
    member definition_type : (AWS::ServiceCatalog::ServiceActionDefinitionType | ::String), "DefinitionType", converter: AWS::ServiceCatalog::Converters::ServiceActionDefinitionType

    define_shape_methods
  end

  # Information about the portfolio share operation.
  class ShareDetails
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of accounts for whom the operation succeeded.
    member successful_shares : ::Array(::String), "SuccessfulShares"

    # List of errors.
    member share_errors : ::Array(AWS::ServiceCatalog::ShareError), "ShareErrors"

    define_shape_methods
  end

  # Errors that occurred during the portfolio share operation.
  class ShareError
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # List of accounts impacted by the error.
    member accounts : ::Array(::String), "Accounts"

    # Information about the error.
    member message : ::String, "Message"

    # Error type that happened when processing the operation.
    member error : ::String, "Error"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::ShareStatus, ShareStatus,
    {NotStarted, "NOT_STARTED", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {CompletedWithErrors, "COMPLETED_WITH_ERRORS", ""},
    {Error, "ERROR", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # A top level `ProductViewDetail` response containing details about the
  # product’s connection. Service Catalog returns this field for the
  # `CreateProduct`, `UpdateProduct`, `DescribeProductAsAdmin`, and
  # `SearchProductAsAdmin` APIs. This response contains the same fields as
  # the `ConnectionParameters` request, with the addition of the `LastSync`
  # response.
  class SourceConnection
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The connection details based on the connection `Type`.
    member connection_parameters : AWS::ServiceCatalog::SourceConnectionParameters, "ConnectionParameters", required: true

    # The only supported `SourceConnection` type is Codestar.
    member type_ : (AWS::ServiceCatalog::SourceType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::SourceType

    define_shape_methods
  end

  # Provides details about the configured `SourceConnection`.
  class SourceConnectionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The only supported `SourceConnection` type is Codestar.
    member type_ : (AWS::ServiceCatalog::SourceType | ::String), "Type", converter: AWS::ServiceCatalog::Converters::SourceType

    # The connection details based on the connection `Type`.
    member connection_parameters : AWS::ServiceCatalog::SourceConnectionParameters, "ConnectionParameters"

    # Provides details about the product's connection sync and contains the
    # following sub-fields.
    #
    # - `LastSyncTime`
    # - `LastSyncStatus`
    # - `LastSyncStatusMessage`
    # - `LastSuccessfulSyncTime`
    # - `LastSuccessfulSyncProvisioningArtifactID`
    member last_sync : AWS::ServiceCatalog::LastSync, "LastSync"

    define_shape_methods
  end

  # Provides connection details.
  class SourceConnectionParameters
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Provides `ConnectionType` details.
    member code_star : AWS::ServiceCatalog::CodeStarParameters, "CodeStar"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::SourceType, SourceType,
    {Codestar, "CODESTAR", ""},
  )

  # An CloudFormation stack, in a specific account and Region, that's part
  # of a stack set operation. A stack instance is a reference to an
  # attempted or actual stack in a given account within a given Region. A
  # stack instance can exist without a stack—for example, if the stack
  # couldn't be created for some reason. A stack instance is associated with
  # only one stack set. Each stack instance contains the ID of its
  # associated stack set, as well as the ID of the actual stack and the
  # stack status.
  class StackInstance
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the Amazon Web Services account that the stack instance is
    # associated with.
    member account : ::String, "Account"

    # The name of the Amazon Web Services Region that the stack instance is
    # associated with.
    member region : ::String, "Region"

    # The status of the stack instance, in terms of its synchronization with
    # its associated stack set.
    #
    # - `INOPERABLE`: A `DeleteStackInstances` operation has failed and left
    #   the stack in an unstable state. Stacks in this state are excluded
    #   from further `UpdateStackSet` operations. You might need to perform
    #   a `DeleteStackInstances` operation, with `RetainStacks` set to true,
    #   to delete the stack instance, and then delete the stack manually.
    # - `OUTDATED`: The stack isn't currently up to date with the stack set
    #   because either the associated stack failed during a `CreateStackSet`
    #   or `UpdateStackSet` operation, or the stack was part of a
    #   `CreateStackSet` or `UpdateStackSet` operation that failed or was
    #   stopped before the stack was created or updated.
    # - `CURRENT`: The stack is currently up to date with the stack set.
    member stack_instance_status : (AWS::ServiceCatalog::StackInstanceStatus | ::String), "StackInstanceStatus", converter: AWS::ServiceCatalog::Converters::StackInstanceStatus

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::StackInstanceStatus, StackInstanceStatus,
    {Current, "CURRENT", ""},
    {Outdated, "OUTDATED", ""},
    {Inoperable, "INOPERABLE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::StackSetOperationType, StackSetOperationType,
    {Create, "CREATE", ""},
    {Update, "UPDATE", ""},
    {Delete, "DELETE", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::ServiceCatalog::Status, Status,
    {Available, "AVAILABLE", ""},
    {Creating, "CREATING", ""},
    {Failed, "FAILED", ""},
  )

  # Information about a tag. A tag is a key-value pair. Tags are propagated
  # to the resources created when provisioning a product.
  class Tag
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The tag key.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value for this key.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Information about a TagOption.
  class TagOptionDetail
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The TagOption key.
    member key : ::String, "Key"

    # The TagOption value.
    member value : ::String, "Value"

    # The TagOption active state.
    member active : ::Bool, "Active"

    # The TagOption identifier.
    member id : ::String, "Id"

    # The Amazon Web Services account Id of the owner account that created
    # the TagOption.
    member owner : ::String, "Owner"

    define_shape_methods
  end

  struct TagOptionNotMigratedExceptionPayload
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    member message : ::String, "Message"

    define_shape_methods
  end

  # An operation requiring TagOptions failed because the TagOptions
  # migration process has not been performed for this account. Use the
  # Amazon Web Services Management Console to perform the migration process
  # before retrying the operation.
  class TagOptionNotMigratedException < ServiceError
    cbor_error TagOptionNotMigratedExceptionPayload, message: message
  end

  # Summary information about a TagOption.
  class TagOptionSummary
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The TagOption key.
    member key : ::String, "Key"

    # The TagOption value.
    member values : ::Array(::String), "Values"

    define_shape_methods
  end

  class TerminateProvisionedProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The name of the provisioned product. You cannot specify both
    # `ProvisionedProductName` and `ProvisionedProductId`.
    member provisioned_product_name : ::String, "ProvisionedProductName"

    # The identifier of the provisioned product. You cannot specify both
    # `ProvisionedProductName` and `ProvisionedProductId`.
    member provisioned_product_id : ::String, "ProvisionedProductId"

    # **Required.**
    # An idempotency token that uniquely identifies the termination request.
    # This token is only valid during the termination process. After the
    # provisioned product is terminated, subsequent requests to terminate
    # the same provisioned product always return **ResourceNotFound**.
    member terminate_token : ::String, "TerminateToken", required: true

    # If set to true, Service Catalog stops managing the specified
    # provisioned product even if it cannot delete the underlying resources.
    member ignore_errors : ::Bool, "IgnoreErrors"

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # When this boolean parameter is set to true, the
    # `TerminateProvisionedProduct` API deletes the Service Catalog
    # provisioned product. However, it does not remove the CloudFormation
    # stack, stack set, or the underlying resources of the deleted
    # provisioned product. The default value is false.
    member retain_physical_resources : ::Bool, "RetainPhysicalResources"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @terminate_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class TerminateProvisionedProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the result of this request.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  # The unique key-value pair for a tag that identifies provisioned product
  # resources.
  class UniqueTagResourceIdentifier
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # A unique key that's attached to a resource.
    member key : ::String, "Key"

    # A unique value that's attached to a resource.
    member value : ::String, "Value"

    define_shape_methods
  end

  class UpdateConstraintRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The identifier of the constraint.
    member id : ::String, "Id", required: true

    # The updated description of the constraint.
    member description : ::String, "Description"

    # The constraint parameters, in JSON format. The syntax depends on the
    # constraint type as follows:
    #
    # LAUNCH
    #
    # You are required to specify either the `RoleArn` or the
    # `LocalRoleName` but can't use both.
    #
    # Specify the `RoleArn` property as follows:
    #
    # `{"RoleArn" : "arn:aws:iam::123456789012:role/LaunchRole"}`
    #
    # Specify the `LocalRoleName` property as follows:
    #
    # `{"LocalRoleName": "SCBasicLaunchRole"}`
    #
    # If you specify the `LocalRoleName` property, when an account uses the
    # launch constraint, the IAM role with that name in the account will be
    # used. This allows launch-role constraints to be account-agnostic so
    # the administrator can create fewer resources per shared account.
    #
    # **Note:**
    #
    # The given role name must exist in the account used to create the
    # launch constraint and the account of the user who launches a product
    # with this launch constraint.
    #
    # You cannot have both a `LAUNCH` and a `STACKSET` constraint.
    #
    # You also cannot have more than one `LAUNCH` constraint on a product
    # and portfolio.
    #
    # NOTIFICATION
    #
    # Specify the `NotificationArns` property as follows:
    #
    # `{"NotificationArns" : ["arn:aws:sns:us-east-1:123456789012:Topic"]}`
    #
    # RESOURCE_UPDATE
    #
    # Specify the `TagUpdatesOnProvisionedProduct` property as follows:
    #
    # `{"Version":"2.0","Properties":{"TagUpdateOnProvisionedProduct":"String"}}`
    #
    # The `TagUpdatesOnProvisionedProduct` property accepts a string value
    # of `ALLOWED` or `NOT_ALLOWED`.
    #
    # STACKSET
    #
    # Specify the `Parameters` property as follows:
    #
    # `{"Version": "String", "Properties": {"AccountList": [ "String" ],
    # "RegionList": [ "String" ], "AdminRole": "String", "ExecutionRole":
    # "String"}}`
    #
    # You cannot have both a `LAUNCH` and a `STACKSET` constraint.
    #
    # You also cannot have more than one `STACKSET` constraint on a product
    # and portfolio.
    #
    # Products with a `STACKSET` constraint will launch an CloudFormation
    # stack set.
    #
    # TEMPLATE
    #
    # Specify the `Rules` property. For more information, see [Template
    # Constraint
    # Rules](http://docs.aws.amazon.com/servicecatalog/latest/adminguide/reference-template_constraint_rules.html).
    member parameters : ::String, "Parameters"

    define_shape_methods
  end

  class UpdateConstraintResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the constraint.
    member constraint_detail : AWS::ServiceCatalog::ConstraintDetail, "ConstraintDetail"

    # The constraint parameters.
    member constraint_parameters : ::String, "ConstraintParameters"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    define_shape_methods
  end

  class UpdatePortfolioRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The portfolio identifier.
    member id : ::String, "Id", required: true

    # The name to use for display purposes.
    member display_name : ::String, "DisplayName"

    # The updated description of the portfolio.
    member description : ::String, "Description"

    # The updated name of the portfolio provider.
    member provider_name : ::String, "ProviderName"

    # The tags to add.
    member add_tags : ::Array(AWS::ServiceCatalog::Tag), "AddTags"

    # The tags to remove.
    member remove_tags : ::Array(::String), "RemoveTags"

    define_shape_methods
  end

  class UpdatePortfolioResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the portfolio.
    member portfolio_detail : AWS::ServiceCatalog::PortfolioDetail, "PortfolioDetail"

    # Information about the tags associated with the portfolio.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    define_shape_methods
  end

  class UpdatePortfolioShareRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The unique identifier of the portfolio for which the share will be
    # updated.
    member portfolio_id : ::String, "PortfolioId", required: true

    # The Amazon Web Services account Id of the recipient account. This
    # field is required when updating an external account to account type
    # share.
    member account_id : ::String, "AccountId"

    member organization_node : AWS::ServiceCatalog::OrganizationNode, "OrganizationNode"

    # Enables or disables `TagOptions` sharing for the portfolio share. If
    # this field is not provided, the current state of TagOptions sharing on
    # the portfolio share will not be modified.
    member share_tag_options : ::Bool, "ShareTagOptions"

    # A flag to enables or disables `Principals` sharing in the portfolio.
    # If this field is not provided, the current state of the `Principals`
    # sharing on the portfolio share will not be modified.
    member share_principals : ::Bool, "SharePrincipals"

    define_shape_methods
  end

  class UpdatePortfolioShareResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The token that tracks the status of the `UpdatePortfolioShare`
    # operation for external account to account or organizational type
    # sharing.
    member portfolio_share_token : ::String, "PortfolioShareToken"

    # The status of `UpdatePortfolioShare` operation. You can also obtain
    # the operation status using `DescribePortfolioShareStatus` API.
    member status : (AWS::ServiceCatalog::ShareStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::ShareStatus

    define_shape_methods
  end

  class UpdateProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member id : ::String, "Id", required: true

    # The updated product name.
    member name : ::String, "Name"

    # The updated owner of the product.
    member owner : ::String, "Owner"

    # The updated description of the product.
    member description : ::String, "Description"

    # The updated distributor of the product.
    member distributor : ::String, "Distributor"

    # The updated support description for the product.
    member support_description : ::String, "SupportDescription"

    # The updated support email for the product.
    member support_email : ::String, "SupportEmail"

    # The updated support URL for the product.
    member support_url : ::String, "SupportUrl"

    # The tags to add to the product.
    member add_tags : ::Array(AWS::ServiceCatalog::Tag), "AddTags"

    # The tags to remove from the product.
    member remove_tags : ::Array(::String), "RemoveTags"

    # Specifies connection details for the updated product and syncs the
    # product to the connection source artifact. This automatically manages
    # the product's artifacts based on changes to the source. The
    # `SourceConnection` parameter consists of the following sub-fields.
    #
    # - `Type`
    # - `ConnectionParamters`
    member source_connection : AWS::ServiceCatalog::SourceConnection, "SourceConnection"

    define_shape_methods
  end

  class UpdateProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the product view.
    member product_view_detail : AWS::ServiceCatalog::ProductViewDetail, "ProductViewDetail"

    # Information about the tags associated with the product.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    define_shape_methods
  end

  class UpdateProvisionedProductRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # The name of the provisioned product. You cannot specify both
    # `ProvisionedProductName` and `ProvisionedProductId`.
    member provisioned_product_name : ::String, "ProvisionedProductName"

    # The identifier of the provisioned product. You must provide the name
    # or ID, but not both.
    member provisioned_product_id : ::String, "ProvisionedProductId"

    # The identifier of the product. You must provide the name or ID, but
    # not both.
    member product_id : ::String, "ProductId"

    # The name of the product. You must provide the name or ID, but not
    # both.
    member product_name : ::String, "ProductName"

    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId"

    # The name of the provisioning artifact. You must provide the name or
    # ID, but not both.
    member provisioning_artifact_name : ::String, "ProvisioningArtifactName"

    # The path identifier. This value is optional if the product has a
    # default path, and required if the product has more than one path. You
    # must provide the name or ID, but not both.
    member path_id : ::String, "PathId"

    # The name of the path. You must provide the name or ID, but not both.
    member path_name : ::String, "PathName"

    # The new parameters.
    member provisioning_parameters : ::Array(AWS::ServiceCatalog::UpdateProvisioningParameter), "ProvisioningParameters"

    # An object that contains information about the provisioning preferences
    # for a stack set.
    member provisioning_preferences : AWS::ServiceCatalog::UpdateProvisioningPreferences, "ProvisioningPreferences"

    # One or more tags. Requires the product to have `RESOURCE_UPDATE`
    # constraint with `TagUpdatesOnProvisionedProduct` set to `ALLOWED` to
    # allow tag updates.
    member tags : ::Array(AWS::ServiceCatalog::Tag), "Tags"

    # **Required.**
    # The idempotency token that uniquely identifies the provisioning update
    # request.
    member update_token : ::String, "UpdateToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @update_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateProvisionedProductResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the result of the request.
    member record_detail : AWS::ServiceCatalog::RecordDetail, "RecordDetail"

    define_shape_methods
  end

  class UpdateProvisionedProductPropertiesRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The identifier of the provisioned product.
    member provisioned_product_id : ::String, "ProvisionedProductId", required: true

    # **Required.**
    # A map that contains the provisioned product properties to be updated.
    #
    # The `LAUNCH_ROLE` key accepts role ARNs. This key allows an
    # administrator to call `UpdateProvisionedProductProperties` to update
    # the launch role that is associated with a provisioned product. This
    # role is used when an end user calls a provisioning operation such as
    # `UpdateProvisionedProduct`, `TerminateProvisionedProduct`, or
    # `ExecuteProvisionedProductServiceAction`. Only a role ARN is valid. A
    # user ARN is invalid.
    #
    # The `OWNER` key accepts user ARNs, IAM role ARNs, and STS assumed-role
    # ARNs. The owner is the user that has permission to see, update,
    # terminate, and execute service actions in the provisioned product.
    #
    # The administrator can change the owner of a provisioned product to
    # another IAM or STS entity within the same account. Both end user
    # owners and administrators can see ownership history of the provisioned
    # product using the `ListRecordHistory` API. The new owner can describe
    # all past records for the provisioned product using the
    # `DescribeRecord` API. The previous owner can no longer use
    # `DescribeRecord`, but can still see the product's history from when he
    # was an owner using `ListRecordHistory`.
    #
    # If a provisioned product ownership is assigned to an end user, they
    # can see and perform any action through the API or Service Catalog
    # console such as update, terminate, and execute service actions. If an
    # end user provisions a product and the owner is updated to someone
    # else, they will no longer be able to see or perform any actions
    # through API or the Service Catalog console on that provisioned
    # product.
    member provisioned_product_properties : ::Hash((AWS::ServiceCatalog::PropertyKey | ::String), ::String), "ProvisionedProductProperties", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::PropertyKey, AWS::JSON::IdentityConverter(::String)), required: true

    # **Required.**
    # The idempotency token that uniquely identifies the provisioning
    # product update request.
    member idempotency_token : ::String, "IdempotencyToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @idempotency_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  class UpdateProvisionedProductPropertiesResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The provisioned product identifier.
    member provisioned_product_id : ::String, "ProvisionedProductId"

    # A map that contains the properties updated.
    member provisioned_product_properties : ::Hash((AWS::ServiceCatalog::PropertyKey | ::String), ::String), "ProvisionedProductProperties", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::PropertyKey, AWS::JSON::IdentityConverter(::String))

    # The identifier of the record.
    member record_id : ::String, "RecordId"

    # The status of the request.
    member status : (AWS::ServiceCatalog::RecordStatus | ::String), "Status", converter: AWS::ServiceCatalog::Converters::RecordStatus

    define_shape_methods
  end

  class UpdateProvisioningArtifactRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    # **Required.**
    # The product identifier.
    member product_id : ::String, "ProductId", required: true

    # **Required.**
    # The identifier of the provisioning artifact.
    member provisioning_artifact_id : ::String, "ProvisioningArtifactId", required: true

    # The updated name of the provisioning artifact.
    member name : ::String, "Name"

    # The updated description of the provisioning artifact.
    member description : ::String, "Description"

    # Indicates whether the product version is active.
    #
    # Inactive provisioning artifacts are invisible to end users. End users
    # cannot launch or update a provisioned product from an inactive
    # provisioning artifact.
    member active : ::Bool, "Active"

    # Information set by the administrator to provide guidance to end users
    # about which provisioning artifacts to use.
    #
    # The `DEFAULT` value indicates that the product version is active.
    #
    # The administrator can set the guidance to `DEPRECATED` to inform users
    # that the product version is deprecated. Users are able to make updates
    # to a provisioned product of a deprecated version but cannot launch new
    # provisioned products using a deprecated version.
    member guidance : (AWS::ServiceCatalog::ProvisioningArtifactGuidance | ::String), "Guidance", converter: AWS::ServiceCatalog::Converters::ProvisioningArtifactGuidance

    define_shape_methods
  end

  class UpdateProvisioningArtifactResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the provisioning artifact.
    member provisioning_artifact_detail : AWS::ServiceCatalog::ProvisioningArtifactDetail, "ProvisioningArtifactDetail"

    # The URL of the CloudFormation template in Amazon S3 or GitHub in JSON
    # format.
    member info : ::Hash(::String, ::String), "Info"

    # The status of the current request.
    member status : (AWS::ServiceCatalog::Status | ::String), "Status", converter: AWS::ServiceCatalog::Converters::Status

    define_shape_methods
  end

  # The parameter key-value pair used to update a provisioned product.
  class UpdateProvisioningParameter
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The parameter key.
    member key : ::String, "Key"

    # The parameter value.
    member value : ::String, "Value"

    # If set to true, `Value` is ignored and the previous parameter value is
    # kept.
    member use_previous_value : ::Bool, "UsePreviousValue", default: false

    define_shape_methods
  end

  # The user-defined preferences that will be applied when updating a
  # provisioned product. Not all preferences are applicable to all
  # provisioned product types.
  class UpdateProvisioningPreferences
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # One or more Amazon Web Services accounts that will have access to the
    # provisioned product.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # The Amazon Web Services accounts specified should be within the list
    # of accounts in the `STACKSET` constraint. To get the list of accounts
    # in the `STACKSET` constraint, use the `DescribeProvisioningParameters`
    # operation.
    #
    # If no values are specified, the default value is all accounts from the
    # `STACKSET` constraint.
    member stack_set_accounts : ::Array(::String), "StackSetAccounts"

    # One or more Amazon Web Services Regions where the provisioned product
    # will be available.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # The specified Regions should be within the list of Regions from the
    # `STACKSET` constraint. To get the list of Regions in the `STACKSET`
    # constraint, use the `DescribeProvisioningParameters` operation.
    #
    # If no values are specified, the default value is all Regions from the
    # `STACKSET` constraint.
    member stack_set_regions : ::Array(::String), "StackSetRegions"

    # The number of accounts, per Region, for which this operation can fail
    # before Service Catalog stops the operation in that Region. If the
    # operation is stopped in a Region, Service Catalog doesn't attempt the
    # operation in any subsequent Regions.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetFailureToleranceCount`
    # or `StackSetFailureTolerancePercentage`, but not both.
    #
    # The default value is `0` if no value is specified.
    member stack_set_failure_tolerance_count : ::Int32, "StackSetFailureToleranceCount"

    # The percentage of accounts, per Region, for which this stack operation
    # can fail before Service Catalog stops the operation in that Region. If
    # the operation is stopped in a Region, Service Catalog doesn't attempt
    # the operation in any subsequent Regions.
    #
    # When calculating the number of accounts based on the specified
    # percentage, Service Catalog rounds down to the next whole number.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetFailureToleranceCount`
    # or `StackSetFailureTolerancePercentage`, but not both.
    member stack_set_failure_tolerance_percentage : ::Int32, "StackSetFailureTolerancePercentage"

    # The maximum number of accounts in which to perform this operation at
    # one time. This is dependent on the value of
    # `StackSetFailureToleranceCount`. `StackSetMaxConcurrentCount` is at
    # most one more than the `StackSetFailureToleranceCount`.
    #
    # Note that this setting lets you specify the maximum for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetMaxConcurrentCount` or
    # `StackSetMaxConcurrentPercentage`, but not both.
    member stack_set_max_concurrency_count : ::Int32, "StackSetMaxConcurrencyCount"

    # The maximum percentage of accounts in which to perform this operation
    # at one time.
    #
    # When calculating the number of accounts based on the specified
    # percentage, Service Catalog rounds down to the next whole number. This
    # is true except in cases where rounding down would result is zero. In
    # this case, Service Catalog sets the number as `1` instead.
    #
    # Note that this setting lets you specify the maximum for operations.
    # For large deployments, under certain circumstances the actual number
    # of accounts acted upon concurrently may be lower due to service
    # throttling.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # Conditional: You must specify either `StackSetMaxConcurrentCount` or
    # `StackSetMaxConcurrentPercentage`, but not both.
    member stack_set_max_concurrency_percentage : ::Int32, "StackSetMaxConcurrencyPercentage"

    # Determines what action Service Catalog performs to a stack set or a
    # stack instance represented by the provisioned product. The default
    # value is `UPDATE` if nothing is specified.
    #
    # Applicable only to a `CFN_STACKSET` provisioned product type.
    #
    # CREATE
    #
    # Creates a new stack instance in the stack set represented by the
    # provisioned product. In this case, only new stack instances are
    # created based on accounts and Regions; if new ProductId or
    # ProvisioningArtifactID are passed, they will be ignored.
    #
    # UPDATE
    #
    # Updates the stack set represented by the provisioned product and also
    # its stack instances.
    #
    # DELETE
    #
    # Deletes a stack instance in the stack set represented by the
    # provisioned product.
    member stack_set_operation_type : (AWS::ServiceCatalog::StackSetOperationType | ::String), "StackSetOperationType", converter: AWS::ServiceCatalog::Converters::StackSetOperationType

    define_shape_methods
  end

  class UpdateServiceActionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The self-service action identifier.
    member id : ::String, "Id", required: true

    # The self-service action name.
    member name : ::String, "Name"

    # A map that defines the self-service action.
    member definition : ::Hash((AWS::ServiceCatalog::ServiceActionDefinitionKey | ::String), ::String), "Definition", converter: AWS::JSON::EnumKeyedHashConverter(::AWS::ServiceCatalog::ServiceActionDefinitionKey, AWS::JSON::IdentityConverter(::String))

    # The self-service action description.
    member description : ::String, "Description"

    # The language code.
    #
    # - `jp` - Japanese
    # - `zh` - Chinese
    member accept_language : ::String, "AcceptLanguage"

    define_shape_methods
  end

  class UpdateServiceActionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Detailed information about the self-service action.
    member service_action_detail : AWS::ServiceCatalog::ServiceActionDetail, "ServiceActionDetail"

    define_shape_methods
  end

  class UpdateTagOptionRequest
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # **Required.**
    # The TagOption identifier.
    member id : ::String, "Id", required: true

    # The updated value.
    member value : ::String, "Value"

    # The updated active state.
    member active : ::Bool, "Active"

    define_shape_methods
  end

  class UpdateTagOptionResponse
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # Information about the TagOption.
    member tag_option_detail : AWS::ServiceCatalog::TagOptionDetail, "TagOptionDetail"

    define_shape_methods
  end

  # Additional information provided by the administrator.
  class UsageInstruction
    include ::AWS::Core::ShapeDSL::Lazy
    include ::AWS::Core::ShapeDSL::CborCoding

    # The usage instruction type for the value.
    member type_ : ::String, "Type"

    # The usage instruction value for this type.
    member value : ::String, "Value"

    define_shape_methods
  end
end
