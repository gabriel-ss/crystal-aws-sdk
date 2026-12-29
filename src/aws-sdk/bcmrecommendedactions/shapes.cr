require "../core/macros/aws_enum"
require "../core/macros/error_dsl"
require "../core/macros/shape_dsl"

module AWS::BCMRecommendedActions
  struct AccessDeniedExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # You do not have sufficient access to perform this action.
  class AccessDeniedException < ServiceError
    json_error AccessDeniedExceptionPayload, message: message, message_key: "message"
  end

  # Describes a filter that returns a more specific list of recommended
  # actions.
  class ActionFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The category to filter on. Valid values are `FEATURE` for feature
    # type, `SEVERITY` for severity level, and `TYPE` for recommendation
    # type.
    member key : (AWS::BCMRecommendedActions::FilterName | ::String), "key", converter: AWS::BCMRecommendedActions::Converters::FilterName, required: true

    # **Required.**
    # Specifies how to apply the filter. Use `EQUALS` to include matching
    # results or `NOT_EQUALS` to exclude matching results.
    member match_option : (AWS::BCMRecommendedActions::MatchOption | ::String), "matchOption", converter: AWS::BCMRecommendedActions::Converters::MatchOption, required: true

    # **Required.**
    # One or more values to match against the specified key.
    member values : ::Array(::String), "values", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::ActionType, ActionType,
    {AddAlternateBillingContact, "ADD_ALTERNATE_BILLING_CONTACT", ""},
    {CreateAnomalyMonitor, "CREATE_ANOMALY_MONITOR", ""},
    {CreateBudget, "CREATE_BUDGET", ""},
    {EnableCostOptimizationHub, "ENABLE_COST_OPTIMIZATION_HUB", ""},
    {MigrateToGranularPermissions, "MIGRATE_TO_GRANULAR_PERMISSIONS", ""},
    {PaymentsDue, "PAYMENTS_DUE", ""},
    {PaymentsPastDue, "PAYMENTS_PAST_DUE", ""},
    {ReviewAnomalies, "REVIEW_ANOMALIES", ""},
    {ReviewBudgetAlerts, "REVIEW_BUDGET_ALERTS", ""},
    {ReviewBudgetsExceeded, "REVIEW_BUDGETS_EXCEEDED", ""},
    {ReviewExpiringRi, "REVIEW_EXPIRING_RI", ""},
    {ReviewExpiringSp, "REVIEW_EXPIRING_SP", ""},
    {ReviewFreetierUsageAlerts, "REVIEW_FREETIER_USAGE_ALERTS", ""},
    {ReviewFreetierCreditsRemaining, "REVIEW_FREETIER_CREDITS_REMAINING", ""},
    {ReviewFreetierDaysRemaining, "REVIEW_FREETIER_DAYS_REMAINING", ""},
    {ReviewSavingsOpportunityRecommendations, "REVIEW_SAVINGS_OPPORTUNITY_RECOMMENDATIONS", ""},
    {UpdateExpiredPaymentMethod, "UPDATE_EXPIRED_PAYMENT_METHOD", ""},
    {UpdateInvalidPaymentMethod, "UPDATE_INVALID_PAYMENT_METHOD", ""},
    {UpdateTaxExemptionCertificate, "UPDATE_TAX_EXEMPTION_CERTIFICATE", ""},
    {UpdateTaxRegistrationNumber, "UPDATE_TAX_REGISTRATION_NUMBER", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::Feature, Feature,
    {Account, "ACCOUNT", ""},
    {Budgets, "BUDGETS", ""},
    {CostAnomalyDetection, "COST_ANOMALY_DETECTION", ""},
    {CostOptimizationHub, "COST_OPTIMIZATION_HUB", ""},
    {FreeTier, "FREE_TIER", ""},
    {Iam, "IAM", ""},
    {Payments, "PAYMENTS", ""},
    {Reservations, "RESERVATIONS", ""},
    {SavingsPlans, "SAVINGS_PLANS", ""},
    {TaxSettings, "TAX_SETTINGS", ""},
  )

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::FilterName, FilterName,
    {Feature, "FEATURE", ""},
    {Severity, "SEVERITY", ""},
    {Type, "TYPE", ""},
  )

  struct InternalServerExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # An unexpected error occurred during the processing of your request.
  class InternalServerException < ServiceError
    json_error InternalServerExceptionPayload, message: message, message_key: "message"
  end

  class ListRecommendedActionsRequest
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The criteria that you want all returned recommended actions to match.
    member filter : AWS::BCMRecommendedActions::RequestFilter, "filter"

    # The maximum number of results to return in the response.
    member max_results : ::Int32, "maxResults"

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  class ListRecommendedActionsResponse
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # The list of recommended actions that satisfy the filter criteria.
    member recommended_actions : ::Array(AWS::BCMRecommendedActions::RecommendedAction), "recommendedActions", required: true

    # The pagination token that indicates the next set of results that you
    # want to retrieve.
    member next_token : ::String, "nextToken"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::MatchOption, MatchOption,
    {Equals, "EQUALS", ""},
    {NotEquals, "NOT_EQUALS", ""},
  )

  # Describes a specific recommended action.
  class RecommendedAction
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # The ID for the recommended action.
    member id : ::String, "id"

    # The type of action you can take by adopting the recommended action.
    member type_ : (AWS::BCMRecommendedActions::ActionType | ::String), "type", converter: AWS::BCMRecommendedActions::Converters::ActionType

    # The account that the recommended action is for.
    member account_id : ::String, "accountId"

    # The severity associated with the recommended action.
    member severity : (AWS::BCMRecommendedActions::Severity | ::String), "severity", converter: AWS::BCMRecommendedActions::Converters::Severity

    # The feature associated with the recommended action.
    member feature : (AWS::BCMRecommendedActions::Feature | ::String), "feature", converter: AWS::BCMRecommendedActions::Converters::Feature

    # Context that applies to the recommended action.
    member context : ::Hash(::String, ::String), "context"

    # The possible next steps to execute the recommended action.
    member next_steps : ::Array(::String), "nextSteps"

    # The time when the recommended action status was last updated.
    member last_updated_time_stamp : ::String, "lastUpdatedTimeStamp"

    define_shape_methods
  end

  # Enables filtering of results based on specified action criteria. You can
  # define multiple action filters to refine results using combinations of
  # feature type, severity level, and recommendation type.
  class RequestFilter
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # A list of action filters that define criteria for filtering results.
    # Each filter specifies a key, match option, and corresponding values to
    # filter on.
    member actions : ::Array(AWS::BCMRecommendedActions::ActionFilter), "actions"

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::Severity, Severity,
    {Info, "INFO", ""},
    {Warning, "WARNING", ""},
    {Critical, "CRITICAL", ""},
  )

  struct ThrottlingExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    define_shape_methods
  end

  # The request was denied due to request throttling.
  class ThrottlingException < ServiceError
    json_error ThrottlingExceptionPayload, message: message, message_key: "message"
  end

  struct ValidationExceptionPayload
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    member message : ::String, "message"

    # **Required.**
    # Provides a single, overarching explanation for the validation failure.
    member reason : (AWS::BCMRecommendedActions::ValidationExceptionReason | ::String), "reason", converter: AWS::BCMRecommendedActions::Converters::ValidationExceptionReason

    # Lists each problematic field and why it failed validation.
    member field_list : ::Array(AWS::BCMRecommendedActions::ValidationExceptionField), "fieldList"

    define_shape_methods
  end

  # The input fails to satisfy the constraints specified by an Amazon Web
  # Services service.
  class ValidationException < ServiceError
    json_error ValidationExceptionPayload, message: message, message_key: "message"
  end

  # Provides specific details about why a particular field failed
  # validation.
  class ValidationExceptionField
    include ::JSON::Serializable
    include ::AWS::Core::ShapeDSL::Lazy

    # **Required.**
    # Provides the name of the field that failed validation.
    member name : ::String, "name", required: true

    # **Required.**
    # Provides a message explaining why the field failed validation.
    member message : ::String, "message", required: true

    define_shape_methods
  end

  ::AWS::Core.define_aws_enum(::AWS::BCMRecommendedActions::ValidationExceptionReason, ValidationExceptionReason,
    {UnknownOperation, "unknownOperation", ""},
    {CannotParse, "cannotParse", ""},
    {FieldValidationFailed, "fieldValidationFailed", ""},
    {Other, "other", ""},
  )
end
