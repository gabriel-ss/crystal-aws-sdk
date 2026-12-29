require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::PartnerCentralSelling
  # Contains the request parameters for the `AcceptEngagementInvitation`
  # operation.
  class AcceptEngagementInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `CatalogType` parameter specifies the catalog associated with the
    # engagement invitation. Accepted values are `AWS` and `Sandbox`, which
    # determine the environment in which the engagement invitation is
    # managed.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The `Identifier` parameter in the `AcceptEngagementInvitationRequest`
    # specifies the unique identifier of the `EngagementInvitation` to be
    # accepted. Providing the correct identifier ensures that the intended
    # invitation is accepted.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes why access was denied.
    member message : ::String, "Message"

    # The reason why access was denied for the requested operation.
    member reason : (AWS::PartnerCentralSelling::AccessDeniedExceptionErrorCode | ::String), "Reason", converter: AWS::PartnerCentralSelling::Converters::AccessDeniedExceptionErrorCode

    define_shape_methods
  end

  # This error occurs when you don't have permission to perform the
  # requested action.
  #
  # You don’t have access to this action or resource. Review IAM policies
  # or contact your AWS administrator for assistance.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "Message"
  end

  # The code that identifies why AWS Partner Central denied access to the
  # requested operation.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AccessDeniedExceptionErrorCode, AccessDeniedExceptionErrorCode,
    {IncompatibleBenefitAwsPartnerState, "INCOMPATIBLE_BENEFIT_AWS_PARTNER_STATE", ""},
    {SearchOpportunitiesNotEnabled, "SEARCH_OPPORTUNITIES_NOT_ENABLED", ""},
    {SearchOpportunitiesDataNotRoutedToDdb, "SEARCH_OPPORTUNITIES_DATA_NOT_ROUTED_TO_DDB", ""},
    {OpportunityBulkJobNotEnabled, "OPPORTUNITY_BULK_JOB_NOT_ENABLED", ""},
  )

  # Specifies the `Customer`'s account details associated with the
  # `Opportunity`.
  class Account
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the end `Customer`'s company name associated with the
    # `Opportunity`.
    member company_name : ::String, "CompanyName", required: true

    # Specifies the industry the end `Customer` belongs to that's associated
    # with the `Opportunity`. It refers to the category or sector where the
    # customer's business operates. This is a required field.
    member industry : (AWS::PartnerCentralSelling::Industry | ::String), "Industry", converter: AWS::PartnerCentralSelling::Converters::Industry

    # Specifies the end `Customer`'s industry associated with the
    # `Opportunity`, when the selected value in the `Industry` field is
    # `Other`.
    member other_industry : ::String, "OtherIndustry"

    # Specifies the end customer's company website URL associated with the
    # `Opportunity`. This value is crucial to map the customer within the
    # Amazon Web Services CRM system. This field is required in all cases
    # except when the opportunity is related to national security.
    member website_url : ::String, "WebsiteUrl"

    # Specifies the `Customer` Amazon Web Services account ID associated
    # with the `Opportunity`.
    member aws_account_id : ::String, "AwsAccountId"

    # Specifies the end `Customer`'s address details associated with the
    # `Opportunity`.
    member address : AWS::PartnerCentralSelling::Address, "Address"

    # Indicates the `Customer` DUNS number, if available.
    member duns : ::String, "Duns"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", other_industry="
      @other_industry.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", aws_account_id="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", duns="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A snapshot of the customer company's identity for an account-planning
  # engagement. The caller can supply these details so that an account can
  # be identified even when it isn't yet mapped to an AWS account.
  class AccountCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer company.
    member company_name : ::String, "CompanyName", required: true

    # The industry classification of the customer company.
    member industry : ::String, "Industry"

    # The website URL of the customer company.
    member website_url : ::String, "WebsiteUrl"

    # The country of the customer company, as an ISO 3166-1 alpha-2 country
    # code.
    member country_code : (AWS::PartnerCentralSelling::CountryCode | ::String), "CountryCode", converter: AWS::PartnerCentralSelling::Converters::CountryCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The content of an account-planning invitation. It carries what the
  # invited party needs to identify which account the plan concerns, because
  # the receiver can't read the account resource directly. The account can
  # be named by its identifier, by a customer identity snapshot, or both.
  class AccountPlanningInvitationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the customer account that the plan concerns, as an
    # Amazon Resource Name (ARN) or a customer account identifier.
    member account_identifier : ::String, "AccountIdentifier"

    # A caller-supplied snapshot of the customer company's identity, so that
    # the receiver can tell which account the plan concerns even when the
    # account isn't yet mapped to an AWS account.
    member customer : AWS::PartnerCentralSelling::AccountCustomer, "Customer"

    # The sender's contact information for this account plan.
    member sender_contacts : ::Array(AWS::PartnerCentralSelling::SenderContact), "SenderContacts"

    # When the sender prefers to be contacted about this account plan. This
    # information is advisory.
    member preferred_contact : AWS::PartnerCentralSelling::PreferredContactWindow, "PreferredContact"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_identifier="
      @account_identifier.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", sender_contacts="
      io << "[REDACTED]"
      io << ", preferred_contact="
      @preferred_contact.inspect(io)
      io << ">"
    end
  end

  # Contains the account details of the partner who received the Engagement
  # Invitation, including the AWS account ID and company name.
  class AccountReceiver
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the AWS account ID of the partner who received the
    # Engagement Invitation. This is a unique identifier for managing
    # engagements with specific AWS accounts.
    member aws_account_id : ::String, "AwsAccountId", required: true

    # Represents the alias of the partner account receiving the Engagement
    # Invitation, making it easier to identify and track the recipient in
    # reports or logs.
    member alias_ : ::String, "Alias"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws_account_id="
      io << "[REDACTED]"
      io << ", alias_="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains an `Account`'s subset of fields.
  class AccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the end `Customer`'s company name associated with the
    # `Opportunity`.
    member company_name : ::String, "CompanyName", required: true

    # Specifies which industry the end `Customer` belongs to associated with
    # the `Opportunity`. It refers to the category or sector that the
    # customer's business operates in.
    #
    # To submit a value outside the picklist, use `Other`.
    #
    # Conditionally mandatory if `Other` is selected for Industry Vertical
    # in LOVs.
    member industry : (AWS::PartnerCentralSelling::Industry | ::String), "Industry", converter: AWS::PartnerCentralSelling::Converters::Industry

    # Specifies the end `Customer`'s industry associated with the
    # `Opportunity`, when the selected value in the `Industry` field is
    # `Other`. This field is relevant when the customer's industry doesn't
    # fall under the predefined picklist values and requires a custom
    # description.
    member other_industry : ::String, "OtherIndustry"

    # Specifies the end customer's company website URL associated with the
    # `Opportunity`. This value is crucial to map the customer within the
    # Amazon Web Services CRM system.
    member website_url : ::String, "WebsiteUrl"

    # Specifies the end `Customer`'s address details associated with the
    # `Opportunity`.
    member address : AWS::PartnerCentralSelling::AddressSummary, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", other_industry="
      @other_industry.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the end `Customer`'s address details associated with the
  # `Opportunity`.
  class Address
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the end `Customer`'s city associated with the `Opportunity`.
    member city : ::String, "City"

    # Specifies the end `Customer`'s postal code associated with the
    # `Opportunity`.
    member postal_code : ::String, "PostalCode"

    # Specifies the end `Customer`'s state or region associated with the
    # `Opportunity`.
    #
    # Valid values: `Alabama | Alaska | American Samoa | Arizona | Arkansas
    # | California | Colorado | Connecticut | Delaware | Dist. of Columbia |
    # Federated States of Micronesia | Florida | Georgia | Guam | Hawaii |
    # Idaho | Illinois | Indiana | Iowa | Kansas | Kentucky | Louisiana |
    # Maine | Marshall Islands | Maryland | Massachusetts | Michigan |
    # Minnesota | Mississippi | Missouri | Montana | Nebraska | Nevada | New
    # Hampshire | New Jersey | New Mexico | New York | North Carolina |
    # North Dakota | Northern Mariana Islands | Ohio | Oklahoma | Oregon |
    # Palau | Pennsylvania | Puerto Rico | Rhode Island | South Carolina |
    # South Dakota | Tennessee | Texas | Utah | Vermont | Virginia | Virgin
    # Islands | Washington | West Virginia | Wisconsin | Wyoming | APO/AE |
    # AFO/FPO | FPO, AP`
    member state_or_region : ::String, "StateOrRegion"

    # Specifies the end `Customer`'s country associated with the
    # `Opportunity`.
    member country_code : (AWS::PartnerCentralSelling::CountryCode | ::String), "CountryCode", converter: AWS::PartnerCentralSelling::Converters::CountryCode

    # Specifies the end `Customer`'s street address associated with the
    # `Opportunity`.
    member street_address : ::String, "StreetAddress"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " city="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", street_address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains an `Address` object's subset of fields.
  class AddressSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the end `Customer`'s city associated with the `Opportunity`.
    member city : ::String, "City"

    # Specifies the end `Customer`'s postal code associated with the
    # `Opportunity`.
    member postal_code : ::String, "PostalCode"

    # Specifies the end `Customer`'s state or region associated with the
    # `Opportunity`.
    #
    # Valid values: `Alabama | Alaska | American Samoa | Arizona | Arkansas
    # | California | Colorado | Connecticut | Delaware | Dist. of Columbia |
    # Federated States of Micronesia | Florida | Georgia | Guam | Hawaii |
    # Idaho | Illinois | Indiana | Iowa | Kansas | Kentucky | Louisiana |
    # Maine | Marshall Islands | Maryland | Massachusetts | Michigan |
    # Minnesota | Mississippi | Missouri | Montana | Nebraska | Nevada | New
    # Hampshire | New Jersey | New Mexico | New York | North Carolina |
    # North Dakota | Northern Mariana Islands | Ohio | Oklahoma | Oregon |
    # Palau | Pennsylvania | Puerto Rico | Rhode Island | South Carolina |
    # South Dakota | Tennessee | Texas | Utah | Vermont | Virginia | Virgin
    # Islands | Washington | West Virginia | Wisconsin | Wyoming | APO/AE |
    # AFO/FPO | FPO, AP`
    member state_or_region : ::String, "StateOrRegion"

    # Specifies the end `Customer`'s country associated with the
    # `Opportunity`.
    member country_code : (AWS::PartnerCentralSelling::CountryCode | ::String), "CountryCode", converter: AWS::PartnerCentralSelling::Converters::CountryCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " city="
      io << "[REDACTED]"
      io << ", postal_code="
      io << "[REDACTED]"
      io << ", state_or_region="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The fields that you can group customer accounts by in
  # `GetCustomerAccountStatistics`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AggregatableField, AggregatableField,
    {EnrichmentStatus, "ENRICHMENT_STATUS", "Group by the enrichment status of the customer account."},
    {AwsIndustry, "AWS_INDUSTRY", "Group by the industry of the customer, as classified by AWS."},
    {Segment, "SEGMENT", "Group by the market segment of the customer."},
    {Region, "REGION", "Group by the region of the customer."},
    {SolutionCategory, "SOLUTION_CATEGORY", "Group by the category of the recommended solution."},
    {AccountPlanningQualification, "ACCOUNT_PLANNING_QUALIFICATION", "Group by whether the customer qualifies for account planning."},
    {ProgramEligibility, "PROGRAM_ELIGIBILITY", "Group by the AWS programs that the customer is eligible for."},
    {MarketplaceEngagementScore, "MARKETPLACE_ENGAGEMENT_SCORE", "Group by the AWS Marketplace engagement score of the customer."},
    {Geo, "GEO", "Group by the geographic area of the customer."},
    {Country, "COUNTRY", "Group by the country of the customer."},
    {SolutionScore, "SOLUTION_SCORE", "Group by the score of the recommended solution."},
  )

  # Groups customer accounts by the values of a field.
  class AggregationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field to group the customer accounts by. Specify one field.
    member group_by : ::Array((AWS::PartnerCentralSelling::AggregatableField | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::AggregatableField), required: true

    define_shape_methods
  end

  # The result of an aggregation. It includes the grouped field, the number
  # of customer accounts for each value, and the number of accounts with
  # other values.
  class AggregationResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field that the customer accounts are grouped by.
    member group_by : ::Array((AWS::PartnerCentralSelling::AggregatableField | ::String)), "GroupBy", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::AggregatableField), required: true

    # **Required.**
    # The groups of customer accounts, one for each value of the field, with
    # the number of accounts in each group.
    member buckets : ::Array(AWS::PartnerCentralSelling::Bucket), "Buckets", required: true

    # **Required.**
    # The number of customer accounts that have a value not included in
    # `Buckets`.
    member other_count : ::Int32, "OtherCount", required: true

    define_shape_methods
  end

  # Contains the request parameters for the `AssignOpportunity` operation.
  class AssignOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity is assigned in. Use `AWS`
    # to assign real opportunities in the Amazon Web Services catalog, and
    # `Sandbox` for testing in secure, isolated environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Requires the `Opportunity`'s unique identifier when you want to assign
    # it to another user. Provide the correct identifier so the intended
    # opportunity is reassigned.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # Specifies the user or team member responsible for managing the
    # assigned opportunity. This field identifies the *Assignee* based on
    # the partner's internal team structure. Ensure that the email address
    # is associated with a registered user in your Partner Central account.
    member assignee : AWS::PartnerCentralSelling::AssigneeContact, "Assignee", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", assignee="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the contact details of the individual assigned to manage the
  # opportunity within the partner organization. This helps to ensure that
  # there is a point of contact for the opportunity's progress.
  class AssigneeContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the email address of the assignee. This email is used for
    # communications and notifications related to the opportunity.
    member email : ::String, "Email", required: true

    # **Required.**
    # Specifies the first name of the assignee managing the opportunity. The
    # system automatically retrieves this value from the user profile by
    # referencing the associated email address.
    member first_name : ::String, "FirstName", required: true

    # **Required.**
    # Specifies the last name of the assignee managing the opportunity. The
    # system automatically retrieves this value from the user profile by
    # referencing the associated email address.
    member last_name : ::String, "LastName", required: true

    # **Required.**
    # Specifies the business title of the assignee managing the opportunity.
    # This helps clarify the individual's role and responsibilities within
    # the organization. Use the value `PartnerAccountManager` to update
    # details of the opportunity owner.
    member business_title : ::String, "BusinessTitle", required: true

    # Specifies the contact phone number of the assignee responsible for the
    # opportunity or engagement. This field enables direct communication for
    # time-sensitive matters and facilitates coordination between AWS and
    # partner teams.
    member phone : ::String, "Phone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the request parameters for the `AssociateOpportunity`
  # operation.
  class AssociateOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity association is made in.
    # Use `AWS` to associate opportunities in the Amazon Web Services
    # catalog, and `Sandbox` for testing in secure, isolated environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Requires the `Opportunity`'s unique identifier when you want to
    # associate it with a related entity. Provide the correct identifier so
    # the intended opportunity is updated with the association.
    member opportunity_identifier : ::String, "OpportunityIdentifier", required: true

    # **Required.**
    # Specifies the entity type that you're associating with the
    # `Opportunity`. This helps to categorize and properly process the
    # association.
    member related_entity_type : (AWS::PartnerCentralSelling::RelatedEntityType | ::String), "RelatedEntityType", converter: AWS::PartnerCentralSelling::Converters::RelatedEntityType, required: true

    # **Required.**
    # Requires the related entity's unique identifier when you want to
    # associate it with the `Opportunity`. For Amazon Web Services
    # Marketplace entities, provide the Amazon Resource Name (ARN). Use the
    # [Amazon Web Services Marketplace
    # API](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html)
    # to obtain the ARN.
    member related_entity_identifier : ::String, "RelatedEntityIdentifier", required: true

    define_shape_methods
  end

  # The reason that AWS gives for closing an opportunity as lost.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AwsClosedLostReason, AwsClosedLostReason,
    {Administrative, "Administrative", ""},
    {BusinessAssociateAgreement, "Business Associate Agreement", ""},
    {CompanyAcquiredDissolved, "Company Acquired/Dissolved", ""},
    {CompetitiveOffering, "Competitive Offering", ""},
    {CustomerDataRequirement, "Customer Data Requirement", ""},
    {CustomerDeficiency, "Customer Deficiency", ""},
    {CustomerExperience, "Customer Experience", ""},
    {DelayCancellationOfProject, "Delay / Cancellation of Project", ""},
    {Duplicate, "Duplicate", ""},
    {DuplicateOpportunity, "Duplicate Opportunity", ""},
    {ExecutiveBlocker, "Executive Blocker", ""},
    {FailedVetting, "Failed Vetting", ""},
    {FeatureLimitation, "Feature Limitation", ""},
    {FinancialCommercial, "Financial/Commercial", ""},
    {InsufficientAmazonValue, "Insufficient Amazon Value", ""},
    {InsufficientAwsValue, "Insufficient AWS Value", ""},
    {InternationalConstraints, "International Constraints", ""},
    {LegalTaxRegulatory, "Legal / Tax / Regulatory", ""},
    {LegalTermsAndConditions, "Legal Terms and Conditions", ""},
    {LostToCompetitor, "Lost to Competitor", ""},
    {LostToCompetitorGoogle, "Lost to Competitor - Google", ""},
    {LostToCompetitorMicrosoft, "Lost to Competitor - Microsoft", ""},
    {LostToCompetitorOther, "Lost to Competitor - Other", ""},
    {LostToCompetitorRackspace, "Lost to Competitor - Rackspace", ""},
    {LostToCompetitorSoftlayer, "Lost to Competitor - SoftLayer", ""},
    {LostToCompetitorVmware, "Lost to Competitor - VMWare", ""},
    {NoCustomerReference, "No Customer Reference", ""},
    {NoIntegrationResources, "No Integration Resources", ""},
    {NoOpportunity, "No Opportunity", ""},
    {NoPerceivedValueOfMp, "No Perceived Value of MP", ""},
    {NoResponse, "No Response", ""},
    {NotCommittedToAws, "Not Committed to AWS", ""},
    {NoUpdate, "No Update", ""},
    {OnPremisesDeployment, "On Premises Deployment", ""},
    {Other, "Other", ""},
    {OtherDetailsInDescription, "Other (Details in Description)", ""},
    {PartnerGap, "Partner Gap", ""},
    {PastDue, "Past Due", ""},
    {PeopleRelationshipGovernance, "People/Relationship/Governance", ""},
    {PlatformTechnologyLimitation, "Platform Technology Limitation", ""},
    {PreferenceForCompetitor, "Preference for Competitor", ""},
    {Price, "Price", ""},
    {ProductTechnology, "Product/Technology", ""},
    {ProductNotOnAws, "Product Not on AWS", ""},
    {SecurityCompliance, "Security / Compliance", ""},
    {SelfService, "Self-Service", ""},
    {TechnicalLimitations, "Technical Limitations", ""},
    {TermSheetImpasse, "Term Sheet Impasse", ""},
  )

  # The information that we provide about the matched customer, in addition
  # to the details that you supplied. Present only when `EnrichmentStatus`
  # is `ENRICHED`.
  class AwsEnrichment
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the customer that AWS provides.
    member customer : AWS::PartnerCentralSelling::AwsEnrichmentCustomer, "Customer"

    # Insights that AWS computes for the customer.
    member insights : AWS::PartnerCentralSelling::AwsEnrichmentInsights, "Insights"

    define_shape_methods
  end

  # Recorded facts that we hold about the matched customer, such as the
  # industry, sector, company size, and region.
  class AwsEnrichmentCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the customer, as recorded by AWS.
    member account_name : ::String, "AccountName"

    # The industry of the customer, as classified by AWS.
    member industry : ::String, "Industry"

    # The sub-industry of the customer, as classified by AWS.
    member sub_industry : ::String, "SubIndustry"

    # The sector of the customer, as classified by AWS.
    member sector : ::String, "Sector"

    # The market segment of the customer, as classified by AWS.
    member segment : ::String, "Segment"

    # The size of the customer company.
    member company_size : ::String, "CompanySize"

    # The region of the customer, as classified by AWS.
    member region : ::String, "Region"

    # The sub-region of the customer, as classified by AWS.
    member sub_region : ::String, "SubRegion"

    # The geographic area of the customer, as classified by AWS.
    member geo : ::String, "Geo"

    # The country of the customer.
    member country : ::String, "Country"

    # Indicates whether the customer qualifies for account planning with
    # AWS.
    member customer_account_planning_qualification : ::String, "CustomerAccountPlanningQualification"

    # The AWS programs that the customer is eligible for.
    member eligible_programs : ::Array(::String), "EligiblePrograms"

    define_shape_methods
  end

  # Recorded facts about the matched customer for an account in search
  # results. It carries the fields that you can filter and group by.
  class AwsEnrichmentCustomerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The industry of the customer, as classified by AWS.
    member industry : ::String, "Industry"

    # Indicates whether the customer qualifies for account planning with
    # AWS.
    member account_planning_qualification : ::String, "AccountPlanningQualification"

    # The AWS programs that the customer is eligible for.
    member eligible_programs : ::Array(::String), "EligiblePrograms"

    # The geographic area of the customer, as classified by AWS.
    member geo : ::String, "Geo"

    # The country of the customer.
    member country : ::String, "Country"

    # The market segment of the customer, as classified by AWS.
    member segment : ::String, "Segment"

    define_shape_methods
  end

  # Values that we compute about the matched customer, such as the
  # marketplace engagement score and the solution propensity. These differ
  # from the recorded facts in `Customer`.
  class AwsEnrichmentInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The level of engagement of the customer with AWS Marketplace. Valid
    # values are `High`, `Medium`, and `Low`.
    member marketplace_engagement_score : ::String, "MarketplaceEngagementScore"

    # The category of the solution that AWS recommends for the customer.
    member solution_category : ::String, "SolutionCategory"

    # The likelihood that the customer adopts the recommended solution.
    # Valid values are `High`, `Medium`, and `Low`.
    member solution_score : ::String, "SolutionScore"

    # The sub-category of the solution that AWS recommends for the customer.
    member solution_sub_category : ::String, "SolutionSubCategory"

    define_shape_methods
  end

  # Computed values about the matched customer for an account in search
  # results. It carries the fields that you can sort and filter by.
  class AwsEnrichmentInsightsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The level of engagement of the customer with AWS Marketplace. Valid
    # values are `High`, `Medium`, and `Low`.
    member marketplace_engagement_score : ::String, "MarketplaceEngagementScore"

    # The category of the solution that AWS recommends for the customer.
    member solution_category : ::String, "SolutionCategory"

    # The likelihood that the customer adopts the recommended solution.
    # Valid values are `High`, `Medium`, and `Low`.
    member solution_score : ::String, "SolutionScore"

    define_shape_methods
  end

  # The AWS enrichment information for an account in search results. It
  # carries a reduced set of fields compared to the enrichment information
  # that `GetCustomerAccount` returns. Present only when `EnrichmentStatus`
  # is `ENRICHED`.
  class AwsEnrichmentSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Information about the customer that AWS provides.
    member customer : AWS::PartnerCentralSelling::AwsEnrichmentCustomerSummary, "Customer"

    # Insights that AWS computes for the customer.
    member insights : AWS::PartnerCentralSelling::AwsEnrichmentInsightsSummary, "Insights"

    define_shape_methods
  end

  # Specifies whether a marketing development fund (MDF) funds the marketing
  # activity. The value is `Yes` if an MDF funds the activity, or `No` if it
  # doesn't.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AwsFundingUsed, AwsFundingUsed,
    {Yes, "Yes", ""},
    {No, "No", ""},
  )

  # The business title of an AWS team member who works on the opportunity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AwsMemberBusinessTitle, AwsMemberBusinessTitle,
    {AwsSalesRep, "AWSSalesRep", ""},
    {AwsAccountOwner, "AWSAccountOwner", ""},
    {Wwpspdm, "WWPSPDM", ""},
    {Pdm, "PDM", ""},
    {Psm, "PSM", ""},
    {Isvsm, "ISVSM", ""},
    {Signatory, "Signatory", ""},
  )

  # Represents the customer associated with the AWS opportunity. This field
  # captures key details about the customer that are necessary for managing
  # the opportunity.
  class AwsOpportunityCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides a list of customer contacts involved in the opportunity.
    # These contacts may include decision makers, influencers, and other
    # stakeholders within the customer's organization.
    member contacts : ::Array(AWS::PartnerCentralSelling::Contact), "Contacts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contacts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains insights provided by AWS for the opportunity, offering
  # recommendations and analysis that can help the partner optimize their
  # engagement and strategy.
  class AwsOpportunityInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides recommendations from AWS on the next best actions to take in
    # order to move the opportunity forward and increase the likelihood of
    # success.
    member next_best_actions : ::String, "NextBestActions"

    # Represents a score assigned by AWS to indicate the level of engagement
    # and potential success for the opportunity. This score helps partners
    # prioritize their efforts.
    member engagement_score : (AWS::PartnerCentralSelling::EngagementScore | ::String), "EngagementScore", converter: AWS::PartnerCentralSelling::Converters::EngagementScore

    # Source-separated spend insights that provide independent analysis for
    # AWS recommendations and partner estimates.
    member aws_products_spend_insights_by_source : AWS::PartnerCentralSelling::AwsProductsSpendInsightsBySource, "AwsProductsSpendInsightsBySource"

    # Opportunity quality assessment. Null if not yet scored.
    member opportunity_quality : AWS::PartnerCentralSelling::OpportunityQuality, "OpportunityQuality"

    # List of recommendations from various agent-driven sources.
    member recommendations : ::Array(AWS::PartnerCentralSelling::Recommendation), "Recommendations"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " next_best_actions="
      @next_best_actions.inspect(io)
      io << ", engagement_score="
      @engagement_score.inspect(io)
      io << ", aws_products_spend_insights_by_source="
      io << "[REDACTED]"
      io << ", opportunity_quality="
      @opportunity_quality.inspect(io)
      io << ", recommendations="
      @recommendations.inspect(io)
      io << ">"
    end
  end

  # Tracks the lifecycle of the AWS opportunity, including stages such as
  # qualification, validation, and closure. This field helps partners
  # understand the current status and progression of the opportunity.
  class AwsOpportunityLifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the expected date by which the opportunity is projected to
    # close. This field helps in planning resources and timelines for both
    # the partner and AWS.
    member target_close_date : ::String, "TargetCloseDate"

    # Indicates the reason why an opportunity was marked as `Closed Lost`.
    # This helps in understanding the context behind the lost opportunity
    # and aids in refining future strategies.
    member closed_lost_reason : (AWS::PartnerCentralSelling::AwsClosedLostReason | ::String), "ClosedLostReason", converter: AWS::PartnerCentralSelling::Converters::AwsClosedLostReason

    # Represents the current stage of the opportunity in its lifecycle, such
    # as `Qualification`, `Validation`, or `Closed Won`. This helps in
    # understanding the opportunity's progress.
    member stage : (AWS::PartnerCentralSelling::AwsOpportunityStage | ::String), "Stage", converter: AWS::PartnerCentralSelling::Converters::AwsOpportunityStage

    # Specifies the immediate next steps required to progress the
    # opportunity. These steps are based on AWS guidance and the current
    # stage of the opportunity.
    member next_steps : ::String, "NextSteps"

    # Provides a historical log of previous next steps that were taken to
    # move the opportunity forward. This helps in tracking the
    # decision-making process and identifying any delays or obstacles
    # encountered.
    member next_steps_history : ::Array(AWS::PartnerCentralSelling::ProfileNextStepsHistory), "NextStepsHistory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_close_date="
      @target_close_date.inspect(io)
      io << ", closed_lost_reason="
      @closed_lost_reason.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", next_steps="
      io << "[REDACTED]"
      io << ", next_steps_history="
      @next_steps_history.inspect(io)
      io << ">"
    end
  end

  # Captures details about the project associated with the opportunity,
  # including objectives, scope, and customer requirements.
  class AwsOpportunityProject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Indicates the expected spending by the customer over the course of the
    # project. This value helps partners and AWS estimate the financial
    # impact of the opportunity. Use the [AWS Pricing
    # Calculator](https://calculator.aws/#/) to create an estimate of the
    # customer’s total spend. If only annual recurring revenue (ARR) is
    # available, distribute it across 12 months to provide an average
    # monthly value.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::ExpectedCustomerSpend), "ExpectedCustomerSpend"

    # AWS partition where the opportunity will be deployed. Possible values:
    # `aws-eusc` for AWS European Sovereign Cloud, `null` for all other
    # partitions.
    member aws_partition : (AWS::PartnerCentralSelling::AwsPartition | ::String), "AwsPartition", converter: AWS::PartnerCentralSelling::Converters::AwsPartition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " expected_customer_spend="
      io << "[REDACTED]"
      io << ", aws_partition="
      @aws_partition.inspect(io)
      io << ">"
    end
  end

  # Represents other entities related to the AWS opportunity, such as AWS
  # products, partner solutions, and marketplace offers. These associations
  # help build a complete picture of the solution being sold.
  class AwsOpportunityRelatedEntities
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the AWS products associated with the opportunity. This field
    # helps track the specific products that are part of the proposed
    # solution.
    member aws_products : ::Array(::String), "AwsProducts"

    # Specifies the partner solutions related to the opportunity. These
    # solutions represent the partner's offerings that are being positioned
    # as part of the overall AWS opportunity.
    member solutions : ::Array(::String), "Solutions"

    # The AWS Marketplace solution ARNs associated with this opportunity.
    member aws_marketplace_solutions : ::Array(::String), "AwsMarketplaceSolutions"

    # The AWS Marketplace product ARNs associated with this opportunity.
    member aws_marketplace_products : ::Array(::String), "AwsMarketplaceProducts"

    define_shape_methods
  end

  # The stage of an AWS opportunity in its lifecycle.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AwsOpportunityStage, AwsOpportunityStage,
    {NotStarted, "Not Started", ""},
    {InProgress, "In Progress", ""},
    {Prospect, "Prospect", ""},
    {Engaged, "Engaged", ""},
    {Identified, "Identified", ""},
    {Qualify, "Qualify", ""},
    {Research, "Research", ""},
    {SellerEngaged, "Seller Engaged", ""},
    {Evaluating, "Evaluating", ""},
    {SellerRegistered, "Seller Registered", ""},
    {TermSheetNegotiation, "Term Sheet Negotiation", ""},
    {ContractNegotiation, "Contract Negotiation", ""},
    {Onboarding, "Onboarding", ""},
    {BuildingIntegration, "Building Integration", ""},
    {Qualified, "Qualified", ""},
    {OnHold, "On-hold", ""},
    {TechnicalValidation, "Technical Validation", ""},
    {BusinessValidation, "Business Validation", ""},
    {Committed, "Committed", ""},
    {Launched, "Launched", ""},
    {DeferredToPartner, "Deferred to Partner", ""},
    {ClosedLost, "Closed Lost", ""},
    {Completed, "Completed", ""},
    {ClosedIncomplete, "Closed Incomplete", ""},
  )

  # Provides a comprehensive view of AwsOpportunitySummaryFullView template.
  class AwsOpportunitySummaryFullView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Identifier of the related partner opportunity.
    member related_opportunity_id : ::String, "RelatedOpportunityId"

    # Source origin of the AWS opportunity.
    member origin : (AWS::PartnerCentralSelling::OpportunityOrigin | ::String), "Origin", converter: AWS::PartnerCentralSelling::Converters::OpportunityOrigin

    # Type of AWS involvement in the opportunity.
    member involvement_type : (AWS::PartnerCentralSelling::SalesInvolvementType | ::String), "InvolvementType", converter: AWS::PartnerCentralSelling::Converters::SalesInvolvementType

    # Visibility level for the AWS opportunity.
    member visibility : (AWS::PartnerCentralSelling::Visibility | ::String), "Visibility", converter: AWS::PartnerCentralSelling::Converters::Visibility

    # Contains lifecycle details of the AWS opportunity, such as its stage,
    # review status, and target close date.
    member life_cycle : AWS::PartnerCentralSelling::AwsOpportunityLifeCycle, "LifeCycle"

    # AWS team members involved in the opportunity.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::AwsTeamMember), "OpportunityTeam"

    # Contains the insights that AWS provides for the opportunity, such as
    # the engagement score and the recommended next actions.
    member insights : AWS::PartnerCentralSelling::AwsOpportunityInsights, "Insights"

    # Reason for changes in AWS involvement type for the opportunity.
    member involvement_type_change_reason : (AWS::PartnerCentralSelling::InvolvementTypeChangeReason | ::String), "InvolvementTypeChangeReason", converter: AWS::PartnerCentralSelling::Converters::InvolvementTypeChangeReason

    # Lists the identifiers of entities that relate to the AWS opportunity,
    # such as AWS products and partner solutions.
    member related_entity_ids : AWS::PartnerCentralSelling::AwsOpportunityRelatedEntities, "RelatedEntityIds"

    # Contains details about the customer that the AWS opportunity belongs
    # to.
    member customer : AWS::PartnerCentralSelling::AwsOpportunityCustomer, "Customer"

    # Contains details about the project that the AWS opportunity covers.
    member project : AWS::PartnerCentralSelling::AwsOpportunityProject, "Project"

    # Engagement classification for this opportunity. Read-only. Null before
    # scoring. Known values: `AWS Field-engaged`, `Agent-engaged`,
    # `Partner-led`.
    member cosell_motion : ::String, "CosellMotion"

    # The plain-language reason for the current `CosellMotion` value.
    # Read-only. Null when `CosellMotion` is null.
    member cosell_motion_reason : ::String, "CosellMotionReason"

    # Seller-provided PARC deal terms: commitment value, discount, and
    # contract dates.
    member software_revenue : AWS::PartnerCentralSelling::AwsSoftwareRevenue, "SoftwareRevenue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " related_opportunity_id="
      @related_opportunity_id.inspect(io)
      io << ", origin="
      @origin.inspect(io)
      io << ", involvement_type="
      @involvement_type.inspect(io)
      io << ", visibility="
      @visibility.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ", insights="
      io << "[REDACTED]"
      io << ", involvement_type_change_reason="
      @involvement_type_change_reason.inspect(io)
      io << ", related_entity_ids="
      @related_entity_ids.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", cosell_motion="
      @cosell_motion.inspect(io)
      io << ", cosell_motion_reason="
      @cosell_motion_reason.inspect(io)
      io << ", software_revenue="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The AWS partition where the opportunity will run. A partition is a group
  # of AWS Regions with its own endpoints and IAM configuration. The only
  # value is `aws-eusc`, which stands for the AWS European Sovereign Cloud.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::AwsPartition, AwsPartition,
    {AwsEusc, "aws-eusc", ""},
  )

  # List of AWS services with program eligibility indicators (MAP,
  # modernization pathways), cost estimates, and optimization
  # recommendations.
  class AwsProductDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # AWS Partner Central product identifier used for opportunity
    # association.
    member product_code : ::String, "ProductCode", required: true

    # **Required.**
    # List of program and pathway categories this product is eligible for.
    member categories : ::Array(::String), "Categories", required: true

    # **Required.**
    # List of specific optimization recommendations for this product.
    member optimizations : ::Array(AWS::PartnerCentralSelling::AwsProductOptimization), "Optimizations", required: true

    # Pricing Calculator service code.
    member service_code : ::String, "ServiceCode"

    # Baseline service cost before optimizations.
    member amount : ::String, "Amount"

    # Service cost after applying optimizations.
    member optimized_amount : ::String, "OptimizedAmount"

    # Service-specific cost reduction through optimizations.
    member potential_savings_amount : ::String, "PotentialSavingsAmount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " product_code="
      @product_code.inspect(io)
      io << ", categories="
      @categories.inspect(io)
      io << ", optimizations="
      io << "[REDACTED]"
      io << ", service_code="
      @service_code.inspect(io)
      io << ", amount="
      io << "[REDACTED]"
      io << ", optimized_amount="
      io << "[REDACTED]"
      io << ", potential_savings_amount="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Comprehensive spend analysis for a single source (AWS or Partner)
  # including total amounts, optimization savings, program category
  # breakdowns, and detailed product-level insights.
  class AwsProductInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # ISO 4217 currency code. Supported values are `USD` and `EUR`. Returns
    # `EUR` when the opportunity is in the `aws-eusc` (AWS European
    # Sovereign Cloud) partition.
    member currency_code : (AWS::PartnerCentralSelling::CurrencyCode | ::String), "CurrencyCode", converter: AWS::PartnerCentralSelling::Converters::CurrencyCode, required: true

    # **Required.**
    # Time period for spend amounts.
    member frequency : (AWS::PartnerCentralSelling::PaymentFrequency | ::String), "Frequency", converter: AWS::PartnerCentralSelling::Converters::PaymentFrequency, required: true

    # **Required.**
    # Spend amounts mapped to AWS programs and modernization pathways.
    member total_amount_by_category : ::Hash(::String, ::String), "TotalAmountByCategory", required: true

    # **Required.**
    # Product-level details including costs and optimization
    # recommendations.
    member aws_products : ::Array(AWS::PartnerCentralSelling::AwsProductDetails), "AwsProducts", required: true

    # Total estimated spend for this source before optimizations.
    member total_amount : ::String, "TotalAmount"

    # Total estimated spend after applying recommended optimizations.
    member total_optimized_amount : ::String, "TotalOptimizedAmount"

    # Quantified savings achievable through implementing optimizations.
    member total_potential_savings_amount : ::String, "TotalPotentialSavingsAmount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency_code="
      io << "[REDACTED]"
      io << ", frequency="
      @frequency.inspect(io)
      io << ", total_amount_by_category="
      io << "[REDACTED]"
      io << ", aws_products="
      io << "[REDACTED]"
      io << ", total_amount="
      io << "[REDACTED]"
      io << ", total_optimized_amount="
      io << "[REDACTED]"
      io << ", total_potential_savings_amount="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specific optimization strategies partners can implement to reduce costs.
  class AwsProductOptimization
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Human-readable explanation of the optimization strategy.
    member description : ::String, "Description", required: true

    # **Required.**
    # Quantified cost savings achievable by implementing this optimization.
    member savings_amount : ::String, "SavingsAmount", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " description="
      @description.inspect(io)
      io << ", savings_amount="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Source-separated spend insights that provide independent analysis for
  # AWS recommendations and partner estimates.
  class AwsProductsSpendInsightsBySource
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Partner-sourced insights derived from Pricing Calculator URLs.
    member partner : AWS::PartnerCentralSelling::AwsProductInsights, "Partner"

    # AI-generated insights including recommended products from AWS.
    member aws : AWS::PartnerCentralSelling::AwsProductInsights, "AWS"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " partner="
      io << "[REDACTED]"
      io << ", aws="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Seller-provided PARC deal terms for the opportunity, including
  # commitment value, discount percentage, and contract dates.
  class AwsSoftwareRevenue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The committed value and currency for the procurement terms.
    member value : AWS::PartnerCentralSelling::MonetaryValue, "Value"

    # Discount percentage offered on the software revenue. Percent
    # convention: 15.00 means 15%.
    member discount : ::String, "Discount"

    # Contract effective (start) date in YYYY-MM-DD format.
    member effective_date : ::String, "EffectiveDate"

    # Contract expiration (end) date in YYYY-MM-DD format.
    member expiration_date : ::String, "ExpirationDate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " value="
      io << "[REDACTED]"
      io << ", discount="
      @discount.inspect(io)
      io << ", effective_date="
      @effective_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ">"
    end
  end

  # Indicates the level of AWS involvement in the opportunity. This field
  # helps track AWS participation throughout the engagement, such as
  # providing technical support, deal assistance, and sales support.
  class AwsSubmission
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of AWS involvement in the opportunity, such as
    # coselling, deal support, or technical consultation. This helps
    # categorize the nature of AWS participation.
    member involvement_type : (AWS::PartnerCentralSelling::SalesInvolvementType | ::String), "InvolvementType", converter: AWS::PartnerCentralSelling::Converters::SalesInvolvementType, required: true

    # Determines who can view AWS involvement in the opportunity. Typically,
    # this field is set to `Full` for most cases, but it may be restricted
    # based on special program requirements or confidentiality needs.
    member visibility : (AWS::PartnerCentralSelling::Visibility | ::String), "Visibility", converter: AWS::PartnerCentralSelling::Converters::Visibility

    define_shape_methods
  end

  # Represents an Amazon Web Services team member for the engagement. This
  # structure includes details such as name, email, and business title.
  class AwsTeamMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Provides the Amazon Web Services team member's email address.
    member email : ::String, "Email"

    # Provides the Amazon Web Services team member's first name.
    member first_name : ::String, "FirstName"

    # Provides the Amazon Web Services team member's last name.
    member last_name : ::String, "LastName"

    # Specifies the Amazon Web Services team member's business title and
    # indicates their organizational role.
    member business_title : (AWS::PartnerCentralSelling::AwsMemberBusinessTitle | ::String), "BusinessTitle", converter: AWS::PartnerCentralSelling::Converters::AwsMemberBusinessTitle

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      @business_title.inspect(io)
      io << ">"
    end
  end

  # A single recommended outreach window for one day, expressed in
  # Coordinated Universal Time (UTC).
  class BestOutreachWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The day of the week that this outreach window applies to. Valid values
    # are `MONDAY`, `TUESDAY`, `WEDNESDAY`, `THURSDAY`, `FRIDAY`,
    # `SATURDAY`, and `SUNDAY`.
    member day : (AWS::PartnerCentralSelling::DayOfWeek | ::String), "Day", converter: AWS::PartnerCentralSelling::Converters::DayOfWeek, required: true

    # **Required.**
    # The inclusive start of the outreach window, in Coordinated Universal
    # Time (UTC), in 24-hour `HH:mm` format.
    member start_time_utc : ::String, "StartTimeUtc", required: true

    # **Required.**
    # The exclusive end of the outreach window, in Coordinated Universal
    # Time (UTC), in 24-hour `HH:mm` format.
    member end_time_utc : ::String, "EndTimeUtc", required: true

    define_shape_methods
  end

  # One group in an aggregation result. It includes the field values that
  # define the group and the number of customer accounts in it.
  class Bucket
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field value that defines this group.
    member values : ::Array(::String), "Values", required: true

    # **Required.**
    # The number of customer accounts in this group.
    member count : ::Int32, "Count", required: true

    define_shape_methods
  end

  # File format for bulk input and report files.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkFileFormat, BulkFileFormat,
    {Csv, "CSV", ""},
  )

  # The outcome of processing a single record within a bulk job. It
  # identifies the record and, when the record didn't succeed, carries an
  # error code and message.
  class BulkJobResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The identifier of the record in the bulk job file.
    member request_id : ::String, "RequestId", required: true

    # **Required.**
    # The outcome of processing the record.
    member status : (AWS::PartnerCentralSelling::BulkRecordStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkRecordStatus, required: true

    # This value is the identifier of the resource that Partner Central
    # created or updated for the record. A failed record includes this value
    # when Partner Central created the resource before the failure.
    member resource_identifier : ::String, "ResourceIdentifier"

    # A code that identifies why the record failed. Present only when the
    # record failed.
    member error_code : ::String, "ErrorCode"

    # A description of why the record failed. Present only when the record
    # failed.
    member error_message : ::String, "ErrorMessage"

    define_shape_methods
  end

  # Lifecycle status of a bulk job.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkJobStatus, BulkJobStatus,
    {Submitted, "SUBMITTED", "The job was created and is waiting to start."},
    {InProgress, "IN_PROGRESS", "The job is processing records."},
    {Completed, "COMPLETED", "The job finished processing all records. Some records might have failed."},
    {Failed, "FAILED", "The job failed. See `FailureReason` for details."},
  )

  # The operation a bulk job performs on each record, determined by the
  # template the partner uploads: BULK_CREATE creates new records,
  # BULK_UPDATE updates existing ones.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkOperationType, BulkOperationType,
    {BulkCreate, "BULK_CREATE", "The job creates new opportunities."},
    {BulkUpdate, "BULK_UPDATE", "The job updates existing opportunities."},
  )

  # Outcome status for a single record in a bulk job.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkRecordStatus, BulkRecordStatus,
    {Succeeded, "SUCCEEDED", "The record was processed successfully."},
    {Failed, "FAILED", "The record failed."},
  )

  # Status of report-file generation.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkReportStatus, BulkReportStatus,
    {NotStarted, "NOT_STARTED", "The report hasn't been generated yet."},
    {InProgress, "IN_PROGRESS", "The report is being generated."},
    {Available, "AVAILABLE", "The report is ready to download."},
    {Failed, "FAILED", "The report couldn't be generated. See `FailureReason` for details."},
    {Expired, "EXPIRED", "The report was generated but its retention window has passed, so the\nstored file no longer exists and no download URL can be issued."},
  )

  # Type of report to generate.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::BulkReportType, BulkReportType,
    {FailedRecords, "FAILED_RECORDS", "The report covers only the records that failed."},
    {AllRecords, "ALL_RECORDS", "Reserved for future use."},
  )

  # A marketing channel that the partner uses for a marketing activity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::Channel, Channel,
    {AwsMarketingCentral, "AWS Marketing Central", ""},
    {ContentSyndication, "Content Syndication", ""},
    {Display, "Display", ""},
    {Email, "Email", ""},
    {LiveEvent, "Live Event", ""},
    {OutOfHome, "Out Of Home (OOH)", ""},
    {Print, "Print", ""},
    {Search, "Search", ""},
    {Social, "Social", ""},
    {Telemarketing, "Telemarketing", ""},
    {Tv, "TV", ""},
    {Video, "Video", ""},
    {VirtualEvent, "Virtual Event", ""},
  )

  # Aggregated outreach guidance for leads that share the same country,
  # geography, region, and company segment. It names the outreach channel
  # most commonly recommended for that group and, optionally, the days and
  # times that channel is best used. This is group-level guidance. It
  # doesn't describe an individual lead's contact history or rank
  # recommendations for a specific lead.
  class ChannelRecommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommended outreach channel for the group of similar leads. Valid
    # values are `EMAIL` and `CALL`.
    member recommended_channel : ::String, "RecommendedChannel", required: true

    # The recommended day-specific outreach windows for the recommended
    # channel, expressed in Coordinated Universal Time (UTC). Each window
    # applies to one day, and more than one window can fall on the same day.
    # This field is optional and appears only when window guidance is
    # available.
    member best_outreach_windows : ::Array(AWS::PartnerCentralSelling::BestOutreachWindow), "BestOutreachWindows"

    define_shape_methods
  end

  # The reason that the partner gives for closing an opportunity as lost.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ClosedLostReason, ClosedLostReason,
    {CustomerDeficiency, "Customer Deficiency", ""},
    {DelayCancellationOfProject, "Delay / Cancellation of Project", ""},
    {LegalTaxRegulatory, "Legal / Tax / Regulatory", ""},
    {LostToCompetitorGoogle, "Lost to Competitor - Google", ""},
    {LostToCompetitorMicrosoft, "Lost to Competitor - Microsoft", ""},
    {LostToCompetitorSoftlayer, "Lost to Competitor - SoftLayer", ""},
    {LostToCompetitorVmware, "Lost to Competitor - VMWare", ""},
    {LostToCompetitorOther, "Lost to Competitor - Other", ""},
    {NoOpportunity, "No Opportunity", ""},
    {OnPremisesDeployment, "On Premises Deployment", ""},
    {PartnerGap, "Partner Gap", ""},
    {Price, "Price", ""},
    {SecurityCompliance, "Security / Compliance", ""},
    {TechnicalLimitations, "Technical Limitations", ""},
    {CustomerExperience, "Customer Experience", ""},
    {Other, "Other", ""},
    {Peoplerelationshipgovernance, "People/Relationship/Governance", ""},
    {Producttechnology, "Product/Technology", ""},
    {Financialcommercial, "Financial/Commercial", ""},
  )

  # The name of a competitor of the opportunity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::CompetitorName, CompetitorName,
    {OracleCloud, "Oracle Cloud", ""},
    {OnPrem, "On-Prem", ""},
    {CoLocation, "Co-location", ""},
    {Akamai, "Akamai", ""},
    {Alicloud, "AliCloud", ""},
    {GoogleCloudPlatform, "Google Cloud Platform", ""},
    {IbmSoftlayer, "IBM Softlayer", ""},
    {MicrosoftAzure, "Microsoft Azure", ""},
    {OtherCostOptimization, "Other- Cost Optimization", ""},
    {NoCompetition, "No Competition", ""},
    {Other, "*Other", ""},
  )

  struct ConflictExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the conflict.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This error occurs when the request can’t be processed due to a
  # conflict with the target resource's current state, which could result
  # from updating or deleting the resource.
  #
  # Suggested action: Fetch the latest state of the resource, verify the
  # state, and retry the request.
  class ConflictException < ServiceError
    json_error ConflictExceptionPayload, message: message, message_key: "Message"
  end

  # An object that contains a `Customer Partner`'s contact details.
  class Contact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The contact's email address associated with the `Opportunity`.
    member email : ::String, "Email"

    # The contact's first name associated with the `Opportunity`.
    member first_name : ::String, "FirstName"

    # The contact's last name associated with the `Opportunity`.
    member last_name : ::String, "LastName"

    # The partner contact's title (job title or role) associated with the
    # `Opportunity`. `BusinessTitle` supports either `PartnerAccountManager`
    # or `OpportunityOwner`.
    member business_title : ::String, "BusinessTitle"

    # The contact's phone number associated with the `Opportunity`.
    member phone : ::String, "Phone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A part of the day when a contact prefers to be reached. Valid values are
  # `MORNING`, `AFTERNOON`, and `EVENING`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ContactWindow, ContactWindow,
    {Morning, "MORNING", ""},
    {Afternoon, "AFTERNOON", ""},
    {Evening, "EVENING", ""},
  )

  # A two-letter country code, such as `US`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::CountryCode, CountryCode,
    {Us, "US", ""},
    {Af, "AF", ""},
    {Ax, "AX", ""},
    {Al, "AL", ""},
    {Dz, "DZ", ""},
    {As, "AS", ""},
    {Ad, "AD", ""},
    {Ao, "AO", ""},
    {Ai, "AI", ""},
    {Aq, "AQ", ""},
    {Ag, "AG", ""},
    {Ar, "AR", ""},
    {Am, "AM", ""},
    {Aw, "AW", ""},
    {Au, "AU", ""},
    {At, "AT", ""},
    {Az, "AZ", ""},
    {Bs, "BS", ""},
    {Bh, "BH", ""},
    {Bd, "BD", ""},
    {Bb, "BB", ""},
    {By, "BY", ""},
    {Be, "BE", ""},
    {Bz, "BZ", ""},
    {Bj, "BJ", ""},
    {Bm, "BM", ""},
    {Bt, "BT", ""},
    {Bo, "BO", ""},
    {Bq, "BQ", ""},
    {Ba, "BA", ""},
    {Bw, "BW", ""},
    {Bv, "BV", ""},
    {Br, "BR", ""},
    {Io, "IO", ""},
    {Bn, "BN", ""},
    {Bg, "BG", ""},
    {Bf, "BF", ""},
    {Bi, "BI", ""},
    {Kh, "KH", ""},
    {Cm, "CM", ""},
    {Ca, "CA", ""},
    {Cv, "CV", ""},
    {Ky, "KY", ""},
    {Cf, "CF", ""},
    {Td, "TD", ""},
    {Cl, "CL", ""},
    {Cn, "CN", ""},
    {Cx, "CX", ""},
    {Cc, "CC", ""},
    {Co, "CO", ""},
    {Km, "KM", ""},
    {Cg, "CG", ""},
    {Ck, "CK", ""},
    {Cr, "CR", ""},
    {Ci, "CI", ""},
    {Hr, "HR", ""},
    {Cu, "CU", ""},
    {Cw, "CW", ""},
    {Cy, "CY", ""},
    {Cz, "CZ", ""},
    {Cd, "CD", ""},
    {Dk, "DK", ""},
    {Dj, "DJ", ""},
    {Dm, "DM", ""},
    {Do, "DO", ""},
    {Ec, "EC", ""},
    {Eg, "EG", ""},
    {Sv, "SV", ""},
    {Gq, "GQ", ""},
    {Er, "ER", ""},
    {Ee, "EE", ""},
    {Et, "ET", ""},
    {Fk, "FK", ""},
    {Fo, "FO", ""},
    {Fj, "FJ", ""},
    {Fi, "FI", ""},
    {Fr, "FR", ""},
    {Gf, "GF", ""},
    {Pf, "PF", ""},
    {Tf, "TF", ""},
    {Ga, "GA", ""},
    {Gm, "GM", ""},
    {Ge, "GE", ""},
    {De, "DE", ""},
    {Gh, "GH", ""},
    {Gi, "GI", ""},
    {Gr, "GR", ""},
    {Gl, "GL", ""},
    {Gd, "GD", ""},
    {Gp, "GP", ""},
    {Gu, "GU", ""},
    {Gt, "GT", ""},
    {Gg, "GG", ""},
    {Gn, "GN", ""},
    {Gw, "GW", ""},
    {Gy, "GY", ""},
    {Ht, "HT", ""},
    {Hm, "HM", ""},
    {Va, "VA", ""},
    {Hn, "HN", ""},
    {Hk, "HK", ""},
    {Hu, "HU", ""},
    {Is, "IS", ""},
    {In, "IN", ""},
    {Id, "ID", ""},
    {Ir, "IR", ""},
    {Iq, "IQ", ""},
    {Ie, "IE", ""},
    {Im, "IM", ""},
    {Il, "IL", ""},
    {It, "IT", ""},
    {Jm, "JM", ""},
    {Jp, "JP", ""},
    {Je, "JE", ""},
    {Jo, "JO", ""},
    {Kz, "KZ", ""},
    {Ke, "KE", ""},
    {Ki, "KI", ""},
    {Kr, "KR", ""},
    {Kw, "KW", ""},
    {Kg, "KG", ""},
    {La, "LA", ""},
    {Lv, "LV", ""},
    {Lb, "LB", ""},
    {Ls, "LS", ""},
    {Lr, "LR", ""},
    {Ly, "LY", ""},
    {Li, "LI", ""},
    {Lt, "LT", ""},
    {Lu, "LU", ""},
    {Mo, "MO", ""},
    {Mk, "MK", ""},
    {Mg, "MG", ""},
    {Mw, "MW", ""},
    {My, "MY", ""},
    {Mv, "MV", ""},
    {Ml, "ML", ""},
    {Mt, "MT", ""},
    {Mh, "MH", ""},
    {Mq, "MQ", ""},
    {Mr, "MR", ""},
    {Mu, "MU", ""},
    {Yt, "YT", ""},
    {Mx, "MX", ""},
    {Fm, "FM", ""},
    {Md, "MD", ""},
    {Mc, "MC", ""},
    {Mn, "MN", ""},
    {Me, "ME", ""},
    {Ms, "MS", ""},
    {Ma, "MA", ""},
    {Mz, "MZ", ""},
    {Mm, "MM", ""},
    {Na, "NA", ""},
    {Nr, "NR", ""},
    {Np, "NP", ""},
    {Nl, "NL", ""},
    {An, "AN", ""},
    {Nc, "NC", ""},
    {Nz, "NZ", ""},
    {Ni, "NI", ""},
    {Ne, "NE", ""},
    {Ng, "NG", ""},
    {Nu, "NU", ""},
    {Nf, "NF", ""},
    {Mp, "MP", ""},
    {No, "NO", ""},
    {Om, "OM", ""},
    {Pk, "PK", ""},
    {Pw, "PW", ""},
    {Ps, "PS", ""},
    {Pa, "PA", ""},
    {Pg, "PG", ""},
    {Py, "PY", ""},
    {Pe, "PE", ""},
    {Ph, "PH", ""},
    {Pn, "PN", ""},
    {Pl, "PL", ""},
    {Pt, "PT", ""},
    {Pr, "PR", ""},
    {Qa, "QA", ""},
    {Re, "RE", ""},
    {Ro, "RO", ""},
    {Ru, "RU", ""},
    {Rw, "RW", ""},
    {Bl, "BL", ""},
    {Sh, "SH", ""},
    {Kn, "KN", ""},
    {Lc, "LC", ""},
    {Mf, "MF", ""},
    {Pm, "PM", ""},
    {Vc, "VC", ""},
    {Ws, "WS", ""},
    {Sm, "SM", ""},
    {St, "ST", ""},
    {Sa, "SA", ""},
    {Sn, "SN", ""},
    {Rs, "RS", ""},
    {Sc, "SC", ""},
    {Sl, "SL", ""},
    {Sg, "SG", ""},
    {Sx, "SX", ""},
    {Sk, "SK", ""},
    {Si, "SI", ""},
    {Sb, "SB", ""},
    {So, "SO", ""},
    {Za, "ZA", ""},
    {Gs, "GS", ""},
    {Ss, "SS", ""},
    {Es, "ES", ""},
    {Lk, "LK", ""},
    {Sd, "SD", ""},
    {Sr, "SR", ""},
    {Sj, "SJ", ""},
    {Sz, "SZ", ""},
    {Se, "SE", ""},
    {Ch, "CH", ""},
    {Sy, "SY", ""},
    {Tw, "TW", ""},
    {Tj, "TJ", ""},
    {Tz, "TZ", ""},
    {Th, "TH", ""},
    {Tl, "TL", ""},
    {Tg, "TG", ""},
    {Tk, "TK", ""},
    {To, "TO", ""},
    {Tt, "TT", ""},
    {Tn, "TN", ""},
    {Tr, "TR", ""},
    {Tm, "TM", ""},
    {Tc, "TC", ""},
    {Tv, "TV", ""},
    {Ug, "UG", ""},
    {Ua, "UA", ""},
    {Ae, "AE", ""},
    {Gb, "GB", ""},
    {Um, "UM", ""},
    {Uy, "UY", ""},
    {Uz, "UZ", ""},
    {Vu, "VU", ""},
    {Ve, "VE", ""},
    {Vn, "VN", ""},
    {Vg, "VG", ""},
    {Vi, "VI", ""},
    {Wf, "WF", ""},
    {Eh, "EH", ""},
    {Ye, "YE", ""},
    {Zm, "ZM", ""},
    {Zw, "ZW", ""},
  )

  # Information about create customer account request.
  class CreateCustomerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the details of the customer, such as the company name,
    # website, and address. AWS uses these details to match the account to a
    # customer.
    member account : AWS::PartnerCentralSelling::CustomerAccountData, "Account", required: true

    # Specifies your own identifier for the customer account, such as the
    # account ID in your CRM system. Use it to correlate the customer
    # account with your records.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    # Specifies the tags to add to the customer account. Each tag is a
    # key-value pair.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    # Specifies a unique, case-sensitive identifier that you provide to make
    # the request idempotent. If you retry a request with the same token,
    # the operation returns the result of the original request instead of
    # creating another customer account.
    member client_token : ::String, "ClientToken"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", account="
      io << "[REDACTED]"
      io << ", partner_account_identifier="
      @partner_account_identifier.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ">"
    end
  end

  # Information about create customer account response.
  class CreateCustomerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the customer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The enrichment status of the new customer account. A new account
    # starts as `PENDING`.
    member status : (AWS::PartnerCentralSelling::EnrichmentStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::EnrichmentStatus, required: true

    # **Required.**
    # The catalog that the customer account belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The date and time when the customer account was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Your own identifier for the customer account, if you provided one.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    define_shape_methods
  end

  # Contains the request parameters for the `CreateEngagementContext`
  # operation.
  class CreateEngagementContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the engagement context request.
    # This field takes a string value from a predefined list: `AWS` or
    # `Sandbox`. The catalog determines which environment the engagement
    # context is created in. Use `AWS` to create contexts in the production
    # environment, and `Sandbox` for testing in secure, isolated
    # environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the `Engagement` for which the context is
    # being created. This parameter ensures the context is associated with
    # the correct engagement and provides the necessary linkage between the
    # engagement and its contextual information.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # A unique, case-sensitive identifier provided by the client to ensure
    # that the request is handled exactly once. This token helps prevent
    # duplicate context creations and must not exceed sixty-four
    # alphanumeric characters. Use a UUID or other unique string to ensure
    # idempotency.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Specifies the type of context being created for the engagement. This
    # field determines the structure and content of the context payload.
    # Valid values include `CustomerProject` for customer project-related
    # contexts. The type field ensures that the context is properly
    # categorized and processed according to its intended purpose.
    member type_ : (AWS::PartnerCentralSelling::EngagementContextType | ::String), "Type", converter: AWS::PartnerCentralSelling::Converters::EngagementContextType, required: true

    # **Required.**
    # Contains the contextual information to add to the engagement. The
    # structure of this payload depends on the context type in the `Type`
    # field.
    member payload : AWS::PartnerCentralSelling::EngagementContextPayload::Type, "Payload", converter: AWS::PartnerCentralSelling::EngagementContextPayload, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `CreateEngagementContext` action returns.
  class CreateEngagementContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the engagement to which the context was
    # added. This ID confirms the successful association of the context with
    # the specified engagement.
    member engagement_id : ::String, "EngagementId"

    # The Amazon Resource Name (ARN) of the engagement to which the context
    # was added. This globally unique identifier can be used for
    # cross-service references and IAM policies.
    member engagement_arn : ::String, "EngagementArn"

    # The timestamp indicating when the engagement was last modified as a
    # result of adding the context, in ISO 8601 format (UTC). Example:
    # "2023-05-01T20:37:46Z".
    member engagement_last_modified_at : ::Time, "EngagementLastModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier assigned to the newly created engagement
    # context. This ID can be used to reference the specific context within
    # the engagement for future operations.
    member context_id : ::String, "ContextId"

    define_shape_methods
  end

  # Contains the request parameters for the `CreateEngagementInvitation`
  # operation.
  class CreateEngagementInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the engagement. Accepted values are
    # `AWS` and `Sandbox`, which determine the environment in which the
    # engagement is managed.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies a unique, client-generated UUID to ensure that the request
    # is handled exactly once. This token helps prevent duplicate invitation
    # creations.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The unique identifier of the `Engagement` associated with the
    # invitation. This parameter ensures the invitation is created within
    # the correct `Engagement` context.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # The `Invitation` object all information necessary to initiate an
    # engagement invitation to a partner. It contains a personalized message
    # from the sender, the invitation's receiver, and a payload. The
    # `Payload` can be the `OpportunityInvitation`, which includes detailed
    # structures for sender contacts, partner responsibilities, customer
    # information, and project details, or `LeadInvitation`, which includes
    # structures for customer information and interaction details.
    member invitation : AWS::PartnerCentralSelling::Invitation, "Invitation", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", invitation="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `CreateEngagementInvitation` action
  # returns.
  class CreateEngagementInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier assigned to the newly created engagement invitation.
    member id : ::String, "Id", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) that uniquely identifies the engagement
    # invitation.
    member arn : ::String, "Arn", required: true

    define_shape_methods
  end

  # Contains the request parameters for the `CreateEngagement` operation.
  class CreateEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The `CreateEngagementRequest$Catalog` parameter specifies the catalog
    # related to the engagement. Accepted values are `AWS` and `Sandbox`,
    # which determine the environment in which the engagement is managed.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The `CreateEngagementRequest$ClientToken` parameter specifies a
    # unique, case-sensitive identifier to ensure that the request is
    # handled exactly once. The value must not exceed sixty-four
    # alphanumeric characters.
    member client_token : ::String, "ClientToken", required: true

    # Specifies the title of the `Engagement`.
    member title : ::String, "Title"

    # Provides a description of the `Engagement`.
    member description : ::String, "Description"

    # The `Contexts` field is a required array of objects, with a maximum of
    # 5 contexts allowed, specifying detailed information about customer
    # projects associated with the Engagement. Each context object contains
    # a `Type` field indicating the context type, which must be
    # `CustomerProject` in this version, and a `Payload` field containing
    # the `CustomerProject` details. The `CustomerProject` object is
    # composed of two main components: `Customer` and `Project`. The
    # `Customer` object includes information such as `CompanyName`,
    # `WebsiteUrl`, `Industry`, and `CountryCode`, providing essential
    # details about the customer. The `Project` object contains `Title`,
    # `BusinessProblem`, and `TargetCompletionDate`, offering insights into
    # the specific project associated with the customer. This structure
    # allows comprehensive context to be included within the Engagement,
    # facilitating effective collaboration between parties by providing
    # relevant customer and project information.
    member contexts : ::Array(AWS::PartnerCentralSelling::EngagementContextDetails), "Contexts"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `CreateEngagement` action returns.
  class CreateEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier assigned to the newly created engagement.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) that identifies the engagement.
    member arn : ::String, "Arn"

    # The timestamp indicating when the engagement was last modified, in ISO
    # 8601 format (UTC). For newly created engagements, this value matches
    # the creation timestamp. Example: "2023-05-01T20:37:46Z".
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the request parameters for the `CreateOpportunity` operation.
  class CreateOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity is created in. Use `AWS`
    # to create opportunities in the Amazon Web Services catalog, and
    # `Sandbox` for testing in secure, isolated environments.
    member catalog : ::String, "Catalog", required: true

    # Identifies the type of support the partner needs from Amazon Web
    # Services.
    #
    # Valid values:
    #
    # - Cosell—Architectural Validation: Confirmation from Amazon Web
    #   Services that the partner's proposed solution architecture is
    #   aligned with Amazon Web Services best practices and poses minimal
    #   architectural risks.
    # - Cosell—Business Presentation: Request Amazon Web Services seller's
    #   participation in a joint customer presentation.
    # - Cosell—Competitive Information: Access to Amazon Web Services
    #   competitive resources and support for the partner's proposed
    #   solution.
    # - Cosell—Pricing Assistance: Connect with an Amazon Web Services
    #   seller for support situations where a partner may be receiving an
    #   upfront discount on a service (for example: EDP deals).
    # - Cosell—Technical Consultation: Connect with an Amazon Web Services
    #   Solutions Architect to address the partner's questions about the
    #   proposed solution.
    # - Cosell—Total Cost of Ownership Evaluation: Assistance with quoting
    #   different cost savings of proposed solutions on Amazon Web Services
    #   versus on-premises or a traditional hosting environment.
    # - Cosell—Deal Support: Request Amazon Web Services seller's support
    #   to progress the opportunity (for example: joint customer call,
    #   strategic positioning).
    # - Cosell—Support for Public Tender/RFx: Opportunity related to the
    #   public sector where the partner needs Amazon Web Services RFx
    #   support.
    member primary_needs_from_aws : ::Array((AWS::PartnerCentralSelling::PrimaryNeedFromAws | ::String)), "PrimaryNeedsFromAws", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::PrimaryNeedFromAws)

    # Indicates whether the `Opportunity` pertains to a national security
    # project. This field must be set to `true` only when the customer's
    # industry is *Government*. Additional privacy and security measures
    # apply during the review and management process for opportunities
    # marked as `NationalSecurity`.
    member national_security : (AWS::PartnerCentralSelling::NationalSecurity | ::String), "NationalSecurity", converter: AWS::PartnerCentralSelling::Converters::NationalSecurity

    # Specifies the opportunity's unique identifier in the partner's CRM
    # system. This value is essential to track and reconcile because it's
    # included in the outbound payload to the partner.
    #
    # This field allows partners to link an opportunity to their CRM, which
    # helps to ensure seamless integration and accurate synchronization
    # between the Partner Central API and the partner's internal systems.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # Specifies customer details associated with the `Opportunity`.
    member customer : AWS::PartnerCentralSelling::Customer, "Customer"

    # An object that contains project details for the `Opportunity`.
    member project : AWS::PartnerCentralSelling::Project, "Project"

    # Specifies the opportunity type as a renewal, new, or expansion.
    #
    # Opportunity types:
    #
    # - New opportunity: Represents a new business opportunity with a
    #   potential customer that's not previously engaged with your solutions
    #   or services.
    # - Renewal opportunity: Represents an opportunity to renew an existing
    #   contract or subscription with a current customer, ensuring
    #   continuity of service.
    # - Expansion opportunity: Represents an opportunity to expand the scope
    #   of an existing contract or subscription, either by adding new
    #   services or increasing the volume of existing services for a current
    #   customer.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # This object contains marketing details and is optional for an
    # opportunity.
    member marketing : AWS::PartnerCentralSelling::Marketing, "Marketing"

    # Specifies details of a customer's procurement terms. This is required
    # only for partners in eligible programs.
    member software_revenue : AWS::PartnerCentralSelling::SoftwareRevenue, "SoftwareRevenue"

    # **Required.**
    # Required to be unique, and should be unchanging, it can be randomly
    # generated or a meaningful string.
    #
    # Default: None
    #
    # Best practice: To help ensure uniqueness and avoid conflicts, use a
    # Universally Unique Identifier (UUID) as the `ClientToken`. You can use
    # standard libraries from most programming languages to generate this.
    # If you use the same client token, the API returns the following error:
    # "Conflicting client token submitted for a new request body."
    member client_token : ::String, "ClientToken", required: true

    # An object that contains lifecycle details for the `Opportunity`.
    member life_cycle : AWS::PartnerCentralSelling::LifeCycle, "LifeCycle"

    # Specifies the origin of the opportunity, indicating if it was sourced
    # from Amazon Web Services or the partner. For all opportunities created
    # with `Catalog: AWS`, this field must only be `Partner Referral`.
    # However, when using `Catalog: Sandbox`, you can set this field to `AWS
    # Referral` to simulate Amazon Web Services referral creation. This
    # allows Amazon Web Services-originated flows testing in the sandbox
    # catalog.
    member origin : (AWS::PartnerCentralSelling::OpportunityOrigin | ::String), "Origin", converter: AWS::PartnerCentralSelling::Converters::OpportunityOrigin

    # Represents the internal team handling the opportunity. Specify
    # collaborating members of this opportunity who are within the partner's
    # organization.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::Contact), "OpportunityTeam"

    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", primary_needs_from_aws="
      @primary_needs_from_aws.inspect(io)
      io << ", national_security="
      @national_security.inspect(io)
      io << ", partner_opportunity_identifier="
      @partner_opportunity_identifier.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ", marketing="
      @marketing.inspect(io)
      io << ", software_revenue="
      io << "[REDACTED]"
      io << ", client_token="
      @client_token.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", origin="
      @origin.inspect(io)
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Contains the response that the `CreateOpportunity` action returns.
  class CreateOpportunityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Read-only, system-generated `Opportunity` unique identifier. Amazon
    # Web Services creates this identifier, and it's used for all subsequent
    # opportunity actions, such as updates, associations, and submissions.
    # It helps to ensure that each opportunity is accurately tracked and
    # managed.
    member id : ::String, "Id", required: true

    # Specifies the opportunity's unique identifier in the partner's CRM
    # system. This value is essential to track and reconcile because it's
    # included in the outbound payload sent back to the partner.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # `DateTime` when the opportunity was last modified. When the
    # `Opportunity` is created, its value is `CreatedDate`.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the request parameters for the `CreateResourceSnapshotJob`
  # operation.
  class CreateResourceSnapshotJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which to create the snapshot job. Valid
    # values are `AWS` and `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A client-generated UUID used for idempotency check. The token helps
    # prevent duplicate job creations.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Specifies the identifier of the engagement associated with the
    # resource to be snapshotted.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # The type of resource for which the snapshot job is being created. Must
    # be one of the supported resource types i.e. `Opportunity`
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType, required: true

    # **Required.**
    # Specifies the identifier of the specific resource to be snapshotted.
    # The format depends on the `ResourceType`.
    member resource_identifier : ::String, "ResourceIdentifier", required: true

    # **Required.**
    # Specifies the name of the template that defines the schema for the
    # snapshot.
    member resource_snapshot_template_identifier : ::String, "ResourceSnapshotTemplateIdentifier", required: true

    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the response that the `CreateResourceSnapshotJob` action
  # returns.
  class CreateResourceSnapshotJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the created snapshot job.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the created snapshot job.
    member arn : ::String, "Arn"

    define_shape_methods
  end

  # Contains the request parameters for the `CreateResourceSnapshot`
  # operation.
  class CreateResourceSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog where the snapshot is created. Valid values are
    # `AWS` and `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the engagement associated with this snapshot.
    # This field links the snapshot to a specific engagement context.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # Specifies the type of resource for which the snapshot is being
    # created. This field determines the structure and content of the
    # snapshot. Must be one of the supported resource types, such as:
    # `Opportunity`.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType, required: true

    # **Required.**
    # The unique identifier of the specific resource to be snapshotted. The
    # format and constraints of this identifier depend on the `ResourceType`
    # specified. For example: For `Opportunity` type, it will be an
    # opportunity ID.
    member resource_identifier : ::String, "ResourceIdentifier", required: true

    # **Required.**
    # The name of the template that defines the schema for the snapshot.
    # This template determines which subset of the resource data will be
    # included in the snapshot. Must correspond to an existing and valid
    # template for the specified `ResourceType`.
    member resource_snapshot_template_identifier : ::String, "ResourceSnapshotTemplateIdentifier", required: true

    # **Required.**
    # Specifies a unique, client-generated UUID to ensure that the request
    # is handled exactly once. This token helps prevent duplicate snapshot
    # creations.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the response that the `CreateResourceSnapshot` action returns.
  class CreateResourceSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the Amazon Resource Name (ARN) that uniquely identifies the
    # snapshot created.
    member arn : ::String, "Arn"

    # Specifies the revision number of the created snapshot. This field
    # provides important information about the snapshot's place in the
    # sequence of snapshots for the given resource.
    member revision : ::Int32, "Revision"

    define_shape_methods
  end

  # Filter for opportunities based on creation date range.
  class CreatedDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filter opportunities created after this date.
    member after_created_date : ::Time, "AfterCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    # Filter opportunities created before this date.
    member before_created_date : ::Time, "BeforeCreatedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # A three-letter ISO 4217 currency code, such as `USD`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::CurrencyCode, CurrencyCode,
    {Usd, "USD", ""},
    {Eur, "EUR", ""},
    {Gbp, "GBP", ""},
    {Aud, "AUD", ""},
    {Cad, "CAD", ""},
    {Cny, "CNY", ""},
    {Nzd, "NZD", ""},
    {Inr, "INR", ""},
    {Jpy, "JPY", ""},
    {Chf, "CHF", ""},
    {Sek, "SEK", ""},
    {Aed, "AED", ""},
    {Afn, "AFN", ""},
    {All, "ALL", ""},
    {Amd, "AMD", ""},
    {Ang, "ANG", ""},
    {Aoa, "AOA", ""},
    {Ars, "ARS", ""},
    {Awg, "AWG", ""},
    {Azn, "AZN", ""},
    {Bam, "BAM", ""},
    {Bbd, "BBD", ""},
    {Bdt, "BDT", ""},
    {Bgn, "BGN", ""},
    {Bhd, "BHD", ""},
    {Bif, "BIF", ""},
    {Bmd, "BMD", ""},
    {Bnd, "BND", ""},
    {Bob, "BOB", ""},
    {Bov, "BOV", ""},
    {Brl, "BRL", ""},
    {Bsd, "BSD", ""},
    {Btn, "BTN", ""},
    {Bwp, "BWP", ""},
    {Byn, "BYN", ""},
    {Bzd, "BZD", ""},
    {Cdf, "CDF", ""},
    {Che, "CHE", ""},
    {Chw, "CHW", ""},
    {Clf, "CLF", ""},
    {Clp, "CLP", ""},
    {Cop, "COP", ""},
    {Cou, "COU", ""},
    {Crc, "CRC", ""},
    {Cuc, "CUC", ""},
    {Cup, "CUP", ""},
    {Cve, "CVE", ""},
    {Czk, "CZK", ""},
    {Djf, "DJF", ""},
    {Dkk, "DKK", ""},
    {Dop, "DOP", ""},
    {Dzd, "DZD", ""},
    {Egp, "EGP", ""},
    {Ern, "ERN", ""},
    {Etb, "ETB", ""},
    {Fjd, "FJD", ""},
    {Fkp, "FKP", ""},
    {Gel, "GEL", ""},
    {Ghs, "GHS", ""},
    {Gip, "GIP", ""},
    {Gmd, "GMD", ""},
    {Gnf, "GNF", ""},
    {Gtq, "GTQ", ""},
    {Gyd, "GYD", ""},
    {Hkd, "HKD", ""},
    {Hnl, "HNL", ""},
    {Hrk, "HRK", ""},
    {Htg, "HTG", ""},
    {Huf, "HUF", ""},
    {Idr, "IDR", ""},
    {Ils, "ILS", ""},
    {Iqd, "IQD", ""},
    {Irr, "IRR", ""},
    {Isk, "ISK", ""},
    {Jmd, "JMD", ""},
    {Jod, "JOD", ""},
    {Kes, "KES", ""},
    {Kgs, "KGS", ""},
    {Khr, "KHR", ""},
    {Kmf, "KMF", ""},
    {Kpw, "KPW", ""},
    {Krw, "KRW", ""},
    {Kwd, "KWD", ""},
    {Kyd, "KYD", ""},
    {Kzt, "KZT", ""},
    {Lak, "LAK", ""},
    {Lbp, "LBP", ""},
    {Lkr, "LKR", ""},
    {Lrd, "LRD", ""},
    {Lsl, "LSL", ""},
    {Lyd, "LYD", ""},
    {Mad, "MAD", ""},
    {Mdl, "MDL", ""},
    {Mga, "MGA", ""},
    {Mkd, "MKD", ""},
    {Mmk, "MMK", ""},
    {Mnt, "MNT", ""},
    {Mop, "MOP", ""},
    {Mru, "MRU", ""},
    {Mur, "MUR", ""},
    {Mvr, "MVR", ""},
    {Mwk, "MWK", ""},
    {Mxn, "MXN", ""},
    {Mxv, "MXV", ""},
    {Myr, "MYR", ""},
    {Mzn, "MZN", ""},
    {Nad, "NAD", ""},
    {Ngn, "NGN", ""},
    {Nio, "NIO", ""},
    {Nok, "NOK", ""},
    {Npr, "NPR", ""},
    {Omr, "OMR", ""},
    {Pab, "PAB", ""},
    {Pen, "PEN", ""},
    {Pgk, "PGK", ""},
    {Php, "PHP", ""},
    {Pkr, "PKR", ""},
    {Pln, "PLN", ""},
    {Pyg, "PYG", ""},
    {Qar, "QAR", ""},
    {Ron, "RON", ""},
    {Rsd, "RSD", ""},
    {Rub, "RUB", ""},
    {Rwf, "RWF", ""},
    {Sar, "SAR", ""},
    {Sbd, "SBD", ""},
    {Scr, "SCR", ""},
    {Sdg, "SDG", ""},
    {Sgd, "SGD", ""},
    {Shp, "SHP", ""},
    {Sll, "SLL", ""},
    {Sos, "SOS", ""},
    {Srd, "SRD", ""},
    {Ssp, "SSP", ""},
    {Stn, "STN", ""},
    {Svc, "SVC", ""},
    {Syp, "SYP", ""},
    {Szl, "SZL", ""},
    {Thb, "THB", ""},
    {Tjs, "TJS", ""},
    {Tmt, "TMT", ""},
    {Tnd, "TND", ""},
    {Top, "TOP", ""},
    {Try, "TRY", ""},
    {Ttd, "TTD", ""},
    {Twd, "TWD", ""},
    {Tzs, "TZS", ""},
    {Uah, "UAH", ""},
    {Ugx, "UGX", ""},
    {Usn, "USN", ""},
    {Uyi, "UYI", ""},
    {Uyu, "UYU", ""},
    {Uzs, "UZS", ""},
    {Vef, "VEF", ""},
    {Vnd, "VND", ""},
    {Vuv, "VUV", ""},
    {Wst, "WST", ""},
    {Xaf, "XAF", ""},
    {Xcd, "XCD", ""},
    {Xdr, "XDR", ""},
    {Xof, "XOF", ""},
    {Xpf, "XPF", ""},
    {Xsu, "XSU", ""},
    {Xua, "XUA", ""},
    {Yer, "YER", ""},
    {Zar, "ZAR", ""},
    {Zmw, "ZMW", ""},
    {Zwl, "ZWL", ""},
  )

  # An object that contains the customer's `Account` and `Contact`.
  class Customer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains the customer's account details.
    member account : AWS::PartnerCentralSelling::Account, "Account"

    # Represents the contact details for individuals associated with the
    # customer of the `Opportunity`. This field captures relevant contacts,
    # including decision-makers, influencers, and technical stakeholders
    # within the customer organization. These contacts are key to
    # progressing the opportunity.
    member contacts : ::Array(AWS::PartnerCentralSelling::Contact), "Contacts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account="
      io << "[REDACTED]"
      io << ", contacts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The criteria that limit which bulk jobs `ListCustomerAccountBulkJobs`
  # returns.
  class CustomerAccountBulkJobFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters the results to the bulk job with the specified ARN or
    # identifier.
    member identifier : ::String, "Identifier"

    # Filters the results to bulk jobs with the specified status.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus

    define_shape_methods
  end

  # A bulk job in the results of `ListCustomerAccountBulkJobs`. It includes
  # the job status, the file name, and the record counts.
  class CustomerAccountBulkJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the bulk job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the bulk job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The current status of the bulk job.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus, required: true

    # **Required.**
    # The total number of records in the file. The value is 0 until the job
    # reads the file.
    member total_records : ::Int32, "TotalRecords", required: true

    # **Required.**
    # The number of records that the job has finished processing.
    member processed_records : ::Int32, "ProcessedRecords", required: true

    # **Required.**
    # The number of records that the job processed successfully.
    member success_count : ::Int32, "SuccessCount", required: true

    # **Required.**
    # The number of records that failed.
    member failure_count : ::Int32, "FailureCount", required: true

    # **Required.**
    # The number of accounts imported by this job that have since been
    # deleted. This counter only increases, so the accounts still present
    # equal `SuccessCount` minus `DeletedCount`.
    member deleted_count : ::Int32, "DeletedCount", default: 0, required: true

    # **Required.**
    # The date and time when the bulk job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the file that the job processes.
    member file_name : ::String, "FileName"

    # The reason that the job failed. Present only when the job status is
    # `FAILED`.
    member failure_reason : ::String, "FailureReason"

    # The date and time when the job finished. Absent while the job is
    # running.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The customer account context for an account-planning engagement. It
  # names the account the plan concerns. The identifying details can be
  # supplied by the caller or derived by the service from the account
  # identifier.
  class CustomerAccountContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The identifier of the customer account that the engagement concerns,
    # as an Amazon Resource Name (ARN) or a customer account identifier.
    member account_identifier : ::String, "AccountIdentifier"

    # A snapshot of the customer company's identity for the account. On
    # read, the service populates this from the account identifier.
    member customer : AWS::PartnerCentralSelling::AccountCustomer, "Customer"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_identifier="
      @account_identifier.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The customer information that you provide for a customer account, such
  # as the company name, website, and address. We use these details to match
  # the account to a customer.
  class CustomerAccountData
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer company.
    member company_name : ::String, "CompanyName", required: true

    # The website URL of the customer company.
    member website_url : ::String, "WebsiteUrl"

    # The Data Universal Numbering System (DUNS) number of the customer
    # company.
    member duns : ::String, "Duns"

    # The address of the customer company.
    member address : AWS::PartnerCentralSelling::Address, "Address"

    # The industry of the customer company.
    member industry : ::String, "Industry"

    # A description of the industry, used when the industry is `Other`.
    member other_industry : ::String, "OtherIndustry"

    # The internet domain of the customer company, such as `example.com`.
    member domain : ::String, "Domain"

    # The name of the parent company of the customer company, if any.
    member parent_company_name : ::String, "ParentCompanyName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", website_url="
      io << "[REDACTED]"
      io << ", duns="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", other_industry="
      @other_industry.inspect(io)
      io << ", domain="
      io << "[REDACTED]"
      io << ", parent_company_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The customer information for an account in search results. It carries a
  # reduced set of fields compared to the full customer information that
  # `GetCustomerAccount` returns, omitting sensitive fields such as the Data
  # Universal Numbering System (DUNS) number and the street address. To read
  # those fields, use `GetCustomerAccount`.
  class CustomerAccountDetailsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer company.
    member company_name : ::String, "CompanyName", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The reason that a customer account needs your action.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::CustomerAccountFailureReason, CustomerAccountFailureReason,
    {DuplicateCustomerMatch, "DUPLICATE_CUSTOMER_MATCH", "The customer is already mapped by another customer account.\n`ExistingCustomerAccountArn` identifies that account."},
    {ProcessingError, "PROCESSING_ERROR", "An error occurred while processing the customer account."},
  )

  # The field to sort customer accounts by, and the sort direction.
  class CustomerAccountSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field to sort the results by.
    member sort_by : (AWS::PartnerCentralSelling::SortableField | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::SortableField, required: true

    # **Required.**
    # The direction of the sort, either ascending or descending.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    define_shape_methods
  end

  # A customer account in the results of `SearchCustomerAccounts`. It
  # carries a reduced set of fields compared to the full account that is
  # returned by `GetCustomerAccount`.
  class CustomerAccountSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the customer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The catalog that the customer account belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The enrichment status of the customer account.
    member enrichment_status : (AWS::PartnerCentralSelling::EnrichmentStatus | ::String), "EnrichmentStatus", converter: AWS::PartnerCentralSelling::Converters::EnrichmentStatus, required: true

    # **Required.**
    # The date and time when the customer account was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the customer account was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # A summary of the details of the customer that you provided.
    member customer_account : AWS::PartnerCentralSelling::CustomerAccountDetailsSummary, "CustomerAccount", required: true

    # Your own identifier for the customer account, if you provided one.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    # A summary of the enrichment information that AWS provides about the
    # customer. Present only when `EnrichmentStatus` is `ENRICHED`.
    member aws_enrichment : AWS::PartnerCentralSelling::AwsEnrichmentSummary, "AwsEnrichment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", enrichment_status="
      @enrichment_status.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", customer_account="
      io << "[REDACTED]"
      io << ", partner_account_identifier="
      @partner_account_identifier.inspect(io)
      io << ", aws_enrichment="
      @aws_enrichment.inspect(io)
      io << ">"
    end
  end

  # The CustomerProjects structure in Engagements offers a flexible
  # framework for managing customer-project relationships. It supports
  # multiple customers per Engagement and multiple projects per customer,
  # while also allowing for customers without projects and projects without
  # specific customers.
  #
  # All Engagement members have full visibility of customers and their
  # associated projects, enabling the capture of relevant context even when
  # project details are not fully defined. This structure also facilitates
  # targeted invitations, allowing partners to focus on specific customers
  # and their business problems when sending Engagement invitations.
  class CustomerProjectsContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the customer that the customer project belongs
    # to.
    member customer : AWS::PartnerCentralSelling::EngagementCustomer, "Customer"

    # Information about the customer project associated with the Engagement.
    member project : AWS::PartnerCentralSelling::EngagementCustomerProjectDetails, "Project"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains a `Customer` object's subset of fields.
  class CustomerSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An object that contains a customer's account details.
    member account : AWS::PartnerCentralSelling::AccountSummary, "Account"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Days of the week — universally stable set, modeled as enum per API
  # Design Guide.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::DayOfWeek, DayOfWeek,
    {Monday, "MONDAY", "The day is Monday."},
    {Tuesday, "TUESDAY", "The day is Tuesday."},
    {Wednesday, "WEDNESDAY", "The day is Wednesday."},
    {Thursday, "THURSDAY", "The day is Thursday."},
    {Friday, "FRIDAY", "The day is Friday."},
    {Saturday, "SATURDAY", "The day is Saturday."},
    {Sunday, "SUNDAY", "The day is Sunday."},
  )

  # Information about delete customer account request.
  class DeleteCustomerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the customer account.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Information about delete customer account response.
  class DeleteCustomerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Contains the request parameters for the `DeleteResourceSnapshotJob`
  # operation.
  class DeleteResourceSnapshotJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog from which to delete the snapshot job. Valid
    # values are `AWS` and `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the resource snapshot job to be deleted.
    member resource_snapshot_job_identifier : ::String, "ResourceSnapshotJobIdentifier", required: true

    define_shape_methods
  end

  # A model that the partner uses to deliver the solution to the customer.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::DeliveryModel, DeliveryModel,
    {SaasOrPaas, "SaaS or PaaS", ""},
    {ByolOrAmi, "BYOL or AMI", ""},
    {ManagedServices, "Managed Services", ""},
    {ProfessionalServices, "Professional Services", ""},
    {Resell, "Resell", ""},
    {Other, "Other", ""},
  )

  # Contains the request parameters for the `DisassociateOpportunity`
  # operation.
  class DisassociateOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity disassociation is made
    # in. Use `AWS` to disassociate opportunities in the Amazon Web Services
    # catalog, and `Sandbox` for testing in secure, isolated environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The opportunity's unique identifier for when you want to disassociate
    # it from related entities. This identifier helps to ensure that the
    # correct opportunity is updated.
    #
    # Validation: Ensure that the provided identifier corresponds to an
    # existing opportunity in the Amazon Web Services system because
    # incorrect identifiers result in an error and no changes are made.
    member opportunity_identifier : ::String, "OpportunityIdentifier", required: true

    # **Required.**
    # The type of the entity that you're disassociating from the
    # opportunity. When you specify the entity type, it helps the system
    # correctly process the disassociation request to ensure that the right
    # connections are removed.
    #
    # Examples of entity types include Partner Solution, Amazon Web Services
    # product, and Amazon Web Services Marketplaceoffer. Ensure that the
    # value matches one of the expected entity types.
    #
    # Validation: Provide a valid entity type to help ensure successful
    # disassociation. An invalid or incorrect entity type results in an
    # error.
    member related_entity_type : (AWS::PartnerCentralSelling::RelatedEntityType | ::String), "RelatedEntityType", converter: AWS::PartnerCentralSelling::Converters::RelatedEntityType, required: true

    # **Required.**
    # The related entity's identifier that you want to disassociate from the
    # opportunity. Depending on the type of entity, this could be a simple
    # identifier or an Amazon Resource Name (ARN) for entities managed
    # through Amazon Web Services Marketplace.
    #
    # For Amazon Web Services Marketplace entities, use the Amazon Web
    # Services Marketplace API to obtain the necessary ARNs. For guidance on
    # retrieving these ARNs, see [Amazon Web Services MarketplaceUsing the
    # Amazon Web Services Marketplace Catalog
    # API](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/welcome.html).
    #
    # Validation: Ensure the identifier or ARN is valid and corresponds to
    # an existing entity. An incorrect or invalid identifier results in an
    # error.
    member related_entity_identifier : ::String, "RelatedEntityIdentifier", required: true

    define_shape_methods
  end

  # Provides detailed context information for an Engagement. This structure
  # allows for specifying the type of context and its associated payload.
  class EngagementContextDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the type of Engagement context. Valid values are
    # "CustomerProject" or "Document", indicating whether the context
    # relates to a customer project or a document respectively.
    member type_ : (AWS::PartnerCentralSelling::EngagementContextType | ::String), "Type", converter: AWS::PartnerCentralSelling::Converters::EngagementContextType, required: true

    # The unique identifier of the engagement context. This ID is used to
    # reference and manage the specific context within the engagement.
    member id : ::String, "Id"

    # Contains the specific details of the Engagement context. The structure
    # of this payload varies depending on the Type field.
    member payload : AWS::PartnerCentralSelling::EngagementContextPayload::Type, "Payload", converter: AWS::PartnerCentralSelling::EngagementContextPayload

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " type_="
      @type_.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the payload of an Engagement context. The structure of this
  # payload varies based on the context type specified in the
  # EngagementContextDetails.
  module EngagementContextPayload
    module Readers
      define_variant_readers(
        {as_customer_project, Variants::CustomerProject, AWS::PartnerCentralSelling::CustomerProjectsContext},
        {as_lead, Variants::Lead, AWS::PartnerCentralSelling::LeadContext},
        {as_prospecting_result, Variants::ProspectingResult, AWS::PartnerCentralSelling::ProspectingResult},
        {as_customer_account, Variants::CustomerAccount, AWS::PartnerCentralSelling::CustomerAccountContext},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains detailed information about a customer project when the
      # context type is "CustomerProject". This field is present only when the
      # Type in EngagementContextDetails is set to "CustomerProject".
      class CustomerProject
        getter value : AWS::PartnerCentralSelling::CustomerProjectsContext

        def initialize(@value : AWS::PartnerCentralSelling::CustomerProjectsContext)
        end

        include Readers
        override_variant_reader(as_customer_project, AWS::PartnerCentralSelling::CustomerProjectsContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::CustomerProjectsContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains detailed information about a lead when the context type is
      # "Lead". This field is present only when the Type in
      # EngagementContextDetails is set to "Lead".
      class Lead
        getter value : AWS::PartnerCentralSelling::LeadContext

        def initialize(@value : AWS::PartnerCentralSelling::LeadContext)
        end

        include Readers
        override_variant_reader(as_lead, AWS::PartnerCentralSelling::LeadContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::LeadContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains prospecting result data with enriched insights. The system
      # generates these insights when a partner runs an autonomous prospecting
      # job on leads. This field appears only when the context type is
      # "ProspectingResult".
      class ProspectingResult
        getter value : AWS::PartnerCentralSelling::ProspectingResult

        def initialize(@value : AWS::PartnerCentralSelling::ProspectingResult)
        end

        include Readers
        override_variant_reader(as_prospecting_result, AWS::PartnerCentralSelling::ProspectingResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::ProspectingResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The customer account context for account planning. This field appears
      # only when the context type is `CustomerAccount`.
      class CustomerAccount
        getter value : AWS::PartnerCentralSelling::CustomerAccountContext

        def initialize(@value : AWS::PartnerCentralSelling::CustomerAccountContext)
        end

        include Readers
        override_variant_reader(as_customer_account, AWS::PartnerCentralSelling::CustomerAccountContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::CustomerAccountContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::CustomerProject | Variants::Lead | Variants::ProspectingResult | Variants::CustomerAccount | Unknown

    define_variant_factories(
      {customer_project, CustomerProject, AWS::PartnerCentralSelling::CustomerProjectsContext},
      {lead, Lead, AWS::PartnerCentralSelling::LeadContext},
      {prospecting_result, ProspectingResult, AWS::PartnerCentralSelling::ProspectingResult},
      {customer_account, CustomerAccount, AWS::PartnerCentralSelling::CustomerAccountContext},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "CustomerProject"   then Variants::CustomerProject.new(pull)
                 when "Lead"              then Variants::Lead.new(pull)
                 when "ProspectingResult" then Variants::ProspectingResult.new(pull)
                 when "CustomerAccount"   then Variants::CustomerAccount.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EngagementContextPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EngagementContextPayload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::CustomerProject   then "CustomerProject"
              in Variants::Lead              then "Lead"
              in Variants::ProspectingResult then "ProspectingResult"
              in Variants::CustomerAccount   then "CustomerAccount"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::EngagementContextPayload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::EngagementContextPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::EngagementContextPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::EngagementContextPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::EngagementContextPayload.to_json(__v, json) } }
        end
      end
    end
  end

  # The type of an engagement context. Valid values are `CustomerProject`,
  # `Lead`, `ProspectingResult`, and `CustomerAccount`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementContextType, EngagementContextType,
    {CustomerProject, "CustomerProject", ""},
    {Lead, "Lead", ""},
    {ProspectingResult, "ProspectingResult", ""},
    {CustomerAccount, "CustomerAccount", ""},
  )

  # Contains details about the customer associated with the Engagement
  # Invitation, including company information and industry.
  class EngagementCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the industry to which the customer’s company belongs. This
    # field helps categorize the opportunity based on the customer’s
    # business sector.
    member industry : (AWS::PartnerCentralSelling::Industry | ::String), "Industry", converter: AWS::PartnerCentralSelling::Converters::Industry, required: true

    # **Required.**
    # Represents the name of the customer’s company associated with the
    # Engagement Invitation. This field is used to identify the customer.
    member company_name : ::String, "CompanyName", required: true

    # **Required.**
    # Provides the website URL of the customer’s company. This field helps
    # partners verify the legitimacy and size of the customer organization.
    member website_url : ::String, "WebsiteUrl", required: true

    # **Required.**
    # Indicates the country in which the customer’s company operates. This
    # field is useful for understanding regional requirements or compliance
    # needs.
    member country_code : (AWS::PartnerCentralSelling::CountryCode | ::String), "CountryCode", converter: AWS::PartnerCentralSelling::Converters::CountryCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " industry="
      @industry.inspect(io)
      io << ", company_name="
      io << "[REDACTED]"
      io << ", website_url="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides comprehensive details about a customer project associated with
  # an Engagement. This may include information such as project goals,
  # timelines, and specific customer requirements.
  class EngagementCustomerProjectDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The title of the project.
    member title : ::String, "Title", required: true

    # **Required.**
    # A description of the business problem the project aims to solve.
    member business_problem : ::String, "BusinessProblem", required: true

    # **Required.**
    # The target completion date for the customer's project.
    member target_completion_date : ::String, "TargetCompletionDate", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      @title.inspect(io)
      io << ", business_problem="
      io << "[REDACTED]"
      io << ", target_completion_date="
      @target_completion_date.inspect(io)
      io << ">"
    end
  end

  # Configures sorting of the engagement groups returned by
  # `ListEngagementGroups`.
  class EngagementGroupSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field to sort the results by.
    member sort_by : (AWS::PartnerCentralSelling::EngagementGroupSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::EngagementGroupSortName, required: true

    # **Required.**
    # The direction of the sort, either ascending or descending.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The engagement group fields that you can sort on in
  # `ListEngagementGroups`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementGroupSortName, EngagementGroupSortName,
    {Count, "Count", "Sort by the number of engagements in the group."},
    {UpdatedAt, "UpdatedAt", "Sort by the date and time when the group was last updated."},
  )

  # A summary of an engagement group: a curated set of engagements that
  # share common characteristics.
  class EngagementGroupSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the engagement group. Pass this value to
    # `SearchEngagements` as `GroupId`.
    member id : ::String, "Id", required: true

    # The Amazon Resource Name (ARN) of the engagement group.
    member arn : ::String, "Arn"

    # The catalog that the engagement group belongs to.
    member catalog : ::String, "Catalog"

    # The name of the engagement group.
    member name : ::String, "Name"

    # A description of the engagements that the group targets.
    member description : ::String, "Description"

    # The number of engagements in the group that are available to you.
    member count : ::Int32, "Count"

    # The readiness level of the engagement group, which indicates the
    # recommended call to action for its leads.
    member readiness_level : (AWS::PartnerCentralSelling::ReadinessLevel | ::String), "ReadinessLevel", converter: AWS::PartnerCentralSelling::Converters::ReadinessLevel

    # The date and time when the engagement group was last updated, in ISO
    # 8601 format, in Coordinated Universal Time (UTC).
    member updated_at : ::Time, "UpdatedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The type of payload that an engagement invitation carries. Valid values
  # are `OpportunityInvitation`, `LeadInvitation`, and
  # `AccountPlanningInvitation`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementInvitationPayloadType, EngagementInvitationPayloadType,
    {OpportunityInvitation, "OpportunityInvitation", ""},
    {LeadInvitation, "LeadInvitation", ""},
    {AccountPlanningInvitation, "AccountPlanningInvitation", ""},
  )

  # Provides a summarized view of the Engagement Invitation, including
  # details like the identifier, status, and sender. This summary helps
  # partners track and manage AWS originated opportunities.
  class EngagementInvitationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the unique identifier of the Engagement Invitation. This
    # identifier is used to track the invitation and to manage responses
    # like acceptance or rejection.
    member id : ::String, "Id", required: true

    # **Required.**
    # Specifies the catalog in which the Engagement Invitation resides. This
    # can be either the `AWS` or `Sandbox` catalog, indicating whether the
    # opportunity is live or being tested.
    member catalog : ::String, "Catalog", required: true

    # The Amazon Resource Name (ARN) of the Engagement Invitation. The ARN
    # is a unique identifier that allows partners to reference the
    # invitation in their system and manage its lifecycle.
    member arn : ::String, "Arn"

    # Describes the type of payload associated with the Engagement
    # Invitation, such as `Opportunity` or `MarketplaceOffer`. This helps
    # partners understand the nature of the engagement request from AWS.
    member payload_type : (AWS::PartnerCentralSelling::EngagementInvitationPayloadType | ::String), "PayloadType", converter: AWS::PartnerCentralSelling::Converters::EngagementInvitationPayloadType

    # The identifier of the Engagement associated with this invitation. This
    # links the invitation to its parent Engagement.
    member engagement_id : ::String, "EngagementId"

    # Provides a short title or description of the Engagement Invitation.
    # This title helps partners quickly identify and differentiate between
    # multiple engagement opportunities.
    member engagement_title : ::String, "EngagementTitle"

    # Represents the current status of the Engagement Invitation, such as
    # `Pending`, `Accepted`, or `Rejected`. The status helps track the
    # progress and response to the invitation.
    member status : (AWS::PartnerCentralSelling::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::InvitationStatus

    # Indicates the date when the Engagement Invitation was sent to the
    # partner. This provides context for when the opportunity was shared and
    # helps in tracking the timeline for engagement.
    member invitation_date : ::Time, "InvitationDate", converter: AWS::JSON::DateTimeStringConverter

    # Indicates the date and time when the Engagement Invitation will
    # expire. After this date, the invitation can no longer be accepted, and
    # the opportunity will be unavailable to the partner.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    # Specifies the AWS account ID of the sender who initiated the
    # Engagement Invitation. This allows the partner to identify the AWS
    # entity or representative responsible for sharing the opportunity.
    member sender_aws_account_id : ::String, "SenderAwsAccountId"

    # Indicates the name of the company or AWS division that sent the
    # Engagement Invitation. This information is useful for partners to know
    # which part of AWS is requesting engagement.
    member sender_company_name : ::String, "SenderCompanyName"

    # Specifies the partner company or individual that received the
    # Engagement Invitation. This field is important for tracking who the
    # invitation was sent to within the partner organization.
    member receiver : AWS::PartnerCentralSelling::Receiver::Type, "Receiver", converter: AWS::PartnerCentralSelling::Receiver

    # Identifies the role of the caller in the engagement invitation.
    member participant_type : (AWS::PartnerCentralSelling::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralSelling::Converters::ParticipantType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", payload_type="
      @payload_type.inspect(io)
      io << ", engagement_id="
      @engagement_id.inspect(io)
      io << ", engagement_title="
      @engagement_title.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_date="
      @invitation_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", sender_aws_account_id="
      io << "[REDACTED]"
      io << ", sender_company_name="
      @sender_company_name.inspect(io)
      io << ", receiver="
      io << "[REDACTED]"
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ">"
    end
  end

  # Engagement members are the participants in an Engagement, which is
  # likely a collaborative project or business opportunity within the AWS
  # partner network. Members can be different partner organizations or AWS
  # accounts that are working together on a specific engagement.
  #
  # Each member is represented by their AWS Account ID, Company Name, and
  # associated details. Members have a status within the Engagement
  # (PENDING, ACCEPTED, REJECTED, or WITHDRAWN), indicating their current
  # state of participation. Only existing members of an Engagement can view
  # the list of other members. This implies a level of privacy and access
  # control within the Engagement structure.
  class EngagementMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The official name of the member's company or organization.
    member company_name : ::String, "CompanyName"

    # The URL of the member company's website. This offers a way to find
    # more information about the member organization and serves as an
    # additional identifier.
    member website_url : ::String, "WebsiteUrl"

    # This is the unique identifier for the AWS account associated with the
    # member organization. It's used for AWS-related operations and identity
    # verification.
    member account_id : ::String, "AccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", website_url="
      @website_url.inspect(io)
      io << ", account_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The EngagementMemberSummary provides a snapshot of essential information
  # about participants in an AWS Partner Central Engagement. This compact
  # data structure encapsulates key details of each member, facilitating
  # efficient collaboration and management within the Engagement.
  class EngagementMemberSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The official name of the member's company or organization.
    member company_name : ::String, "CompanyName"

    # The URL of the member company's website. This offers a way to find
    # more information about the member organization and serves as an
    # additional identifier.
    member website_url : ::String, "WebsiteUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", website_url="
      @website_url.inspect(io)
      io << ">"
    end
  end

  # Contains the result of processing a single engagement within a
  # prospecting task. Each engagement is processed independently, so
  # individual engagements can succeed or fail regardless of other
  # engagements in the same task.
  class EngagementProspectingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the engagement that was processed.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # The processing status of this specific engagement. Possible values are
    # `PENDING`, `IN_PROGRESS`, `COMPLETED`, and `FAILED`.
    member status : (AWS::PartnerCentralSelling::ProspectingTaskStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::ProspectingTaskStatus, required: true

    # The identifier of the prospecting context created for this engagement.
    # This field is only populated when the engagement was processed
    # successfully (status is `COMPLETED`). Use this identifier to reference
    # the prospecting context in subsequent operations.
    member engagement_context_id : ::String, "EngagementContextId"

    # An enumerated code indicating the reason this engagement failed to
    # process. This field is only populated when `Status` is `FAILED`.
    member reason_code : ::String, "ReasonCode"

    # A human-readable description of the failure for this engagement,
    # including suggested recovery steps. This field is only populated when
    # `Status` is `FAILED`.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This provide a streamlined view of the relationships between engagements
  # and resources. These summaries offer a crucial link between
  # collaborative engagements and the specific resources involved, such as
  # opportunities.These summaries are particularly valuable for partners
  # navigating complex engagements with multiple resources. They enable
  # quick insights into resource distribution across engagements, support
  # efficient resource management, and help maintain a clear overview of
  # collaborative activities.
  class EngagementResourceAssociationSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the environment in which the resource and engagement exist.
    member catalog : ::String, "Catalog", required: true

    # A unique identifier for the engagement associated with the resource.
    member engagement_id : ::String, "EngagementId"

    # Categorizes the type of resource associated with the engagement.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # A unique identifier for the specific resource. Varies depending on the
    # resource type.
    member resource_id : ::String, "ResourceId"

    # The AWS account ID of the entity that owns the resource. Identifies
    # the account responsible for or having primary control over the
    # resource.
    member created_by : ::String, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", engagement_id="
      @engagement_id.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A score that AWS assigns to show how likely an opportunity is to
  # succeed. Valid values are `High`, `Medium`, and `Low`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementScore, EngagementScore,
    {High, "High", ""},
    {Medium, "Medium", ""},
    {Low, "Low", ""},
  )

  # A recursive filter node. Exactly one member must be set. The boolean
  # combinators nest sub-filters: `AndAllFilters` joins its children with
  # AND, `OrAllFilters` matches when at least one child matches, and
  # `NotFilter` negates its single child. The remaining members are leaf
  # conditions over a single field. Nesting is limited to a depth of 3, and
  # each combinator list can contain up to 10 entries.
  class EngagementSearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of sub-filters that are joined with a logical AND. The node
    # matches only when every sub-filter matches.
    member and_all_filters : ::Array(AWS::PartnerCentralSelling::EngagementSearchFilter), "AndAllFilters"

    # A list of sub-filters that are joined with a logical OR. The node
    # matches when at least one sub-filter matches.
    member or_all_filters : ::Array(AWS::PartnerCentralSelling::EngagementSearchFilter), "OrAllFilters"

    # A single sub-filter that is negated. The node matches when the
    # sub-filter does not match.
    member not_filter : AWS::PartnerCentralSelling::EngagementSearchFilter, "NotFilter"

    # A leaf condition that matches when the field equals the supplied
    # `StringValue`.
    member equals_to : AWS::PartnerCentralSelling::EngagementSearchPredicate, "EqualsTo"

    # A leaf condition that matches when the field contains any of the
    # supplied values as a case-insensitive substring. Specify a single
    # `StringValue` or a `StringListValue`. For a field that holds one value
    # for each lead interaction, the condition matches when any of those
    # values contains a supplied value. Supported on string fields only.
    member contains_any : AWS::PartnerCentralSelling::EngagementSearchPredicate, "ContainsAny"

    # A leaf condition that matches when the field holds every supplied
    # value exactly. Specify a single `StringValue` or a `StringListValue`.
    # For a field that holds one value for each lead interaction, each
    # supplied value must be present on at least one interaction. For a
    # single-valued field, a list of more than one value returns no results.
    # Supported on string fields only.
    member contains_all : AWS::PartnerCentralSelling::EngagementSearchPredicate, "ContainsAll"

    # A leaf condition that matches when the field is greater than the
    # supplied value. This condition is supported only on ordered fields,
    # such as date and numeric fields.
    member greater_than : AWS::PartnerCentralSelling::EngagementSearchPredicate, "GreaterThan"

    # A leaf condition that matches when the field is greater than or equal
    # to the supplied value. This condition is supported only on ordered
    # fields, such as date and numeric fields.
    member greater_than_or_equals : AWS::PartnerCentralSelling::EngagementSearchPredicate, "GreaterThanOrEquals"

    # A leaf condition that matches when the field is less than the supplied
    # value. This condition is supported only on ordered fields, such as
    # date and numeric fields.
    member less_than : AWS::PartnerCentralSelling::EngagementSearchPredicate, "LessThan"

    # A leaf condition that matches when the field is less than or equal to
    # the supplied value. This condition is supported only on ordered
    # fields, such as date and numeric fields.
    member less_than_or_equals : AWS::PartnerCentralSelling::EngagementSearchPredicate, "LessThanOrEquals"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " and_all_filters="
      io << "[REDACTED]"
      io << ", or_all_filters="
      io << "[REDACTED]"
      io << ", not_filter="
      io << "[REDACTED]"
      io << ", equals_to="
      io << "[REDACTED]"
      io << ", contains_any="
      io << "[REDACTED]"
      io << ", contains_all="
      io << "[REDACTED]"
      io << ", greater_than="
      io << "[REDACTED]"
      io << ", greater_than_or_equals="
      io << "[REDACTED]"
      io << ", less_than="
      io << "[REDACTED]"
      io << ", less_than_or_equals="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The engagement fields that you can filter on in `SearchEngagements`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementSearchFilterName, EngagementSearchFilterName,
    {EngagementId, "EngagementId", "Filter on the engagement id field."},
    {Title, "Title", "Filter on the title field."},
    {PartnerId, "PartnerId", "Filter on the partner id field."},
    {CreatedAt, "CreatedAt", "Filter on the created at field."},
    {LastModifiedAt, "LastModifiedAt", "Filter on the last modified at field."},
    {MemberCount, "MemberCount", "Filter on the member count field."},
    {ProspectingCustomerGeo, "ProspectingCustomerGeo", "Filter on the prospecting customer geo field."},
    {ProspectingCustomerRegion, "ProspectingCustomerRegion", "Filter on the prospecting customer region field."},
    {ProspectingCustomerIndustry, "ProspectingCustomerIndustry", "Filter on the prospecting customer industry field."},
    {ProspectingCustomerSegment, "ProspectingCustomerSegment", "Filter on the prospecting customer segment field."},
    {ProspectingCustomerCountry, "ProspectingCustomerCountry", "Filter on the prospecting customer country field."},
    {ProspectingCustomerCompanySize, "ProspectingCustomerCompanySize", "Filter on the prospecting customer company size field."},
    {ProspectingInsightsMarketplaceEngagementScore, "ProspectingInsightsMarketplaceEngagementScore", "Filter on the prospecting insights marketplace engagement score field."},
    {ProspectingInsightsSolutionCategory, "ProspectingInsightsSolutionCategory", "Filter on the prospecting insights solution category field."},
    {ProspectingInsightsSolutionSubCategory, "ProspectingInsightsSolutionSubCategory", "Filter on the prospecting insights solution sub category field."},
    {LeadQualificationStatus, "LeadQualificationStatus", "Filter on the lead qualification status field."},
    {LeadReadinessScore, "LeadReadinessScore", "Filter on the lead readiness score field."},
    {LeadCustomerIndustry, "LeadCustomerIndustry", "Filter on the lead customer industry field."},
    {LeadCustomerCountryCode, "LeadCustomerCountryCode", "Filter on the lead customer country code field."},
    {LeadCustomerAwsMaturity, "LeadCustomerAwsMaturity", "Filter on the lead customer aws maturity field."},
    {LeadCustomerMarketSegment, "LeadCustomerMarketSegment", "Filter on the lead customer market segment field."},
    {LeadInteractionsSourceType, "LeadInteractionsSourceType", "Filter on the lead interactions source type field."},
    {LeadCustomerCompanyName, "LeadCustomerCompanyName", "Filter on the lead customer company name field."},
    {LeadInteractionsContactFirstName, "LeadInteractionsContactFirstName", "Filter on the lead interactions contact first name field."},
    {LeadInteractionsContactLastName, "LeadInteractionsContactLastName", "Filter on the lead interactions contact last name field."},
    {LeadInteractionsUsecase, "LeadInteractionsUsecase", "Filter on the lead interactions usecase field."},
    {LeadInteractionsSourceName, "LeadInteractionsSourceName", "Filter on the lead interactions source name field."},
    {LeadInteractionsContactBusinessTitle, "LeadInteractionsContactBusinessTitle", "Filter on the lead interactions contact business title field."},
    {ContextType, "ContextType", "Filter on the context type field."},
  )

  # The value that a leaf condition compares against. Specify one of the
  # following:
  #
  # - `StringValue`: A single string, used with `EqualsTo`, `ContainsAny`, and
  #   `ContainsAll`.
  # - `StringListValue`: A list of strings, used with `ContainsAny` and
  #   `ContainsAll`.
  # - `DateValue`: A date and time, used with range comparisons on date
  #   fields.
  # - `LongValue`: A whole number, used with range comparisons on numeric
  #   fields.
  module EngagementSearchFilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_date_value, Variants::DateValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single string value, used by `EqualsTo`, `ContainsAny`, and
      # `ContainsAll`.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of 1 to 20 string values, used by `ContainsAny` and
      # `ContainsAll`.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An integral numeric value, used by the range comparisons on numeric
      # fields.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A date-time value in RFC 3339 format, used by the range comparisons on
      # date fields.
      class DateValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_date_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::DateTimeStringConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::DateTimeStringConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::StringListValue | Variants::LongValue | Variants::DateValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {string_list_value, StringListValue, ::Array(::String)},
      {long_value, LongValue, ::Int64},
      {date_value, DateValue, ::Time},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "StringValue"     then Variants::StringValue.new(pull)
                 when "StringListValue" then Variants::StringListValue.new(pull)
                 when "LongValue"       then Variants::LongValue.new(pull)
                 when "DateValue"       then Variants::DateValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "EngagementSearchFilterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "EngagementSearchFilterValue",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::StringValue     then "StringValue"
              in Variants::StringListValue then "StringListValue"
              in Variants::LongValue       then "LongValue"
              in Variants::DateValue       then "DateValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::EngagementSearchFilterValue::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::EngagementSearchFilterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::EngagementSearchFilterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::EngagementSearchFilterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::EngagementSearchFilterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # A leaf condition in an `EngagementSearchFilter` tree. It specifies the
  # field (`Key`) and the typed value (`Value`) to compare. The
  # `EngagementSearchFilter` member that contains the condition specifies
  # the comparison operator.
  class EngagementSearchPredicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The engagement field that the condition applies to.
    member key : (AWS::PartnerCentralSelling::EngagementSearchFilterName | ::String), "Key", converter: AWS::PartnerCentralSelling::Converters::EngagementSearchFilterName, required: true

    # **Required.**
    # The typed value the condition compares against.
    member value : AWS::PartnerCentralSelling::EngagementSearchFilterValue::Type, "Value", converter: AWS::PartnerCentralSelling::EngagementSearchFilterValue, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Configures sorting of the search results.
  class EngagementSearchSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field to sort the results by.
    member sort_by : (AWS::PartnerCentralSelling::EngagementSearchSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::EngagementSearchSortName, required: true

    # **Required.**
    # The direction of the sort, either ascending or descending.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The engagement fields that you can sort on in `SearchEngagements`. Text
  # and score fields sort in lexical (string) order.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementSearchSortName, EngagementSearchSortName,
    {EngagementId, "EngagementId", "Sort by the engagement id field."},
    {Title, "Title", "Sort by the title field."},
    {PartnerId, "PartnerId", "Sort by the partner id field."},
    {CreatedAt, "CreatedAt", "Sort by the created at field."},
    {LastModifiedAt, "LastModifiedAt", "Sort by the last modified at field."},
    {MemberCount, "MemberCount", "Sort by the member count field."},
    {ProspectingCustomerGeo, "ProspectingCustomerGeo", "Sort by the prospecting customer geo field."},
    {ProspectingCustomerRegion, "ProspectingCustomerRegion", "Sort by the prospecting customer region field."},
    {ProspectingCustomerIndustry, "ProspectingCustomerIndustry", "Sort by the prospecting customer industry field."},
    {ProspectingCustomerSegment, "ProspectingCustomerSegment", "Sort by the prospecting customer segment field."},
    {ProspectingCustomerCountry, "ProspectingCustomerCountry", "Sort by the prospecting customer country field."},
    {ProspectingCustomerCompanySize, "ProspectingCustomerCompanySize", "Sort by the prospecting customer company size field."},
    {ProspectingInsightsMarketplaceEngagementScore, "ProspectingInsightsMarketplaceEngagementScore", "Sort by the prospecting insights marketplace engagement score field."},
    {ProspectingInsightsSolutionCategory, "ProspectingInsightsSolutionCategory", "Sort by the prospecting insights solution category field."},
    {ProspectingInsightsSolutionSubCategory, "ProspectingInsightsSolutionSubCategory", "Sort by the prospecting insights solution sub category field."},
    {LeadQualificationStatus, "LeadQualificationStatus", "Sort by the lead qualification status field."},
    {LeadReadinessScore, "LeadReadinessScore", "Sort by the lead readiness score field."},
    {LeadCustomerIndustry, "LeadCustomerIndustry", "Sort by the lead customer industry field."},
    {LeadCustomerCountryCode, "LeadCustomerCountryCode", "Sort by the lead customer country code field."},
    {LeadCustomerAwsMaturity, "LeadCustomerAwsMaturity", "Sort by the lead customer aws maturity field."},
    {LeadCustomerMarketSegment, "LeadCustomerMarketSegment", "Sort by the lead customer market segment field."},
    {LeadCustomerCompanyName, "LeadCustomerCompanyName", "Sort by the lead customer company name field."},
    {LeadInteractionsContactFirstName, "LeadInteractionsContactFirstName", "Sort by the lead interactions contact first name field."},
    {LeadInteractionsContactLastName, "LeadInteractionsContactLastName", "Sort by the lead interactions contact last name field."},
    {LeadInteractionsUsecase, "LeadInteractionsUsecase", "Sort by the lead interactions usecase field."},
    {LeadInteractionsContactBusinessTitle, "LeadInteractionsContactBusinessTitle", "Sort by the lead interactions contact business title field."},
  )

  # A summary of an engagement returned by `SearchEngagements`. It contains
  # the same engagement fields as the `GetEngagement` response.
  class EngagementSearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique resource identifier of the engagement.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the engagement.
    member arn : ::String, "Arn"

    # The title of the engagement.
    member title : ::String, "Title"

    # A description of the engagement.
    member description : ::String, "Description"

    # The date and time when the engagement was created, in ISO 8601 format,
    # in Coordinated Universal Time (UTC).
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the user who created the engagement.
    member created_by : ::String, "CreatedBy"

    # The number of members in the engagement.
    member member_count : ::Int32, "MemberCount"

    # The date and time when the engagement was last modified, in ISO 8601
    # format, in Coordinated Universal Time (UTC).
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the user who last modified the engagement.
    member modified_by : ::String, "ModifiedBy"

    # The contexts associated with the engagement, such as prospecting
    # results, lead details, and customer project details.
    member contexts : ::Array(AWS::PartnerCentralSelling::EngagementContextDetails), "Contexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", member_count="
      @member_count.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", modified_by="
      io << "[REDACTED]"
      io << ", contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the sorting parameters for listing Engagements.
  class EngagementSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The order in which to sort the results.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # The field by which to sort the results.
    member sort_by : (AWS::PartnerCentralSelling::EngagementSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::EngagementSortName, required: true

    define_shape_methods
  end

  # The name of the field that sorts a list of engagements. The only valid
  # value is `CreatedDate`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EngagementSortName, EngagementSortName,
    {CreatedDate, "CreatedDate", ""},
  )

  # An object that contains an `Engagement`'s subset of fields.
  class EngagementSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the created Engagement.
    member arn : ::String, "Arn"

    # The unique identifier for the Engagement.
    member id : ::String, "Id"

    # The title of the Engagement.
    member title : ::String, "Title"

    # The date and time when the Engagement was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS Account ID of the Engagement creator.
    member created_by : ::String, "CreatedBy"

    # The number of members in the Engagement.
    member member_count : ::Int32, "MemberCount"

    # The timestamp indicating when the engagement was last modified, in ISO
    # 8601 format (UTC). Example: "2023-05-01T20:37:46Z".
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the user who last modified the engagement. This
    # field helps track who made the most recent changes to the engagement.
    member modified_by : ::String, "ModifiedBy"

    # An array of context types associated with the engagement, such as
    # "CustomerProject" or "Lead". This provides a quick overview of the
    # types of contexts included in the engagement.
    member context_types : ::Array((AWS::PartnerCentralSelling::EngagementContextType | ::String)), "ContextTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::EngagementContextType)

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", member_count="
      @member_count.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", modified_by="
      io << "[REDACTED]"
      io << ", context_types="
      @context_types.inspect(io)
      io << ">"
    end
  end

  # Contains enrichment data for engagement invitations. You can view
  # propensity scores, program eligibility, and lead readiness insights
  # directly in the invitation, before you take action on the invitation.
  class EnrichmentContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The customer account data and propensity insights for the prospected
    # account. It includes geographic, industry, and segment
    # classifications, along with engagement and solution scoring.
    member prospecting_result_aws : AWS::PartnerCentralSelling::InvitationProspectingResultAws, "ProspectingResultAws"

    # The AI-generated lead readiness score for this lead. Use this score to
    # assess lead quality and prioritize engagement efforts.
    member lead_insights : AWS::PartnerCentralSelling::LeadInsights, "LeadInsights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " prospecting_result_aws="
      io << "[REDACTED]"
      io << ", lead_insights="
      @lead_insights.inspect(io)
      io << ">"
    end
  end

  # The enrichment status of a customer account.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::EnrichmentStatus, EnrichmentStatus,
    {Pending, "PENDING", "AWS is matching the customer account to a customer."},
    {Enriched, "ENRICHED", "AWS matched the customer account to a customer and added enrichment\ninformation."},
    {NoMatchFound, "NO_MATCH_FOUND", "AWS couldn't match the customer account to a customer."},
    {ActionRequired, "ACTION_REQUIRED", "The customer account needs your action. See `ReasonCode` and `Message` for\ndetails."},
  )

  # The expected duration of a partner's contract with the customer. Used to
  # convert Total Contract Value (TCV) to Monthly Recurring Revenue (MRR)
  # for opportunity dealsizing calculations.
  class ExpectedContractDuration
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unit of measurement for the contract duration value. Currently
    # accepts only `Months`.
    member term : (AWS::PartnerCentralSelling::ExpectedContractDurationTerm | ::String), "Term", converter: AWS::PartnerCentralSelling::Converters::ExpectedContractDurationTerm, required: true

    # **Required.**
    # A String representation of the contract duration as an integer,
    # expressed in the unit defined by `Term`. Valid values range from `1`
    # to `144`.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # The unit of measurement for the contract duration value. Currently
  # accepts only `Months`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ExpectedContractDurationTerm, ExpectedContractDurationTerm,
    {Months, "Months", ""},
  )

  # Provides an estimate of the revenue that the partner is expected to
  # generate from the opportunity. This information helps partners assess
  # the financial value of the project.
  class ExpectedCustomerSpend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the currency in which the revenue estimate is provided. This
    # helps in understanding the financial impact across different markets.
    # Accepted values are `USD` (US Dollars) and `EUR` (Euros). If the AWS
    # Partition is `aws-eusc` (AWS European Sovereign Cloud), the currency
    # code must be `EUR`.
    member currency_code : (AWS::PartnerCentralSelling::CurrencyCode | ::String), "CurrencyCode", converter: AWS::PartnerCentralSelling::Converters::CurrencyCode, required: true

    # **Required.**
    # Indicates how frequently the customer is expected to spend the
    # projected amount. Use `Monthly` for recurring monthly spend (required
    # for `TargetCompany: "AWS"` entries). Use `None` for one-time deal
    # value entries (required for `TargetCompany: "Self"` entries when
    # providing Total Contract Value).
    member frequency : (AWS::PartnerCentralSelling::PaymentFrequency | ::String), "Frequency", converter: AWS::PartnerCentralSelling::Converters::PaymentFrequency, required: true

    # **Required.**
    # Specifies the entity associated with this spend entry. Use `AWS` for
    # the system’s AWS Monthly Recurring Revenue (MRR) estimate. Use
    # `Self` for the partner’s own deal value entry when providing Total
    # Contract Value (TCV) for automatic MRR conversion. When
    # `ExpectedContractDuration` is present on the Project, only `AWS` and
    # `Self` are accepted. When `ExpectedContractDuration` is not present,
    # only `AWS` is accepted and any other value will be automatically set
    # to `AWS`.
    member target_company : ::String, "TargetCompany", required: true

    # Represents the estimated monthly revenue that the partner expects to
    # earn from the opportunity. This helps in forecasting financial
    # returns.
    member amount : ::String, "Amount", default: ""

    # A URL providing additional information or context about the spend
    # estimation.
    member estimation_url : ::String, "EstimationUrl"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency_code="
      io << "[REDACTED]"
      io << ", frequency="
      @frequency.inspect(io)
      io << ", target_company="
      @target_company.inspect(io)
      io << ", amount="
      io << "[REDACTED]"
      io << ", estimation_url="
      @estimation_url.inspect(io)
      io << ">"
    end
  end

  # A filter node. Specify exactly one member. `AndAllFilters`,
  # `OrAllFilters`, and `NotFilter` combine child filters. The other members
  # compare a single field to a value. Each combinator list can contain up
  # to 10 filters.
  class Filter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of child filters joined with a logical AND. The node matches
    # only when every child filter matches.
    member and_all_filters : ::Array(AWS::PartnerCentralSelling::Filter), "AndAllFilters"

    # A list of child filters joined with a logical OR. The node matches
    # when at least one child filter matches.
    member or_all_filters : ::Array(AWS::PartnerCentralSelling::Filter), "OrAllFilters"

    # A single child filter that is negated. The node matches when the child
    # filter doesn't match.
    member not_filter : AWS::PartnerCentralSelling::Filter, "NotFilter"

    # A condition that matches when the field equals the supplied
    # `StringValue`.
    member equals_to : AWS::PartnerCentralSelling::FilterCondition, "EqualsTo"

    # A condition that matches when the field matches any of the values in
    # the supplied `StringListValue`.
    member contains_any : AWS::PartnerCentralSelling::FilterCondition, "ContainsAny"

    # A condition that matches when the field contains every value in the
    # supplied `StringListValue`. Supported on fields that hold more than
    # one value.
    member contains_all : AWS::PartnerCentralSelling::FilterCondition, "ContainsAll"

    # A condition that matches when the date field is later than the
    # supplied `DateValue`.
    member greater_than : AWS::PartnerCentralSelling::FilterCondition, "GreaterThan"

    # A condition that matches when the date field is the same as or later
    # than the supplied `DateValue`.
    member greater_than_or_equals : AWS::PartnerCentralSelling::FilterCondition, "GreaterThanOrEquals"

    # A condition that matches when the date field is earlier than the
    # supplied `DateValue`.
    member less_than : AWS::PartnerCentralSelling::FilterCondition, "LessThan"

    # A condition that matches when the date field is the same as or earlier
    # than the supplied `DateValue`.
    member less_than_or_equals : AWS::PartnerCentralSelling::FilterCondition, "LessThanOrEquals"

    define_shape_methods
  end

  # A single comparison in a filter. It names the field to compare and the
  # value to compare it against.
  class FilterCondition
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field that the condition applies to.
    member key : (AWS::PartnerCentralSelling::FilterableField | ::String), "Key", converter: AWS::PartnerCentralSelling::Converters::FilterableField, required: true

    # **Required.**
    # The value that the condition compares the field against.
    member value : AWS::PartnerCentralSelling::FilterValue::Type, "Value", converter: AWS::PartnerCentralSelling::FilterValue, required: true

    define_shape_methods
  end

  # Specifies the value that a filter compares a field against. This structure
  # holds a single comparison value. Set the member that matches the type of
  # the field you're filtering on.
  module FilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_date_value, Variants::DateValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single string value, used by `EqualsTo`.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of 1 to 20 string values, used by `ContainsAny` and
      # `ContainsAll`.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Reserved for future use.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A date and time value, used by the range comparisons on date fields.
      class DateValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_date_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::DateTimeStringConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::DateTimeStringConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::StringListValue | Variants::LongValue | Variants::DateValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {string_list_value, StringListValue, ::Array(::String)},
      {long_value, LongValue, ::Int64},
      {date_value, DateValue, ::Time},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "StringValue"     then Variants::StringValue.new(pull)
                 when "StringListValue" then Variants::StringListValue.new(pull)
                 when "LongValue"       then Variants::LongValue.new(pull)
                 when "DateValue"       then Variants::DateValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "FilterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "FilterValue",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::StringValue     then "StringValue"
              in Variants::StringListValue then "StringListValue"
              in Variants::LongValue       then "LongValue"
              in Variants::DateValue       then "DateValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::FilterValue::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::FilterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::FilterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::FilterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::FilterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # The fields that you can filter customer accounts on.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::FilterableField, FilterableField,
    {EnrichmentStatus, "ENRICHMENT_STATUS", "Filter by the enrichment status of the customer account."},
    {CompanyName, "COMPANY_NAME", "Filter by the customer company name."},
    {AwsIndustry, "AWS_INDUSTRY", "Filter by the industry of the customer, as classified by AWS."},
    {AccountPlanningQualification, "ACCOUNT_PLANNING_QUALIFICATION", "Filter by whether the customer qualifies for account planning."},
    {ProgramEligibility, "PROGRAM_ELIGIBILITY", "Filter by the AWS programs that the customer is eligible for."},
    {ImportId, "IMPORT_ID", "Filter by the import that created the customer account."},
    {CreatedDate, "CREATED_DATE", "Filter by the date when the customer account was created."},
    {LastModifiedDate, "LAST_MODIFIED_DATE", "Filter by the date when the customer account was last modified."},
    {Geo, "GEO", "Filter by the geographic area of the customer."},
    {Country, "COUNTRY", "Filter by the country of the customer."},
    {Segment, "SEGMENT", "Filter by the market segment of the customer."},
    {SolutionCategory, "SOLUTION_CATEGORY", "Filter by the category of the recommended solution."},
    {MarketplaceEngagementScore, "MARKETPLACE_ENGAGEMENT_SCORE", "Filter by the AWS Marketplace engagement score of the customer."},
    {SolutionScore, "SOLUTION_SCORE", "Filter by the score of the recommended solution."},
  )

  # Contains the request parameters for the `GetAwsOpportunitySummary`
  # operation.
  class GetAwsOpportunitySummaryRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the AWS Opportunity is located.
    # Accepted values include `AWS` for production opportunities or
    # `Sandbox` for testing purposes. The catalog determines which
    # environment the opportunity data is pulled from.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier for the related partner opportunity. Use this
    # field to correlate an AWS opportunity with its corresponding partner
    # opportunity.
    member related_opportunity_identifier : ::String, "RelatedOpportunityIdentifier", required: true

    define_shape_methods
  end

  # Contains the response that the `GetAwsOpportunitySummary` action
  # returns.
  class GetAwsOpportunitySummaryResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the AWS Opportunity exists. This is the
    # environment (e.g., `AWS` or `Sandbox`) where the opportunity is being
    # managed.
    member catalog : ::String, "Catalog", required: true

    # Provides the unique identifier of the related partner opportunity,
    # allowing partners to link the AWS Opportunity to their corresponding
    # opportunity in their CRM system.
    member related_opportunity_id : ::String, "RelatedOpportunityId"

    # Specifies whether the AWS Opportunity originated from AWS or the
    # partner. This helps distinguish between opportunities that were
    # sourced by AWS and those referred by the partner.
    member origin : (AWS::PartnerCentralSelling::OpportunityOrigin | ::String), "Origin", converter: AWS::PartnerCentralSelling::Converters::OpportunityOrigin

    # Specifies the type of involvement AWS has in the opportunity, such as
    # direct cosell or advisory support. This field helps partners
    # understand the role AWS plays in advancing the opportunity.
    member involvement_type : (AWS::PartnerCentralSelling::SalesInvolvementType | ::String), "InvolvementType", converter: AWS::PartnerCentralSelling::Converters::SalesInvolvementType

    # Defines the visibility level for the AWS Opportunity. Use `Full`
    # visibility for most cases, while `Limited` visibility is reserved for
    # special programs or sensitive opportunities.
    member visibility : (AWS::PartnerCentralSelling::Visibility | ::String), "Visibility", converter: AWS::PartnerCentralSelling::Converters::Visibility

    # Contains lifecycle information for the AWS Opportunity, including
    # review status, stage, and target close date. This field is crucial for
    # partners to monitor the progression of the opportunity.
    member life_cycle : AWS::PartnerCentralSelling::AwsOpportunityLifeCycle, "LifeCycle"

    # Details the AWS opportunity team, including members involved. This
    # information helps partners know who from AWS is engaged and what their
    # role is.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::AwsTeamMember), "OpportunityTeam"

    # Provides insights into the AWS Opportunity, including engagement score
    # and recommended actions that AWS suggests for the partner.
    member insights : AWS::PartnerCentralSelling::AwsOpportunityInsights, "Insights"

    # Provides a reason for any changes in the involvement type of AWS in
    # the opportunity. This field is used to track why the level of AWS
    # engagement has changed from `For Visibility Only` to `Co-sell`
    # offering transparency into the partnership dynamics.
    member involvement_type_change_reason : (AWS::PartnerCentralSelling::InvolvementTypeChangeReason | ::String), "InvolvementTypeChangeReason", converter: AWS::PartnerCentralSelling::Converters::InvolvementTypeChangeReason

    # Lists related entity identifiers, such as AWS products or partner
    # solutions, associated with the AWS Opportunity. These identifiers
    # provide additional context and help partners understand which AWS
    # services are involved.
    member related_entity_ids : AWS::PartnerCentralSelling::AwsOpportunityRelatedEntities, "RelatedEntityIds"

    # Provides details about the customer associated with the AWS
    # Opportunity, including account information, industry, and other
    # customer data. These details help partners understand the business
    # context of the opportunity.
    member customer : AWS::PartnerCentralSelling::AwsOpportunityCustomer, "Customer"

    # Provides details about the project associated with the AWS
    # Opportunity, including the customer’s business problem, expected
    # outcomes, and project scope. This information is crucial for
    # understanding the broader context of the opportunity.
    member project : AWS::PartnerCentralSelling::AwsOpportunityProject, "Project"

    # Engagement classification for this opportunity. Read-only. Null before
    # scoring. Known values: `AWS Field-engaged`, `Agent-engaged`,
    # `Partner-led`.
    member cosell_motion : ::String, "CosellMotion"

    # The plain-language reason for the current `CosellMotion` value.
    # Read-only. Null when `CosellMotion` is null.
    member cosell_motion_reason : ::String, "CosellMotionReason"

    # Seller-provided PARC deal terms: commitment value, discount, and
    # contract dates.
    member software_revenue : AWS::PartnerCentralSelling::AwsSoftwareRevenue, "SoftwareRevenue"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", related_opportunity_id="
      @related_opportunity_id.inspect(io)
      io << ", origin="
      @origin.inspect(io)
      io << ", involvement_type="
      @involvement_type.inspect(io)
      io << ", visibility="
      @visibility.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ", insights="
      io << "[REDACTED]"
      io << ", involvement_type_change_reason="
      @involvement_type_change_reason.inspect(io)
      io << ", related_entity_ids="
      @related_entity_ids.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", cosell_motion="
      @cosell_motion.inspect(io)
      io << ", cosell_motion_reason="
      @cosell_motion_reason.inspect(io)
      io << ", software_revenue="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about get customer account bulk job report url request.
  class GetCustomerAccountBulkJobReportUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the bulk job.
    member identifier : ::String, "Identifier", required: true

    # Specifies which records the report covers. If you omit this field, the
    # report covers the records that failed.
    member report_type : (AWS::PartnerCentralSelling::BulkReportType | ::String), "ReportType", converter: AWS::PartnerCentralSelling::Converters::BulkReportType

    define_shape_methods
  end

  # Information about get customer account bulk job report url response.
  class GetCustomerAccountBulkJobReportUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the report. The `Url` is returned only when the status
    # is `AVAILABLE`.
    member report_status : (AWS::PartnerCentralSelling::BulkReportStatus | ::String), "ReportStatus", converter: AWS::PartnerCentralSelling::Converters::BulkReportStatus, required: true

    # **Required.**
    # The records that the report covers.
    member report_type : (AWS::PartnerCentralSelling::BulkReportType | ::String), "ReportType", converter: AWS::PartnerCentralSelling::Converters::BulkReportType, required: true

    # A temporary URL for downloading the report. Present only when
    # `ReportStatus` is `AVAILABLE`.
    member url : ::String, "Url"

    # The date and time when the URL expires. Present only when
    # `ReportStatus` is `AVAILABLE`.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the report couldn't be generated. Present only when
    # `ReportStatus` is `FAILED`.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " report_status="
      @report_status.inspect(io)
      io << ", report_type="
      @report_type.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  # Information about get customer account bulk job request.
  class GetCustomerAccountBulkJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the bulk job.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Information about get customer account bulk job response.
  class GetCustomerAccountBulkJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the bulk job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the bulk job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The current status of the bulk job.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus, required: true

    # **Required.**
    # The total number of records in the file. The value is 0 until the job
    # reads the file.
    member total_records : ::Int32, "TotalRecords", required: true

    # **Required.**
    # The number of records that the job has finished processing.
    member processed_records : ::Int32, "ProcessedRecords", required: true

    # **Required.**
    # The number of records that the job processed successfully.
    member success_count : ::Int32, "SuccessCount", required: true

    # **Required.**
    # The number of records that failed.
    member failure_count : ::Int32, "FailureCount", required: true

    # **Required.**
    # The number of accounts imported by this job that have since been
    # deleted. This counter only increases, so the accounts still present
    # equal `SuccessCount` minus `DeletedCount`.
    member deleted_count : ::Int32, "DeletedCount", default: 0, required: true

    # **Required.**
    # The date and time when the bulk job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The name of the file that the job processes.
    member file_name : ::String, "FileName"

    # The reason that the job failed. Present only when the job status is
    # `FAILED`.
    member failure_reason : ::String, "FailureReason"

    # The date and time when the job finished. Absent while the job is
    # running.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Information about get customer account request.
  class GetCustomerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the customer account.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Information about get customer account response.
  class GetCustomerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the customer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The catalog that the customer account belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The enrichment status of the customer account.
    member enrichment_status : (AWS::PartnerCentralSelling::EnrichmentStatus | ::String), "EnrichmentStatus", converter: AWS::PartnerCentralSelling::Converters::EnrichmentStatus, required: true

    # **Required.**
    # The date and time when the customer account was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the customer account was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The details of the customer that you provided.
    member account : AWS::PartnerCentralSelling::CustomerAccountData, "Account", required: true

    # Your own identifier for the customer account, if you provided one.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    # The issues found with the customer account. Present only when there is
    # at least one issue.
    member issues : ::Array(AWS::PartnerCentralSelling::Issue), "Issues"

    # Enrichment information that AWS provides about the customer. Present
    # only when `EnrichmentStatus` is `ENRICHED`.
    member aws_enrichment : AWS::PartnerCentralSelling::AwsEnrichment, "AwsEnrichment"

    # The reason that the customer account needs your action. Present only
    # when `EnrichmentStatus` is `ACTION_REQUIRED`.
    member reason_code : (AWS::PartnerCentralSelling::CustomerAccountFailureReason | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::CustomerAccountFailureReason

    # A description of the problem and the steps that you can take to
    # resolve it.
    member message : ::String, "Message"

    # The ARN of the customer account that already maps this customer.
    # Present only when `ReasonCode` is `DUPLICATE_CUSTOMER_MATCH`.
    member existing_customer_account_arn : ::String, "ExistingCustomerAccountArn"

    # The tags on the customer account. This member is absent if the tags
    # can't be retrieved, which is different from an account that has no
    # tags.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", enrichment_status="
      @enrichment_status.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", account="
      io << "[REDACTED]"
      io << ", partner_account_identifier="
      @partner_account_identifier.inspect(io)
      io << ", issues="
      @issues.inspect(io)
      io << ", aws_enrichment="
      @aws_enrichment.inspect(io)
      io << ", reason_code="
      @reason_code.inspect(io)
      io << ", message="
      @message.inspect(io)
      io << ", existing_customer_account_arn="
      @existing_customer_account_arn.inspect(io)
      io << ", tags="
      @tags.inspect(io)
      io << ">"
    end
  end

  # Information about get customer account statistics request.
  class GetCustomerAccountStatisticsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies a filter tree that narrows the customer accounts. Each node
    # either combines child filters or compares a single field to a value.
    # If you omit this field, the statistics cover all of your customer
    # accounts.
    member filter : AWS::PartnerCentralSelling::Filter, "Filter"

    # Specifies how to group the customer accounts. Each aggregation returns
    # the number of accounts for each value of a field.
    member aggregations : ::Array(AWS::PartnerCentralSelling::AggregationRequest), "Aggregations"

    # Specifies whether to include a group for customer accounts that have
    # no value for the grouped field.
    member include_missing : ::Bool, "IncludeMissing"

    define_shape_methods
  end

  # Information about get customer account statistics response.
  class GetCustomerAccountStatisticsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The total number of customer accounts that match the filter.
    member total_count : ::Int32, "TotalCount", required: true

    # The results of the aggregations, in the order that you requested them.
    member aggregations : ::Array(AWS::PartnerCentralSelling::AggregationResult), "Aggregations"

    define_shape_methods
  end

  # Contains the request parameters for the `GetEngagementInvitation`
  # operation.
  class GetEngagementInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. The field accepts
    # values from the predefined set: `AWS` for live operations or `Sandbox`
    # for testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the unique identifier for the retrieved engagement
    # invitation.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Contains the response that the `GetEngagementInvitation` action returns.
  class GetEngagementInvitationResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Unique identifier assigned to the engagement invitation being
    # retrieved.
    member id : ::String, "Id", required: true

    # **Required.**
    # Indicates the catalog from which the engagement invitation details are
    # retrieved. This field helps in identifying the appropriate catalog
    # (e.g., `AWS` or `Sandbox`) used in the request.
    member catalog : ::String, "Catalog", required: true

    # The Amazon Resource Name (ARN) that identifies the engagement
    # invitation.
    member arn : ::String, "Arn"

    # The type of payload contained in the engagement invitation, indicating
    # what data or context the payload covers.
    member payload_type : (AWS::PartnerCentralSelling::EngagementInvitationPayloadType | ::String), "PayloadType", converter: AWS::PartnerCentralSelling::Converters::EngagementInvitationPayloadType

    # The identifier of the engagement associated with this invitation.This
    # ID links the invitation to its corresponding engagement.
    member engagement_id : ::String, "EngagementId"

    # The title of the engagement invitation, summarizing the purpose or
    # objectives of the opportunity shared by AWS.
    member engagement_title : ::String, "EngagementTitle"

    # The current status of the engagement invitation.
    member status : (AWS::PartnerCentralSelling::InvitationStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::InvitationStatus

    # The date when the engagement invitation was sent to the partner.
    member invitation_date : ::Time, "InvitationDate", converter: AWS::JSON::DateTimeStringConverter

    # Indicates the date on which the engagement invitation will expire if
    # not accepted by the partner.
    member expiration_date : ::Time, "ExpirationDate", converter: AWS::JSON::DateTimeStringConverter

    # Specifies the AWS Account ID of the sender, which identifies the AWS
    # team responsible for sharing the engagement invitation.
    member sender_aws_account_id : ::String, "SenderAwsAccountId"

    # The name of the AWS organization or team that sent the engagement
    # invitation.
    member sender_company_name : ::String, "SenderCompanyName"

    # Information about the partner organization or team that received the
    # engagement invitation, including contact details and identifiers.
    member receiver : AWS::PartnerCentralSelling::Receiver::Type, "Receiver", converter: AWS::PartnerCentralSelling::Receiver

    # If the engagement invitation was rejected, this field specifies the
    # reason provided by the partner for the rejection.
    member rejection_reason : ::String, "RejectionReason"

    # Details of the engagement invitation payload, including specific data
    # relevant to the invitation's contents, such as customer information
    # and opportunity insights.
    member payload : AWS::PartnerCentralSelling::Payload::Type, "Payload", converter: AWS::PartnerCentralSelling::Payload

    # The message sent to the invited partner when the invitation was
    # created.
    member invitation_message : ::String, "InvitationMessage"

    # The description of the engagement associated with this invitation.
    member engagement_description : ::String, "EngagementDescription"

    # A list of active members currently part of the Engagement. This array
    # contains a maximum of 10 members, each represented by an object with
    # the following properties.
    #
    # - CompanyName: The name of the member's company.
    # - WebsiteUrl: The website URL of the member's company.
    member existing_members : ::Array(AWS::PartnerCentralSelling::EngagementMemberSummary), "ExistingMembers"

    # The enrichment data for the engagement associated with this
    # invitation. You can view propensity scores, program eligibility, and
    # lead readiness assessments before taking action on the invitation.
    member enrichment_context : AWS::PartnerCentralSelling::EnrichmentContext, "EnrichmentContext"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", payload_type="
      @payload_type.inspect(io)
      io << ", engagement_id="
      @engagement_id.inspect(io)
      io << ", engagement_title="
      @engagement_title.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", invitation_date="
      @invitation_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ", sender_aws_account_id="
      io << "[REDACTED]"
      io << ", sender_company_name="
      @sender_company_name.inspect(io)
      io << ", receiver="
      io << "[REDACTED]"
      io << ", rejection_reason="
      @rejection_reason.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", invitation_message="
      io << "[REDACTED]"
      io << ", engagement_description="
      @engagement_description.inspect(io)
      io << ", existing_members="
      io << "[REDACTED]"
      io << ", enrichment_context="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the request parameters for the `GetEngagement` operation.
  class GetEngagementRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the engagement request. Valid values
    # are `AWS` and `Sandbox`.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the identifier of the Engagement record to retrieve.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Contains the response that the `GetEngagement` action returns.
  class GetEngagementResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique resource identifier of the engagement retrieved.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the engagement retrieved.
    member arn : ::String, "Arn"

    # The title of the engagement. It provides a brief, descriptive name for
    # the engagement that is meaningful and easily recognizable.
    member title : ::String, "Title"

    # A more detailed description of the engagement. This provides
    # additional context or information about the engagement's purpose or
    # scope.
    member description : ::String, "Description"

    # The date and time when the Engagement was created, presented in ISO
    # 8601 format (UTC). For example: "2023-05-01T20:37:46Z". This timestamp
    # helps track the lifecycle of the Engagement.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the user who originally created the engagement.
    # This field helps in tracking the origin of the engagement.
    member created_by : ::String, "CreatedBy"

    # Specifies the current count of members participating in the
    # Engagement. This count includes all active members regardless of their
    # roles or permissions within the Engagement.
    member member_count : ::Int32, "MemberCount"

    # The timestamp indicating when the engagement was last modified, in ISO
    # 8601 format (UTC). Example: "2023-05-01T20:37:46Z". This helps track
    # the most recent changes to the engagement.
    member modified_at : ::Time, "ModifiedAt", converter: AWS::JSON::DateTimeStringConverter

    # The AWS account ID of the user who last modified the engagement. This
    # field helps track who made the most recent changes to the engagement.
    member modified_by : ::String, "ModifiedBy"

    # A list of context objects associated with the engagement. Each context
    # provides additional information related to the Engagement, such as
    # customer projects or documents.
    member contexts : ::Array(AWS::PartnerCentralSelling::EngagementContextDetails), "Contexts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", title="
      @title.inspect(io)
      io << ", description="
      @description.inspect(io)
      io << ", created_at="
      @created_at.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", member_count="
      @member_count.inspect(io)
      io << ", modified_at="
      @modified_at.inspect(io)
      io << ", modified_by="
      io << "[REDACTED]"
      io << ", contexts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the catalog, job identifier, and report format for getting the
  # report URL of an opportunity bulk job.
  class GetOpportunityBulkJobReportUrlRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the identifier of the bulk job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # Specifies the format of the report. The only supported value is `CSV`.
    member report_format : (AWS::PartnerCentralSelling::BulkFileFormat | ::String), "ReportFormat", converter: AWS::PartnerCentralSelling::Converters::BulkFileFormat, required: true

    # Specifies which records the report covers. If you omit this field, the
    # report covers the records that failed. `ALL_RECORDS` isn't supported
    # yet, and a request for it fails with a `ValidationException`.
    member report_type : (AWS::PartnerCentralSelling::BulkReportType | ::String), "ReportType", converter: AWS::PartnerCentralSelling::Converters::BulkReportType

    define_shape_methods
  end

  # The status of the report and, when it is ready, the URL to download it.
  class GetOpportunityBulkJobReportUrlResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The status of the report. The `Url` is returned only when the status
    # is `AVAILABLE`.
    member report_status : (AWS::PartnerCentralSelling::BulkReportStatus | ::String), "ReportStatus", converter: AWS::PartnerCentralSelling::Converters::BulkReportStatus, required: true

    # **Required.**
    # The records that the report covers.
    member report_type : (AWS::PartnerCentralSelling::BulkReportType | ::String), "ReportType", converter: AWS::PartnerCentralSelling::Converters::BulkReportType, required: true

    # **Required.**
    # The format of the report.
    member report_format : (AWS::PartnerCentralSelling::BulkFileFormat | ::String), "ReportFormat", converter: AWS::PartnerCentralSelling::Converters::BulkFileFormat, required: true

    # A temporary URL for downloading the report. Present only when
    # `ReportStatus` is `AVAILABLE`.
    member url : ::String, "Url"

    # The date and time, in UTC, when the URL expires. Present only when
    # `ReportStatus` is `AVAILABLE`.
    member expires_at : ::Time, "ExpiresAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that Partner Central couldn't generate the report. Present
    # only when `ReportStatus` is `FAILED`.
    member failure_reason : ::String, "FailureReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " report_status="
      @report_status.inspect(io)
      io << ", report_type="
      @report_type.inspect(io)
      io << ", report_format="
      @report_format.inspect(io)
      io << ", url="
      io << "[REDACTED]"
      io << ", expires_at="
      @expires_at.inspect(io)
      io << ", failure_reason="
      @failure_reason.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `GetOpportunity` operation.
  class GetOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity is fetched from. Use
    # `AWS` to retrieve opportunities in the Amazon Web Services catalog,
    # and `Sandbox` to retrieve opportunities in a secure, isolated testing
    # environment.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Read-only, system generated `Opportunity` unique identifier.
    member identifier : ::String, "Identifier", required: true

    define_shape_methods
  end

  # Contains the response that the `GetOpportunity` action returns.
  class GetOpportunityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity information is retrieved
    # from. Use `AWS` to retrieve opportunities in the Amazon Web Services
    # catalog, and `Sandbox` to retrieve opportunities in a secure and
    # isolated testing environment.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Read-only, system generated `Opportunity` unique identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # `DateTime` when the opportunity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # `DateTime` when the `Opportunity` was last created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Provides information about the associations of other entities with the
    # opportunity. These entities include identifiers for `AWSProducts`,
    # `Partner Solutions`, and `AWSMarketplaceOffers`.
    member related_entity_identifiers : AWS::PartnerCentralSelling::RelatedEntityIdentifiers, "RelatedEntityIdentifiers", required: true

    # Identifies the type of support the partner needs from Amazon Web
    # Services.
    #
    # Valid values:
    #
    # - Cosell—Architectural Validation: Confirmation from Amazon Web
    #   Services that the partner's proposed solution architecture is
    #   aligned with Amazon Web Services best practices and poses minimal
    #   architectural risks.
    # - Cosell—Business Presentation: Request Amazon Web Services seller's
    #   participation in a joint customer presentation.
    # - Cosell—Competitive Information: Access to Amazon Web Services
    #   competitive resources and support for the partner's proposed
    #   solution.
    # - Cosell—Pricing Assistance: Connect with an Amazon Web Services
    #   seller for support situations where a partner may be receiving an
    #   upfront discount on a service (for example: EDP deals).
    # - Cosell—Technical Consultation: Connect with an Amazon Web Services
    #   Solutions Architect to address the partner's questions about the
    #   proposed solution.
    # - Cosell—Total Cost of Ownership Evaluation: Assistance with quoting
    #   different cost savings of proposed solutions on Amazon Web Services
    #   versus on-premises or a traditional hosting environment.
    # - Cosell—Deal Support: Request Amazon Web Services seller's support
    #   to progress the opportunity (for example: joint customer call,
    #   strategic positioning).
    # - Cosell—Support for Public Tender/RFx: Opportunity related to the
    #   public sector where the partner needs Amazon Web Services RFx
    #   support.
    member primary_needs_from_aws : ::Array((AWS::PartnerCentralSelling::PrimaryNeedFromAws | ::String)), "PrimaryNeedsFromAws", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::PrimaryNeedFromAws)

    # Indicates whether the `Opportunity` pertains to a national security
    # project. This field must be set to `true` only when the customer's
    # industry is *Government*. Additional privacy and security measures
    # apply during the review and management process for opportunities
    # marked as `NationalSecurity`.
    member national_security : (AWS::PartnerCentralSelling::NationalSecurity | ::String), "NationalSecurity", converter: AWS::PartnerCentralSelling::Converters::NationalSecurity

    # Specifies the opportunity's unique identifier in the partner's CRM
    # system. This value is essential to track and reconcile because it's
    # included in the outbound payload sent back to the partner.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # Specifies details of the customer associated with the `Opportunity`.
    member customer : AWS::PartnerCentralSelling::Customer, "Customer"

    # An object that contains project details summary for the `Opportunity`.
    member project : AWS::PartnerCentralSelling::Project, "Project"

    # Specifies the opportunity type as renewal, new, or expansion.
    #
    # Opportunity types:
    #
    # - New opportunity: Represents a new business opportunity with a
    #   potential customer that's not previously engaged with your solutions
    #   or services.
    # - Renewal opportunity: Represents an opportunity to renew an existing
    #   contract or subscription with a current customer, which helps to
    #   ensure service continuity.
    # - Expansion opportunity: Represents an opportunity to expand the scope
    #   of a customer's contract or subscription, either by adding new
    #   services or increasing the volume of existing services.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # An object that contains marketing details for the `Opportunity`.
    member marketing : AWS::PartnerCentralSelling::Marketing, "Marketing"

    # Specifies details of a customer's procurement terms. Required only for
    # partners in eligible programs.
    member software_revenue : AWS::PartnerCentralSelling::SoftwareRevenue, "SoftwareRevenue"

    # The Amazon Resource Name (ARN) that uniquely identifies the
    # opportunity.
    member arn : ::String, "Arn"

    # An object that contains lifecycle details for the `Opportunity`.
    member life_cycle : AWS::PartnerCentralSelling::LifeCycle, "LifeCycle"

    # Represents the internal team handling the opportunity. Specify the
    # members involved in collaborating on this opportunity within the
    # partner's organization.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::Contact), "OpportunityTeam"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", related_entity_identifiers="
      @related_entity_identifiers.inspect(io)
      io << ", primary_needs_from_aws="
      @primary_needs_from_aws.inspect(io)
      io << ", national_security="
      @national_security.inspect(io)
      io << ", partner_opportunity_identifier="
      @partner_opportunity_identifier.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ", marketing="
      @marketing.inspect(io)
      io << ", software_revenue="
      io << "[REDACTED]"
      io << ", arn="
      @arn.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Represents the request structure for retrieving the status and results
  # of a prospecting task.
  class GetProspectingFromEngagementTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the task. Specify `AWS` for
    # production environments and `Sandbox` for testing and development
    # purposes. The value must match the catalog used when the task was
    # created.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the prospecting task to retrieve. This value
    # is returned in the `TaskId` field of the
    # `StartProspectingFromEngagementTask` response.
    member task_identifier : ::String, "TaskIdentifier", required: true

    define_shape_methods
  end

  # Represents the response structure containing the full details of a
  # prospecting task, including per-engagement processing results. Includes
  # the `Status` field of each `EngagementProspectingResult` entry to
  # determine individual outcomes.
  class GetProspectingFromEngagementTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "TaskArn", required: true

    # **Required.**
    # The descriptive name of the task that you provided when you created
    # it.
    member task_name : ::String, "TaskName", required: true

    # **Required.**
    # The timestamp indicating when the task was initiated. The format
    # follows ISO 8601 date-time notation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # An array of `EngagementProspectingResult` entries for each engagement
    # in the task. Each entry contains the processing status. For
    # successfully completed engagements, includes the prospecting context
    # identifier. For failed engagements, includes an error code and
    # message.
    member engagements : ::Array(AWS::PartnerCentralSelling::EngagementProspectingResult), "Engagements", required: true

    # The timestamp indicating when the task finished processing. This field
    # is absent if the task is still in progress. The format follows ISO
    # 8601 date-time notation.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the request parameters for the `GetResourceSnapshotJob`
  # operation.
  class GetResourceSnapshotJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Retrieves the snapshot job from the production AWS environment.
    # - Sandbox: Retrieves the snapshot job from a sandbox environment used
    #   for testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the resource snapshot job to be retrieved.
    # This identifier is crucial for pinpointing the specific job you want
    # to query.
    member resource_snapshot_job_identifier : ::String, "ResourceSnapshotJobIdentifier", required: true

    define_shape_methods
  end

  # Contains the response that the `GetResourceSnapshotJob` action returns.
  class GetResourceSnapshotJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which the snapshot job was created. This will match the
    # Catalog specified in the request.
    member catalog : ::String, "Catalog", required: true

    # The unique identifier of the snapshot job. This matches the
    # ResourceSnapshotJobIdentifier provided in the request.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) of the snapshot job. This globally
    # unique identifier can be used for resource-specific operations across
    # AWS services.
    member arn : ::String, "Arn"

    # The identifier of the engagement associated with this snapshot job.
    # This links the job to a specific engagement context.
    member engagement_id : ::String, "EngagementId"

    # The type of resource being snapshotted. This would have "Opportunity"
    # as a value as it is dependent on the supported resource type.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # The identifier of the specific resource being snapshotted. The format
    # might vary depending on the ResourceType.
    member resource_id : ::String, "ResourceId"

    # The Amazon Resource Name (ARN) of the resource being snapshotted. This
    # provides a globally unique identifier for the resource across AWS.
    member resource_arn : ::String, "ResourceArn"

    # The name of the template used for creating the snapshot. This is the
    # same as the template name. It defines the structure and content of the
    # snapshot.
    member resource_snapshot_template_name : ::String, "ResourceSnapshotTemplateName"

    # The date and time when the snapshot job was created in ISO 8601 format
    # (UTC). Example: "2023-05-01T20:37:46Z"
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the snapshot job. Valid values:
    #
    # - STOPPED: The job is not currently running.
    # - RUNNING: The job is actively executing.
    member status : (AWS::PartnerCentralSelling::ResourceSnapshotJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::ResourceSnapshotJobStatus

    # The date and time of the last successful execution of the job, in ISO
    # 8601 format (UTC). Example: "2023-05-01T20:37:46Z"
    member last_successful_execution_date : ::Time, "LastSuccessfulExecutionDate", converter: AWS::JSON::DateTimeStringConverter

    # If the job has encountered any failures, this field contains the error
    # message from the most recent failure. This can be useful for
    # troubleshooting issues with the job.
    member last_failure : ::String, "LastFailure"

    define_shape_methods
  end

  # Contains the request parameters for the `GetResourceSnapshot` operation.
  class GetResourceSnapshotRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Retrieves the snapshot from the production AWS environment.
    # - Sandbox: Retrieves the snapshot from a sandbox environment used for
    #   testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the engagement associated with the snapshot.
    # This field links the snapshot to a specific engagement context.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # Specifies the type of resource that was snapshotted. This field
    # determines the structure and content of the snapshot payload. Valid
    # value includes:`Opportunity`: For opportunity-related data.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType, required: true

    # **Required.**
    # The unique identifier of the specific resource that was snapshotted.
    # The format and constraints of this identifier depend on the
    # ResourceType specified. For `Opportunity` type, it will be an
    # `opportunity ID`
    member resource_identifier : ::String, "ResourceIdentifier", required: true

    # **Required.**
    # he name of the template that defines the schema for the snapshot. This
    # template determines which subset of the resource data is included in
    # the snapshot and must correspond to an existing and valid template for
    # the specified `ResourceType`.
    member resource_snapshot_template_identifier : ::String, "ResourceSnapshotTemplateIdentifier", required: true

    # Specifies which revision of the snapshot to retrieve. If omitted
    # returns the latest revision.
    member revision : ::Int32, "Revision"

    define_shape_methods
  end

  # Contains the response that the `GetResourceSnapshot` action returns.
  class GetResourceSnapshotResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog in which the snapshot was created. Matches the Catalog
    # specified in the request.
    member catalog : ::String, "Catalog", required: true

    # The Amazon Resource Name (ARN) that uniquely identifies the resource
    # snapshot.
    member arn : ::String, "Arn"

    # The AWS account ID of the principal (user or role) who created the
    # snapshot. This helps in tracking the origin of the snapshot.
    member created_by : ::String, "CreatedBy"

    # The timestamp when the snapshot was created, in ISO 8601 format (e.g.,
    # "2023-06-01T14:30:00Z"). This allows for precise tracking of when the
    # snapshot was taken.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter

    # The identifier of the engagement associated with this snapshot.
    # Matches the EngagementIdentifier specified in the request.
    member engagement_id : ::String, "EngagementId"

    # The type of the resource that was snapshotted. Matches the
    # ResourceType specified in the request.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # The identifier of the specific resource that was snapshotted. Matches
    # the ResourceIdentifier specified in the request.
    member resource_id : ::String, "ResourceId"

    # The name of the view used for this snapshot. This is the same as the
    # template name.
    member resource_snapshot_template_name : ::String, "ResourceSnapshotTemplateName"

    # The revision number of this snapshot. This is a positive integer that
    # is sequential and unique within the context of a resource view.
    member revision : ::Int32, "Revision"

    # Contains the data of the resource snapshot. The structure of this
    # payload depends on the resource type and the snapshot template.
    member payload : AWS::PartnerCentralSelling::ResourceSnapshotPayload::Type, "Payload", converter: AWS::PartnerCentralSelling::ResourceSnapshotPayload

    # Target member accounts associated with the resource snapshot.
    member target_member_accounts : ::Array(::String), "TargetMemberAccounts"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", created_at="
      @created_at.inspect(io)
      io << ", engagement_id="
      @engagement_id.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", resource_snapshot_template_name="
      @resource_snapshot_template_name.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ", target_member_accounts="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the request parameters for the `GetSellingSystemSettings`
  # operation.
  class GetSellingSystemSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the settings are defined. Acceptable
    # values include `AWS` for production and `Sandbox` for testing
    # environments.
    member catalog : ::String, "Catalog", required: true

    define_shape_methods
  end

  # Contains the response that the `GetSellingSystemSettings` action
  # returns.
  class GetSellingSystemSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the settings are defined. Acceptable
    # values include `AWS` for production and `Sandbox` for testing
    # environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the ARN of the IAM Role used for resource snapshot job
    # executions.
    member resource_snapshot_job_role_arn : ::String, "ResourceSnapshotJobRoleArn"

    define_shape_methods
  end

  # The industry that a company belongs to.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::Industry, Industry,
    {AerospaceSatellite, "Aerospace", ""},
    {Agriculture, "Agriculture", ""},
    {Automotive, "Automotive", ""},
    {ComputersElectronics, "Computers and Electronics", ""},
    {ConsumerGoods, "Consumer Goods", ""},
    {Education, "Education", ""},
    {EnergyOilGas, "Energy - Oil and Gas", ""},
    {EnergyPowerUtilities, "Energy - Power and Utilities", ""},
    {FinancialServices, "Financial Services", ""},
    {Gaming, "Gaming", ""},
    {Government, "Government", ""},
    {Healthcare, "Healthcare", ""},
    {Hospitality, "Hospitality", ""},
    {LifeSciences, "Life Sciences", ""},
    {Manufacturing, "Manufacturing", ""},
    {MarketingAdvertising, "Marketing and Advertising", ""},
    {MediaEntertainment, "Media and Entertainment", ""},
    {Mining, "Mining", ""},
    {NonProfitOrganization, "Non-Profit Organization", ""},
    {ProfessionalServices, "Professional Services", ""},
    {RealestateConstruction, "Real Estate and Construction", ""},
    {Retail, "Retail", ""},
    {SoftwareInternet, "Software and Internet", ""},
    {Telecommunications, "Telecommunications", ""},
    {TransportationLogistics, "Transportation and Logistics", ""},
    {Travel, "Travel", ""},
    {WholesaleDistribution, "Wholesale and Distribution", ""},
    {Other, "Other", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes the internal error.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This error occurs when the specified resource can’t be found or
  # doesn't exist. Resource ID and type might be incorrect.
  #
  # Suggested action: This is usually a transient error. Retry after the
  # provided retry delay or a short interval. If the problem persists,
  # contact AWS support.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "Message"
  end

  # The Invitation structure represents an invitation exchanged between
  # partners and AWS. It includes a message, receiver information, and a
  # payload providing context for the invitation.
  class Invitation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message accompanying the invitation.
    member message : ::String, "Message", required: true

    # **Required.**
    # Specifies the partner that receives the invitation.
    member receiver : AWS::PartnerCentralSelling::Receiver::Type, "Receiver", converter: AWS::PartnerCentralSelling::Receiver, required: true

    # **Required.**
    # Contains the details that the invitation carries, such as the
    # opportunity or the account planning details that the partner receives.
    member payload : AWS::PartnerCentralSelling::Payload::Type, "Payload", converter: AWS::PartnerCentralSelling::Payload, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " message="
      io << "[REDACTED]"
      io << ", receiver="
      io << "[REDACTED]"
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A subset of prospecting result data visible to invitation receivers. It
  # includes customer account details and AI-generated insights.
  class InvitationProspectingResultAws
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The prospected customer account details, including geographic
    # classification, industry segmentation, company size, and program
    # eligibility.
    member customer : AWS::PartnerCentralSelling::ProspectingResultCustomer, "Customer"

    # The AI-generated insights from the prospecting analysis, including
    # marketplace engagement scoring, solution fit assessments, and solution
    # categorization.
    member insights : AWS::PartnerCentralSelling::ProspectingInsights, "Insights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", insights="
      @insights.inspect(io)
      io << ">"
    end
  end

  # The status of an engagement invitation. `PENDING` means the receiver
  # hasn't responded yet. `ACCEPTED` and `REJECTED` mean the receiver
  # accepted or rejected the invitation. `EXPIRED` means the invitation
  # expired before the receiver responded.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::InvitationStatus, InvitationStatus,
    {Accepted, "ACCEPTED", ""},
    {Pending, "PENDING", ""},
    {Rejected, "REJECTED", ""},
    {Expired, "EXPIRED", ""},
  )

  # The reason that the AWS involvement type of an opportunity changed.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::InvolvementTypeChangeReason, InvolvementTypeChangeReason,
    {ExpansionOpportunity, "Expansion Opportunity", ""},
    {ChangeInDealInformation, "Change in Deal Information", ""},
    {CustomerRequested, "Customer Requested", ""},
    {TechnicalComplexity, "Technical Complexity", ""},
    {RiskMitigation, "Risk Mitigation", ""},
  )

  # An issue found with a customer account. It includes the severity, a
  # machine-readable code, and a description.
  class Issue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The severity of the issue.
    member severity : ::String, "Severity"

    # A code that identifies the type of issue.
    member code : ::String, "Code"

    # A description of the issue.
    member message : ::String, "Message"

    define_shape_methods
  end

  # Defines a filter to retrieve opportunities based on the last modified
  # date. This filter is useful for tracking changes or updates to
  # opportunities over time.
  class LastModifiedDate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the date after which the opportunities were modified. Use
    # this filter to retrieve only those opportunities that were modified
    # after a given timestamp.
    member after_last_modified_date : ::Time, "AfterLastModifiedDate", converter: AWS::JSON::DateTimeStringConverter

    # Specifies the date before which the opportunities were modified. Use
    # this filter to retrieve only those opportunities that were modified
    # before a given timestamp.
    member before_last_modified_date : ::Time, "BeforeLastModifiedDate", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # The address information for a lead customer, including city, state or
  # region, postal code, and country code.
  class LeadAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The city of the lead customer's address.
    member city : ::String, "City"

    # The postal code of the lead customer's address.
    member postal_code : ::String, "PostalCode"

    # The state or region of the lead customer's address.
    member state_or_region : ::String, "StateOrRegion"

    # The country code of the lead customer's address.
    member country_code : ::String, "CountryCode"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " city="
      @city.inspect(io)
      io << ", postal_code="
      @postal_code.inspect(io)
      io << ", state_or_region="
      @state_or_region.inspect(io)
      io << ", country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains a lead contact's details associated with the
  # engagement. This provides contact information for individuals involved
  # in lead-related activities.
  class LeadContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The lead contact's business title or job role associated with the
    # engagement.
    member business_title : ::String, "BusinessTitle", required: true

    # **Required.**
    # The lead contact's email address associated with the engagement.
    member email : ::String, "Email", required: true

    # **Required.**
    # The lead contact's first name associated with the engagement.
    member first_name : ::String, "FirstName", required: true

    # **Required.**
    # The lead contact's last name associated with the engagement.
    member last_name : ::String, "LastName", required: true

    # The lead contact's phone number associated with the engagement.
    member phone : ::String, "Phone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " business_title="
      io << "[REDACTED]"
      io << ", email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides comprehensive details about a lead associated with an
  # engagement. This structure contains information about lead qualification
  # status, customer details, and interaction history to facilitate lead
  # management and tracking within the engagement.
  class LeadContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains detailed information about the customer associated with the
    # lead, including company information, contact details, and other
    # relevant customer data.
    member customer : AWS::PartnerCentralSelling::LeadCustomer, "Customer", required: true

    # **Required.**
    # An array of interactions that have occurred with the lead, providing a
    # history of communications, meetings, and other engagement activities
    # related to the lead.
    member interactions : ::Array(AWS::PartnerCentralSelling::LeadInteraction), "Interactions", required: true

    # Insights that AI generates and associates with the lead. These
    # insights provide automated analysis such as lead readiness scoring to
    # help partners assess the lead quality.
    member insights : AWS::PartnerCentralSelling::LeadInsights, "Insights"

    # Indicates the current qualification status of the lead, such as
    # whether it has been qualified, disqualified, or is still under
    # evaluation. This helps track the lead's progression through the
    # qualification process.
    member qualification_status : ::String, "QualificationStatus", default: "Unqualified"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", interactions="
      io << "[REDACTED]"
      io << ", insights="
      @insights.inspect(io)
      io << ", qualification_status="
      @qualification_status.inspect(io)
      io << ">"
    end
  end

  # Contains detailed information about the customer associated with the
  # lead, including company details, industry classification, and AWS
  # maturity level. This information helps qualify and categorize the lead
  # for appropriate engagement strategies.
  class LeadCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the lead customer's company. This field is essential for
    # identifying and tracking the customer organization associated with the
    # lead.
    member company_name : ::String, "CompanyName", required: true

    # Specifies the industry sector to which the lead customer's company
    # belongs. This categorization helps in understanding the customer's
    # business context and tailoring appropriate solutions.
    member industry : ::String, "Industry"

    # The website URL of the lead customer's company. This provides
    # additional context about the customer organization and helps verify
    # company legitimacy and size.
    member website_url : ::String, "WebsiteUrl"

    # The address information for the lead customer.
    member address : AWS::PartnerCentralSelling::LeadAddress, "Address"

    # Indicates the customer's level of experience and adoption with AWS
    # services. This assessment helps determine the appropriate engagement
    # approach and solution complexity.
    member aws_maturity : ::String, "AwsMaturity"

    # Specifies the market segment classification of the lead customer, such
    # as enterprise, mid-market, or small business. This segmentation helps
    # in targeting appropriate solutions and engagement strategies.
    member market_segment : ::String, "MarketSegment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ", aws_maturity="
      @aws_maturity.inspect(io)
      io << ", market_segment="
      @market_segment.inspect(io)
      io << ">"
    end
  end

  # Contains insights that AI generates for a lead. These insights provide
  # automated analysis to help partners evaluate the lead quality and
  # prioritize engagement efforts.
  class LeadInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A score that indicates the lead's readiness for engagement. Valid
    # values are `Low`, `Medium`, and `High`. Use this score to prioritize
    # leads based on their likelihood of conversion.
    member lead_readiness_score : ::String, "LeadReadinessScore"

    # The outreach channel most commonly recommended for leads that share
    # this lead's country, geography, region, and company segment. It
    # includes the days and the Coordinated Universal Time (UTC) hours when
    # that channel is best used. This is guidance for the group of similar
    # leads. It doesn't describe this lead's own contact history. Present
    # only when a recommendation is available for the lead.
    member channel_recommendation : AWS::PartnerCentralSelling::ChannelRecommendation, "ChannelRecommendation"

    define_shape_methods
  end

  # Represents a specific interaction or touchpoint with a lead customer.
  # This structure captures details about communications, meetings, or other
  # engagement activities that help track the lead's progression and
  # engagement history.
  class LeadInteraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains contact information for the customer representative involved
    # in the lead interaction, including their name, title, and contact
    # details.
    member contact : AWS::PartnerCentralSelling::LeadContact, "Contact", required: true

    # Specifies the type of source that generated the lead interaction, such
    # as "Event", "Website", "Referral", or "Campaign". This categorization
    # helps track lead generation effectiveness across different channels.
    member source_type : ::String, "SourceType", default: ""

    # The unique identifier of the specific source that generated the lead
    # interaction. This ID provides traceability back to the original lead
    # generation activity.
    member source_id : ::String, "SourceId", default: ""

    # The descriptive name of the source that generated the lead
    # interaction, providing a human-readable identifier for the lead
    # generation channel or activity.
    member source_name : ::String, "SourceName", default: ""

    # Describes the specific use case or business scenario discussed during
    # the lead interaction. This helps categorize the customer's interests
    # and potential solutions.
    member usecase : ::String, "Usecase"

    # The date and time when the lead interaction occurred, in ISO 8601
    # format (UTC). This timestamp helps track the chronology of lead
    # engagement activities.
    member interaction_date : ::Time, "InteractionDate", converter: AWS::JSON::DateTimeStringConverter

    # Describes the action taken by the customer during or as a result of
    # the interaction, such as requesting information, scheduling a meeting,
    # or expressing interest in a solution.
    member customer_action : ::String, "CustomerAction", default: ""

    # Describes the business problem or challenge that the customer
    # discussed during the interaction. This information helps qualify the
    # lead and identify appropriate solutions.
    member business_problem : ::String, "BusinessProblem"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact="
      io << "[REDACTED]"
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_id="
      @source_id.inspect(io)
      io << ", source_name="
      @source_name.inspect(io)
      io << ", usecase="
      @usecase.inspect(io)
      io << ", interaction_date="
      @interaction_date.inspect(io)
      io << ", customer_action="
      @customer_action.inspect(io)
      io << ", business_problem="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains customer information included in a lead invitation payload.
  # This structure provides essential details about the customer to help
  # partners evaluate the lead opportunity and determine their interest in
  # engagement.
  class LeadInvitationCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The name of the customer company associated with the lead invitation.
    # This field identifies the target organization for the lead engagement
    # opportunity.
    member company_name : ::String, "CompanyName", required: true

    # Specifies the industry sector of the customer company associated with
    # the lead invitation. This categorization helps partners understand the
    # customer's business context and assess solution fit.
    member industry : ::String, "Industry"

    # The website URL of the customer company. This provides additional
    # context about the customer organization and helps partners verify
    # company details and assess business size and legitimacy.
    member website_url : ::String, "WebsiteUrl"

    # The country code indicating the geographic location of the customer
    # company. This information helps partners understand regional
    # requirements and assess their ability to serve the customer
    # effectively.
    member country_code : ::String, "CountryCode", default: ""

    # Indicates the customer's level of experience and adoption with AWS
    # services. This assessment helps partners understand the customer's
    # cloud maturity and tailor their engagement approach accordingly.
    member aws_maturity : ::String, "AwsMaturity"

    # Specifies the market segment classification of the customer, such as
    # enterprise, mid-market, or small business. This segmentation helps
    # partners determine the appropriate solution complexity and engagement
    # strategy.
    member market_segment : ::String, "MarketSegment"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", website_url="
      io << "[REDACTED]"
      io << ", country_code="
      io << "[REDACTED]"
      io << ", aws_maturity="
      @aws_maturity.inspect(io)
      io << ", market_segment="
      @market_segment.inspect(io)
      io << ">"
    end
  end

  # Represents interaction details included in a lead invitation payload.
  # This structure provides context about how the lead was generated and the
  # customer's engagement history to help partners assess the opportunity
  # quality.
  class LeadInvitationInteraction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The business title or job role of the customer contact involved in the
    # lead interaction. This helps partners identify the decision-making
    # level and engagement approach for the lead.
    member contact_business_title : ::String, "ContactBusinessTitle", required: true

    # Specifies the type of source that generated the lead interaction, such
    # as "Event", "Website", or "Campaign". This helps partners understand
    # the lead generation channel and assess lead quality based on the
    # source type.
    member source_type : ::String, "SourceType", default: ""

    # The unique identifier of the specific source that generated the lead
    # interaction. This provides traceability to the original lead
    # generation activity for reference and follow-up purposes.
    member source_id : ::String, "SourceId", default: ""

    # The descriptive name of the source that generated the lead
    # interaction. This human-readable identifier helps partners understand
    # the specific lead generation channel or campaign that created the
    # opportunity.
    member source_name : ::String, "SourceName", default: ""

    # Describes the specific use case or business scenario associated with
    # the lead interaction. This information helps partners understand the
    # customer's interests and potential solution requirements.
    member usecase : ::String, "Usecase"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " contact_business_title="
      io << "[REDACTED]"
      io << ", source_type="
      @source_type.inspect(io)
      io << ", source_id="
      @source_id.inspect(io)
      io << ", source_name="
      @source_name.inspect(io)
      io << ", usecase="
      @usecase.inspect(io)
      io << ">"
    end
  end

  # Represents the data payload of an engagement invitation for a lead
  # opportunity. This contains detailed information about the customer and
  # interaction history that partners use to evaluate whether to accept the
  # lead engagement invitation.
  class LeadInvitationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Contains information about the customer associated with the lead
    # invitation. This data helps partners understand the customer's
    # profile, industry, and business context to assess the lead
    # opportunity.
    member customer : AWS::PartnerCentralSelling::LeadInvitationCustomer, "Customer", required: true

    # **Required.**
    # Describes the interaction details associated with the lead, including
    # the source of the lead generation and customer engagement information.
    # This context helps partners evaluate the lead quality and engagement
    # approach.
    member interaction : AWS::PartnerCentralSelling::LeadInvitationInteraction, "Interaction", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", interaction="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains the `Opportunity` lifecycle's details.
  class LifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the current stage of the `Opportunity`'s lifecycle as it
    # maps to Amazon Web Services stages from the current stage in the
    # partner CRM. This field provides a translated value of the stage, and
    # offers insight into the `Opportunity`'s progression in the sales
    # cycle, according to Amazon Web Services definitions.
    #
    # **Note:**
    #
    # A lead and a prospect must be further matured to a `Qualified`
    # opportunity before submission. Opportunities that were closed/lost
    # before submission aren't suitable for submission.
    #
    # The descriptions of each sales stage are:
    #
    # - Prospect: Amazon Web Services identifies the opportunity. It can be
    #   active (Comes directly from the end customer through a lead) or
    #   latent (Your account team believes it exists based on research,
    #   account plans, sales plays).
    # - Qualified: Your account team engaged with the customer to discuss
    #   viability and requirements. The customer agreed that the opportunity
    #   is real, of interest, and may solve business/technical needs.
    # - Technical Validation: All parties understand the implementation
    #   plan.
    # - Business Validation: Pricing was proposed, and all parties agree to
    #   the steps to close.
    # - Committed: The customer signed the contract, but Amazon Web Services
    #   hasn't started billing.
    # - Launched: The workload is complete, and Amazon Web Services has
    #   started billing.
    # - Closed Lost: The opportunity is lost, and there are no steps to move
    #   forward.
    member stage : (AWS::PartnerCentralSelling::Stage | ::String), "Stage", converter: AWS::PartnerCentralSelling::Converters::Stage

    # Specifies the reason code when an opportunity is marked as *Closed
    # Lost*. When you select an appropriate reason code, you communicate the
    # context for closing the `Opportunity`, and aid in accurate reports and
    # analysis of opportunity outcomes. The possible values are:
    #
    # - Customer Deficiency: The customer lacked necessary resources or
    #   capabilities.
    # - Delay/Cancellation of Project: The project was delayed or canceled.
    # - Legal/Tax/Regulatory: Legal, tax, or regulatory issues prevented
    #   progress.
    # - Lost to Competitor—Google: The opportunity was lost to Google.
    # - Lost to Competitor—Microsoft: The opportunity was lost to
    #   Microsoft.
    # - Lost to Competitor—SoftLayer: The opportunity was lost to
    #   SoftLayer.
    # - Lost to Competitor—VMWare: The opportunity was lost to VMWare.
    # - Lost to Competitor—Other: The opportunity was lost to a competitor
    #   not listed above.
    # - No Opportunity: There was no opportunity to pursue.
    # - On Premises Deployment: The customer chose an on-premises solution.
    # - Partner Gap: The partner lacked necessary resources or capabilities.
    # - Price: The price was not competitive or acceptable to the customer.
    # - Security/Compliance: Security or compliance issues prevented
    #   progress.
    # - Technical Limitations: Technical limitations prevented progress.
    # - Customer Experience: Issues related to the customer's experience
    #   impacted the decision.
    # - Other: Any reason not covered by the other values.
    # - People/Relationship/Governance: Issues related to people,
    #   relationships, or governance.
    # - Product/Technology: Issues related to the product or technology.
    # - Financial/Commercial: Financial or commercial issues impacted the
    #   decision.
    member closed_lost_reason : (AWS::PartnerCentralSelling::ClosedLostReason | ::String), "ClosedLostReason", converter: AWS::PartnerCentralSelling::Converters::ClosedLostReason

    # Specifies the upcoming actions or tasks for the `Opportunity`. Use
    # this field to communicate with Amazon Web Services about the next
    # actions required for the `Opportunity`.
    member next_steps : ::String, "NextSteps"

    # Specifies the date when Amazon Web Services expects to start
    # significant billing, when the project finishes, and when it moves into
    # production. This field informs the Amazon Web Services seller about
    # when the opportunity launches and starts to incur Amazon Web Services
    # usage.
    #
    # Ensure the `Target Close Date` isn't in the past.
    member target_close_date : ::String, "TargetCloseDate"

    # Indicates the review status of an opportunity referred by a partner.
    # This field is read-only and only applicable for partner referrals. The
    # possible values are:
    #
    # - Pending Submission: Not submitted for validation (editable).
    # - Submitted: Submitted for validation, and Amazon Web Services hasn't
    #   reviewed it (read-only).
    # - In Review: Amazon Web Services is validating (read-only).
    # - Action Required: Issues that Amazon Web Services highlights need to
    #   be addressed. Partners should use the `UpdateOpportunity` API action
    #   to update the opportunity and helps to ensure that all required
    #   changes are made. Only the following fields are editable when the
    #   `Lifecycle.ReviewStatus` is `Action Required`:
    #   Customer.Account.Address.City
    # - Customer.Account.Address.CountryCode
    # - Customer.Account.Address.PostalCode
    # - Customer.Account.Address.StateOrRegion
    # - Customer.Account.Address.StreetAddress
    # - Customer.Account.WebsiteUrl
    # - LifeCycle.TargetCloseDate
    # - Project.ExpectedMonthlyAWSRevenue.Amount
    # - Project.ExpectedMonthlyAWSRevenue.CurrencyCode
    # - Project.CustomerBusinessProblem
    # - PartnerOpportunityIdentifier
    #
    # After updates, the opportunity re-enters the validation phase. This
    # process repeats until all issues are resolved, and the opportunity's
    # `Lifecycle.ReviewStatus` is set to `Approved` or `Rejected`.
    #
    # Approved: Validated and converted into the Amazon Web Services
    # seller's pipeline (editable).
    #
    # Rejected: Disqualified (read-only).
    member review_status : (AWS::PartnerCentralSelling::ReviewStatus | ::String), "ReviewStatus", converter: AWS::PartnerCentralSelling::Converters::ReviewStatus

    # Contains detailed feedback from Amazon Web Services when requesting
    # additional information from partners. Provides specific guidance on
    # what partners need to provide or clarify for opportunity validation,
    # complementing the `ReviewStatusReason` field.
    member review_comments : ::String, "ReviewComments"

    # Code indicating the validation decision during the Amazon Web Services
    # opportunity review. Applies when status is `Rejected` or `Action
    # Required`. Used to document validation results for AWS Partner
    # Referrals and indicate when additional information is needed from
    # partners as part of the APN Customer Engagement (ACE) program.
    member review_status_reason : ::String, "ReviewStatusReason"

    # Captures a chronological record of the next steps or actions planned
    # or taken for the current opportunity, along with the timestamp.
    member next_steps_history : ::Array(AWS::PartnerCentralSelling::NextStepsHistory), "NextStepsHistory"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stage="
      @stage.inspect(io)
      io << ", closed_lost_reason="
      @closed_lost_reason.inspect(io)
      io << ", next_steps="
      io << "[REDACTED]"
      io << ", target_close_date="
      @target_close_date.inspect(io)
      io << ", review_status="
      @review_status.inspect(io)
      io << ", review_comments="
      @review_comments.inspect(io)
      io << ", review_status_reason="
      @review_status_reason.inspect(io)
      io << ", next_steps_history="
      @next_steps_history.inspect(io)
      io << ">"
    end
  end

  # Provides the lifecycle view of an opportunity resource shared through a
  # snapshot.
  class LifeCycleForView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The projected launch date of the opportunity shared through a
    # snapshot.
    member target_close_date : ::String, "TargetCloseDate"

    # Defines the approval status of the opportunity shared through a
    # snapshot.
    member review_status : (AWS::PartnerCentralSelling::ReviewStatus | ::String), "ReviewStatus", converter: AWS::PartnerCentralSelling::Converters::ReviewStatus

    # Defines the current stage of the opportunity shared through a
    # snapshot.
    member stage : (AWS::PartnerCentralSelling::Stage | ::String), "Stage", converter: AWS::PartnerCentralSelling::Converters::Stage

    # Describes the next steps for the opportunity shared through a
    # snapshot.
    member next_steps : ::String, "NextSteps"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " target_close_date="
      @target_close_date.inspect(io)
      io << ", review_status="
      @review_status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", next_steps="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains a `LifeCycle` object's subset of fields.
  class LifeCycleSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the current stage of the `Opportunity`'s lifecycle as it
    # maps to Amazon Web Services stages from the current stage in the
    # partner CRM. This field provides a translated value of the stage, and
    # offers insight into the `Opportunity`'s progression in the sales
    # cycle, according to Amazon Web Services definitions.
    #
    # **Note:**
    #
    # A lead and a prospect must be further matured to a `Qualified`
    # opportunity before submission. Opportunities that were closed/lost
    # before submission aren't suitable for submission.
    #
    # The descriptions of each sales stage are:
    #
    # - Prospect: Amazon Web Services identifies the opportunity. It can be
    #   active (Comes directly from the end customer through a lead) or
    #   latent (Your account team believes it exists based on research,
    #   account plans, sales plays).
    # - Qualified: Your account team engaged with the customer to discuss
    #   viability and understand requirements. The customer agreed that the
    #   opportunity is real, of interest, and may solve business/technical
    #   needs.
    # - Technical Validation: All parties understand the implementation
    #   plan.
    # - Business Validation: Pricing was proposed, and all parties agree to
    #   the steps to close.
    # - Committed: The customer signed the contract, but Amazon Web Services
    #   hasn't started billing.
    # - Launched: The workload is complete, and Amazon Web Services has
    #   started billing.
    # - Closed Lost: The opportunity is lost, and there are no steps to move
    #   forward.
    member stage : (AWS::PartnerCentralSelling::Stage | ::String), "Stage", converter: AWS::PartnerCentralSelling::Converters::Stage

    # Specifies the reason code when an opportunity is marked as *Closed
    # Lost*. When you select an appropriate reason code, you communicate the
    # context for closing the `Opportunity`, and aid in accurate reports and
    # analysis of opportunity outcomes.
    member closed_lost_reason : (AWS::PartnerCentralSelling::ClosedLostReason | ::String), "ClosedLostReason", converter: AWS::PartnerCentralSelling::Converters::ClosedLostReason

    # Specifies the upcoming actions or tasks for the `Opportunity`. This
    # field is utilized to communicate to Amazon Web Services the next
    # actions required for the `Opportunity`.
    member next_steps : ::String, "NextSteps"

    # Specifies the date when Amazon Web Services expects to start
    # significant billing, when the project finishes, and when it moves into
    # production. This field informs the Amazon Web Services seller about
    # when the opportunity launches and starts to incur Amazon Web Services
    # usage.
    #
    # Ensure the `Target Close Date` isn't in the past.
    member target_close_date : ::String, "TargetCloseDate"

    # Indicates the review status of a partner referred opportunity. This
    # field is read-only and only applicable for partner referrals. Valid
    # values:
    #
    # - Pending Submission: Not submitted for validation (editable).
    # - Submitted: Submitted for validation and not yet Amazon Web Services
    #   reviewed (read-only).
    # - In Review: Undergoing Amazon Web Services validation (read-only).
    # - Action Required: Address any issues Amazon Web Services highlights.
    #   Use the `UpdateOpportunity` API action to update the opportunity,
    #   and ensure you make all required changes. Only these fields are
    #   editable when the `Lifecycle.ReviewStatus` is `Action Required`:
    #   Customer.Account.Address.City
    # - Customer.Account.Address.CountryCode
    # - Customer.Account.Address.PostalCode
    # - Customer.Account.Address.StateOrRegion
    # - Customer.Account.Address.StreetAddress
    # - Customer.Account.WebsiteUrl
    # - LifeCycle.TargetCloseDate
    # - Project.ExpectedCustomerSpend.Amount
    # - Project.ExpectedCustomerSpend.CurrencyCode
    # - Project.CustomerBusinessProblem
    # - PartnerOpportunityIdentifier
    #
    # After updates, the opportunity re-enters the validation phase. This
    # process repeats until all issues are resolved, and the opportunity's
    # `Lifecycle.ReviewStatus` is set to `Approved` or `Rejected`.
    #
    # Approved: Validated and converted into the Amazon Web Services
    # seller's pipeline (editable).
    #
    # Rejected: Disqualified (read-only).
    member review_status : (AWS::PartnerCentralSelling::ReviewStatus | ::String), "ReviewStatus", converter: AWS::PartnerCentralSelling::Converters::ReviewStatus

    # Indicates why an opportunity was sent back for further details.
    # Partners must take corrective action based on the `ReviewComments`.
    member review_comments : ::String, "ReviewComments"

    # Indicates the reason a specific decision was taken during the
    # opportunity review process. This field combines the reasons for both
    # disqualified and action required statuses, and provides clarity for
    # why an opportunity was disqualified or required further action.
    member review_status_reason : ::String, "ReviewStatusReason"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " stage="
      @stage.inspect(io)
      io << ", closed_lost_reason="
      @closed_lost_reason.inspect(io)
      io << ", next_steps="
      io << "[REDACTED]"
      io << ", target_close_date="
      @target_close_date.inspect(io)
      io << ", review_status="
      @review_status.inspect(io)
      io << ", review_comments="
      @review_comments.inspect(io)
      io << ", review_status_reason="
      @review_status_reason.inspect(io)
      io << ">"
    end
  end

  # Information about list customer account bulk job results request.
  class ListCustomerAccountBulkJobResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the bulk job.
    member identifier : ::String, "Identifier", required: true

    # Filters the results to records with the specified outcome. If you omit
    # this field, records with all outcomes are returned.
    member status : (AWS::PartnerCentralSelling::BulkRecordStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkRecordStatus

    # Specifies the maximum number of results to return in a single call.
    # Use this value together with `NextToken` to control pagination.
    member max_results : ::Int32, "MaxResults"

    # Specifies the token for the next page of results. Use the `NextToken`
    # value from a previous response to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about list customer account bulk job results response.
  class ListCustomerAccountBulkJobResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome of each record in the bulk job.
    member results : ::Array(AWS::PartnerCentralSelling::BulkJobResult), "Results", required: true

    # The token to retrieve the next page of results. This value is absent
    # when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about list customer account bulk jobs request.
  class ListCustomerAccountBulkJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies criteria to filter the bulk jobs, such as the job identifier
    # or status.
    member filter : AWS::PartnerCentralSelling::CustomerAccountBulkJobFilter, "Filter"

    # Specifies the maximum number of results to return in a single call.
    # Use this value together with `NextToken` to control pagination.
    member max_results : ::Int32, "MaxResults"

    # Specifies the token for the next page of results. Use the `NextToken`
    # value from a previous response to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about list customer account bulk jobs response.
  class ListCustomerAccountBulkJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bulk jobs that match the request.
    member items : ::Array(AWS::PartnerCentralSelling::CustomerAccountBulkJobSummary), "items", required: true

    # The token to retrieve the next page of results. This value is absent
    # when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies a subset of fields associated with tasks related to accepting
  # an engagement invitation.
  class ListEngagementByAcceptingInvitationTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Unique identifier of the task.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) that uniquely identifies the task.
    member task_arn : ::String, "TaskArn"

    # Task start timestamp.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # Status of the task.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # Detailed message describing the failure and possible recovery steps.
    member message : ::String, "Message"

    # A code pointing to the specific reason for the failure.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # Unique identifier of opportunity that was created.
    member opportunity_id : ::String, "OpportunityId"

    # Unique identifier of the resource snapshot job that was created.
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # The unique identifier of the engagement invitation that was accepted.
    member engagement_invitation_id : ::String, "EngagementInvitationId"

    define_shape_methods
  end

  # Contains the request parameters for the
  # `ListEngagementByAcceptingInvitationTasks` operation.
  class ListEngagementByAcceptingInvitationTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Use this parameter to control the number of items returned in each
    # request, which can be useful for performance tuning and managing large
    # result sets.
    member max_results : ::Int32, "MaxResults"

    # Use this parameter for pagination when the result set spans multiple
    # pages. This value is obtained from the NextToken field in the response
    # of a previous call to this API.
    member next_token : ::String, "NextToken"

    # Specifies the sorting criteria for the returned results. This allows
    # you to order the tasks based on specific attributes.
    member sort : AWS::PartnerCentralSelling::ListTasksSortBase, "Sort"

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Retrieves the request from the production AWS environment.
    # - Sandbox: Retrieves the request from a sandbox environment used for
    #   testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # Filters the tasks based on their current status. This allows you to
    # focus on tasks in specific states.
    member task_status : ::Array((AWS::PartnerCentralSelling::TaskStatus | ::String)), "TaskStatus", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::TaskStatus)

    # Filters tasks by the identifiers of the opportunities they created or
    # are associated with.
    member opportunity_identifier : ::Array(::String), "OpportunityIdentifier"

    # Filters tasks by the identifiers of the engagement invitations they
    # are processing.
    member engagement_invitation_identifier : ::Array(::String), "EngagementInvitationIdentifier"

    # Filters tasks by their unique identifiers. Use this when you want to
    # retrieve information about specific tasks.
    member task_identifier : ::Array(::String), "TaskIdentifier"

    define_shape_methods
  end

  # Contains the response that the
  # `ListEngagementByAcceptingInvitationTasks` action returns.
  class ListEngagementByAcceptingInvitationTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `EngagementByAcceptingInvitationTaskSummary` objects, each
    # representing a task that matches the specified filters. The array may
    # be empty if no tasks match the criteria.
    member task_summaries : ::Array(AWS::PartnerCentralSelling::ListEngagementByAcceptingInvitationTaskSummary), "TaskSummaries"

    # A token used for pagination to retrieve the next page of results.If
    # there are more results available, this field will contain a token that
    # can be used in a subsequent API call to retrieve the next page. If
    # there are no more results, this field will be null or an empty string.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Provides a summary of a task related to creating an engagement from an
  # opportunity. This structure contains key information about the task's
  # status, associated identifiers, and any failure details.
  class ListEngagementFromOpportunityTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A unique identifier for a specific task.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) uniquely identifying this task within
    # AWS. This ARN can be used for referencing the task in other AWS
    # services or APIs.
    member task_arn : ::String, "TaskArn"

    # The timestamp indicating when the task was initiated, in RFC 3339 5.6
    # date-time format.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the task.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # A detailed message providing additional information about the task,
    # especially useful in case of failures. This field may contain error
    # details or other relevant information about the task's execution
    member message : ::String, "Message"

    # A code indicating the specific reason for a task failure. This field
    # is populated when the task status is FAILED and provides a categorized
    # reason for the failure.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # The unique identifier of the original Opportunity from which the
    # Engagement is being created. This field helps track the source of the
    # Engagement creation task.
    member opportunity_id : ::String, "OpportunityId"

    # The identifier of the resource snapshot job associated with this task,
    # if a snapshot was created as part of the Engagement creation process.
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # The unique identifier of the engagement created as a result of the
    # task. This field is populated when the task is completed successfully.
    member engagement_id : ::String, "EngagementId"

    # The unique identifier of the Engagement Invitation.
    member engagement_invitation_id : ::String, "EngagementInvitationId"

    define_shape_methods
  end

  # Contains the request parameters for the
  # `ListEngagementFromOpportunityTasks` operation.
  class ListEngagementFromOpportunityTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the maximum number of results to return in a single page of
    # the response.Use this parameter to control the number of items
    # returned in each request, which can be useful for performance tuning
    # and managing large result sets.
    member max_results : ::Int32, "MaxResults"

    # The token for requesting the next page of results. This value is
    # obtained from the NextToken field in the response of a previous call
    # to this API. Use this parameter for pagination when the result set
    # spans multiple pages.
    member next_token : ::String, "NextToken"

    # Specifies the sorting criteria for the returned results. This allows
    # you to order the tasks based on specific attributes.
    member sort : AWS::PartnerCentralSelling::ListTasksSortBase, "Sort"

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Retrieves the request from the production AWS environment.
    # - Sandbox: Retrieves the request from a sandbox environment used for
    #   testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # Filters the tasks based on their current status. This allows you to
    # focus on tasks in specific states.
    member task_status : ::Array((AWS::PartnerCentralSelling::TaskStatus | ::String)), "TaskStatus", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::TaskStatus)

    # Filters tasks by their unique identifiers. Use this when you want to
    # retrieve information about specific tasks.
    member task_identifier : ::Array(::String), "TaskIdentifier"

    # The identifier of the original opportunity associated with this task.
    member opportunity_identifier : ::Array(::String), "OpportunityIdentifier"

    # Filters tasks by the identifiers of the engagements they created or
    # are associated with.
    member engagement_identifier : ::Array(::String), "EngagementIdentifier"

    define_shape_methods
  end

  # Contains the response that the `ListEngagementFromOpportunityTasks`
  # action returns.
  class ListEngagementFromOpportunityTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # TaskSummaries An array of TaskSummary objects containing details about
    # each task.
    member task_summaries : ::Array(AWS::PartnerCentralSelling::ListEngagementFromOpportunityTaskSummary), "TaskSummaries"

    # A token used for pagination to retrieve the next page of results. If
    # there are more results available, this field will contain a token that
    # can be used in a subsequent API call to retrieve the next page. If
    # there are no more results, this field will be null or an empty string.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The request for the `ListEngagementGroups` operation.
  class ListEngagementGroupsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which to list engagement groups. The
    # following values are valid:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Filters the results to engagement groups with the specified readiness
    # level. If you omit this field, the operation returns groups of all
    # readiness levels.
    member readiness_level : (AWS::PartnerCentralSelling::ReadinessLevel | ::String), "ReadinessLevel", converter: AWS::PartnerCentralSelling::Converters::ReadinessLevel

    # Specifies the field and direction used to sort the results. You can
    # sort by `Count` or `UpdatedAt`. If you omit this field, the operation
    # returns groups in recommended order.
    member sort : AWS::PartnerCentralSelling::EngagementGroupSort, "Sort"

    # Filters the results to the specified engagement groups. Each entry can
    # be an engagement group identifier or an engagement group ARN. You can
    # specify 1 to 10 entries. Identifiers that don't match an active group
    # available to you are ignored.
    member engagement_group_identifiers : ::Array(::String), "EngagementGroupIdentifiers"

    # Specifies the maximum number of results to return in a single call. If
    # you omit this value, the operation returns up to 20 results. Use this
    # value to control pagination together with `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # A pagination token returned by a previous call. Pass it in a
    # subsequent call to retrieve the next page of results. Omit it on the
    # first call.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # The response from the `ListEngagementGroups` operation.
  class ListEngagementGroupsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of engagement groups that are available to you in the
    # specified catalog. The array is empty when no groups are available.
    member engagement_group_summaries : ::Array(AWS::PartnerCentralSelling::EngagementGroupSummary), "EngagementGroupSummaries"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. The response includes this token only when
    # additional result pages are available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the request parameters for the `ListEngagementInvitations`
  # operation.
  class ListEngagementInvitationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog from which to list the engagement invitations.
    # Use `AWS` for production invitations or `Sandbox` for testing
    # environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the maximum number of engagement invitations to return in
    # the response. If more results are available, a pagination token will
    # be provided.
    member max_results : ::Int32, "MaxResults"

    # A pagination token used to retrieve additional pages of results when
    # the response to a previous request was truncated. Pass this token to
    # continue listing invitations from where the previous call left off.
    member next_token : ::String, "NextToken"

    # Specifies the sorting options for listing engagement invitations.
    # Invitations can be sorted by fields such as `InvitationDate` or
    # `Status` to help partners view results in their preferred order.
    member sort : AWS::PartnerCentralSelling::OpportunityEngagementInvitationSort, "Sort"

    # Defines the type of payload associated with the engagement invitations
    # to be listed. The attributes in this payload help decide on acceptance
    # or rejection of the invitation.
    member payload_type : ::Array((AWS::PartnerCentralSelling::EngagementInvitationPayloadType | ::String)), "PayloadType", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::EngagementInvitationPayloadType)

    # **Required.**
    # Specifies the type of participant for which to list engagement
    # invitations. Identifies the role of the participant.
    member participant_type : (AWS::PartnerCentralSelling::ParticipantType | ::String), "ParticipantType", converter: AWS::PartnerCentralSelling::Converters::ParticipantType, required: true

    # Status values to filter the invitations.
    member status : ::Array((AWS::PartnerCentralSelling::InvitationStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::InvitationStatus)

    # Retrieves a list of engagement invitation summaries based on specified
    # filters. The ListEngagementInvitations operation allows you to view
    # all invitations that you have sent or received. You must specify the
    # ParticipantType to filter invitations where you are either the SENDER
    # or the RECEIVER. Invitations will automatically expire if not accepted
    # within 15 days.
    member engagement_identifier : ::Array(::String), "EngagementIdentifier"

    # List of sender AWS account IDs to filter the invitations.
    member sender_aws_account_id : ::Array(::String), "SenderAwsAccountId"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", sort="
      @sort.inspect(io)
      io << ", payload_type="
      @payload_type.inspect(io)
      io << ", participant_type="
      @participant_type.inspect(io)
      io << ", status="
      @status.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", sender_aws_account_id="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `ListEngagementInvitations` action
  # returns.
  class ListEngagementInvitationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array containing summaries of engagement invitations. Each summary
    # includes information such as the invitation title, invitation date,
    # and the current status of the invitation.
    member engagement_invitation_summaries : ::Array(AWS::PartnerCentralSelling::EngagementInvitationSummary), "EngagementInvitationSummaries"

    # A pagination token returned when there are more results available than
    # can be returned in a single call. Use this token to retrieve
    # additional pages of engagement invitation summaries.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_invitation_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `ListEngagementMembers`
  # operation.
  class ListEngagementMembersRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The catalog related to the request.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Identifier of the Engagement record to retrieve members from.
    member identifier : ::String, "Identifier", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the response that the `ListEngagementMembers` action returns.
  class ListEngagementMembersResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides a list of engagement members.
    member engagement_member_list : ::Array(AWS::PartnerCentralSelling::EngagementMember), "EngagementMemberList", required: true

    # A pagination token used to retrieve the next set of results. If there
    # are more results available than can be returned in a single response,
    # this token will be present. Use this token in a subsequent request to
    # retrieve the next page of results. If there are no more results, this
    # value will be null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_member_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the
  # `ListEngagementResourceAssociations` operation.
  class ListEngagementResourceAssociationsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which to search for engagement-resource
    # associations. Valid Values: "AWS" or "Sandbox"
    #
    # - `AWS` for production environments.
    # - `Sandbox` for testing and development purposes.
    member catalog : ::String, "Catalog", required: true

    # Limits the number of results returned in a single call. Use this to
    # control the number of results returned, especially useful for
    # pagination.
    member max_results : ::Int32, "MaxResults"

    # A token used for pagination of results. Include this token in
    # subsequent requests to retrieve the next set of results.
    member next_token : ::String, "NextToken"

    # Filters the results to include only associations related to the
    # specified engagement. Use this when you want to find all resources
    # associated with a specific engagement.
    member engagement_identifier : ::String, "EngagementIdentifier"

    # Filters the results to include only associations with resources of the
    # specified type.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # Filters the results to include only associations with the specified
    # resource. Varies depending on the resource type. Use this when you
    # want to find all engagements associated with a specific resource.
    member resource_identifier : ::String, "ResourceIdentifier"

    # Filters the response to include only snapshots of resources owned by
    # the specified AWS account ID. Use this when you want to find
    # associations related to resources owned by a particular account.
    member created_by : ::String, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", resource_identifier="
      @resource_identifier.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `ListEngagementResourceAssociations`
  # action returns.
  class ListEngagementResourceAssociationsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A list of engagement-resource association summaries.
    member engagement_resource_association_summaries : ::Array(AWS::PartnerCentralSelling::EngagementResourceAssociationSummary), "EngagementResourceAssociationSummaries", required: true

    # A token to retrieve the next set of results. Use this token in a
    # subsequent request to retrieve additional results if the response was
    # truncated.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_resource_association_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `ListEngagements` operation.
  class ListEngagementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request.
    member catalog : ::String, "Catalog", required: true

    # A list of AWS account IDs. When specified, the response includes
    # engagements created by these accounts. This filter is useful for
    # finding engagements created by specific team members.
    member created_by : ::Array(::String), "CreatedBy"

    # An array of strings representing AWS Account IDs. Use this to exclude
    # engagements created by specific users.
    member exclude_created_by : ::Array(::String), "ExcludeCreatedBy"

    # Filters engagements to include only those containing the specified
    # context types, such as "CustomerProject" or "Lead". Use this to find
    # engagements that have specific types of contextual information
    # associated with them.
    member context_types : ::Array((AWS::PartnerCentralSelling::EngagementContextType | ::String)), "ContextTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::EngagementContextType)

    # Filters engagements to exclude those containing the specified context
    # types. Use this to find engagements that do not have certain types of
    # contextual information, helping to narrow results based on context
    # exclusion criteria.
    member exclude_context_types : ::Array((AWS::PartnerCentralSelling::EngagementContextType | ::String)), "ExcludeContextTypes", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::EngagementContextType)

    # Specifies how to sort the returned engagements.
    member sort : AWS::PartnerCentralSelling::EngagementSort, "Sort"

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results. This value is returned from a
    # previous call.
    member next_token : ::String, "NextToken"

    # An array of strings representing engagement identifiers to retrieve.
    member engagement_identifier : ::Array(::String), "EngagementIdentifier"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ", exclude_created_by="
      io << "[REDACTED]"
      io << ", context_types="
      @context_types.inspect(io)
      io << ", exclude_context_types="
      @exclude_context_types.inspect(io)
      io << ", sort="
      @sort.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ">"
    end
  end

  # Contains the response that the `ListEngagements` action returns.
  class ListEngagementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of engagement summary objects.
    member engagement_summary_list : ::Array(AWS::PartnerCentralSelling::EngagementSummary), "EngagementSummaryList", required: true

    # The token to retrieve the next set of results. This field will be null
    # if there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_summary_list="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `ListOpportunities` operation.
  class ListOpportunitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunities are listed in. Use
    # `AWS` for listing real opportunities in the Amazon Web Services
    # catalog, and `Sandbox` for testing in secure, isolated environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the maximum number of results to return in a single call.
    # This limits the number of opportunities returned in the response to
    # avoid providing too many results at once.
    #
    # Default: 20
    member max_results : ::Int32, "MaxResults"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    # An object that specifies how the response is sorted. The default
    # `Sort.SortBy` value is `LastModifiedDate`.
    member sort : AWS::PartnerCentralSelling::OpportunitySort, "Sort"

    # Filters the opportunities based on their last modified date. This
    # filter helps retrieve opportunities that were updated after the
    # specified date, allowing partners to track recent changes or updates.
    member last_modified_date : AWS::PartnerCentralSelling::LastModifiedDate, "LastModifiedDate"

    # Filters the opportunities based on the opportunity identifier. This
    # allows partners to retrieve specific opportunities by providing their
    # unique identifiers, ensuring precise results.
    member identifier : ::Array(::String), "Identifier"

    # Filters the opportunities based on their lifecycle stage. This filter
    # allows partners to retrieve opportunities at various stages in the
    # sales cycle, such as `Qualified`, `Technical Validation`, `Business
    # Validation`, or `Closed Won`.
    member life_cycle_stage : ::Array((AWS::PartnerCentralSelling::Stage | ::String)), "LifeCycleStage", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::Stage)

    # Filters the opportunities based on their current lifecycle approval
    # status. Use this filter to retrieve opportunities with statuses such
    # as `Pending Submission`, `In Review`, `Action Required`, or
    # `Approved`.
    member life_cycle_review_status : ::Array((AWS::PartnerCentralSelling::ReviewStatus | ::String)), "LifeCycleReviewStatus", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::ReviewStatus)

    # Filters the opportunities based on the customer's company name. This
    # allows partners to search for opportunities associated with a specific
    # customer by matching the provided company name string.
    member customer_company_name : ::Array(::String), "CustomerCompanyName"

    # Filter opportunities by creation date criteria.
    member created_date : AWS::PartnerCentralSelling::CreatedDateFilter, "CreatedDate"

    # Filters opportunities based on their target close date. This filter
    # helps retrieve opportunities with an expected close date before or
    # after a specified date.
    member target_close_date : AWS::PartnerCentralSelling::TargetCloseDateFilter, "TargetCloseDate"

    define_shape_methods
  end

  # Contains the response that the `ListOpportunities` action returns.
  class ListOpportunitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array that contains minimal details for opportunities that match
    # the request criteria. This summary view provides a quick overview of
    # relevant opportunities.
    member opportunity_summaries : ::Array(AWS::PartnerCentralSelling::OpportunitySummary), "OpportunitySummaries", required: true

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " opportunity_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Specifies the catalog, job identifier, filter, and pagination settings
  # for listing the results of an opportunity bulk job.
  class ListOpportunityBulkJobResultsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the maximum number of results to return in a single call.
    #
    # Default: 20
    member max_results : ::Int32, "MaxResults"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    # **Required.**
    # Specifies the identifier of the bulk job.
    member job_id : ::String, "JobId", required: true

    # Filters the results to records with this status.
    member status : (AWS::PartnerCentralSelling::BulkRecordStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkRecordStatus

    define_shape_methods
  end

  # The results of an opportunity bulk job.
  class ListOpportunityBulkJobResultsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The outcome of each record in the bulk job.
    member results : ::Array(AWS::PartnerCentralSelling::BulkJobResult), "Results", required: true

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Specifies the catalog, filters, and pagination settings for listing
  # opportunity bulk jobs.
  class ListOpportunityBulkJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the maximum number of results to return in a single call.
    #
    # Default: 20
    member max_results : ::Int32, "MaxResults"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    # Filters the results to the bulk job with this identifier.
    member job_id : ::String, "JobId"

    # Filters the results to bulk jobs with this status.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus

    define_shape_methods
  end

  # The opportunity bulk jobs that match the request.
  class ListOpportunityBulkJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The bulk jobs that match the request, newest first.
    member opportunity_bulk_job_summaries : ::Array(AWS::PartnerCentralSelling::OpportunityBulkJobSummary), "OpportunityBulkJobSummaries", required: true

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Provides a summary of a task related to creating an opportunity from an
  # engagement. This structure contains key information about the task's
  # status, associated identifiers, and any failure details for opportunity
  # creation processes.
  class ListOpportunityFromEngagementTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task for creating an opportunity from an
    # engagement.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) that uniquely identifies the task
    # within AWS. This ARN can be used for referencing the task in other AWS
    # services or APIs.
    member task_arn : ::String, "TaskArn"

    # The timestamp indicating when the task was initiated, in RFC 3339
    # format.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # The current status of the task. Valid values are COMPLETE, INPROGRESS,
    # or FAILED.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # A detailed message providing additional information about the task,
    # especially useful in case of failures. This field may contain error
    # details or other relevant information about the task's execution.
    member message : ::String, "Message"

    # A code indicating the specific reason for a task failure. This field
    # is populated when the task status is FAILED and provides a categorized
    # reason for the failure.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # The unique identifier of the opportunity created as a result of the
    # task. This field is populated when the task is completed successfully.
    member opportunity_id : ::String, "OpportunityId"

    # The identifier of the resource snapshot job associated with this task,
    # if a snapshot was created as part of the opportunity creation process.
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # The unique identifier of the engagement from which the opportunity is
    # being created. This field helps track the source of the opportunity
    # creation task.
    member engagement_id : ::String, "EngagementId"

    # The unique identifier of the engagement context associated with the
    # opportunity creation task. This links the task to specific contextual
    # information within the engagement.
    member context_id : ::String, "ContextId"

    define_shape_methods
  end

  # Contains the request parameters for the
  # `ListOpportunityFromEngagementTasks` operation.
  class ListOpportunityFromEngagementTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the maximum number of results to return in a single page of
    # the response. Use this parameter to control the number of items
    # returned in each request, which can be useful for performance tuning
    # and managing large result sets.
    member max_results : ::Int32, "MaxResults"

    # The token for requesting the next page of results. This value is
    # obtained from the NextToken field in the response of a previous call
    # to this API. Use this parameter for pagination when the result set
    # spans multiple pages.
    member next_token : ::String, "NextToken"

    # Specifies how to sort the returned tasks. You can sort by the time
    # that the tasks started.
    member sort : AWS::PartnerCentralSelling::ListTasksSortBase, "Sort"

    # **Required.**
    # Specifies the catalog related to the request. Valid values are `AWS`
    # for production environments and `Sandbox` for testing or development
    # purposes. The catalog determines which environment the task data is
    # retrieved from.
    member catalog : ::String, "Catalog", required: true

    # Filters the tasks based on their current status. This allows you to
    # focus on tasks in specific states. Valid values are `COMPLETE` for
    # tasks that have finished successfully, `INPROGRESS` for tasks that are
    # currently running, and `FAILED` for tasks that have encountered an
    # error and failed to complete.
    member task_status : ::Array((AWS::PartnerCentralSelling::TaskStatus | ::String)), "TaskStatus", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::TaskStatus)

    # Filters tasks by their unique identifiers. Use this when you want to
    # retrieve information about specific tasks. Provide the task ID to get
    # details about a particular opportunity creation task.
    member task_identifier : ::Array(::String), "TaskIdentifier"

    # Filters tasks by the identifiers of the opportunities they created or
    # are associated with. Use this to find tasks related to specific
    # opportunity creation processes.
    member opportunity_identifier : ::Array(::String), "OpportunityIdentifier"

    # Filters tasks by the identifiers of the engagements from which
    # opportunities are being created. Use this to find all opportunity
    # creation tasks associated with a specific engagement.
    member engagement_identifier : ::Array(::String), "EngagementIdentifier"

    # Filters tasks by the identifiers of the engagement contexts associated
    # with the opportunity creation. Use this to find tasks related to
    # specific contextual information within engagements that are being
    # converted to opportunities.
    member context_identifier : ::Array(::String), "ContextIdentifier"

    define_shape_methods
  end

  # Contains the response that the `ListOpportunityFromEngagementTasks`
  # action returns.
  class ListOpportunityFromEngagementTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of `ListOpportunityFromEngagementTaskSummary` objects, each
    # representing a task that matches the specified filters. The array may
    # be empty if no tasks match the criteria.
    member task_summaries : ::Array(AWS::PartnerCentralSelling::ListOpportunityFromEngagementTaskSummary), "TaskSummaries"

    # A token used for pagination to retrieve the next page of results. If
    # there are more results available, this field will contain a token that
    # can be used in a subsequent API call to retrieve the next page. If
    # there are no more results, this field will be null or an empty string.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Represents the request structure for listing prospecting tasks. All
  # filter parameters are optional. Results are paginated — uses
  # `NextToken` from the response to retrieve subsequent pages.
  class ListProspectingFromEngagementTasksRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog to list tasks from. Specify `AWS` for production
    # environments and `Sandbox` for testing and development purposes.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in a single page. If
    # additional results exist, the response includes a `NextToken` value
    # for retrieving the next page. If omitted, the API uses a
    # service-defined default page size.
    member max_results : ::Int32, "MaxResults"

    # The pagination token from a previous call to this API. Include this
    # value to retrieve the next page of results. If omitted, the first page
    # is returned.
    member next_token : ::String, "NextToken"

    # Filters the results to include only the tasks with the specified
    # identifiers. Provide up to 10 task IDs to narrow the list to specific
    # tasks. If omitted, tasks are not filtered by identifier.
    member task_identifier : ::Array(::String), "TaskIdentifier"

    # Filters the results to include only tasks with the specified names.
    # Provide up to 10 task names to narrow the list. If omitted, tasks are
    # not filtered by name.
    member task_name : ::Array(::String), "TaskName"

    # Filters tasks to include only those that started after the specified
    # timestamp. Use this with `StartBefore` to define a start-time range
    # for your query. The format follows ISO 8601 date-time notation.
    member start_after : ::Time, "StartAfter", converter: AWS::JSON::DateTimeStringConverter

    # Filters tasks to include only those that started before the specified
    # timestamp. Use this with `StartAfter` to define a start-time range for
    # your query. The format follows ISO 8601 date-time notation.
    member start_before : ::Time, "StartBefore", converter: AWS::JSON::DateTimeStringConverter

    # Specifies the field and order used to sort the returned tasks. If
    # omitted, tasks are returned in the default sort order.
    member sort : AWS::PartnerCentralSelling::ProspectingFromEngagementTaskSort, "Sort"

    define_shape_methods
  end

  # Represents the response structure containing a paginated list of
  # prospecting task summaries matching the request filters. Indicates
  # through `NextToken` when additional results are available.
  class ListProspectingFromEngagementTasksResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Prospecting task summaries matching the specified filters. Each
    # summary includes the task identifier, name, status counters, and
    # timing information. If no tasks match the filter criteria, the list is
    # empty.
    member task_summaries : ::Array(AWS::PartnerCentralSelling::ProspectingTaskSummary), "TaskSummaries", required: true

    # A pagination token used to retrieve the next page of results. If this
    # field is present, pass its value as `NextToken` in the next call. If
    # absent or empty, there are no further pages.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the request parameters for the `ListResourceSnapshotJobs`
  # operation.
  class ListResourceSnapshotJobsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in a single call. If omitted,
    # defaults to 50.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    # The identifier of the engagement to filter the response.
    member engagement_identifier : ::String, "EngagementIdentifier"

    # The status of the jobs to filter the response.
    member status : (AWS::PartnerCentralSelling::ResourceSnapshotJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::ResourceSnapshotJobStatus

    # Configures the sorting of the response. If omitted, results are sorted
    # by CreatedDate in descending order.
    member sort : AWS::PartnerCentralSelling::SortObject, "Sort"

    define_shape_methods
  end

  # Contains the response that the `ListResourceSnapshotJobs` action
  # returns.
  class ListResourceSnapshotJobsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of resource snapshot job summary objects.
    member resource_snapshot_job_summaries : ::Array(AWS::PartnerCentralSelling::ResourceSnapshotJobSummary), "ResourceSnapshotJobSummaries", required: true

    # The token to retrieve the next set of results. If there are no
    # additional results, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the request parameters for the `ListResourceSnapshots`
  # operation.
  class ListResourceSnapshotsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in a single call.
    member max_results : ::Int32, "MaxResults"

    # The token for the next set of results.
    member next_token : ::String, "NextToken"

    # **Required.**
    # The unique identifier of the engagement associated with the snapshots.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # Filters the response to include only snapshots of the specified
    # resource type.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # Filters the response to include only snapshots of the specified
    # resource.
    member resource_identifier : ::String, "ResourceIdentifier"

    # Filters the response to include only snapshots created using the
    # specified template.
    member resource_snapshot_template_identifier : ::String, "ResourceSnapshotTemplateIdentifier"

    # Filters the response to include only snapshots of resources owned by
    # the specified AWS account.
    member created_by : ::String, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", resource_identifier="
      @resource_identifier.inspect(io)
      io << ", resource_snapshot_template_identifier="
      @resource_snapshot_template_identifier.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `ListResourceSnapshots` action returns.
  class ListResourceSnapshotsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of resource snapshot summary objects.
    member resource_snapshot_summaries : ::Array(AWS::PartnerCentralSelling::ResourceSnapshotSummary), "ResourceSnapshotSummaries", required: true

    # The token to retrieve the next set of results. If there are no
    # additional results, this value is null.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " resource_snapshot_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `ListSolutions` operation.
  class ListSolutionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the solutions are listed in. Use `AWS` to
    # list solutions in the Amazon Web Services catalog, and `Sandbox` to
    # list solutions in a secure and isolated testing environment.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results returned by a single call. This value
    # must be provided in the next call to retrieve the next set of results.
    #
    # Default: 20
    member max_results : ::Int32, "MaxResults"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    # Object that configures sorting done on the response. Default
    # `Sort.SortBy` is `Identifier`.
    member sort : AWS::PartnerCentralSelling::SolutionSort, "Sort"

    # Filters solutions based on their status. This filter helps partners
    # manage their solution portfolios effectively.
    member status : ::Array((AWS::PartnerCentralSelling::SolutionStatus | ::String)), "Status", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::SolutionStatus)

    # Filters the solutions based on their unique identifier. Use this
    # filter to retrieve specific solutions by providing the solution's
    # identifier for accurate results.
    member identifier : ::Array(::String), "Identifier"

    # Filters the solutions based on the category to which they belong. This
    # allows partners to search for solutions within specific categories,
    # such as `Software`, `Consulting`, or `Managed Services`.
    member category : ::Array(::String), "Category"

    # Filters results by AWS Marketplace solution ARN. You can provide up to
    # 10 ARNs.
    member aws_marketplace_solution_arn : ::Array(::String), "AwsMarketplaceSolutionArn"

    define_shape_methods
  end

  # Contains the response that the `ListSolutions` action returns.
  class ListSolutionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array with minimal details for solutions matching the request
    # criteria.
    member solution_summaries : ::Array(AWS::PartnerCentralSelling::SolutionBase), "SolutionSummaries", required: true

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. This token is included in the response only if there
    # are additional result pages available.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Contains the request parameters for the `ListTagsForResource` operation.
  class ListTagsForResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource for which you want to
    # retrieve tags.
    member resource_arn : ::String, "ResourceArn", required: true

    define_shape_methods
  end

  # Contains the response that the `ListTagsForResource` action returns.
  class ListTagsForResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A map of the key-value pairs for the tag or tags assigned to the
    # specified resource.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags", required: true

    define_shape_methods
  end

  # Defines the sorting parameters for listing tasks. This structure allows
  # for specifying the field to sort by and the order of sorting.
  class ListTasksSortBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Determines the order in which the sorted results are presented.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # Specifies the field by which the task list should be sorted.
    member sort_by : (AWS::PartnerCentralSelling::ListTasksSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::ListTasksSortName, required: true

    define_shape_methods
  end

  # The name of the field that sorts a list of tasks. The only valid value
  # is `StartTime`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ListTasksSortName, ListTasksSortName,
    {StartTime, "StartTime", ""},
  )

  # An object that contains marketing details for the `Opportunity`.
  class Marketing
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the `Opportunity` marketing campaign code. The Amazon Web
    # Services campaign code is a reference to specific marketing
    # initiatives, promotions, or activities. This field captures the
    # identifier used to track and categorize the `Opportunity` within
    # marketing campaigns. If you don't have a campaign code, contact your
    # Amazon Web Services point of contact to obtain one.
    member campaign_name : ::String, "CampaignName"

    # Indicates if the `Opportunity` was sourced from an Amazon Web Services
    # marketing activity. Use the value `Marketing Activity`. Use `None` if
    # it's not associated with an Amazon Web Services marketing activity.
    # This field helps Amazon Web Services track the return on marketing
    # investments and enables better distribution of marketing budgets among
    # partners.
    member source : (AWS::PartnerCentralSelling::MarketingSource | ::String), "Source", converter: AWS::PartnerCentralSelling::Converters::MarketingSource

    # Specifies the marketing activity use case or purpose that led to the
    # `Opportunity`'s creation or contact. This field captures the context
    # or marketing activity's execution's intention and the direct
    # correlation to the generated opportunity or contact. Must be empty
    # when `Marketing.AWSFundingUsed = No`.
    #
    # Valid values: `AI/ML | Analytics | Application Integration |
    # Blockchain | Business Applications | Cloud Financial Management |
    # Compute | Containers | Customer Engagement | Databases | Developer
    # Tools | End User Computing | Front End Web & Mobile | Game Tech | IoT
    # | Management & Governance | Media Services | Migration & Transfer |
    # Networking & Content Delivery | Quantum Technologies | Robotics |
    # Satellite | Security | Serverless | Storage | VR & AR`
    member use_cases : ::Array(::String), "UseCases"

    # Specifies the `Opportunity`'s channel that the marketing activity is
    # associated with or was contacted through. This field provides
    # information about the specific marketing channel that contributed to
    # the generation of the lead or contact.
    member channels : ::Array((AWS::PartnerCentralSelling::Channel | ::String)), "Channels", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::Channel)

    # Indicates if the `Opportunity` is a marketing development fund (MDF)
    # funded activity.
    member aws_funding_used : (AWS::PartnerCentralSelling::AwsFundingUsed | ::String), "AwsFundingUsed", converter: AWS::PartnerCentralSelling::Converters::AwsFundingUsed

    define_shape_methods
  end

  # The source of the marketing activity. Valid values are `Marketing
  # Activity` and `None`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::MarketingSource, MarketingSource,
    {MarketingActivity, "Marketing Activity", ""},
    {None, "None", ""},
  )

  # Specifies payments details.
  class MonetaryValue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the payment amount.
    member amount : ::String, "Amount", required: true

    # **Required.**
    # Specifies the payment currency. Accepted values are `USD` (US Dollars)
    # and `EUR` (Euros). If the AWS Partition is `aws-eusc` (AWS European
    # Sovereign Cloud), the currency code must be `EUR`.
    member currency_code : (AWS::PartnerCentralSelling::CurrencyCode | ::String), "CurrencyCode", converter: AWS::PartnerCentralSelling::Converters::CurrencyCode, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " amount="
      @amount.inspect(io)
      io << ", currency_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies whether the opportunity involves national security. The value
  # is `Yes` if it does, or `No` if it doesn't.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::NationalSecurity, NationalSecurity,
    {Yes, "Yes", ""},
    {No, "No", ""},
  )

  # Read-only; shows the last 50 values and change dates for the `NextSteps`
  # field.
  class NextStepsHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Indicates the step's execution details.
    member value : ::String, "Value", required: true

    # **Required.**
    # Indicates the step execution time.
    member time : ::Time, "Time", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # The status, record counts, and input file name of an opportunity bulk
  # job.
  class OpportunityBulkJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bulk job.
    member job_id : ::String, "JobId", required: true

    # **Required.**
    # The current status of the bulk job.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus, required: true

    # **Required.**
    # The total number of records in the input file.
    member total_records : ::Int32, "TotalRecords", required: true

    # **Required.**
    # The number of records that Partner Central has processed so far.
    member processed_records : ::Int32, "ProcessedRecords", required: true

    # **Required.**
    # The number of records that succeeded.
    member success_count : ::Int32, "SuccessCount", required: true

    # **Required.**
    # The number of records that failed.
    member failure_count : ::Int32, "FailureCount", required: true

    # **Required.**
    # The date and time, in UTC, when you created the bulk job.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The date and time, in UTC, when the bulk job started processing
    # records.
    member started_at : ::Time, "StartedAt", converter: AWS::JSON::DateTimeStringConverter

    # The date and time, in UTC, when the bulk job finished.
    member completed_at : ::Time, "CompletedAt", converter: AWS::JSON::DateTimeStringConverter

    # The reason that the bulk job failed. Present only when `Status` is
    # `FAILED`.
    member failure_reason : ::String, "FailureReason"

    # The name of the input file that started the bulk job. Use it to
    # identify the job by its file.
    member file_name : ::String, "FileName"

    # Indicates whether the bulk job creates or updates opportunities, based
    # on the template of the input file. Partner Central doesn't set this
    # field until it reads the file.
    member operation_type : (AWS::PartnerCentralSelling::BulkOperationType | ::String), "OperationType", converter: AWS::PartnerCentralSelling::Converters::BulkOperationType

    define_shape_methods
  end

  # Defines sorting options for retrieving Engagement Invitations. Sorting
  # can be done based on various criteria like the invitation date or
  # status.
  class OpportunityEngagementInvitationSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Defines the order in which the Engagement Invitations are sorted. The
    # values can be `ASC` (ascending) or `DESC` (descending).
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # Specifies the field by which the Engagement Invitations are sorted.
    # Common values include `InvitationDate` and `Status`.
    member sort_by : (AWS::PartnerCentralSelling::OpportunityEngagementInvitationSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::OpportunityEngagementInvitationSortName, required: true

    define_shape_methods
  end

  # The name of the field that sorts a list of engagement invitations. The
  # only valid value is `InvitationDate`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunityEngagementInvitationSortName, OpportunityEngagementInvitationSortName,
    {InvitationDate, "InvitationDate", ""},
  )

  # Represents the data payload of an Engagement Invitation for a specific
  # opportunity. This contains detailed information that partners use to
  # evaluate the engagement.
  class OpportunityInvitationPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Outlines the responsibilities or expectations of the receiver in the
    # context of the invitation.
    member receiver_responsibilities : ::Array((AWS::PartnerCentralSelling::ReceiverResponsibility | ::String)), "ReceiverResponsibilities", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::ReceiverResponsibility), required: true

    # **Required.**
    # Contains information about the customer related to the opportunity in
    # the Engagement Invitation. This data helps partners understand the
    # customer’s profile and requirements.
    member customer : AWS::PartnerCentralSelling::EngagementCustomer, "Customer", required: true

    # **Required.**
    # Describes the project details associated with the opportunity,
    # including the customer’s needs and the scope of work expected to be
    # performed.
    member project : AWS::PartnerCentralSelling::ProjectDetails, "Project", required: true

    # Represents the contact details of the AWS representatives involved in
    # sending the Engagement Invitation. These contacts are opportunity
    # stakeholders.
    member sender_contacts : ::Array(AWS::PartnerCentralSelling::SenderContact), "SenderContacts"

    # The type of the opportunity being shared. The sender of the invitation
    # sets it. Valid values:
    #
    # - `Net New Business`: A new business opportunity with a potential
    #   customer that's not previously engaged with your solutions or
    #   services.
    # - `Flat Renewal`: An opportunity to renew an existing contract or
    #   subscription with a current customer, ensuring continuity of
    #   service.
    # - `Expansion`: An opportunity to expand the scope of an existing
    #   contract or subscription, either by adding new services or
    #   increasing the volume of existing services for a current customer.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " receiver_responsibilities="
      @receiver_responsibilities.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", sender_contacts="
      io << "[REDACTED]"
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ">"
    end
  end

  # The origin of an opportunity. Valid values are `AWS Referral` and
  # `Partner Referral`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunityOrigin, OpportunityOrigin,
    {AwsReferral, "AWS Referral", ""},
    {PartnerReferral, "Partner Referral", ""},
  )

  # Opportunity quality score and trend.
  class OpportunityQuality
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Deal quality score assigned to the opportunity. Values range from 0 to
    # 100.
    member score : ::Int32, "Score"

    # Direction of score change since last scoring iteration. Known values:
    # `Improving`, `Declining`, `No Change`.
    member trend : ::String, "Trend"

    define_shape_methods
  end

  # Contains the end customer account fields (company name, industry, AWS
  # account ID, and address) returned for an opportunity in search results.
  class OpportunitySearchAccount
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the end customer company on the opportunity.
    member company_name : ::String, "CompanyName"

    # The industry of the end customer on the opportunity.
    member industry : (AWS::PartnerCentralSelling::Industry | ::String), "Industry", converter: AWS::PartnerCentralSelling::Converters::Industry

    # The end customer company's AWS account ID, if known or available.
    member aws_account_id : ::String, "AwsAccountId"

    # The end customer address details for the opportunity.
    member address : AWS::PartnerCentralSelling::OpportunitySearchAddress, "Address"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " company_name="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", aws_account_id="
      io << "[REDACTED]"
      io << ", address="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the end customer address fields (country) returned for an
  # opportunity in search results.
  class OpportunitySearchAddress
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The country of the end customer, in ISO 3166 alpha-2 format.
    member country_code : (AWS::PartnerCentralSelling::CountryCode | ::String), "CountryCode", converter: AWS::PartnerCentralSelling::Converters::CountryCode

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " country_code="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the AWS-sourced fields (co-sell motion and a trimmed set of
  # insights) returned for an opportunity in search results.
  class OpportunitySearchAwsSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies whether the opportunity originated from AWS or from the
    # partner.
    member origin : (AWS::PartnerCentralSelling::OpportunityOrigin | ::String), "Origin", converter: AWS::PartnerCentralSelling::Converters::OpportunityOrigin

    # The engagement classification for this opportunity. Read-only.
    member cosell_motion : ::String, "CosellMotion"

    # Curated insights returned in search results: the engagement score and
    # quality score.
    member insights : AWS::PartnerCentralSelling::OpportunitySearchInsights, "Insights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " origin="
      @origin.inspect(io)
      io << ", cosell_motion="
      io << "[REDACTED]"
      io << ", insights="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the end customer fields (company name, industry, AWS account,
  # and country) returned for an opportunity in search results.
  class OpportunitySearchCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The end customer account details for the opportunity.
    member account : AWS::PartnerCentralSelling::OpportunitySearchAccount, "Account"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A curated expected-spend entry: amount and currency only. Frequency and
  # target company are omitted from search results.
  class OpportunitySearchExpectedCustomerSpend
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The currency of the estimated amount, in ISO 4217 format.
    member currency_code : (AWS::PartnerCentralSelling::CurrencyCode | ::String), "CurrencyCode", converter: AWS::PartnerCentralSelling::Converters::CurrencyCode, required: true

    # The estimated monthly recurring revenue amount.
    member amount : ::String, "Amount"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " currency_code="
      io << "[REDACTED]"
      io << ", amount="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # A recursive filter node. Exactly one member must be set. The boolean
  # combinators nest sub-filters: `AndAllFilters` joins its children with
  # AND, `OrAllFilters` matches when at least one child matches, and
  # `NotFilter` negates its single child. The remaining members are leaf
  # conditions over a single field. Nesting is bounded (depth up to 3, each
  # combinator list up to 10 entries, and up to 20 leaf conditions per
  # tree). If a request exceeds these limits, the service returns a
  # `ValidationException`.
  class OpportunitySearchFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of sub-filters that are joined with a logical AND. The node
    # matches only when every sub-filter matches.
    member and_all_filters : ::Array(AWS::PartnerCentralSelling::OpportunitySearchFilter), "AndAllFilters"

    # A list of sub-filters that are joined with a logical OR. The node
    # matches when at least one sub-filter matches.
    member or_all_filters : ::Array(AWS::PartnerCentralSelling::OpportunitySearchFilter), "OrAllFilters"

    # A single sub-filter that is negated. The node matches when the
    # sub-filter does not match.
    member not_filter : AWS::PartnerCentralSelling::OpportunitySearchFilter, "NotFilter"

    # A leaf condition that matches when the field equals the supplied
    # value.
    member equals_to : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "EqualsTo"

    # A leaf condition that matches when the field contains any of the
    # supplied values as a case-insensitive substring. On a multi-valued
    # field, the condition matches when any element contains the substring.
    member contains_any : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "ContainsAny"

    # A leaf condition that matches when the field holds every supplied
    # value. On a multi-valued field, every listed value must be present.
    member contains_all : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "ContainsAll"

    # A leaf condition that matches when the field is greater than the
    # supplied value. Supported on ordered fields only (date or numeric).
    member greater_than : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "GreaterThan"

    # A leaf condition that matches when the field is greater than or equal
    # to the supplied value. Supported on ordered fields only (date or
    # numeric).
    member greater_than_or_equals : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "GreaterThanOrEquals"

    # A leaf condition that matches when the field is less than the supplied
    # value. Supported on ordered fields only (date or numeric).
    member less_than : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "LessThan"

    # A leaf condition that matches when the field is less than or equal to
    # the supplied value. Supported on ordered fields only (date or
    # numeric).
    member less_than_or_equals : AWS::PartnerCentralSelling::OpportunitySearchPredicate, "LessThanOrEquals"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " and_all_filters="
      io << "[REDACTED]"
      io << ", or_all_filters="
      io << "[REDACTED]"
      io << ", not_filter="
      io << "[REDACTED]"
      io << ", equals_to="
      io << "[REDACTED]"
      io << ", contains_any="
      io << "[REDACTED]"
      io << ", contains_all="
      io << "[REDACTED]"
      io << ", greater_than="
      io << "[REDACTED]"
      io << ", greater_than_or_equals="
      io << "[REDACTED]"
      io << ", less_than="
      io << "[REDACTED]"
      io << ", less_than_or_equals="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The name of an opportunity field that an opportunity search condition
  # can apply to.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunitySearchFilterName, OpportunitySearchFilterName,
    {OpportunityId, "OpportunityId", ""},
    {Stage, "Stage", ""},
    {ReviewStatus, "ReviewStatus", ""},
    {CustomerCompanyName, "CustomerCompanyName", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {TargetCloseDate, "TargetCloseDate", ""},
    {CreatedDate, "CreatedDate", ""},
    {CountryCode, "CountryCode", ""},
    {PartnerProjectTitle, "PartnerProjectTitle", ""},
    {OpportunityType, "OpportunityType", ""},
    {PartnerOpportunityIdentifier, "PartnerOpportunityIdentifier", ""},
    {Industry, "Industry", ""},
    {AwsAccountId, "AwsAccountId", ""},
    {ApnPrograms, "ApnPrograms", ""},
    {Origin, "Origin", ""},
    {Tags, "Tags", ""},
    {NextStep, "NextStep", ""},
    {OfferId, "OfferId", ""},
    {OfferSetId, "OfferSetId", ""},
    {AwsMarketplaceSolution, "AwsMarketplaceSolution", ""},
    {CosellMotion, "CosellMotion", ""},
    {OpportunityOwner, "OpportunityOwner", ""},
    {EstimatedMrr, "EstimatedMrr", ""},
    {EngagementScore, "EngagementScore", ""},
  )

  # Contains the value that a search predicate compares against. Specify
  # exactly one member. The member you choose must match the field type and
  # the comparison operator of the predicate.
  module OpportunitySearchFilterValue
    module Readers
      define_variant_readers(
        {as_string_value, Variants::StringValue, ::String},
        {as_string_list_value, Variants::StringListValue, ::Array(::String)},
        {as_long_value, Variants::LongValue, ::Int64},
        {as_double_value, Variants::DoubleValue, ::Float64},
        {as_date_value, Variants::DateValue, ::Time},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # A single string value. Used by `EqualsTo`, and by `ContainsAny` or
      # `ContainsAll` for a single-value match.
      class StringValue
        getter value : ::String

        def initialize(@value : ::String)
        end

        include Readers
        override_variant_reader(as_string_value, ::String)

        def self.new(pull : ::JSON::PullParser)
          new(::String.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A list of string values. Used by `ContainsAny` or `ContainsAll` to
      # match against multiple values.
      class StringListValue
        getter value : ::Array(::String)

        def initialize(@value : ::Array(::String))
        end

        include Readers
        override_variant_reader(as_string_list_value, ::Array(::String))

        def self.new(pull : ::JSON::PullParser)
          arr = [] of ::String
          pull.read_array { arr << ::String.new(pull) }
          new(arr)
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # An integral numeric value, used by the range comparisons on integral
      # numeric fields.
      class LongValue
        getter value : ::Int64

        def initialize(@value : ::Int64)
        end

        include Readers
        override_variant_reader(as_long_value, ::Int64)

        def self.new(pull : ::JSON::PullParser)
          new(::Int64.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # A fractional numeric value, used by the range comparisons on numeric
      # amount fields such as `EstimatedMrr`.
      class DoubleValue
        getter value : ::Float64

        def initialize(@value : ::Float64)
        end

        include Readers
        override_variant_reader(as_double_value, ::Float64)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::Float64Converter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::Float64Converter.to_json(value, json)
        end
      end

      # A date-time value in RFC 3339 format, used by the range comparisons on
      # date fields.
      class DateValue
        getter value : ::Time

        def initialize(@value : ::Time)
        end

        include Readers
        override_variant_reader(as_date_value, ::Time)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::JSON::DateTimeStringConverter.from_json(pull))
        end

        def to_json(json : ::JSON::Builder)
          AWS::JSON::DateTimeStringConverter.to_json(value, json)
        end
      end
    end

    alias Type = Variants::StringValue | Variants::StringListValue | Variants::LongValue | Variants::DoubleValue | Variants::DateValue | Unknown

    define_variant_factories(
      {string_value, StringValue, ::String},
      {string_list_value, StringListValue, ::Array(::String)},
      {long_value, LongValue, ::Int64},
      {double_value, DoubleValue, ::Float64},
      {date_value, DateValue, ::Time},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "StringValue"     then Variants::StringValue.new(pull)
                 when "StringListValue" then Variants::StringListValue.new(pull)
                 when "LongValue"       then Variants::LongValue.new(pull)
                 when "DoubleValue"     then Variants::DoubleValue.new(pull)
                 when "DateValue"       then Variants::DateValue.new(pull)
                 else                        Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "OpportunitySearchFilterValue",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "OpportunitySearchFilterValue",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::StringValue     then "StringValue"
              in Variants::StringListValue then "StringListValue"
              in Variants::LongValue       then "LongValue"
              in Variants::DoubleValue     then "DoubleValue"
              in Variants::DateValue       then "DateValue"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::OpportunitySearchFilterValue::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::OpportunitySearchFilterValue.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::OpportunitySearchFilterValue.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::OpportunitySearchFilterValue.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::OpportunitySearchFilterValue.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the insight scores (engagement score and opportunity quality
  # score) returned for an opportunity in search results.
  class OpportunitySearchInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The level of engagement with the opportunity. The value is `High`,
    # `Medium`, or `Low`.
    member engagement_score : (AWS::PartnerCentralSelling::SearchEngagementScore | ::String), "EngagementScore", converter: AWS::PartnerCentralSelling::Converters::SearchEngagementScore

    # The opportunity quality score. Null when the opportunity has not yet
    # been scored.
    member opportunity_quality : AWS::PartnerCentralSelling::OpportunitySearchOpportunityQuality, "OpportunityQuality"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_score="
      io << "[REDACTED]"
      io << ", opportunity_quality="
      @opportunity_quality.inspect(io)
      io << ">"
    end
  end

  # Contains the lifecycle fields (review status, stage, next steps, and
  # target close date) returned for an opportunity in search results.
  class OpportunitySearchLifeCycle
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The approval status of the opportunity.
    member review_status : (AWS::PartnerCentralSelling::ReviewStatus | ::String), "ReviewStatus", converter: AWS::PartnerCentralSelling::Converters::ReviewStatus

    # The stage of the opportunity.
    member stage : (AWS::PartnerCentralSelling::Stage | ::String), "Stage", converter: AWS::PartnerCentralSelling::Converters::Stage

    # The next steps for the opportunity. Mandatory for co-sell
    # opportunities.
    member next_steps : ::String, "NextSteps"

    # The projected launch date of the opportunity, in ISO 8601 (YYYY-MM-DD)
    # format.
    member target_close_date : ::String, "TargetCloseDate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " review_status="
      @review_status.inspect(io)
      io << ", stage="
      @stage.inspect(io)
      io << ", next_steps="
      io << "[REDACTED]"
      io << ", target_close_date="
      @target_close_date.inspect(io)
      io << ">"
    end
  end

  # Curated opportunity quality: score only.
  class OpportunitySearchOpportunityQuality
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A deal quality score (0-100) assigned to the opportunity.
    member score : ::Int32, "Score"

    define_shape_methods
  end

  # A leaf filter condition. It carries the field (`Key`) and the typed
  # value (`Value`) to compare against. The enclosing
  # `OpportunitySearchFilter` member determines the comparison operator.
  class OpportunitySearchPredicate
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The opportunity field that the condition applies to.
    member key : (AWS::PartnerCentralSelling::OpportunitySearchFilterName | ::String), "Key", converter: AWS::PartnerCentralSelling::Converters::OpportunitySearchFilterName, required: true

    # **Required.**
    # The typed value the condition compares against. Specify one of the
    # following:
    #
    # - A single string value – used by `EqualsTo`, and by `ContainsAny`
    #   or `ContainsAll` for a single-value match.
    # - A list of string values – used by `ContainsAny` or `ContainsAll`
    #   to match against multiple values.
    # - An integral numeric value – used by the range comparisons on
    #   integral numeric fields.
    # - A fractional numeric value – used by the range comparisons on
    #   numeric amount fields such as `EstimatedMrr`.
    # - A date-time value in RFC 3339 format – used by the range
    #   comparisons on date fields.
    member value : AWS::PartnerCentralSelling::OpportunitySearchFilterValue::Type, "Value", converter: AWS::PartnerCentralSelling::OpportunitySearchFilterValue, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " key="
      @key.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the project fields (title, AWS Partner Network (APN) programs,
  # and expected customer spend) returned for an opportunity in search
  # results.
  class OpportunitySearchProject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The partner opportunity name.
    member title : ::String, "Title"

    # The AWS Partner Network (APN) programs associated with the
    # opportunity's products or services.
    member apn_programs : ::Array(::String), "ApnPrograms"

    # The estimated AWS monthly recurring revenue (MRR): amount and currency
    # only.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::OpportunitySearchExpectedCustomerSpend), "ExpectedCustomerSpend"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " title="
      io << "[REDACTED]"
      io << ", apn_programs="
      @apn_programs.inspect(io)
      io << ", expected_customer_spend="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the related-entity identifiers (AWS Marketplace offers, offer
  # sets, and solutions) returned for an opportunity in search results.
  class OpportunitySearchRelatedEntityIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The AWS Marketplace offers associated with this opportunity.
    member aws_marketplace_offers : ::Array(::String), "AwsMarketplaceOffers"

    # The AWS Marketplace offer sets associated with this opportunity.
    member aws_marketplace_offer_sets : ::Array(::String), "AwsMarketplaceOfferSets"

    # The AWS Marketplace solutions associated with this opportunity.
    member aws_marketplace_solutions : ::Array(::String), "AwsMarketplaceSolutions"

    # The proposed solutions to address the customer's business problem.
    member solutions : ::Array(::String), "Solutions"

    define_shape_methods
  end

  # Configures sorting of the search results.
  class OpportunitySearchSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The field to sort the results by.
    member sort_by : (AWS::PartnerCentralSelling::OpportunitySearchSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::OpportunitySearchSortName, required: true

    # **Required.**
    # The direction of the sort, either ascending or descending.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    define_shape_methods
  end

  # The name of an opportunity field that you can use to sort opportunity
  # search results.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunitySearchSortName, OpportunitySearchSortName,
    {OpportunityId, "OpportunityId", ""},
    {Stage, "Stage", ""},
    {ReviewStatus, "ReviewStatus", ""},
    {CustomerCompanyName, "CustomerCompanyName", ""},
    {LastModifiedDate, "LastModifiedDate", ""},
    {TargetCloseDate, "TargetCloseDate", ""},
    {CreatedDate, "CreatedDate", ""},
    {CountryCode, "CountryCode", ""},
    {PartnerProjectTitle, "PartnerProjectTitle", ""},
    {OpportunityType, "OpportunityType", ""},
    {PartnerOpportunityIdentifier, "PartnerOpportunityIdentifier", ""},
    {Industry, "Industry", ""},
    {AwsAccountId, "AwsAccountId", ""},
    {Origin, "Origin", ""},
    {NextStep, "NextStep", ""},
    {CosellMotion, "CosellMotion", ""},
    {OpportunityOwner, "OpportunityOwner", ""},
    {EngagementScore, "EngagementScore", ""},
    {EstimatedMrr, "EstimatedMrr", ""},
    {Tags, "Tags", ""},
    {OfferId, "OfferId", ""},
    {OfferSetId, "OfferSetId", ""},
    {ApnPrograms, "ApnPrograms", ""},
  )

  # A curated summary view of an opportunity returned by a search. It holds
  # the fields needed to render a search result row, take action, and run
  # follow-up filters.
  class OpportunitySearchSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The read-only, system-generated unique identifier of the opportunity.
    member id : ::String, "Id", required: true

    # **Required.**
    # The date and time when the opportunity was last modified, in UTC.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the opportunity was created, in UTC.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Specifies whether the opportunity is a new business opportunity, a
    # renewal, or an expansion.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # The unique identifier of the opportunity in your customer relationship
    # management (CRM) system. This value lets you link the opportunity to
    # your CRM.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # A curated lifecycle view: review status, stage, next steps, and target
    # close date.
    member life_cycle : AWS::PartnerCentralSelling::OpportunitySearchLifeCycle, "LifeCycle"

    # A curated customer view: company name, industry, AWS account, and
    # country.
    member customer : AWS::PartnerCentralSelling::OpportunitySearchCustomer, "Customer"

    # A curated project view: title, AWS Partner Network (APN) programs, and
    # expected customer spend.
    member project : AWS::PartnerCentralSelling::OpportunitySearchProject, "Project"

    # The tags associated with the opportunity, returned as key-value pairs.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    # Curated related-entity identifiers surfaced in search: AWS Marketplace
    # offers, offer sets, and solutions.
    member related_entity_identifiers : AWS::PartnerCentralSelling::OpportunitySearchRelatedEntityIdentifiers, "RelatedEntityIdentifiers"

    # The opportunity owner and team members. Search results include only
    # each member's name and business title, and exclude contact email and
    # phone.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::OpportunitySearchTeamMember), "OpportunityTeam"

    # The AWS-side view of this opportunity. Absent when no AWS opportunity
    # summary record exists yet.
    member aws_opportunity_summary : AWS::PartnerCentralSelling::OpportunitySearchAwsSummary, "AwsOpportunitySummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " id="
      @id.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ", partner_opportunity_identifier="
      @partner_opportunity_identifier.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", tags="
      @tags.inspect(io)
      io << ", related_entity_identifiers="
      @related_entity_identifiers.inspect(io)
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ", aws_opportunity_summary="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An opportunity team member surfaced in search: name and business title
  # only, with no contact details.
  class OpportunitySearchTeamMember
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The team member's first name.
    member first_name : ::String, "FirstName"

    # The team member's last name.
    member last_name : ::String, "LastName"

    # The team member's business title.
    member business_title : ::String, "BusinessTitle"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Object that configures response sorting.
  class OpportunitySort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Sort order.
    #
    # Default: `Descending`
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # Field name to sort by.
    member sort_by : (AWS::PartnerCentralSelling::OpportunitySortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::OpportunitySortName, required: true

    define_shape_methods
  end

  # The name of the field that sorts a list of opportunities.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunitySortName, OpportunitySortName,
    {LastModifieddate, "LastModifiedDate", ""},
    {Identifier, "Identifier", ""},
    {CustomerCompanyName, "CustomerCompanyName", ""},
    {CreatedDate, "CreatedDate", ""},
    {TargetCloseDate, "TargetCloseDate", ""},
  )

  # An object that contains an `Opportunity`'s subset of fields.
  class OpportunitySummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the opportunity, either `AWS` or
    # `Sandbox`. This indicates the environment in which the opportunity is
    # managed.
    member catalog : ::String, "Catalog", required: true

    # Read-only, system-generated `Opportunity` unique identifier.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) for the opportunity. This globally
    # unique identifier can be used for IAM policies and cross-service
    # references.
    member arn : ::String, "Arn"

    # Specifies the `Opportunity`'s unique identifier in the partner's CRM
    # system. This value is essential to track and reconcile because it's
    # included in the outbound payload sent back to the partner. It allows
    # partners to link an opportunity to their CRM.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # Specifies opportunity type as a renewal, new, or expansion.
    #
    # Opportunity types:
    #
    # - New Opportunity: Represents a new business opportunity with a
    #   potential customer that's not previously engaged with your solutions
    #   or services.
    # - Renewal Opportunity: Represents an opportunity to renew an existing
    #   contract or subscription with a current customer, ensuring
    #   continuity of service.
    # - Expansion Opportunity: Represents an opportunity to expand the scope
    #   of an existing contract or subscription, either by adding new
    #   services or increasing the volume of existing services for a current
    #   customer.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # `DateTime` when the `Opportunity` was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter

    # `DateTime` when the `Opportunity` was last created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter

    # An object that contains the `Opportunity`'s lifecycle details.
    member life_cycle : AWS::PartnerCentralSelling::LifeCycleSummary, "LifeCycle"

    # An object that contains the `Opportunity`'s customer details.
    member customer : AWS::PartnerCentralSelling::CustomerSummary, "Customer"

    # An object that contains the `Opportunity`'s project details summary.
    member project : AWS::PartnerCentralSelling::ProjectSummary, "Project"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", id="
      @id.inspect(io)
      io << ", arn="
      @arn.inspect(io)
      io << ", partner_opportunity_identifier="
      @partner_opportunity_identifier.inspect(io)
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", created_date="
      @created_date.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Provides a comprehensive view of an opportunity summary, including
  # lifecycle information, team details, opportunity type, primary needs
  # from AWS, and associated project information.
  class OpportunitySummaryView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the opportunity type.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # Contains information about the opportunity's lifecycle, including its
    # current stage, status, and important dates such as creation and last
    # modification times.
    member lifecycle : AWS::PartnerCentralSelling::LifeCycleForView, "Lifecycle"

    # Represents the internal team handling the opportunity. Specify the
    # members involved in collaborating on an opportunity within the
    # partner's organization.
    member opportunity_team : ::Array(AWS::PartnerCentralSelling::Contact), "OpportunityTeam"

    # Identifies the type of support the partner needs from AWS.
    member primary_needs_from_aws : ::Array((AWS::PartnerCentralSelling::PrimaryNeedFromAws | ::String)), "PrimaryNeedsFromAws", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::PrimaryNeedFromAws)

    # Contains details about the customer that the opportunity belongs to.
    member customer : AWS::PartnerCentralSelling::Customer, "Customer"

    # Contains summary information about the project associated with the
    # opportunity, including project name, description, timeline, and other
    # relevant details.
    member project : AWS::PartnerCentralSelling::ProjectView, "Project"

    # Lists the identifiers of entities that relate to the opportunity, such
    # as AWS products, partner solutions, and AWS Marketplace offers.
    member related_entity_identifiers : AWS::PartnerCentralSelling::RelatedEntityIdentifiers, "RelatedEntityIdentifiers"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " opportunity_type="
      @opportunity_type.inspect(io)
      io << ", lifecycle="
      io << "[REDACTED]"
      io << ", opportunity_team="
      io << "[REDACTED]"
      io << ", primary_needs_from_aws="
      @primary_needs_from_aws.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", related_entity_identifiers="
      @related_entity_identifiers.inspect(io)
      io << ">"
    end
  end

  # The type of an opportunity. Valid values are `Net New Business`, `Flat
  # Renewal`, and `Expansion`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::OpportunityType, OpportunityType,
    {NetNewBusiness, "Net New Business", ""},
    {FlatRenewal, "Flat Renewal", ""},
    {Expansion, "Expansion", ""},
  )

  # The role of the caller in an engagement invitation. Valid values are
  # `SENDER` and `RECEIVER`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ParticipantType, ParticipantType,
    {Sender, "SENDER", ""},
    {Receiver, "RECEIVER", ""},
  )

  # Contains the data payload associated with the Engagement Invitation. This
  # payload includes essential details related to the AWS opportunity and is
  # used by partners to evaluate whether to accept or reject the engagement.
  module Payload
    module Readers
      define_variant_readers(
        {as_opportunity_invitation, Variants::OpportunityInvitation, AWS::PartnerCentralSelling::OpportunityInvitationPayload},
        {as_lead_invitation, Variants::LeadInvitation, AWS::PartnerCentralSelling::LeadInvitationPayload},
        {as_account_planning_invitation, Variants::AccountPlanningInvitation, AWS::PartnerCentralSelling::AccountPlanningInvitationPayload},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the details of the opportunity invitation within the
      # Engagement Invitation payload. This data helps partners understand the
      # context, scope, and expected involvement for the opportunity from AWS.
      class OpportunityInvitation
        getter value : AWS::PartnerCentralSelling::OpportunityInvitationPayload

        def initialize(@value : AWS::PartnerCentralSelling::OpportunityInvitationPayload)
        end

        include Readers
        override_variant_reader(as_opportunity_invitation, AWS::PartnerCentralSelling::OpportunityInvitationPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::OpportunityInvitationPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Specifies the details of the lead invitation within the Engagement
      # Invitation payload. This data helps partners understand the lead
      # context, customer information, and interaction history for the lead
      # opportunity from AWS.
      class LeadInvitation
        getter value : AWS::PartnerCentralSelling::LeadInvitationPayload

        def initialize(@value : AWS::PartnerCentralSelling::LeadInvitationPayload)
        end

        include Readers
        override_variant_reader(as_lead_invitation, AWS::PartnerCentralSelling::LeadInvitationPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::LeadInvitationPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # The content of an account-planning invitation. This field is present
      # when the invitation is for account planning.
      class AccountPlanningInvitation
        getter value : AWS::PartnerCentralSelling::AccountPlanningInvitationPayload

        def initialize(@value : AWS::PartnerCentralSelling::AccountPlanningInvitationPayload)
        end

        include Readers
        override_variant_reader(as_account_planning_invitation, AWS::PartnerCentralSelling::AccountPlanningInvitationPayload)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::AccountPlanningInvitationPayload.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OpportunityInvitation | Variants::LeadInvitation | Variants::AccountPlanningInvitation | Unknown

    define_variant_factories(
      {opportunity_invitation, OpportunityInvitation, AWS::PartnerCentralSelling::OpportunityInvitationPayload},
      {lead_invitation, LeadInvitation, AWS::PartnerCentralSelling::LeadInvitationPayload},
      {account_planning_invitation, AccountPlanningInvitation, AWS::PartnerCentralSelling::AccountPlanningInvitationPayload},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "OpportunityInvitation"     then Variants::OpportunityInvitation.new(pull)
                 when "LeadInvitation"            then Variants::LeadInvitation.new(pull)
                 when "AccountPlanningInvitation" then Variants::AccountPlanningInvitation.new(pull)
                 else                                  Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Payload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Payload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::OpportunityInvitation     then "OpportunityInvitation"
              in Variants::LeadInvitation            then "LeadInvitation"
              in Variants::AccountPlanningInvitation then "AccountPlanningInvitation"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::Payload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::Payload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::Payload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::Payload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::Payload.to_json(__v, json) } }
        end
      end
    end
  end

  # How often the customer pays the expected spend. Set this value to
  # `Monthly`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::PaymentFrequency, PaymentFrequency,
    {Monthly, "Monthly", ""},
  )

  # The time window during which the sender prefers to be contacted about an
  # account plan. This information is advisory. Both fields are optional.
  class PreferredContactWindow
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The preferred time-of-day band for contact.
    member window : (AWS::PartnerCentralSelling::ContactWindow | ::String), "Window", converter: AWS::PartnerCentralSelling::Converters::ContactWindow

    # The IANA time zone name that the window is expressed in, for example
    # `America/Chicago`.
    member timezone : ::String, "Timezone"

    define_shape_methods
  end

  # A type of help that the partner needs from AWS on an opportunity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::PrimaryNeedFromAws, PrimaryNeedFromAws,
    {CoSellArchitecturalValidation, "Co-Sell - Architectural Validation", ""},
    {CoSellBusinessPresentation, "Co-Sell - Business Presentation", ""},
    {CoSellCompetitiveInformation, "Co-Sell - Competitive Information", ""},
    {CoSellPricingAssistance, "Co-Sell - Pricing Assistance", ""},
    {CoSellTechnicalConsultation, "Co-Sell - Technical Consultation", ""},
    {CoSellTotalCostOfOwnershipEvaluation, "Co-Sell - Total Cost of Ownership Evaluation", ""},
    {CoSellDealSupport, "Co-Sell - Deal Support", ""},
    {CoSellSupportForPublicTenderRfx, "Co-Sell - Support for Public Tender / RFx", ""},
  )

  # Tracks the history of next steps associated with the opportunity. This
  # field captures the actions planned for the future and their timeline.
  class ProfileNextStepsHistory
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Represents the details of the next step recorded, such as follow-up
    # actions or decisions made. This field helps in tracking progress and
    # ensuring alignment with project goals.
    member value : ::String, "Value", required: true

    # **Required.**
    # Indicates the date and time when a particular next step was recorded
    # or planned. This helps in managing the timeline for the opportunity.
    member time : ::Time, "Time", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # An object that contains the `Opportunity`'s project details.
  class Project
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the deployment or consumption model for your solution or
    # service in the `Opportunity`'s context. You can select multiple
    # options.
    #
    # Options' descriptions from the `Delivery Model` field are:
    #
    # - SaaS or PaaS: Your Amazon Web Services based solution deployed as
    #   SaaS or PaaS in your Amazon Web Services environment.
    # - BYOL or AMI: Your Amazon Web Services based solution deployed as
    #   BYOL or AMI in the end customer's Amazon Web Services environment.
    # - Managed Services: The end customer's Amazon Web Services business
    #   management (For example: Consulting, design, implementation, billing
    #   support, cost optimization, technical support).
    # - Professional Services: Offerings to help enterprise end customers
    #   achieve specific business outcomes for enterprise cloud adoption
    #   (For example: Advisory or transformation planning).
    # - Resell: Amazon Web Services accounts and billing management for your
    #   customers.
    # - Other: Delivery model not described above.
    member delivery_models : ::Array((AWS::PartnerCentralSelling::DeliveryModel | ::String)), "DeliveryModels", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::DeliveryModel)

    # Represents the estimated amount that the customer is expected to spend
    # on AWS services related to the opportunity. This helps in evaluating
    # the potential financial value of the opportunity for AWS.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::ExpectedCustomerSpend), "ExpectedCustomerSpend"

    # Optional. The expected duration of the contract associated with this
    # opportunity. Partners use this value alongside expected customer spend
    # to convert Total Contract Value (TCV) into Monthly Recurring Revenue
    # (MRR).
    member expected_contract_duration : AWS::PartnerCentralSelling::ExpectedContractDuration, "ExpectedContractDuration"

    # Specifies the `Opportunity`'s title or name.
    member title : ::String, "Title"

    # Specifies the Amazon Partner Network (APN) program that influenced the
    # `Opportunity`. APN programs refer to specific partner programs or
    # initiatives that can impact the `Opportunity`.
    #
    # Valid values: `APN Immersion Days | APN Solution Space | ATO
    # (Authority to Operate) | AWS Marketplace Campaign | IS Immersion Day
    # SFID Program | ISV Workload Migration | Migration Acceleration Program
    # | P3 | Partner Launch Initiative | Partner Opportunity Acceleration
    # Funded | The Next Smart | VMware Cloud on AWS | Well-Architected |
    # Windows | Workspaces/AppStream Accelerator Program | WWPS NDPP`
    member apn_programs : ::Array(::String), "ApnPrograms"

    # Describes the problem the end customer has, and how the partner is
    # helping. Utilize this field to provide a concise narrative that
    # outlines the customer's business challenge or issue. Elaborate on how
    # the partner's solution or offerings align to resolve the customer's
    # business problem. Include relevant information about the partner's
    # value proposition, unique selling points, and expertise to tackle the
    # issue. Offer insights on how the proposed solution meets the
    # customer's needs and provides value. Use concise language and precise
    # descriptions to convey the context and significance of the
    # `Opportunity`. The content in this field helps Amazon Web Services
    # understand the nature of the `Opportunity` and the strategic fit of
    # the partner's solution.
    member customer_business_problem : ::String, "CustomerBusinessProblem"

    # Specifies the proposed solution focus or type of workload for the
    # Opportunity. This field captures the primary use case or objective of
    # the proposed solution, and provides context and clarity to the
    # addressed workload.
    #
    # Valid values: `AI Machine Learning and Analytics | Archiving | Big
    # Data: Data Warehouse/Data Integration/ETL/Data Lake/BI | Blockchain |
    # Business Applications: Mainframe Modernization | Business Applications
    # & Contact Center | Business Applications & SAP Production |
    # Centralized Operations Management | Cloud Management Tools | Cloud
    # Management Tools & DevOps with Continuous Integration & Continuous
    # Delivery (CICD) | Configuration, Compliance & Auditing | Connected
    # Services | Containers & Serverless | Content Delivery & Edge Services
    # | Database | Edge Computing/End User Computing | Energy | Enterprise
    # Governance & Controls | Enterprise Resource Planning | Financial
    # Services | Healthcare and Life Sciences | High Performance Computing |
    # Hybrid Application Platform | Industrial Software | IOT |
    # Manufacturing, Supply Chain and Operations | Media & High performance
    # computing (HPC) | Migration/Database Migration | Monitoring, logging
    # and performance | Monitoring & Observability | Networking | Outpost |
    # SAP | Security & Compliance | Storage & Backup | Training | VMC |
    # VMWare | Web development & DevOps`
    member customer_use_case : ::String, "CustomerUseCase"

    # Specifies the current opportunity's parent opportunity identifier.
    member related_opportunity_identifier : ::String, "RelatedOpportunityIdentifier"

    # Specifies the `Opportunity`'s sales activities conducted with the end
    # customer. These activities help drive Amazon Web Services assignment
    # priority.
    #
    # Valid values:
    #
    # - Initialized discussions with customer: Initial conversations with
    #   the customer to understand their needs and introduce your solution.
    # - Customer has shown interest in solution: After initial discussions,
    #   the customer is interested in your solution.
    # - Conducted POC/demo: You conducted a proof of concept (POC) or
    #   demonstration of the solution for the customer.
    # - In evaluation/planning stage: The customer is evaluating the
    #   solution and planning potential implementation.
    # - Agreed on solution to Business Problem: Both parties agree on how
    #   the solution addresses the customer's business problem.
    # - Completed Action Plan: A detailed action plan is complete and
    #   outlines the steps for implementation.
    # - Finalized Deployment Need: Both parties agree with and finalized the
    #   deployment needs.
    # - SOW Signed: Both parties signed a statement of work (SOW), and
    #   formalize the agreement and detail the project scope and
    #   deliverables.
    member sales_activities : ::Array((AWS::PartnerCentralSelling::SalesActivity | ::String)), "SalesActivities", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::SalesActivity)

    # Name of the `Opportunity`'s competitor (if any). Use `Other` to submit
    # a value not in the picklist.
    member competitor_name : (AWS::PartnerCentralSelling::CompetitorName | ::String), "CompetitorName", converter: AWS::PartnerCentralSelling::Converters::CompetitorName

    # Only allowed when `CompetitorNames` has `Other` selected.
    member other_competitor_names : ::String, "OtherCompetitorNames"

    # Specifies the offered solution for the customer's business problem
    # when the `RelatedEntityIdentifiers.Solutions` field value is `Other`.
    member other_solution_description : ::String, "OtherSolutionDescription"

    # Captures additional comments or information for the `Opportunity` that
    # weren't captured in other fields.
    member additional_comments : ::String, "AdditionalComments"

    # AWS partition where the opportunity will be deployed. Possible values:
    # `aws-eusc` for AWS European Sovereign Cloud, `null` for all other
    # partitions.
    member aws_partition : (AWS::PartnerCentralSelling::AwsPartition | ::String), "AwsPartition", converter: AWS::PartnerCentralSelling::Converters::AwsPartition

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_models="
      @delivery_models.inspect(io)
      io << ", expected_customer_spend="
      io << "[REDACTED]"
      io << ", expected_contract_duration="
      @expected_contract_duration.inspect(io)
      io << ", title="
      io << "[REDACTED]"
      io << ", apn_programs="
      @apn_programs.inspect(io)
      io << ", customer_business_problem="
      io << "[REDACTED]"
      io << ", customer_use_case="
      @customer_use_case.inspect(io)
      io << ", related_opportunity_identifier="
      @related_opportunity_identifier.inspect(io)
      io << ", sales_activities="
      @sales_activities.inspect(io)
      io << ", competitor_name="
      @competitor_name.inspect(io)
      io << ", other_competitor_names="
      @other_competitor_names.inspect(io)
      io << ", other_solution_description="
      io << "[REDACTED]"
      io << ", additional_comments="
      @additional_comments.inspect(io)
      io << ", aws_partition="
      @aws_partition.inspect(io)
      io << ">"
    end
  end

  # Contains details about the project associated with the Engagement
  # Invitation, including the business problem and expected outcomes.
  class ProjectDetails
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Describes the business problem that the project aims to solve. This
    # information is crucial for understanding the project’s goals and
    # objectives.
    member business_problem : ::String, "BusinessProblem", required: true

    # **Required.**
    # Specifies the title of the project. This title helps partners quickly
    # identify and understand the focus of the project.
    member title : ::String, "Title", required: true

    # **Required.**
    # Specifies the estimated date of project completion. This field helps
    # track the project timeline and manage expectations.
    member target_completion_date : ::String, "TargetCompletionDate", required: true

    # **Required.**
    # Contains revenue estimates for the partner related to the project.
    # This field provides an idea of the financial potential of the
    # opportunity for the partner.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::ExpectedCustomerSpend), "ExpectedCustomerSpend", required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " business_problem="
      io << "[REDACTED]"
      io << ", title="
      @title.inspect(io)
      io << ", target_completion_date="
      @target_completion_date.inspect(io)
      io << ", expected_customer_spend="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # An object that contains a `Project` object's subset of fields.
  class ProjectSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies your solution or service's deployment or consumption model
    # in the `Opportunity`'s context. You can select multiple options.
    #
    # Options' descriptions from the `Delivery Model` field are:
    #
    # - SaaS or PaaS: Your Amazon Web Services based solution deployed as
    #   SaaS or PaaS in your Amazon Web Services environment.
    # - BYOL or AMI: Your Amazon Web Services based solution deployed as
    #   BYOL or AMI in the end customer's Amazon Web Services environment.
    # - Managed Services: The end customer's Amazon Web Services business
    #   management (For example: Consulting, design, implementation, billing
    #   support, cost optimization, technical support).
    # - Professional Services: Offerings to help enterprise end customers
    #   achieve specific business outcomes for enterprise cloud adoption
    #   (For example: Advisory or transformation planning).
    # - Resell: Amazon Web Services accounts and billing management for your
    #   customers.
    # - Other: Delivery model not described above.
    member delivery_models : ::Array((AWS::PartnerCentralSelling::DeliveryModel | ::String)), "DeliveryModels", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::DeliveryModel)

    # Provides a summary of the expected customer spend for the project,
    # offering a high-level view of the potential financial impact.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::ExpectedCustomerSpend), "ExpectedCustomerSpend"

    # Optional. The expected contract duration for this opportunity,
    # representing the anticipated length of the contract in the unit
    # specified by `Term`.
    member expected_contract_duration : AWS::PartnerCentralSelling::ExpectedContractDuration, "ExpectedContractDuration"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_models="
      @delivery_models.inspect(io)
      io << ", expected_customer_spend="
      io << "[REDACTED]"
      io << ", expected_contract_duration="
      @expected_contract_duration.inspect(io)
      io << ">"
    end
  end

  # Provides the project view of an opportunity resource shared through a
  # snapshot.
  class ProjectView
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Describes the deployment or consumption model for the partner solution
    # or offering. This field indicates how the project's solution will be
    # delivered or implemented for the customer.
    member delivery_models : ::Array((AWS::PartnerCentralSelling::DeliveryModel | ::String)), "DeliveryModels", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::DeliveryModel)

    # Provides information about the anticipated customer spend related to
    # this project. This may include details such as amount, frequency, and
    # currency of expected expenditure.
    member expected_customer_spend : ::Array(AWS::PartnerCentralSelling::ExpectedCustomerSpend), "ExpectedCustomerSpend"

    # Optional. The expected contract duration for this opportunity,
    # representing the anticipated length of the contract in the unit
    # specified by `Term`.
    member expected_contract_duration : AWS::PartnerCentralSelling::ExpectedContractDuration, "ExpectedContractDuration"

    # Specifies the proposed solution focus or type of workload for the
    # project.
    member customer_use_case : ::String, "CustomerUseCase"

    # Lists the pre-sales activities that have occurred with the
    # end-customer related to the opportunity. This field is conditionally
    # mandatory when the project is qualified for Co-Sell and helps drive
    # assignment priority on the AWS side. It provides insight into the
    # engagement level with the customer.
    member sales_activities : ::Array((AWS::PartnerCentralSelling::SalesActivity | ::String)), "SalesActivities", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::SalesActivity)

    # Offers a description of other solutions if the standard solutions do
    # not adequately cover the project's scope.
    member other_solution_description : ::String, "OtherSolutionDescription"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_models="
      @delivery_models.inspect(io)
      io << ", expected_customer_spend="
      io << "[REDACTED]"
      io << ", expected_contract_duration="
      @expected_contract_duration.inspect(io)
      io << ", customer_use_case="
      @customer_use_case.inspect(io)
      io << ", sales_activities="
      @sales_activities.inspect(io)
      io << ", other_solution_description="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Specifies the sort configuration for
  # `ListProspectingFromEngagementTasks`. Contains the field to sort by and
  # the sort direction.
  class ProspectingFromEngagementTaskSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The direction in which to sort the results. Use `ASCENDING` to return
    # the smallest or earliest values first, or `DESCENDING` to return the
    # largest or most recent values first.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # The field by which to sort the returned tasks. Valid values:
    # `StartTime` (task creation timestamp), `TaskName` (alphabetically by
    # task name), and `FailedEngagementCount` (number of failed
    # engagements).
    member sort_by : (AWS::PartnerCentralSelling::ProspectingFromEngagementTaskSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::ProspectingFromEngagementTaskSortName, required: true

    define_shape_methods
  end

  # The fields available for sorting results from
  # `ListProspectingFromEngagementTasks`. Valid values are `StartTime`,
  # `TaskName`, and `FailedEngagementCount`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ProspectingFromEngagementTaskSortName, ProspectingFromEngagementTaskSortName,
    {StartTime, "StartTime", ""},
    {TaskName, "TaskName", ""},
    {FailedEngagementCount, "FailedEngagementCount", ""},
  )

  # Contains insights that AI generates from the prospecting analysis. These
  # insights include marketplace engagement scoring, solution fit
  # assessments, and solution categorization for the prospected customer.
  class ProspectingInsights
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A score that indicates the prospected customer's level of engagement
    # with AWS Marketplace. Valid values are `High`, `Medium`, and `Low`.
    member marketplace_engagement_score : ::String, "MarketplaceEngagementScore"

    # A score that indicates how well the partner's solution fits the
    # prospected customer's needs.
    member solution_score : ::String, "SolutionScore"

    # The primary solution category classification for the prospected
    # customer. This indicates the type of solution that best addresses
    # their needs.
    member solution_category : ::String, "SolutionCategory"

    # The solution sub-category classification for the prospected customer.
    # This provides more granular categorization of the recommended solution
    # type.
    member solution_sub_category : ::String, "SolutionSubCategory"

    define_shape_methods
  end

  # Contains the results of an autonomous prospecting job. This includes
  # data and insights that AWS provides about a prospected customer account.
  class ProspectingResult
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Prospecting data and insights that AWS provides during the prospecting
    # job. This includes customer details, task information, and scoring
    # that AI generates.
    member aws : AWS::PartnerCentralSelling::ProspectingResultAws, "Aws"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " aws="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the prospecting data that AWS sources. This includes task
  # execution details, customer account information, and insights that AI
  # generates from the prospecting analysis.
  class ProspectingResultAws
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Contains details about the prospected customer account, including
    # geographic, industry, and segment classifications.
    member customer : AWS::PartnerCentralSelling::ProspectingResultCustomer, "Customer"

    # Insights that AI generates from the prospecting analysis. These
    # insights include engagement scores and solution fit assessments for
    # the prospected customer.
    member insights : AWS::PartnerCentralSelling::ProspectingInsights, "Insights"

    # The timestamp when the prospecting result context was created. The
    # format is ISO 8601 (UTC).
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # The timestamp when the prospecting task completed processing. The
    # format is ISO 8601 (UTC).
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter

    # The unique identifier of the prospecting task that generates this
    # result.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the prospecting task. Use this ARN
    # to track and manage the task within AWS.
    member task_arn : ::String, "TaskArn"

    # The name that the user provides for the prospecting task that
    # generates this result.
    member task_name : ::String, "TaskName"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", insights="
      @insights.inspect(io)
      io << ", start_time="
      @start_time.inspect(io)
      io << ", end_time="
      @end_time.inspect(io)
      io << ", task_id="
      @task_id.inspect(io)
      io << ", task_arn="
      @task_arn.inspect(io)
      io << ", task_name="
      @task_name.inspect(io)
      io << ">"
    end
  end

  # Contains detailed information about the prospected customer account,
  # including company identifiers, geographic classification, industry
  # segmentation, and program eligibility.
  class ProspectingResultCustomer
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The name of the prospected customer account.
    member account_name : ::String, "AccountName"

    # The geographic region classification of the prospected customer
    # account.
    member geo : ::String, "Geo"

    # The specific region of the prospected customer account.
    member region : ::String, "Region"

    # The subregion classification of the prospected customer account.
    member sub_region : ::String, "SubRegion"

    # The country code of the prospected customer account.
    member country : (AWS::PartnerCentralSelling::CountryCode | ::String), "Country", converter: AWS::PartnerCentralSelling::Converters::CountryCode

    # The industry classification of the prospected customer account.
    member industry : (AWS::PartnerCentralSelling::Industry | ::String), "Industry", converter: AWS::PartnerCentralSelling::Converters::Industry

    # The sub-industry classification of the prospected customer account.
    # This provides more granular categorization within the primary
    # industry.
    member sub_industry : ::String, "SubIndustry"

    # The market segment classification of the prospected customer account.
    member segment : ::String, "Segment"

    # The company size classification of the prospected customer account.
    member company_size : ::String, "CompanySize"

    # A list of AWS Greenfield programs that the prospected customer is
    # eligible for. Use this list to identify relevant go-to-market
    # opportunities.
    member eligible_programs : ::Array(::String), "EligiblePrograms"

    # A summary of publicly available information about the prospected
    # customer. The system uses this summary to generate customer insights
    # and inform engagement strategies.
    member public_profile_summary : ::String, "PublicProfileSummary"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " account_name="
      @account_name.inspect(io)
      io << ", geo="
      @geo.inspect(io)
      io << ", region="
      @region.inspect(io)
      io << ", sub_region="
      @sub_region.inspect(io)
      io << ", country="
      io << "[REDACTED]"
      io << ", industry="
      @industry.inspect(io)
      io << ", sub_industry="
      @sub_industry.inspect(io)
      io << ", segment="
      @segment.inspect(io)
      io << ", company_size="
      @company_size.inspect(io)
      io << ", eligible_programs="
      @eligible_programs.inspect(io)
      io << ", public_profile_summary="
      @public_profile_summary.inspect(io)
      io << ">"
    end
  end

  # The current execution state of a prospecting task. A task transitions
  # from `PENDING` to `IN_PROGRESS` when processing begins, and then to
  # either `COMPLETED` or `FAILED` when processing ends.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ProspectingTaskStatus, ProspectingTaskStatus,
    {Pending, "PENDING", ""},
    {InProgress, "IN_PROGRESS", ""},
    {Completed, "COMPLETED", ""},
    {Failed, "FAILED", ""},
  )

  # A summary of a single prospecting task, returned by
  # `ListProspectingFromEngagementTasks`. Contains key metrics and status
  # information without the full per-engagement detail available from
  # `GetProspectingFromEngagementTask`.
  class ProspectingTaskSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the task. Use this value with
    # `GetProspectingFromEngagementTask` to retrieve full task details.
    member task_id : ::String, "TaskId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the task.
    member task_arn : ::String, "TaskArn", required: true

    # **Required.**
    # The descriptive name of the task provided when it was created.
    member task_name : ::String, "TaskName", required: true

    # **Required.**
    # The timestamp indicating when the task was initiated. The format
    # follows ISO 8601 date-time notation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The total number of engagements included in the task.
    member total_engagement_count : ::Int32, "TotalEngagementCount", default: 0, required: true

    # **Required.**
    # The number of engagements that have been successfully converted into
    # prospecting leads.
    member completed_engagement_count : ::Int32, "CompletedEngagementCount", required: true

    # **Required.**
    # The number of engagements that failed to be converted. Retrieve the
    # full task details using `GetProspectingFromEngagementTask` for
    # per-engagement error information.
    member failed_engagement_count : ::Int32, "FailedEngagementCount", required: true

    # The timestamp indicating when the task finished processing. This field
    # is absent if the task is still in progress. The format follows ISO
    # 8601 date-time notation.
    member end_time : ::Time, "EndTime", converter: AWS::JSON::DateTimeStringConverter

    define_shape_methods
  end

  # Contains the request parameters for the `PutSellingSystemSettings`
  # operation.
  class PutSellingSystemSettingsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the settings will be updated.
    # Acceptable values include `AWS` for production and `Sandbox` for
    # testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the ARN of the IAM Role used for resource snapshot job
    # executions.
    member resource_snapshot_job_role_identifier : ::String, "ResourceSnapshotJobRoleIdentifier"

    define_shape_methods
  end

  # Contains the response that the `PutSellingSystemSettings` action
  # returns.
  class PutSellingSystemSettingsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the settings are defined. Acceptable
    # values include `AWS` for production and `Sandbox` for testing
    # environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies the ARN of the IAM Role used for resource snapshot job
    # executions.
    member resource_snapshot_job_role_arn : ::String, "ResourceSnapshotJobRoleArn"

    define_shape_methods
  end

  # The readiness level of an engagement group, which indicates the
  # recommended call to action for its leads.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ReadinessLevel, ReadinessLevel,
    {SalesReady, "SalesReady", "Leads that are ready for direct sales outreach."},
    {MarketingReady, "MarketingReady", "Leads that are suited to a marketing campaign rather than direct outreach."},
    {LowPotential, "LowPotential", "Leads with low potential that are suited to a nurture campaign."},
  )

  # A code that identifies the reason that a task failed.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ReasonCode, ReasonCode,
    {InvitationAccessDenied, "InvitationAccessDenied", ""},
    {InvitationValidationFailed, "InvitationValidationFailed", ""},
    {EngagementAccessDenied, "EngagementAccessDenied", ""},
    {OpportunityAccessDenied, "OpportunityAccessDenied", ""},
    {ResourceSnapshotJobAccessDenied, "ResourceSnapshotJobAccessDenied", ""},
    {ResourceSnapshotJobValidationFailed, "ResourceSnapshotJobValidationFailed", ""},
    {ResourceSnapshotJobConflict, "ResourceSnapshotJobConflict", ""},
    {EngagementValidationFailed, "EngagementValidationFailed", ""},
    {EngagementConflict, "EngagementConflict", ""},
    {OpportunitySubmissionFailed, "OpportunitySubmissionFailed", ""},
    {EngagementInvitationConflict, "EngagementInvitationConflict", ""},
    {InternalError, "InternalError", ""},
    {OpportunityValidationFailed, "OpportunityValidationFailed", ""},
    {OpportunityConflict, "OpportunityConflict", ""},
    {ResourceSnapshotAccessDenied, "ResourceSnapshotAccessDenied", ""},
    {ResourceSnapshotValidationFailed, "ResourceSnapshotValidationFailed", ""},
    {ResourceSnapshotConflict, "ResourceSnapshotConflict", ""},
    {ServiceQuotaExceeded, "ServiceQuotaExceeded", ""},
    {RequestThrottled, "RequestThrottled", ""},
    {ContextNotFound, "ContextNotFound", ""},
    {CustomerProjectContextNotPermitted, "CustomerProjectContextNotPermitted", ""},
    {DisqualifiedLeadNotPermitted, "DisqualifiedLeadNotPermitted", ""},
  )

  # Represents the entity that received the Engagement Invitation, including
  # account and company details. This field is essential for tracking the
  # partner who is being invited to collaborate.
  module Receiver
    module Readers
      define_variant_readers(
        {as_account, Variants::Account, AWS::PartnerCentralSelling::AccountReceiver},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Specifies the AWS account of the partner who received the Engagement
      # Invitation. This field is used to track the invitation recipient
      # within the AWS ecosystem.
      class Account
        getter value : AWS::PartnerCentralSelling::AccountReceiver

        def initialize(@value : AWS::PartnerCentralSelling::AccountReceiver)
        end

        include Readers
        override_variant_reader(as_account, AWS::PartnerCentralSelling::AccountReceiver)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::AccountReceiver.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Account | Unknown

    define_variant_factories(
      {account, Account, AWS::PartnerCentralSelling::AccountReceiver},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "Account" then Variants::Account.new(pull)
                 else                Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "Receiver",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "Receiver",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Account then "Account"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::Receiver::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::Receiver.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::Receiver.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::Receiver.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::Receiver.to_json(__v, json) } }
        end
      end
    end
  end

  # A responsibility that the receiver of an engagement invitation has in
  # the engagement.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ReceiverResponsibility, ReceiverResponsibility,
    {Distributor, "Distributor", ""},
    {Reseller, "Reseller", ""},
    {HardwarePartner, "Hardware Partner", ""},
    {ManagedServiceProvider, "Managed Service Provider", ""},
    {SoftwarePartner, "Software Partner", ""},
    {ServicesPartner, "Services Partner", ""},
    {TrainingPartner, "Training Partner", ""},
    {CoSellFacilitator, "Co-Sell Facilitator", ""},
    {Facilitator, "Facilitator", ""},
  )

  # A recommendation from an agent-driven source.
  class Recommendation
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The recommendation source type. Known values: `OpportunityQuality`,
    # `SolutionRecommendation`, `SpecialistRecommendation`.
    member type_ : ::String, "Type", required: true

    # **Required.**
    # Human-readable recommendation text from this source.
    member details : ::String, "Details", required: true

    # Source-specific metadata as key-value pairs.
    member attributes : ::Hash(::String, ::String), "Attributes"

    define_shape_methods
  end

  # Contains the request parameters for the `RejectEngagementInvitation`
  # operation.
  class RejectEngagementInvitationRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # This is the catalog that's associated with the engagement invitation.
    # Acceptable values are `AWS` or `Sandbox`, and these values determine
    # the environment in which the opportunity is managed.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # This is the unique identifier of the rejected `EngagementInvitation`.
    # Providing the correct identifier helps to ensure that the intended
    # invitation is rejected.
    member identifier : ::String, "Identifier", required: true

    # This describes the reason for rejecting the engagement invitation,
    # which helps AWS track usage patterns. Acceptable values include the
    # following:
    #
    # - *Customer problem unclear:* The customer's problem isn't understood.
    # - *Next steps unclear:* The next steps required to proceed aren't
    #   understood.
    # - *Unable to support:* The partner is unable to provide support due to
    #   resource or capability constraints.
    # - *Duplicate of partner referral:* The opportunity is a duplicate of
    #   an existing referral.
    # - *Other:* Any reason not covered by other values.
    member rejection_reason : ::String, "RejectionReason"

    define_shape_methods
  end

  # This field provides the associations' information for other entities
  # with the opportunity. These entities include identifiers for
  # `AWSProducts`, `Partner Solutions`, and `AWSMarketplaceOffers`.
  class RelatedEntityIdentifiers
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Takes one value per opportunity. Each value is an Amazon Resource Name
    # (ARN), in this format: `"offers":
    # ["arn:aws:aws-marketplace:us-east-1:999999999999:AWSMarketplace/Offer/offer-sampleOffer32"]`.
    #
    # Use the
    # [ListEntities](https://docs.aws.amazon.com/marketplace-catalog/latest/api-reference/API_ListEntities.html)
    # action in the Marketplace Catalog APIs for a list of offers in the
    # associated Marketplace seller account.
    member aws_marketplace_offers : ::Array(::String), "AwsMarketplaceOffers"

    # Enables the association of AWS Marketplace offer sets with the
    # `Opportunity`. Offer sets allow grouping multiple related marketplace
    # offers together for comprehensive solution packaging. Each value is an
    # Amazon Resource Name (ARN) in this format:
    # `arn:aws:aws-marketplace:us-east-1:999999999999:AWSMarketplace/OfferSet/offerset-sampleOfferSet32`.
    member aws_marketplace_offer_sets : ::Array(::String), "AwsMarketplaceOfferSets"

    # Enables partner solutions or offerings' association with an
    # opportunity. To associate a solution, provide the solution's unique
    # identifier, which you can obtain with the `ListSolutions` operation.
    #
    # If the specific solution identifier is not available, you can use the
    # value `Other` and provide details about the solution in the
    # `otherSolutionOffered` field. But when the opportunity reaches the
    # `Committed` stage or beyond, the `Other` value cannot be used, and a
    # valid solution identifier must be provided.
    #
    # By associating the relevant solutions with the opportunity, you can
    # communicate the offerings that are being considered or implemented to
    # address the customer's business problem.
    member solutions : ::Array(::String), "Solutions"

    # Enables the association of specific Amazon Web Services products with
    # the `Opportunity`. Partners can indicate the relevant Amazon Web
    # Services products for the `Opportunity`'s solution and align with the
    # customer's needs. Returns multiple values separated by commas. For
    # example, `"AWSProducts" : ["AmazonRedshift", "AWSAppFabric",
    # "AWSCleanRooms"]`.
    #
    # Use the file with the list of Amazon Web Services products hosted on
    # GitHub: [Amazon Web Services
    # products](https://github.com/aws-samples/partner-crm-integration-samples/blob/main/resources/aws_products.json).
    member aws_products : ::Array(::String), "AwsProducts"

    # Specifies the AWS Marketplace solutions to associate with the
    # `Opportunity`. Each value is an Amazon Resource Name (ARN) that
    # identifies a solution listing in AWS Marketplace.
    member aws_marketplace_solutions : ::Array(::String), "AwsMarketplaceSolutions"

    # Specifies the AWS Marketplace products to associate with the
    # `Opportunity`. Each value is an Amazon Resource Name (ARN) that
    # identifies a product listing in AWS Marketplace.
    member aws_marketplace_products : ::Array(::String), "AwsMarketplaceProducts"

    define_shape_methods
  end

  # The type of an entity that you associate with an opportunity. Valid
  # values are `Solutions`, `AwsProducts`, `AwsMarketplaceOffers`,
  # `AwsMarketplaceOfferSets`, `AwsMarketplaceSolutions`, and
  # `AwsMarketplaceProducts`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::RelatedEntityType, RelatedEntityType,
    {Solutions, "Solutions", ""},
    {AwsProducts, "AwsProducts", ""},
    {AwsMarketplaceOffers, "AwsMarketplaceOffers", ""},
    {AwsMarketplaceOfferSets, "AwsMarketplaceOfferSets", ""},
    {AwsMarketplaceSolutions, "AwsMarketplaceSolutions", ""},
    {AwsMarketplaceProducts, "AwsMarketplaceProducts", ""},
  )

  struct ResourceNotFoundExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes which resource the service couldn't find.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This error occurs when the specified resource can't be found. The
  # resource might not exist, or isn't visible with the current credentials.
  #
  # Suggested action: Verify that the resource ID is correct and the
  # resource is in the expected AWS region. Check IAM permissions for
  # accessing the resource.
  class ResourceNotFoundException < ServiceError
    json_error ResourceNotFoundExceptionPayload, message: message, message_key: "Message"
  end

  # The status of a resource snapshot job. `Running` means the job is
  # actively running. `Stopped` means the job isn't running.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ResourceSnapshotJobStatus, ResourceSnapshotJobStatus,
    {Running, "Running", ""},
    {Stopped, "Stopped", ""},
  )

  # An object that contains a `Resource Snapshot Job`'s subset of fields.
  class ResourceSnapshotJobSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier for the resource snapshot job within the AWS
    # Partner Central system. This ID is used for direct references to the
    # job within the service.
    member id : ::String, "Id"

    # The Amazon Resource Name (ARN) for the resource snapshot job.
    member arn : ::String, "Arn"

    # The unique identifier of the Engagement.
    member engagement_id : ::String, "EngagementId"

    # The current status of the snapshot job.
    #
    # Valid values:
    #
    # - STOPPED: The job is not currently running.
    # - RUNNING: The job is actively executing.
    member status : (AWS::PartnerCentralSelling::ResourceSnapshotJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::ResourceSnapshotJobStatus

    define_shape_methods
  end

  # Represents the payload of a resource snapshot. This structure is designed
  # to accommodate different types of resource snapshots, currently supporting
  # opportunity summaries.
  module ResourceSnapshotPayload
    module Readers
      define_variant_readers(
        {as_opportunity_summary, Variants::OpportunitySummary, AWS::PartnerCentralSelling::OpportunitySummaryView},
        {as_aws_opportunity_summary_full_view, Variants::AwsOpportunitySummaryFullView, AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # An object that contains an `opportunity`'s subset of fields.
      class OpportunitySummary
        getter value : AWS::PartnerCentralSelling::OpportunitySummaryView

        def initialize(@value : AWS::PartnerCentralSelling::OpportunitySummaryView)
        end

        include Readers
        override_variant_reader(as_opportunity_summary, AWS::PartnerCentralSelling::OpportunitySummaryView)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::OpportunitySummaryView.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Provides a comprehensive view of AwsOpportunitySummaryFullView
      # template.
      class AwsOpportunitySummaryFullView
        getter value : AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView

        def initialize(@value : AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView)
        end

        include Readers
        override_variant_reader(as_aws_opportunity_summary_full_view, AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::OpportunitySummary | Variants::AwsOpportunitySummaryFullView | Unknown

    define_variant_factories(
      {opportunity_summary, OpportunitySummary, AWS::PartnerCentralSelling::OpportunitySummaryView},
      {aws_opportunity_summary_full_view, AwsOpportunitySummaryFullView, AWS::PartnerCentralSelling::AwsOpportunitySummaryFullView},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "OpportunitySummary"            then Variants::OpportunitySummary.new(pull)
                 when "AwsOpportunitySummaryFullView" then Variants::AwsOpportunitySummaryFullView.new(pull)
                 else                                      Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "ResourceSnapshotPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "ResourceSnapshotPayload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::OpportunitySummary            then "OpportunitySummary"
              in Variants::AwsOpportunitySummaryFullView then "AwsOpportunitySummaryFullView"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::ResourceSnapshotPayload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::ResourceSnapshotPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::ResourceSnapshotPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::ResourceSnapshotPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::ResourceSnapshotPayload.to_json(__v, json) } }
        end
      end
    end
  end

  # Provides a concise summary of a resource snapshot, including its unique
  # identifier and version information. This structure is used to quickly
  # reference and identify specific versions of resource snapshots.
  class ResourceSnapshotSummary
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The Amazon Resource Name (ARN) of the snapshot. This globally unique
    # identifier can be used for cross-service references and in IAM
    # policies.
    member arn : ::String, "Arn"

    # The revision number of the snapshot. This integer value is incremented
    # each time the snapshot is updated, allowing for version tracking of
    # the resource snapshot.
    member revision : ::Int32, "Revision"

    # The type of resource snapshotted.
    member resource_type : (AWS::PartnerCentralSelling::ResourceType | ::String), "ResourceType", converter: AWS::PartnerCentralSelling::Converters::ResourceType

    # The identifier of the specific resource snapshotted. The format might
    # vary depending on the ResourceType.
    member resource_id : ::String, "ResourceId"

    # The name of the template used to create the snapshot.
    member resource_snapshot_template_name : ::String, "ResourceSnapshotTemplateName"

    # The AWS account ID of the entity that owns the resource from which the
    # snapshot was created.
    member created_by : ::String, "CreatedBy"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " arn="
      @arn.inspect(io)
      io << ", revision="
      @revision.inspect(io)
      io << ", resource_type="
      @resource_type.inspect(io)
      io << ", resource_id="
      @resource_id.inspect(io)
      io << ", resource_snapshot_template_name="
      @resource_snapshot_template_name.inspect(io)
      io << ", created_by="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # The type of a resource. The only valid value is `Opportunity`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ResourceType, ResourceType,
    {Opportunity, "Opportunity", ""},
  )

  # The payment type or procurement method that the customer uses to acquire
  # the solution. You can specify `Contract`, `Pay-as-you-go`, or
  # `Subscription`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::RevenueModel, RevenueModel,
    {Contract, "Contract", ""},
    {PayAsYouGo, "Pay-as-you-go", ""},
    {Subscription, "Subscription", ""},
  )

  # The review status of an opportunity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ReviewStatus, ReviewStatus,
    {PendingSubmission, "Pending Submission", ""},
    {Submitted, "Submitted", ""},
    {InReview, "In review", ""},
    {Approved, "Approved", ""},
    {Rejected, "Rejected", ""},
    {ActionRequired, "Action Required", ""},
  )

  # A sales activity that the partner completed for the opportunity.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SalesActivity, SalesActivity,
    {InitializedDiscussionsWithCustomer, "Initialized discussions with customer", ""},
    {CustomerHasShownInterest, "Customer has shown interest in solution", ""},
    {ConductedPocDemo, "Conducted POC / Demo", ""},
    {InEvaluationPlanningStage, "In evaluation / planning stage", ""},
    {AgreedOnSolutionToBusinessProblem, "Agreed on solution to Business Problem", ""},
    {CompletedActionPlan, "Completed Action Plan", ""},
    {FinalizedDeploymentNeeds, "Finalized Deployment Need", ""},
    {SowSigned, "SOW Signed", ""},
  )

  # The type of AWS involvement in an opportunity. Valid values are `For
  # Visibility Only` and `Co-Sell`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SalesInvolvementType, SalesInvolvementType,
    {ForVisibilityOnly, "For Visibility Only", ""},
    {CoSell, "Co-Sell", ""},
  )

  # Information about search customer accounts request.
  class SearchCustomerAccountsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # Specifies a filter tree that narrows the customer accounts. Each node
    # either combines child filters or compares a single field to a value.
    member filter : AWS::PartnerCentralSelling::Filter, "Filter"

    # Specifies the field and direction used to sort the results.
    member sort : AWS::PartnerCentralSelling::CustomerAccountSort, "Sort"

    # Specifies the maximum number of results to return in a single call.
    # Use this value together with `NextToken` to control pagination.
    member max_results : ::Int32, "MaxResults"

    # Specifies the token for the next page of results. Use the `NextToken`
    # value from a previous response to retrieve the next page.
    member next_token : ::String, "NextToken"

    define_shape_methods
  end

  # Information about search customer accounts response.
  class SearchCustomerAccountsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The customer accounts that match the request.
    member customer_account_summaries : ::Array(AWS::PartnerCentralSelling::CustomerAccountSummary), "CustomerAccountSummaries", required: true

    # The token to retrieve the next page of results. This value is absent
    # when there are no more results.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer_account_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # A score that AWS assigns to show how likely an opportunity is to
  # succeed. Valid values are `High`, `Medium`, and `Low`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SearchEngagementScore, SearchEngagementScore,
    {High, "High", ""},
    {Medium, "Medium", ""},
    {Low, "Low", ""},
  )

  # The request for the `SearchEngagements` operation.
  class SearchEngagementsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog to search. The following values are valid:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # An optional free-text query string matched against the engagement
    # title, description, customer company name, and member company names.
    # When provided together with `Filter` or `GroupId`, each one narrows
    # the result set.
    member keyword : ::String, "Keyword"

    # A recursive, structured filter tree. Each node is either a boolean
    # combinator (`AndAllFilters`, `OrAllFilters`, or `NotFilter`) or a leaf
    # predicate (a single comparison such as `EqualsTo`). When provided
    # together with `Keyword` or `GroupId`, each one narrows the result set.
    member filter : AWS::PartnerCentralSelling::EngagementSearchFilter, "Filter"

    # The identifier of an engagement group that `ListEngagementGroups`
    # returns. When you specify a group, the operation returns only the
    # engagements that match the criteria that define the group. The group
    # must be active and available to you in the specified catalog.
    # Otherwise, the request fails with a `ValidationException`.
    member group_id : ::String, "GroupId"

    # Specifies the field and direction used to sort the search results. If
    # you omit this field, results are sorted by creation time, newest
    # first.
    member sort : AWS::PartnerCentralSelling::EngagementSearchSort, "Sort"

    # Specifies the maximum number of results to return in a single call. If
    # you omit this value, the operation returns up to 20 results. Use this
    # value to control pagination together with `NextToken`.
    member max_results : ::Int32, "MaxResults"

    # A pagination token returned by a previous call. Pass it in a
    # subsequent call to retrieve the next page of results. Omit it on the
    # first call.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", keyword="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", group_id="
      @group_id.inspect(io)
      io << ", sort="
      @sort.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # The response from the `SearchEngagements` operation.
  class SearchEngagementsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # An array of summaries, one for each engagement that matches the
    # request criteria.
    member engagement_search_summaries : ::Array(AWS::PartnerCentralSelling::EngagementSearchSummary), "EngagementSearchSummaries"

    # A pagination token used to retrieve the next set of results in
    # subsequent calls. The response includes this token only when
    # additional result pages are available.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " engagement_search_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `SearchOpportunities` operation.
  class SearchOpportunitiesRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which you run the search. Use `AWS` to search
    # production opportunities, or use `Sandbox` to search opportunities in
    # a testing environment.
    member catalog : ::String, "Catalog", required: true

    # The maximum number of results to return in a single call. Use this
    # value to control pagination together with `NextToken`. If you omit
    # this parameter, the service applies a default page size and returns
    # the remaining results on subsequent pages.
    member max_results : ::Int32, "MaxResults"

    # A pagination token returned by a previous call. Pass it in a
    # subsequent call to retrieve the next page of results. Omit it on the
    # first call.
    member next_token : ::String, "NextToken"

    # An optional free-text query string matched against opportunity fields.
    # When provided together with `Filter`, both narrow the result set.
    member keyword : ::String, "Keyword"

    # A recursive, structured filter tree. Each node is either a boolean
    # combinator (`AndAllFilters`, `OrAllFilters`, or `NotFilter`) or a leaf
    # predicate (a single comparison such as `EqualsTo`). When provided
    # together with `Keyword`, both narrow the result set.
    member filter : AWS::PartnerCentralSelling::OpportunitySearchFilter, "Filter"

    # Specifies the field and direction used to sort the search results.
    member sort : AWS::PartnerCentralSelling::OpportunitySearchSort, "Sort"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", max_results="
      @max_results.inspect(io)
      io << ", next_token="
      @next_token.inspect(io)
      io << ", keyword="
      io << "[REDACTED]"
      io << ", filter="
      io << "[REDACTED]"
      io << ", sort="
      @sort.inspect(io)
      io << ">"
    end
  end

  # Contains the response that the `SearchOpportunities` action returns.
  class SearchOpportunitiesResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # An array of curated summary views, one for each opportunity that
    # matches the request criteria.
    member opportunity_search_summaries : ::Array(AWS::PartnerCentralSelling::OpportunitySearchSummary), "OpportunitySearchSummaries", required: true

    # A pagination token for retrieving the next set of results. Pass this
    # token in a subsequent call to get the next page. The response includes
    # this token only when additional result pages are available.
    member next_token : ::String, "NextToken"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " opportunity_search_summaries="
      io << "[REDACTED]"
      io << ", next_token="
      @next_token.inspect(io)
      io << ">"
    end
  end

  # An object that contains the details of the sender-provided contact
  # person for the `EngagementInvitation`.
  class SenderContact
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The sender-provided contact's email address associated with the
    # `EngagementInvitation`.
    member email : ::String, "Email", required: true

    # The sender-provided contact's last name associated with the
    # `EngagementInvitation`.
    member first_name : ::String, "FirstName"

    # The sender-provided contact's first name associated with the
    # `EngagementInvitation`.
    member last_name : ::String, "LastName"

    # The sender-provided contact's title (job title or role) associated
    # with the `EngagementInvitation`.
    member business_title : ::String, "BusinessTitle"

    # The sender-provided contact's phone number associated with the
    # `EngagementInvitation`.
    member phone : ::String, "Phone"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " email="
      io << "[REDACTED]"
      io << ", first_name="
      io << "[REDACTED]"
      io << ", last_name="
      io << "[REDACTED]"
      io << ", business_title="
      io << "[REDACTED]"
      io << ", phone="
      io << "[REDACTED]"
      io << ">"
    end
  end

  struct ServiceQuotaExceededExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes which quota the request exceeded.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This error occurs when the request would cause a service quota to be
  # exceeded. Service quotas represent the maximum allowed use of a specific
  # resource, and this error indicates that the request would surpass that
  # limit.
  #
  # Suggested action: Review the
  # [Quotas](https://docs.aws.amazon.com/partner-central/latest/selling-api/quotas.html)
  # for the resource, and either reduce usage or request a quota increase.
  class ServiceQuotaExceededException < ServiceError
    json_error ServiceQuotaExceededExceptionPayload, message: message, message_key: "Message"
  end

  # Specifies a customer's procurement terms details. Required only for
  # partners in eligible programs.
  class SoftwareRevenue
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the customer's intended payment type agreement or
    # procurement method to acquire the solution or service outlined in the
    # `Opportunity`.
    member delivery_model : (AWS::PartnerCentralSelling::RevenueModel | ::String), "DeliveryModel", converter: AWS::PartnerCentralSelling::Converters::RevenueModel

    # Specifies the payment value (amount and currency).
    member value : AWS::PartnerCentralSelling::MonetaryValue, "Value"

    # Specifies the `Opportunity`'s customer engagement start date for the
    # contract's effectiveness.
    member effective_date : ::String, "EffectiveDate"

    # Specifies the expiration date for the contract between the customer
    # and Amazon Web Services partner. It signifies the termination date of
    # the agreed-upon engagement period between both parties.
    member expiration_date : ::String, "ExpirationDate"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " delivery_model="
      @delivery_model.inspect(io)
      io << ", value="
      io << "[REDACTED]"
      io << ", effective_date="
      @effective_date.inspect(io)
      io << ", expiration_date="
      @expiration_date.inspect(io)
      io << ">"
    end
  end

  # Specifies minimal information for the solution offered to solve the
  # customer's business problem.
  class SolutionBase
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the solution is hosted, either `AWS` or
    # `Sandbox`. This helps partners differentiate between live solutions
    # and those in testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Enables the association of solutions (offerings) to opportunities.
    member id : ::String, "Id", required: true

    # **Required.**
    # Specifies the solution name.
    member name : ::String, "Name", required: true

    # **Required.**
    # Specifies the solution's current status, which indicates its state in
    # the system. Valid values: `Active` | `Inactive` | `Draft`. The status
    # helps partners and Amazon Web Services track the solution's lifecycle
    # and availability. Filter for `Active` solutions for association to an
    # opportunity.
    member status : (AWS::PartnerCentralSelling::SolutionStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::SolutionStatus, required: true

    # **Required.**
    # Specifies the solution category, which helps to categorize and
    # organize the solutions partners offer. Valid values: `Software
    # Product` | `Consulting Service` | `Hardware Product` | `Communications
    # Product` | `Professional Service` | `Managed Service` | `Value-Added
    # Resale Amazon Web Services Service` | `Distribution Service` |
    # `Training Service` | `Merger and Acquisition Advising Service`.
    member category : ::String, "Category", required: true

    # **Required.**
    # Indicates the solution creation date. This is useful to track and
    # audit.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # The SolutionBase structure provides essential information about a
    # solution.
    member arn : ::String, "Arn"

    # The Amazon Resource Name (ARN) of the AWS Marketplace solution
    # associated with this partner solution.
    member aws_marketplace_solution_arn : ::String, "AwsMarketplaceSolutionArn"

    define_shape_methods
  end

  # Configures the solutions' response sorting that enables partners to
  # order solutions based on specified attributes.
  class SolutionSort
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the sorting order, either `Ascending` or `Descending`. The
    # default is `Descending`.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder, required: true

    # **Required.**
    # Specifies the attribute to sort by, such as `Name`, `CreatedDate`, or
    # `Status`.
    member sort_by : (AWS::PartnerCentralSelling::SolutionSortName | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::SolutionSortName, required: true

    define_shape_methods
  end

  # The name of the field that sorts a list of solutions.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SolutionSortName, SolutionSortName,
    {Identifier, "Identifier", ""},
    {Name, "Name", ""},
    {Status, "Status", ""},
    {Category, "Category", ""},
    {Createddate, "CreatedDate", ""},
  )

  # The status of a partner solution. `Active` means the solution is
  # available, `Inactive` means it is no longer available, and `Draft` means
  # it isn't published yet.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SolutionStatus, SolutionStatus,
    {Active, "Active", ""},
    {Inactive, "Inactive", ""},
    {Draft, "Draft", ""},
  )

  # The name of the field that sorts a list of resource snapshot jobs. The
  # only valid value is `CreatedDate`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SortBy, SortBy,
    {CreatedDate, "CreatedDate", ""},
  )

  # Defines the sorting parameters for listing resource snapshot jobs. This
  # structure allows you to specify the field to sort by and the order of
  # sorting.
  class SortObject
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Specifies the field by which to sort the resource snapshot jobs.
    member sort_by : (AWS::PartnerCentralSelling::SortBy | ::String), "SortBy", converter: AWS::PartnerCentralSelling::Converters::SortBy

    # Determines the order in which the sorted results are presented.
    member sort_order : (AWS::PartnerCentralSelling::SortOrder | ::String), "SortOrder", converter: AWS::PartnerCentralSelling::Converters::SortOrder

    define_shape_methods
  end

  # The direction of a sort. Valid values are `ASCENDING` and `DESCENDING`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SortOrder, SortOrder,
    {Ascending, "ASCENDING", ""},
    {Descending, "DESCENDING", ""},
  )

  # The fields that you can sort customer accounts by.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::SortableField, SortableField,
    {CompanyName, "COMPANY_NAME", "Sort by the customer company name."},
    {CreatedDate, "CREATED_DATE", "Sort by the date when the customer account was created."},
    {LastModifiedDate, "LAST_MODIFIED_DATE", "Sort by the date when the customer account was last modified."},
    {MarketplaceEngagementScore, "MARKETPLACE_ENGAGEMENT_SCORE", "Sort by the AWS Marketplace engagement score. Scores sort in the order\n`High`, `Medium`, `Low`, with accounts that have no score last."},
    {SolutionScore, "SOLUTION_SCORE", "Sort by the score of the recommended solution. Scores sort in the order\n`High`, `Medium`, `Low`, with accounts that have no score last."},
  )

  # The stage of an opportunity in its lifecycle.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::Stage, Stage,
    {Prospect, "Prospect", ""},
    {Qualified, "Qualified", ""},
    {TechnicalValidation, "Technical Validation", ""},
    {BusinessValidation, "Business Validation", ""},
    {Committed, "Committed", ""},
    {Launched, "Launched", ""},
    {ClosedLost, "Closed Lost", ""},
  )

  # Information about start customer account bulk job request.
  class StartCustomerAccountBulkJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies a unique, case-sensitive identifier that you provide to make
    # the request idempotent. If you retry a request with the same token,
    # the operation returns the original job instead of starting another
    # one.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Specifies the location of the file that contains the customer accounts
    # to create.
    member file_uri : ::String, "FileUri", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", file_uri="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Information about start customer account bulk job response.
  class StartCustomerAccountBulkJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the bulk job.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the bulk job.
    member id : ::String, "Id", required: true

    # **Required.**
    # The current status of the bulk job.
    member status : (AWS::PartnerCentralSelling::BulkJobStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::BulkJobStatus, required: true

    # **Required.**
    # The date and time when the bulk job was created.
    member created_at : ::Time, "CreatedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  # Contains the request parameters for the
  # `StartEngagementByAcceptingInvitationTask` operation.
  class StartEngagementByAcceptingInvitationTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the task. Use `AWS` for production
    # engagements and `Sandbox` for testing scenarios.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier provided by the client that helps
    # to ensure the idempotency of the request. This can be a random or
    # meaningful string but must be unique for each request.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Specifies the unique identifier of the `EngagementInvitation` to be
    # accepted. Providing the correct identifier helps ensure that the
    # correct engagement is processed.
    member identifier : ::String, "Identifier", required: true

    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the response that the
  # `StartEngagementByAcceptingInvitationTask` action returns.
  class StartEngagementByAcceptingInvitationTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task, used to track the task’s
    # progress.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the task, used for tracking and
    # managing the task within AWS.
    member task_arn : ::String, "TaskArn"

    # The timestamp indicating when the task was initiated. The format
    # follows RFC 3339 section 5.6.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # Indicates the current status of the task.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # If the task fails, this field contains a detailed message describing
    # the failure and possible recovery steps.
    member message : ::String, "Message"

    # Indicates the reason for task failure using an enumerated code.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # Returns the original opportunity identifier passed in the request.
    # This is the unique identifier for the opportunity.
    member opportunity_id : ::String, "OpportunityId"

    # The identifier of the Resource Snapshot Job created as part of this
    # task.
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # Returns the identifier of the engagement invitation that was accepted
    # and used to create the opportunity.
    member engagement_invitation_id : ::String, "EngagementInvitationId"

    define_shape_methods
  end

  # Contains the request parameters for the
  # `StartEngagementFromOpportunityTask` operation.
  class StartEngagementFromOpportunityTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the engagement is tracked. Acceptable
    # values include `AWS` for production and `Sandbox` for testing
    # environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique token provided by the client to help ensure the idempotency
    # of the request. It helps prevent the same task from being performed
    # multiple times.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The unique identifier of the opportunity from which the engagement
    # task is to be initiated. This helps ensure that the task is applied to
    # the correct opportunity.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # Specifies the level of AWS involvement for the opportunity. The value
    # includes the involvement type and the visibility of that involvement.
    member aws_submission : AWS::PartnerCentralSelling::AwsSubmission, "AwsSubmission", required: true

    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the response that the `StartEngagementFromOpportunityTask`
  # action returns.
  class StartEngagementFromOpportunityTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task, used to track the task’s
    # progress. This value follows a specific pattern: `^oit-[0-9a-z]{13}$`.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the task, used for tracking and
    # managing the task within AWS.
    member task_arn : ::String, "TaskArn"

    # The timestamp indicating when the task was initiated. The format
    # follows RFC 3339 section 5.6.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # Indicates the current status of the task. Valid values include
    # `IN_PROGRESS`, `COMPLETE`, and `FAILED`.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # If the task fails, this field contains a detailed message describing
    # the failure and possible recovery steps.
    member message : ::String, "Message"

    # Indicates the reason for task failure using an enumerated code.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # Returns the original opportunity identifier passed in the request,
    # which is the unique identifier for the opportunity created in the
    # partner’s system.
    member opportunity_id : ::String, "OpportunityId"

    # The identifier of the resource snapshot job created to add the
    # opportunity resource snapshot to the Engagement. Only populated if
    # TaskStatus is COMPLETE
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # The identifier of the newly created Engagement. Only populated if
    # TaskStatus is COMPLETE.
    member engagement_id : ::String, "EngagementId"

    # The identifier of the new Engagement invitation. Only populated if
    # TaskStatus is COMPLETE.
    member engagement_invitation_id : ::String, "EngagementInvitationId"

    define_shape_methods
  end

  # Specifies the input file location, file format, and client token for
  # starting an opportunity bulk job.
  class StartOpportunityBulkJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique, case-sensitive identifier that you provide to ensure the
    # operation completes no more than one time. If this token matches a
    # previous request with the same parameters, the operation returns the
    # `JobId` of the original job. If you reuse the token with different
    # parameters, the request fails with a `ConflictException`.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # Specifies the location of the CSV file that contains the opportunities
    # to create or update. Use one of the following:
    #
    # - An `s3://` URI of a file that you uploaded to Partner Central for
    #   your account. You can add only the `versionId` query parameter.
    # - An `https://` presigned Amazon S3 URL
    #
    # The file must be a plain-text CSV file no larger than 100 MB.
    member file_uri : ::String, "FileURI", required: true

    # **Required.**
    # Specifies the format of the input file. The only supported value is
    # `CSV`.
    member file_format : (AWS::PartnerCentralSelling::BulkFileFormat | ::String), "FileFormat", converter: AWS::PartnerCentralSelling::Converters::BulkFileFormat, required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", client_token="
      @client_token.inspect(io)
      io << ", file_uri="
      io << "[REDACTED]"
      io << ", file_format="
      @file_format.inspect(io)
      io << ">"
    end
  end

  # The response to a request to start an opportunity bulk job.
  class StartOpportunityBulkJobResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the bulk job. Use it with the other
    # opportunity bulk job operations.
    member job_id : ::String, "JobId", required: true

    define_shape_methods
  end

  # Contains the request parameters for the
  # `StartOpportunityFromEngagementTask` operation.
  class StartOpportunityFromEngagementTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the opportunity creation task is
    # executed. Acceptable values include `AWS` for production and `Sandbox`
    # for testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # A unique token provided by the client to help ensure the idempotency
    # of the request. It helps prevent the same task from being performed
    # multiple times.
    member client_token : ::String, "ClientToken", required: true

    # **Required.**
    # The unique identifier of the engagement from which the opportunity
    # creation task is to be initiated. This helps ensure that the task is
    # applied to the correct engagement.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # The unique identifier of the engagement context from which to create
    # the opportunity. This specifies the specific contextual information
    # within the engagement that will be used for opportunity creation.
    member context_identifier : ::String, "ContextIdentifier", required: true

    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags"

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Contains the response that the `StartOpportunityFromEngagementTask`
  # action returns.
  class StartOpportunityFromEngagementTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The unique identifier of the task, used to track the task's progress.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the task, used for tracking and
    # managing the task within AWS.
    member task_arn : ::String, "TaskArn"

    # The timestamp indicating when the task was initiated. The format
    # follows RFC 3339 section 5.6.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter

    # Indicates the current status of the task.
    member task_status : (AWS::PartnerCentralSelling::TaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::TaskStatus

    # If the task fails, this field contains a detailed message describing
    # the failure and possible recovery steps.
    member message : ::String, "Message"

    # Indicates the reason for task failure using an enumerated code.
    member reason_code : (AWS::PartnerCentralSelling::ReasonCode | ::String), "ReasonCode", converter: AWS::PartnerCentralSelling::Converters::ReasonCode

    # The unique identifier of the opportunity created as a result of the
    # task. This field is populated when the task is completed successfully.
    member opportunity_id : ::String, "OpportunityId"

    # The identifier of the resource snapshot job created as part of the
    # opportunity creation process.
    member resource_snapshot_job_id : ::String, "ResourceSnapshotJobId"

    # The unique identifier of the engagement from which the opportunity was
    # created.
    member engagement_id : ::String, "EngagementId"

    # The unique identifier of the engagement context used to create the
    # opportunity.
    member context_id : ::String, "ContextId"

    define_shape_methods
  end

  # Represents the request structure for starting a prospecting task.
  # Includes up to 100 engagement identifiers and a task name. Uses
  # `ClientToken` to ensure idempotency.
  class StartProspectingFromEngagementTaskRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog in which the task is initiated. Specify `AWS`
    # for production environments and `Sandbox` for testing and development
    # purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The list of engagement identifiers to include in this prospecting
    # task. Each identifier must correspond to an existing engagement in the
    # specified catalog. Maximum of 100 identifiers per task.
    member identifiers : ::Array(::String), "Identifiers", required: true

    # **Required.**
    # A descriptive name for the task. This name helps identify the task in
    # list and get operations. The name must contain 1 to 128 characters.
    member task_name : ::String, "TaskName", required: true

    # **Required.**
    # A unique, case-sensitive identifier provided by the client to ensure
    # idempotency. Making the same request with the same `ClientToken`
    # returns the same response without creating a duplicate task.
    member client_token : ::String, "ClientToken", required: true

    define_shape_methods

    def refresh_idempotency_tokens! : Nil
      @client_token ||= ::AWS::Core.idempotency_token_generator.call
    end
  end

  # Represents the response structure returned when a prospecting task is
  # successfully submitted. Contains the task identifier, ARN, and initial
  # status. Uses `TaskId` with `GetProspectingFromEngagementTask` to poll
  # for completion.
  class StartProspectingFromEngagementTaskResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of engagement identifiers that were accepted into the task
    # queue for processing. This list matches the identifiers provided in
    # the request.
    member identifiers : ::Array(::String), "Identifiers", required: true

    # **Required.**
    # The task name from the request.
    member task_name : ::String, "TaskName", required: true

    # **Required.**
    # The timestamp indicating when the task was initiated. The format
    # follows ISO 8601 date-time notation.
    member start_time : ::Time, "StartTime", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The current status of the task. Possible values: `PENDING` (waiting to
    # run), `IN_PROGRESS` (actively processing), `COMPLETED` (successfully
    # processed), and `FAILED` (unrecoverable error).
    member task_status : (AWS::PartnerCentralSelling::ProspectingTaskStatus | ::String), "TaskStatus", converter: AWS::PartnerCentralSelling::Converters::ProspectingTaskStatus, required: true

    # A message providing additional context about the task's current state.
    # When the task fails, this field contains a detailed description of the
    # failure and suggested recovery steps. This field is only populated for
    # tasks in a failed state.
    member message : ::String, "Message"

    # An enumerated code identifying the reason for task failure. This field
    # is only populated when the task has failed. Use the corresponding
    # `Message` field for a human-readable description of the failure.
    member reason_code : ::String, "ReasonCode"

    # The unique identifier assigned to this task. Use this identifier with
    # `GetProspectingFromEngagementTask` to retrieve task details and check
    # status.
    member task_id : ::String, "TaskId"

    # The Amazon Resource Name (ARN) of the task. The ARN uniquely
    # identifies the task across AWS and can be used for resource-level IAM
    # policies.
    member task_arn : ::String, "TaskArn"

    define_shape_methods
  end

  # Contains the request parameters for the `StartResourceSnapshotJob`
  # operation.
  class StartResourceSnapshotJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Starts the request from the production AWS environment.
    # - Sandbox: Starts the request from a sandbox environment used for
    #   testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The identifier of the resource snapshot job to start.
    member resource_snapshot_job_identifier : ::String, "ResourceSnapshotJobIdentifier", required: true

    define_shape_methods
  end

  # Contains the request parameters for the `StopResourceSnapshotJob`
  # operation.
  class StopResourceSnapshotJobRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Stops the request from the production AWS environment.
    # - Sandbox: Stops the request from a sandbox environment used for
    #   testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The identifier of the job to stop.
    member resource_snapshot_job_identifier : ::String, "ResourceSnapshotJobIdentifier", required: true

    define_shape_methods
  end

  # Contains the request parameters for the `SubmitOpportunity` operation.
  class SubmitOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog related to the request. Valid values are:
    #
    # - AWS: Submits the opportunity request from the production AWS
    #   environment.
    # - Sandbox: Submits the opportunity request from a sandbox environment
    #   used for testing or development purposes.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The identifier of the Opportunity previously created by partner and
    # needs to be submitted.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # Specifies the level of AWS sellers' involvement on the opportunity.
    # Valid values:
    #
    # - `Co-sell`: Indicates the user wants to co-sell with AWS. Share the
    #   opportunity with AWS to receive deal assistance and support.
    # - `For Visibility Only`: Indicates that the user does not need support
    #   from AWS Sales Rep. Share this opportunity with AWS for visibility
    #   only, you will not receive deal assistance and support.
    member involvement_type : (AWS::PartnerCentralSelling::SalesInvolvementType | ::String), "InvolvementType", converter: AWS::PartnerCentralSelling::Converters::SalesInvolvementType, required: true

    # Determines whether to restrict visibility of the opportunity from AWS
    # sales. Default value is Full. Valid values:
    #
    # - `Full`: The opportunity is fully visible to AWS sales.
    # - `Limited`: The opportunity has restricted visibility to AWS sales.
    member visibility : (AWS::PartnerCentralSelling::Visibility | ::String), "Visibility", converter: AWS::PartnerCentralSelling::Converters::Visibility

    define_shape_methods
  end

  # The key-value pair assigned to a specified resource.
  class Tag
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The key in the tag.
    member key : ::String, "Key", required: true

    # **Required.**
    # The value in the tag.
    member value : ::String, "Value", required: true

    define_shape_methods
  end

  # Contains the request parameters for the `TagResource` operation.
  class TagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to tag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # A map of the key-value pairs of the tag or tags to assign.
    member tags : ::Array(AWS::PartnerCentralSelling::Tag), "Tags", required: true

    define_shape_methods
  end

  # Contains the response of the `TagResource` operation. The response has
  # no members.
  class TagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Filters opportunities based on their target close date.
  class TargetCloseDateFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # Filters opportunities with a target close date after this date. Use
    # the `YYYY-MM-DD` format.
    member after_target_close_date : ::String, "AfterTargetCloseDate"

    # Filters opportunities with a target close date before this date. Use
    # the `YYYY-MM-DD` format.
    member before_target_close_date : ::String, "BeforeTargetCloseDate"

    define_shape_methods
  end

  # The status of a task. `IN_PROGRESS` means the task is still running,
  # `COMPLETE` means it finished successfully, and `FAILED` means it
  # encountered an error.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::TaskStatus, TaskStatus,
    {InProgress, "IN_PROGRESS", ""},
    {Complete, "COMPLETE", ""},
    {Failed, "FAILED", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A message that describes why the service throttled the request.
    member message : ::String, "Message"

    define_shape_methods
  end

  # This error occurs when there are too many requests sent. Review the
  # provided quotas and adapt your usage to avoid throttling.
  #
  # This error occurs when there are too many requests sent. Review the
  # provided
  # [Quotas](https://docs.aws.amazon.com/partner-central/latest/selling-api/quotas.html)
  # and retry after the provided delay.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "Message"
  end

  # Contains the request parameters for the `UntagResource` operation.
  class UntagResourceRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the resource that you want to untag.
    member resource_arn : ::String, "ResourceArn", required: true

    # **Required.**
    # The keys of the key-value pairs for the tag or tags you want to remove
    # from the specified resource.
    member tag_keys : ::Array(::String), "TagKeys", required: true

    define_shape_methods
  end

  # Contains the response of the `UntagResource` operation. The response has
  # no members.
  class UntagResourceResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    define_shape_methods
  end

  # Information about update customer account request.
  class UpdateCustomerAccountRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog for the request. Valid values:
    #
    # - `AWS`: Production.
    # - `Sandbox`: Testing environments.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # Specifies the ARN or the identifier of the customer account.
    member identifier : ::String, "Identifier", required: true

    # **Required.**
    # Specifies the complete, updated details of the customer. These details
    # replace the existing details on the customer account.
    member account : AWS::PartnerCentralSelling::CustomerAccountData, "Account", required: true

    # Specifies your own identifier for the customer account, such as the
    # account ID in your CRM system. Use it to correlate the customer
    # account with your records.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    # **Required.**
    # Specifies the `LastModifiedDate` of the customer account as you last
    # read it. If it doesn't match the current value, the request fails with
    # a `ConflictException`.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", account="
      io << "[REDACTED]"
      io << ", partner_account_identifier="
      @partner_account_identifier.inspect(io)
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ">"
    end
  end

  # Information about update customer account response.
  class UpdateCustomerAccountResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The Amazon Resource Name (ARN) of the customer account.
    member arn : ::String, "Arn", required: true

    # **Required.**
    # The unique identifier of the customer account.
    member id : ::String, "Id", required: true

    # **Required.**
    # The enrichment status of the customer account.
    member status : (AWS::PartnerCentralSelling::EnrichmentStatus | ::String), "Status", converter: AWS::PartnerCentralSelling::Converters::EnrichmentStatus, required: true

    # **Required.**
    # The catalog that the customer account belongs to.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The date and time when the customer account was created.
    member created_date : ::Time, "CreatedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The date and time when the customer account was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # Your own identifier for the customer account, if you provided one.
    member partner_account_identifier : ::String, "PartnerAccountIdentifier"

    define_shape_methods
  end

  # Represents the updated payload of an engagement context. The structure of
  # this payload varies based on the context type being updated.
  module UpdateEngagementContextPayload
    module Readers
      define_variant_readers(
        {as_lead, Variants::Lead, AWS::PartnerCentralSelling::UpdateLeadContext},
        {as_customer_project, Variants::CustomerProject, AWS::PartnerCentralSelling::CustomerProjectsContext},
        {as_prospecting_result, Variants::ProspectingResult, AWS::PartnerCentralSelling::ProspectingResult},
      )
    end

    class Unknown
      include Core::TaggedUnion::UnknownMember
      include Readers
    end

    module Variants
      # Contains updated information about a lead when the context type is
      # "Lead". This field is present only when updating a lead context within
      # the engagement.
      class Lead
        getter value : AWS::PartnerCentralSelling::UpdateLeadContext

        def initialize(@value : AWS::PartnerCentralSelling::UpdateLeadContext)
        end

        include Readers
        override_variant_reader(as_lead, AWS::PartnerCentralSelling::UpdateLeadContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::UpdateLeadContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains the updated details of a customer project when the context
      # type is `CustomerProject`.
      class CustomerProject
        getter value : AWS::PartnerCentralSelling::CustomerProjectsContext

        def initialize(@value : AWS::PartnerCentralSelling::CustomerProjectsContext)
        end

        include Readers
        override_variant_reader(as_customer_project, AWS::PartnerCentralSelling::CustomerProjectsContext)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::CustomerProjectsContext.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end

      # Contains updated prospecting result data when the context type is
      # "ProspectingResult". This field includes enriched data and insights
      # that the system generates when a partner runs an autonomous
      # prospecting job on leads.
      class ProspectingResult
        getter value : AWS::PartnerCentralSelling::ProspectingResult

        def initialize(@value : AWS::PartnerCentralSelling::ProspectingResult)
        end

        include Readers
        override_variant_reader(as_prospecting_result, AWS::PartnerCentralSelling::ProspectingResult)

        def self.new(pull : ::JSON::PullParser)
          new(AWS::PartnerCentralSelling::ProspectingResult.new(pull))
        end

        def to_json(json : ::JSON::Builder)
          value.to_json(json)
        end
      end
    end

    alias Type = Variants::Lead | Variants::CustomerProject | Variants::ProspectingResult | Unknown

    define_variant_factories(
      {lead, Lead, AWS::PartnerCentralSelling::UpdateLeadContext},
      {customer_project, CustomerProject, AWS::PartnerCentralSelling::CustomerProjectsContext},
      {prospecting_result, ProspectingResult, AWS::PartnerCentralSelling::ProspectingResult},
    )

    def self.from_json(pull : ::JSON::PullParser) : Type
      # Exactly one member must be set (Smithy unions). Null members and
      # awsJson's `__type` key don't count.
      value : Type? = nil
      pull.read_object do |union_tag|
        if pull.kind.null?
          pull.read_null
          next
        end
        if union_tag == "__type"
          pull.skip
          next
        end
        parsed = case union_tag
                 when "Lead"              then Variants::Lead.new(pull)
                 when "CustomerProject"   then Variants::CustomerProject.new(pull)
                 when "ProspectingResult" then Variants::ProspectingResult.new(pull)
                 else                          Unknown.new(pull)
                 end
        unless value.nil?
          raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
            "UpdateEngagementContextPayload",
            "multiple non-null members on the wire (second key: #{union_tag.inspect})",
          )
        end
        value = parsed
      end
      if value.nil?
        raise ::AWS::Core::TaggedUnion::MalformedUnionPayloadError.new(
          "UpdateEngagementContextPayload",
          "no non-null member on the wire (Smithy requires exactly one)",
        )
      end
      value.not_nil!
    end

    def self.from_json(string_or_io : String | IO) : Type
      from_json(::JSON::PullParser.new(string_or_io))
    end

    def self.to_json(value : Type, json : ::JSON::Builder)
      json.object do
        tag = case value
              in Variants::Lead              then "Lead"
              in Variants::CustomerProject   then "CustomerProject"
              in Variants::ProspectingResult then "ProspectingResult"
              in Unknown
                # The hook runs before the raise.
                ::AWS::Core::ForwardCompat.on_unknown_union_serialize.try(&.call("PartnerCentralSelling::UpdateEngagementContextPayload::Unknown"))
                raise Core::TaggedUnion::UnknownMemberSerializationAttemptException.new
              end
        json.field(tag, value)
      end
    end

    def self.to_json(value : Type) : String
      ::JSON.build { |json| to_json(value, json) }
    end

    module JSONArrayConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Array(Type)
        arr = [] of Type
        pull.read_array { arr << ::AWS::PartnerCentralSelling::UpdateEngagementContextPayload.from_json(pull) }
        arr
      end

      def self.to_json(value : ::Array(Type), json : ::JSON::Builder)
        json.array do
          value.each { |__v| ::AWS::PartnerCentralSelling::UpdateEngagementContextPayload.to_json(__v, json) }
        end
      end
    end

    module JSONHashValueConverter
      def self.from_json(pull : ::JSON::PullParser) : ::Hash(::String, Type)
        h = {} of ::String => Type
        pull.read_object do |__k|
          h[__k] = ::AWS::PartnerCentralSelling::UpdateEngagementContextPayload.from_json(pull)
        end
        h
      end

      def self.to_json(value : ::Hash(::String, Type), json : ::JSON::Builder)
        json.object do
          value.each { |__k, __v| json.field(__k) { ::AWS::PartnerCentralSelling::UpdateEngagementContextPayload.to_json(__v, json) } }
        end
      end
    end
  end

  # Contains the request parameters for the `UpdateEngagementContext`
  # operation.
  class UpdateEngagementContextRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the engagement context update
    # request. This field takes a string value from a predefined list: `AWS`
    # or `Sandbox`. The catalog determines which environment the engagement
    # context is updated in.
    member catalog : ::String, "Catalog", required: true

    # **Required.**
    # The unique identifier of the `Engagement` containing the context to be
    # updated. This parameter ensures the context update is applied to the
    # correct engagement.
    member engagement_identifier : ::String, "EngagementIdentifier", required: true

    # **Required.**
    # The unique identifier of the specific engagement context to be
    # updated. This ensures that the correct context within the engagement
    # is modified.
    member context_identifier : ::String, "ContextIdentifier", required: true

    # **Required.**
    # The timestamp when the engagement was last modified, used for
    # optimistic concurrency control. This helps prevent conflicts when
    # multiple users attempt to update the same engagement simultaneously.
    member engagement_last_modified_at : ::Time, "EngagementLastModifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Specifies the type of context being updated within the engagement.
    # This field determines the structure and content of the context payload
    # being modified.
    member type_ : (AWS::PartnerCentralSelling::EngagementContextType | ::String), "Type", converter: AWS::PartnerCentralSelling::Converters::EngagementContextType, required: true

    # **Required.**
    # Contains the updated contextual information for the engagement. The
    # structure of this payload varies based on the context type specified
    # in the Type field.
    member payload : AWS::PartnerCentralSelling::UpdateEngagementContextPayload::Type, "Payload", converter: AWS::PartnerCentralSelling::UpdateEngagementContextPayload, required: true

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", engagement_identifier="
      @engagement_identifier.inspect(io)
      io << ", context_identifier="
      @context_identifier.inspect(io)
      io << ", engagement_last_modified_at="
      @engagement_last_modified_at.inspect(io)
      io << ", type_="
      @type_.inspect(io)
      io << ", payload="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `UpdateEngagementContext` action returns.
  class UpdateEngagementContextResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The unique identifier of the engagement that was updated.
    member engagement_id : ::String, "EngagementId", required: true

    # **Required.**
    # The Amazon Resource Name (ARN) of the updated engagement.
    member engagement_arn : ::String, "EngagementArn", required: true

    # **Required.**
    # The timestamp when the engagement context was last modified.
    member engagement_last_modified_at : ::Time, "EngagementLastModifiedAt", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # The unique identifier of the engagement context that was updated.
    member context_id : ::String, "ContextId", required: true

    define_shape_methods
  end

  # Updates the context information for a lead with qualification status,
  # customer details, and interaction data.
  class UpdateLeadContext
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Updated customer information associated with the lead.
    member customer : AWS::PartnerCentralSelling::LeadCustomer, "Customer", required: true

    # The updated qualification status of the lead.
    member qualification_status : ::String, "QualificationStatus", default: "Unqualified"

    # Updated interaction details for the lead context.
    member interaction : AWS::PartnerCentralSelling::LeadInteraction, "Interaction"

    # Insights that AI generates and associates with the lead. These
    # insights provide automated analysis to help partners assess the lead
    # quality and readiness.
    member insights : AWS::PartnerCentralSelling::LeadInsights, "Insights"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " customer="
      io << "[REDACTED]"
      io << ", qualification_status="
      @qualification_status.inspect(io)
      io << ", interaction="
      io << "[REDACTED]"
      io << ", insights="
      @insights.inspect(io)
      io << ">"
    end
  end

  # Contains the request parameters for the `UpdateOpportunity` operation.
  class UpdateOpportunityRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the catalog associated with the request. This field takes a
    # string value from a predefined list: `AWS` or `Sandbox`. The catalog
    # determines which environment the opportunity is updated in. Use `AWS`
    # to update real opportunities in the production environment, and
    # `Sandbox` for testing in secure, isolated environments. When you use
    # the `Sandbox` catalog, it allows you to simulate and validate your
    # interactions with Amazon Web Services services without affecting live
    # data or operations.
    member catalog : ::String, "Catalog", required: true

    # Identifies the type of support the partner needs from Amazon Web
    # Services.
    #
    # Valid values:
    #
    # - Cosell—Architectural Validation: Confirmation from Amazon Web
    #   Services that the partner's proposed solution architecture is
    #   aligned with Amazon Web Services best practices and poses minimal
    #   architectural risks.
    # - Cosell—Business Presentation: Request Amazon Web Services seller's
    #   participation in a joint customer presentation.
    # - Cosell—Competitive Information: Access to Amazon Web Services
    #   competitive resources and support for the partner's proposed
    #   solution.
    # - Cosell—Pricing Assistance: Connect with an AWS seller for support
    #   situations where a partner may be receiving an upfront discount on a
    #   service (for example: EDP deals).
    # - Cosell—Technical Consultation: Connection with an Amazon Web
    #   Services Solutions Architect to address the partner's questions
    #   about the proposed solution.
    # - Cosell—Total Cost of Ownership Evaluation: Assistance with quoting
    #   different cost savings of proposed solutions on Amazon Web Services
    #   versus on-premises or a traditional hosting environment.
    # - Cosell—Deal Support: Request Amazon Web Services seller's support
    #   to progress the opportunity (for example: joint customer call,
    #   strategic positioning).
    # - Cosell—Support for Public Tender/RFx: Opportunity related to the
    #   public sector where the partner needs RFx support from Amazon Web
    #   Services.
    member primary_needs_from_aws : ::Array((AWS::PartnerCentralSelling::PrimaryNeedFromAws | ::String)), "PrimaryNeedsFromAws", converter: ::JSON::ArrayConverter(AWS::PartnerCentralSelling::Converters::PrimaryNeedFromAws)

    # Specifies if the opportunity is associated with national security
    # concerns. This flag is only applicable when the industry is
    # `Government`. For national-security-related opportunities, validation
    # and compliance rules may apply, impacting the opportunity's visibility
    # and processing.
    member national_security : (AWS::PartnerCentralSelling::NationalSecurity | ::String), "NationalSecurity", converter: AWS::PartnerCentralSelling::Converters::NationalSecurity

    # Specifies the opportunity's unique identifier in the partner's CRM
    # system. This value is essential to track and reconcile because it's
    # included in the outbound payload sent back to the partner.
    member partner_opportunity_identifier : ::String, "PartnerOpportunityIdentifier"

    # Specifies details of the customer associated with the `Opportunity`.
    member customer : AWS::PartnerCentralSelling::Customer, "Customer"

    # An object that contains project details summary for the `Opportunity`.
    member project : AWS::PartnerCentralSelling::Project, "Project"

    # Specifies the opportunity type as a renewal, new, or expansion.
    #
    # Opportunity types:
    #
    # - New opportunity: Represents a new business opportunity with a
    #   potential customer that's not previously engaged with your solutions
    #   or services.
    # - Renewal opportunity: Represents an opportunity to renew an existing
    #   contract or subscription with a current customer, ensuring
    #   continuity of service.
    # - Expansion opportunity: Represents an opportunity to expand the scope
    #   of an existing contract or subscription, either by adding new
    #   services or increasing the volume of existing services for a current
    #   customer.
    member opportunity_type : (AWS::PartnerCentralSelling::OpportunityType | ::String), "OpportunityType", converter: AWS::PartnerCentralSelling::Converters::OpportunityType

    # An object that contains marketing details for the `Opportunity`.
    member marketing : AWS::PartnerCentralSelling::Marketing, "Marketing"

    # Specifies details of a customer's procurement terms. Required only for
    # partners in eligible programs.
    member software_revenue : AWS::PartnerCentralSelling::SoftwareRevenue, "SoftwareRevenue"

    # **Required.**
    # `DateTime` when the opportunity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    # **Required.**
    # Read-only, system generated `Opportunity` unique identifier.
    member identifier : ::String, "Identifier", required: true

    # An object that contains lifecycle details for the `Opportunity`.
    member life_cycle : AWS::PartnerCentralSelling::LifeCycle, "LifeCycle"

    define_shape_methods

    def inspect(io : ::IO) : ::Nil
      io << "#<" << self.class.name
      io << " catalog="
      @catalog.inspect(io)
      io << ", primary_needs_from_aws="
      @primary_needs_from_aws.inspect(io)
      io << ", national_security="
      @national_security.inspect(io)
      io << ", partner_opportunity_identifier="
      @partner_opportunity_identifier.inspect(io)
      io << ", customer="
      io << "[REDACTED]"
      io << ", project="
      io << "[REDACTED]"
      io << ", opportunity_type="
      @opportunity_type.inspect(io)
      io << ", marketing="
      @marketing.inspect(io)
      io << ", software_revenue="
      io << "[REDACTED]"
      io << ", last_modified_date="
      @last_modified_date.inspect(io)
      io << ", identifier="
      @identifier.inspect(io)
      io << ", life_cycle="
      io << "[REDACTED]"
      io << ">"
    end
  end

  # Contains the response that the `UpdateOpportunity` action returns.
  class UpdateOpportunityResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Read-only, system generated `Opportunity` unique identifier.
    member id : ::String, "Id", required: true

    # **Required.**
    # `DateTime` when the opportunity was last modified.
    member last_modified_date : ::Time, "LastModifiedDate", converter: AWS::JSON::DateTimeStringConverter, required: true

    define_shape_methods
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # A message that describes the validation error.
    member message : ::String, "Message"

    # **Required.**
    # The primary reason for this validation exception to occur.
    #
    # - *REQUEST_VALIDATION_FAILED:* The request format is not valid. Fix:
    #   Verify your request payload includes all required fields, uses
    #   correct data types and string formats.
    # - *BUSINESS_VALIDATION_FAILED:* The requested change doesn't pass the
    #   business validation rules. Fix: Check that your change aligns with
    #   the business rules defined by AWS Partner Central.
    member reason : (AWS::PartnerCentralSelling::ValidationExceptionReason | ::String), "Reason", converter: AWS::PartnerCentralSelling::Converters::ValidationExceptionReason

    # A list of issues that were discovered in the submitted request or the
    # resource state.
    member error_list : ::Array(AWS::PartnerCentralSelling::ValidationExceptionError), "ErrorList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by the service or
  # business validation rules.
  #
  # Suggested action: Review the error message, including the failed fields
  # and reasons, to correct the request payload.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "Message"
  end

  # Indicates an invalid value for a field.
  #
  # - *REQUIRED_FIELD_MISSING:* The request is missing a required field.
  #   Fix: Verify your request payload includes all required fields.
  # - *INVALID_ENUM_VALUE:* The enum field value isn't an accepted values.
  #   Fix: Check the documentation for the list of valid enum values, and
  #   update your request with a valid value.
  # - *INVALID_STRING_FORMAT:* The string format is invalid. Fix: Confirm
  #   that the string is in the expected format (For example: email address,
  #   date).
  # - *INVALID_VALUE:* The value isn't valid. Fix: Confirm that the value
  #   meets the expected criteria and is within the allowable range or set.
  # - *TOO_MANY_VALUES:* There are too many values in a field that expects
  #   fewer entries. Fix: Reduce the number of values to match the expected
  #   limit.
  # - *NOT_ENOUGH_VALUES:* There are not enough values in a field that
  #   expects more entries. Fix: Increase the number of values to match the
  #   expected threshold.
  # - *ACTION_NOT_PERMITTED:* The action isn't permitted due to current
  #   state or permissions. Fix: Verify that the action is appropriate for
  #   the current state, and that you have the necessary permissions to
  #   perform it.
  # - *DUPLICATE_KEY_VALUE:* The value in a field duplicates a value that
  #   must be unique. Fix: Verify that the value is unique and doesn't
  #   duplicate an existing value in the system.
  class ValidationExceptionError
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Specifies the detailed error message for the invalid field value.
    member message : ::String, "Message", required: true

    # **Required.**
    # Specifies the error code for the invalid field value.
    member code : (AWS::PartnerCentralSelling::ValidationExceptionErrorCode | ::String), "Code", converter: AWS::PartnerCentralSelling::Converters::ValidationExceptionErrorCode, required: true

    # Specifies the field name with the invalid value.
    member field_name : ::String, "FieldName"

    define_shape_methods
  end

  # The code that identifies the type of validation error.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ValidationExceptionErrorCode, ValidationExceptionErrorCode,
    {RequiredFieldMissing, "REQUIRED_FIELD_MISSING", ""},
    {InvalidEnumValue, "INVALID_ENUM_VALUE", ""},
    {InvalidStringFormat, "INVALID_STRING_FORMAT", ""},
    {InvalidValue, "INVALID_VALUE", ""},
    {NotEnoughValues, "NOT_ENOUGH_VALUES", ""},
    {TooManyValues, "TOO_MANY_VALUES", ""},
    {InvalidResourceState, "INVALID_RESOURCE_STATE", ""},
    {DuplicateKeyValue, "DUPLICATE_KEY_VALUE", ""},
    {ValueOutOfRange, "VALUE_OUT_OF_RANGE", ""},
    {ActionNotPermitted, "ACTION_NOT_PERMITTED", ""},
  )

  # The reason that a request failed validation. Valid values are
  # `REQUEST_VALIDATION_FAILED` and `BUSINESS_VALIDATION_FAILED`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::ValidationExceptionReason, ValidationExceptionReason,
    {RequestValidationFailed, "REQUEST_VALIDATION_FAILED", ""},
    {BusinessValidationFailed, "BUSINESS_VALIDATION_FAILED", ""},
  )

  # Controls how much of the AWS involvement in an opportunity the partner
  # can see. Valid values are `Full` and `Limited`.
  ::AWS::Core.define_aws_enum(::AWS::PartnerCentralSelling::Visibility, Visibility,
    {Full, "Full", ""},
    {Limited, "Limited", ""},
  )
end
